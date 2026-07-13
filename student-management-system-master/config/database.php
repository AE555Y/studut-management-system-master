<?php
$dbHost = getenv('DB_HOST') ?: 'localhost';
$dbUser = getenv('DB_USER') ?: 'root';
$dbPass = getenv('DB_PASS') ?: '';
$dbName = getenv('DB_NAME') ?: 'hw';

//$db = @mysqli_connect("数据库地址","用户名","密码","数据库名")
$db = @mysqli_connect($dbHost, $dbUser, $dbPass, $dbName)
    or die("Fail to connect to Server");
