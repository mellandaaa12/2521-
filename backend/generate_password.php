<?php
/**
 * PASSWORD HASH GENERATOR
 * 
 * Script ini untuk generate password hash
 * yang bisa langsung digunakan di SQL INSERT
 * 
 * Cara pakai:
 * 1. Letakkan file ini di: C:/xampp/htdocs/generate_password.php
 * 2. Akses via browser: http://localhost/generate_password.php
 * 3. Atau jalankan via CLI: php generate_password.php
 */

// =====================================================
// CONFIGURATION
// =====================================================

$passwords = [
    'teacher123',
    'guru123',
    'admin123',
    'student123'
];

?>
<!DOCTYPE html>
<html>
<head>
    <title>Password Hash Generator</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            max-width: 900px;
            margin: 50px auto;
            padding: 20px;
            background: #f5f5f5;
        }
        .container {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h1 {
            color: #4fb6e1;
            margin-bottom: 10px;
        }
        h2 {
            color: #439bbf;
            margin-top: 30px;
            margin-bottom: 15px;
            border-bottom: 2px solid #4fb6e1;
            padding-bottom: 10px;
        }
        .password-item {
            background: #f9f9f9;
            padding: 15px;
            margin: 10px 0;
            border-left: 4px solid #4fb6e1;
            border-radius: 5px;
        }
        .password-plain {
            font-weight: bold;
            color: #2b2b56;
            font-size: 16px;
        }
        .password-hash {
            background: #2b2b56;
            color: #4fb6e1;
            padding: 10px;
            margin-top: 10px;
            border-radius: 5px;
            font-family: 'Courier New', monospace;
            font-size: 12px;
            word-break: break-all;
            cursor: pointer;
            position: relative;
        }
        .password-hash:hover {
            background: #1a1a3a;
        }
        .copy-btn {
            background: #4fb6e1;
            color: white;
            border: none;
            padding: 5px 15px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 12px;
            margin-top: 5px;
        }
        .copy-btn:hover {
            background: #439bbf;
        }
        .sql-example {
            background: #2b2b56;
            color: #4fb6e1;
            padding: 20px;
            border-radius: 5px;
            font-family: 'Courier New', monospace;
            font-size: 13px;
            margin-top: 20px;
            white-space: pre-wrap;
            word-wrap: break-word;
        }
        .success {
            background: #4caf50;
            color: white;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        .info {
            background: #2196F3;
            color: white;
            padding: 15px;
            border-radius: 5px;
            margin: 20px 0;
        }
        .form-section {
            background: #f0f9ff;
            padding: 20px;
            border-radius: 5px;
            margin: 20px 0;
        }
        input[type="text"] {
            width: 100%;
            padding: 10px;
            border: 2px solid #4fb6e1;
            border-radius: 5px;
            font-size: 14px;
            margin-top: 10px;
        }
        button[type="submit"] {
            background: #4fb6e1;
            color: white;
            border: none;
            padding: 10px 30px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            margin-top: 10px;
        }
        button[type="submit"]:hover {
            background: #439bbf;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🔐 Password Hash Generator</h1>
        <p>Generate password hash untuk database Queez Learning</p>

        <div class="success">
            ✅ Ready to use! Script ini sudah siap menghasilkan password hash.
        </div>

        <!-- Custom Password Form -->
        <div class="form-section">
            <h3>Generate Custom Password</h3>
            <form method="POST">
                <label>Enter Password:</label>
                <input type="text" name="custom_password" placeholder="Masukkan password yang ingin di-hash" required>
                <button type="submit" name="generate">Generate Hash</button>
            </form>

            <?php
            if (isset($_POST['generate']) && !empty($_POST['custom_password'])) {
                $custom_pass = $_POST['custom_password'];
                $custom_hash = password_hash($custom_pass, PASSWORD_BCRYPT);
                echo "<div class='password-item'>";
                echo "<div class='password-plain'>Password: {$custom_pass}</div>";
                echo "<div class='password-hash' onclick='copyToClipboard(this)'>{$custom_hash}</div>";
                echo "<button class='copy-btn' onclick='copyText(\"{$custom_hash}\")'>Copy Hash</button>";
                echo "</div>";
            }
            ?>
        </div>

        <h2>📋 Pre-generated Password Hashes</h2>

        <?php foreach ($passwords as $password): ?>
            <?php 
            $hash = password_hash($password, PASSWORD_BCRYPT);
            ?>
            <div class="password-item">
                <div class="password-plain">Password: <?php echo $password; ?></div>
                <div class="password-hash" onclick="copyToClipboard(this)" title="Click to copy">
                    <?php echo $hash; ?>
                </div>
                <button class="copy-btn" onclick="copyText('<?php echo $hash; ?>')">Copy Hash</button>
            </div>
        <?php endforeach; ?>

        <h2>📝 SQL Insert Examples</h2>
        
        <div class="info">
            <strong>💡 Note:</strong> Password hash di-generate dengan <code>password_hash()</code> PHP.<br>
            Setiap kali di-generate, hash akan berbeda (karena salt otomatis), tapi tetap valid!
        </div>

        <div class="sql-example">-- Insert Teacher dengan password 'teacher123'
INSERT INTO users (name, email, password, role, created_at) VALUES
('Mellanda Kurniawati', 'demo.teacher@queez.com', '<?php echo password_hash('teacher123', PASSWORD_BCRYPT); ?>', 'teacher', NOW());

-- Insert Teacher dengan password 'guru123'
INSERT INTO users (name, email, password, role, created_at) VALUES
('Budi Santoso', 'guru@queez.com', '<?php echo password_hash('guru123', PASSWORD_BCRYPT); ?>', 'teacher', NOW());

-- Insert Student dengan password 'student123'
INSERT INTO users (name, email, password, role, created_at) VALUES
('Ahmad Fadhil', 'ahmad@student.com', '<?php echo password_hash('student123', PASSWORD_BCRYPT); ?>', 'student', NOW());
        </div>

        <h2>🔍 Verify Password</h2>
        <div class="form-section">
            <form method="POST">
                <label>Test Password:</label>
                <input type="text" name="test_password" placeholder="Password to test" required>
                
                <label>Against Hash:</label>
                <input type="text" name="test_hash" placeholder="Paste hash here" required>
                
                <button type="submit" name="verify">Verify</button>
            </form>

            <?php
            if (isset($_POST['verify']) && !empty($_POST['test_password']) && !empty($_POST['test_hash'])) {
                $test_pass = $_POST['test_password'];
                $test_hash = $_POST['test_hash'];
                $verified = password_verify($test_pass, $test_hash);
                
                if ($verified) {
                    echo "<div class='success' style='margin-top: 15px;'>✅ Password MATCH! Hash valid untuk password: <strong>{$test_pass}</strong></div>";
                } else {
                    echo "<div style='background: #f44336; color: white; padding: 15px; border-radius: 5px; margin-top: 15px;'>❌ Password TIDAK MATCH!</div>";
                }
            }
            ?>
        </div>

        <h2>🚀 Cara Menggunakan</h2>
        <ol>
            <li>Copy salah satu hash di atas</li>
            <li>Buka phpMyAdmin atau MySQL client</li>
            <li>Jalankan SQL INSERT dengan hash yang sudah di-copy</li>
            <li>Login dengan password asli (bukan hash)</li>
        </ol>

        <div class="info">
            <strong>📌 Default Accounts:</strong><br><br>
            
            <strong>Teacher 1:</strong><br>
            Email: demo.teacher@queez.com<br>
            Password: teacher123<br><br>
            
            <strong>Teacher 2:</strong><br>
            Email: guru@queez.com<br>
            Password: guru123<br><br>
            
            <strong>Student:</strong><br>
            Email: ahmad@student.com<br>
            Password: student123
        </div>
    </div>

    <script>
        function copyToClipboard(element) {
            const text = element.textContent;
            navigator.clipboard.writeText(text).then(() => {
                const original = element.style.background;
                element.style.background = '#4caf50';
                element.textContent = 'Copied!';
                setTimeout(() => {
                    element.style.background = original;
                    element.textContent = text;
                }, 1000);
            });
        }

        function copyText(text) {
            navigator.clipboard.writeText(text).then(() => {
                alert('Hash copied to clipboard!');
            });
        }
    </script>
</body>
</html>
