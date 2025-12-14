# 📋 PDF Preview Fix - Testing & Verification Guide

## Current Status
✅ **Code changes applied**:
1. Enhanced `FilePreview.tsx` with better blob URL handling and debug logging
2. Improved `saveMaterialToLocal()` to migrate large files to `queez_material_files` map
3. Enhanced localStorage module-load migration logic
4. Added comprehensive debug helper functions

## 🧪 STEP 1: Clear Browser Cache & Reload

1. **Hard refresh the application:**
   - Press **Cmd + Shift + R** (macOS) or **Ctrl + Shift + R** (Windows/Linux)
   - This clears the service worker cache and reloads fresh code

2. **Clear browser console history** (optional but recommended):
   - Open DevTools (F12 or Cmd+Option+I)
   - Expand the DevTools menu (⋯) → Settings → Debugger → Disable cache

## 🔍 STEP 2: Run Diagnostics

1. **Open browser DevTools Console** (F12)

2. **Run the diagnostic function:**
   ```javascript
   queezDebug.diagnoseFileStorage()
   ```

3. **Look for these key indicators:**
   - ✅ `queez_materials` shows materials with fileUrl
   - ✅ `queez_material_files` map has entries if files were uploaded locally
   - ✅ LocalStorage usage is below 4.5 MB
   - ✅ Local markers (like `local:material_123`) are resolvable

4. **Export diagnostic data (optional):**
   ```javascript
   queezDebug.exportDiagnosticData()
   ```
   Share the output if you need to report issues.

## 📤 STEP 3: Test File Upload

1. **Go to Teacher → Create Material page**

2. **Upload a PDF file:**
   - Click "Choose File"
   - Select a small-to-medium PDF (< 5 MB for testing)
   - Fill in other required fields
   - Click "Publish"

3. **Watch the upload progress:**
   - Look in DevTools Console for logs:
     - `📤 Starting file upload...`
     - `☁️ Trying Supabase Storage upload...`
     - Either: `✅ File uploaded to Supabase Cloud!`
     - Or: `⚠️ Supabase upload failed, using local storage...`

4. **After upload completes:**
   - Run diagnostic again: `queezDebug.diagnoseFileStorage()`
   - Check if material appears with proper fileUrl (cloud URL or local marker)

## 🖼️ STEP 4: Test PDF Preview

1. **Navigate to Material Detail page** (go to your class → MATERI tab → click material)

2. **Check DevTools Console for FilePreview logs:**
   - You should see logs like:
     ```
     🔍 FilePreview debug info: {
       isLocalMarker: true,
       localDataUriExists: true,
       typeToUse: 'pdf',
       ...
     }
     ```

3. **Check which rendering type was used:**
   - Look for: `FilePreview: rendering PDF preview with:`
   - It should show: `srcType: 'blob'` (best case)
   - Or: `srcType: 'data-uri'` (fallback)
   - Or: `srcType: 'remote-url'` (if Supabase URL)

4. **Verify the PDF renders:**
   - **✅ PDF shows normally** → SUCCESS! Fix is working
   - **❌ "This content is blocked" message** → See troubleshooting below
   - **❌ "Preview tidak dapat ditampilkan"** → Error occurred, check console

## 📊 STEP 5: Detailed Inspection (If Preview Fails)

If the preview still shows as blocked, run this detailed inspection:

```javascript
// Detailed File URL inspection
const materials = JSON.parse(localStorage.getItem('queez_materials'));
const material = materials[0]; // First material
console.log('Material:', material);

// If it's a local marker, check the actual data
if (material.fileUrl.startsWith('local:')) {
  const key = material.fileUrl.split(':')[1];
  const files = JSON.parse(localStorage.getItem('queez_material_files'));
  const base64 = files[key];
  console.log('Local file found:', !!base64);
  console.log('Base64 starts with data:', base64.substring(0, 30));
  
  // Try to manually create a blob
  const parts = base64.split(',');
  const meta = parts[0];
  const b64 = parts[1];
  console.log('Mime type:', meta);
  console.log('Base64 length:', b64.length);
}

// Check what FilePreview is rendering
console.log('Last console logs should show FilePreview rendering details');
```

## 🛠️ Troubleshooting

### Issue: "This content is blocked"

**Cause**: Browser is blocking iframe embedding for security reasons.

**Solutions**:
1. **Hard refresh (Cmd+Shift+R)** - sometimes stale cache
2. **Check if blobUrl was created** - look for logs with `srcType: 'blob'`
3. **Try a different browser** to isolate the issue
4. **Verify Supabase bucket settings:**
   - Go to Supabase Dashboard → Storage
   - Check if `materials` bucket is **PUBLIC** ✅

### Issue: "Preview tidak dapat ditampilkan"

**Cause**: Error during blob creation or network fetch.

**Solutions**:
1. **Check console errors** - look for red error messages
2. **Verify file size** - upload a smaller file (< 2 MB) first
3. **Check network tab** - see if fetch requests are succeeding
4. **Clear localStorage** if corrupted data:
   ```javascript
   localStorage.clear(); // WARNING: Clears all app data!
   ```
   Then reload and re-upload files

### Issue: "Failed to convert base64 to blob"

**Cause**: Corrupted or invalid base64 data.

**Solutions**:
1. **Re-upload the file** - may have been corrupted during storage
2. **Check file integrity** - try uploading the same file to Supabase manually
3. **Use a different PDF** - some PDFs may not encode/decode correctly

### Issue: LocalStorage quota exceeded

**Cause**: Too many large files stored locally.

**Solutions**:
1. **Clear old data:**
   ```javascript
   // Remove all cached file data
   localStorage.removeItem('queez_material_files');
   // Or clear everything and start fresh
   localStorage.clear();
   ```
2. **Upload to Supabase instead of local** - ensure Supabase is configured
3. **Delete old materials** you don't need

## ✅ Expected Behavior After Fix

1. **Upload succeeds** and appears in material list
2. **Material detail page loads** with fileUrl either:
   - Cloud URL (starts with `https://...`) or
   - Local marker (starts with `local:material_...`)
3. **PDF preview renders** using blob URL method
4. **No "blocked" message** appears (or appears briefly then resolves)
5. **Download button works** as fallback

## 📝 Common Logs to Expect

```
✅ LocalStorage: Migrated X materials with large fileUrl to queez_material_files
🔍 FilePreview debug info: {...}
FilePreview: handling local marker PDF (localDataUri from map)
handleBase64Pdf: parsing data URI, length: 123456
FilePreview: created Blob, size= 98765 bytes
FilePreview: rendering PDF preview with: {hasBlobUrl: true, srcType: 'blob'}
```

## 🆘 Still Having Issues?

1. **Collect all diagnostic data:**
   ```javascript
   const diag = queezDebug.exportDiagnosticData();
   console.log(JSON.stringify(diag, null, 2));
   ```

2. **Screenshot console logs** showing the error

3. **Report with:**
   - Browser & version (e.g., Chrome 121)
   - PDF file size
   - Full diagnostic output
   - Console error messages

---

**Next Steps After Testing:**
- If preview works: ✅ **FIX COMPLETE** - enjoy previewing PDFs!
- If still blocked: Continue to advanced troubleshooting or consider PDF.js integration
