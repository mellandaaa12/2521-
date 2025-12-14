#!/usr/bin/env node
// Script to create a Supabase storage bucket (materials)
// Usage: SUPABASE_URL="https://<project>.supabase.co" SUPABASE_SERVICE_ROLE_KEY="<service_role_key>" node scripts/create_supabase_bucket.js

const { createClient } = require('@supabase/supabase-js');

async function main() {
  const SUPABASE_URL = process.env.SUPABASE_URL;
  const SUPABASE_SERVICE_ROLE_KEY = process.env.SUPABASE_SERVICE_ROLE_KEY;
  const BUCKET_NAME = process.env.BUCKET_NAME || 'materials';

  if (!SUPABASE_URL || !SUPABASE_SERVICE_ROLE_KEY) {
    console.error('Missing environment variables. Provide SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY');
    console.error('Example: SUPABASE_URL="https://<project>.supabase.co" SUPABASE_SERVICE_ROLE_KEY="<key>" node scripts/create_supabase_bucket.js');
    process.exit(1);
  }

  const supabase = createClient(SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY, {
    auth: { persistSession: false }
  });

  try {
    console.log('Checking existing buckets...');
    const { data: buckets, error: listError } = await supabase.storage.listBuckets();
    if (listError) {
      console.error('Error listing buckets:', listError.message || listError);
      process.exit(1);
    }

    const exists = (buckets || []).some(b => b.name === BUCKET_NAME);
    if (exists) {
      console.log(`Bucket '${BUCKET_NAME}' already exists. Nothing to do.`);
      process.exit(0);
    }

    console.log(`Creating bucket '${BUCKET_NAME}' (public, file size limit 10 MB)`);
    const { data, error } = await supabase.storage.createBucket(BUCKET_NAME, { public: true, fileSizeLimit: 10485760 });
    if (error) {
      console.error('Failed to create bucket:', error.message || error);
      process.exit(1);
    }

    console.log('Bucket created successfully:', data);
    process.exit(0);
  } catch (err) {
    console.error('Unexpected error:', err);
    process.exit(1);
  }
}

main();
