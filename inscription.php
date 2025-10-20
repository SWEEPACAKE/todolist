<!-- MON CODE ICI :) :) :)  -->
<?php
include('includes/header.inc.php');
$message = '';
// Code qui ne s'exécute que lorsque le formulaire est envoyé 
if(!empty($_POST)) {
    // Par défaut, on autorise l'insertion puis on vérifie que les champs sont bien remplis
    $autoriserInsertion = true;
    // On va itérer sur toutes les valeurs contenues dans $_POST
    foreach($_POST as $key => $value) {
        // Et si on a ne serait-ce qu'une seule valeur vide, ça nous suffit pour passer la variable à false
        if(trim($value) == "") {
            $autoriserInsertion = false;
        }
    }

    // Code qui ne s'exécute que si tous les champs sont bien remplis ($autoriserInsertion == true)
    if($autoriserInsertion) {
        $database = GET_DATABASE();

        $utilisateur = $database->execute_query("SELECT * FROM utilisateur WHERE login = ?", array(
            $_POST['login']
        ))->fetch_assoc();

        // Si on n'a trouvé aucun résultat en base, alors ça veut dire que login est disponible
        if($utilisateur == NULL) {
            // Ici on "hash" le mot de passe pour le crypter en base
            $hashed_password = password_hash($_POST['mot_de_passe'], PASSWORD_DEFAULT);
            $stmt = $database->prepare("INSERT INTO utilisateur (nom, prenom, email, login, mot_de_passe) 
            VALUES (?,?,?,?,?)");
            $stmt->bind_param("sssss",
                $_POST['nom'], 
                $_POST['prenom'], 
                $_POST['email'], 
                $_POST['login'],
                $hashed_password
            );
            if($stmt->execute()) {
                // En cas d'insertion avec succès : 
                $message = "Votre compte a été créé avec succès. Vous pouvez vous connecter en cliquant sur le lien suivant : ";
                $message .= "<a href='/connexion.php' class='btn btn-primary'>Se connecter</a>";
            } else {
                // En cas d'echec de l'insertion : 
                $message = "Une erreur est survenue. Veuillez contacter votre webmaster ou réessayer ultérieurement.";
            }
        } else {
            $message = "Ce login existe déjà";
        }
    } else {
        $message = "Merci de bien renseigner tous les champs.";
    } // Fermeture du if($autoriserInsertion)
} // Fermeture du if(!empty($_POST))

?>

<div class="container my-5" id="inscription">
    <h1 class="text-center mb-4">Inscription</h1>

    <div class="row">
        <div class="col-12 col-md-6 offset-md-3">
            <div class="card p-4 transparent">
                <div class="text-center">
                    <p><?= $message ?></p>
                </div>
                <form action="/inscription.php" method="POST" name="inscription">
                    <div class="row">
                        <div class="col-12 col-md-6">
                            <div class="form-group my-3">
                                <label for="nom">Nom</label>
                                <input required="required" type="text" name="nom" id="nom" class="form-control"/>
                            </div>
                        </div>
                        <div class="col-12 col-md-6">
                            <div class="form-group my-3">
                                <label for="prenom">Prénom</label>
                                <input required="required" type="text" name="prenom" id="prenom" class="form-control"/>
                            </div>
                        </div>
                    </div>
                    <div class="form-group my-3">
                        <label for="email">E-mail</label>
                        <input required="required" type="text" name="email" id="email" class="form-control"/>
                    </div>
                    <div class="row">
                        <div class="col-12 col-md-6">
                            <div class="form-group my-3">
                                <label for="login">Login</label>
                                <input required="required" type="text" name="login" id="login" class="form-control"/>
                            </div>
                        </div>
                        <div class="col-12 col-md-6">
                            <div class="form-group my-3">
                                <label for="mot_de_passe">Mot de passe</label>
                                <input required="required" type="password" name="mot_de_passe" id="mot_de_passe" class="form-control"/>
                            </div>
                        </div>
                    </div>
                    <div class="d-flex justify-content-center justify-content-md-end">
                        <button type="submit" class="btn btn-primary">S'inscrire</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>


<?php
include('includes/footer.inc.php');
?>