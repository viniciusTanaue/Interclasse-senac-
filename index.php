<?php
require_once __DIR__ . '/db.php';

// A raiz sempre começa pelo formulário de login, inclusive se o navegador
// restaurar uma sessão anterior ao reabrir o site.
$_SESSION = [];
session_regenerate_id(true);

header('Location: login.php');
exit;
