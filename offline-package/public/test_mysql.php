<?php
header('Content-Type: text/plain; charset=UTF-8');

if (function_exists('mysql_connect')) {
    echo "OK: mysql_connect() está disponível.\n";
    exit(0);
}

echo "ERRO: mysql_connect() não está disponível.\n";
exit(1);
