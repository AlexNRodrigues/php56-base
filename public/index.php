<?php
$mysqlConnectAvailable = function_exists('mysql_connect');
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PHP 5.6 Base</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 40px;
            background: #f5f5f5;
            color: #222;
        }
        .card {
            max-width: 720px;
            background: #fff;
            border: 1px solid #ddd;
            border-radius: 8px;
            padding: 24px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.06);
        }
        .ok {
            color: #0b7a0b;
            font-weight: bold;
        }
        .fail {
            color: #b00020;
            font-weight: bold;
        }
        code {
            background: #f0f0f0;
            padding: 2px 6px;
            border-radius: 4px;
        }
    </style>
</head>
<body>
    <div class="card">
        <h1>Base PHP 5.6</h1>
        <p>Ambiente Docker com <code>php:5.6-apache</code>.</p>
        <p>
            Status da função <code>mysql_connect()</code>:
            <span class="<?php echo $mysqlConnectAvailable ? 'ok' : 'fail'; ?>">
                <?php echo $mysqlConnectAvailable ? 'disponível' : 'indisponível'; ?>
            </span>
        </p>
        <p>Versão atual do PHP: <code><?php echo PHP_VERSION; ?></code></p>
    </div>
</body>
</html>
