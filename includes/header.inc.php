<?php 
session_start();
if(array_key_exists('logout', $_GET)) {
    session_destroy();
    header('Location: /');
}
// On se sert de $_SERVER['DOCUMENT_ROOT'] pour démarrer notre chemin depuis la racine du projet. En faisant ainsi, le chemin sera toujours le bon, peu importe où on décrit ce chemin, puisqu'il partira d'une variable $_SERVER
require_once($_SERVER['DOCUMENT_ROOT'] . '/library/functions.inc.php');
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ma To-Do List</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    <link rel="stylesheet" href="style.css"/>
    <link rel="icon" href="images/favicon-32x32.png"/>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet">
</head>
<body>
<header>
    <nav class="navbar py-2 shadow-lg">
        <div class="container">
            <a href="/" class="logo">
                <img src="/images/logo_checklist.png" class="img-fluid"/>
            </a>
            <?php 
            if(array_key_exists('id_utilisateur', $_SESSION) && !is_null($_SESSION['id_utilisateur'])) {
                ?>
                <div class="dropdown">
                    <button class="btn btn-primary dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                        <i class="fa-solid fa-user"></i> Mon compte
                    </button>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="/profil.php">Mon profil</a></li>
                        <li><a class="dropdown-item" href="/?logout=1">Déconnexion</a></li>
                    </ul>
                </div>
                <?php
            } else {
            ?>
                <!-- Ce dropdown s'affiche par défaut lorsque personne n'est connecté -->
                <div class="dropdown">
                    <button class="btn btn-primary dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                        <i class="fa-solid fa-user"></i> Connexion
                    </button>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="/inscription.php">S'inscrire</a></li>
                        <li><a class="dropdown-item" href="/connexion.php">Se connecter</a></li>
                    </ul>
                </div>
            <?php
            }
            ?>
        </div>
    </nav>
</header>