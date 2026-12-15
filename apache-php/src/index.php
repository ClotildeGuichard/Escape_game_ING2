<?php

declare(strict_types=1);

require_once 'flight/Flight.php';

$host = 'db';
$port = 5432;
$dbname = 'mydb';
$user = 'postgres';
$pass = 'postgres';

// Connexion BDD
$link = pg_connect("host=$host port=$port dbname=$dbname user=$user password=$pass");

Flight::route('/', function() {
    Flight::render('accueil');
});

Flight::route('/jeu', function() {
    Flight::render('jeu');
});

Flight::route('/api/objets', function () {
    $host = 'db';
    $port = 5432;
    $dbname = 'mydb';
    $user = 'postgres';
    $pass = 'postgres';

    // Connexion BDD
    $link = pg_connect("host=$host port=$port dbname=$dbname user=$user password=$pass");

    if (isset($_GET['id']) and empty($_GET['id'])) {
        $sql = `SELECT o.id_obj, o.nom, o.depart,
	                l.recuperable, l.geom, l.zoom,
	                cl1.id_cle AS id_cle_ouverture, cl1.id_contenu,
	                cl2.id_conteneur, cl2.id_cle AS id_cle_deblockage, 
	                cd1.code AS code_ouverture, cd1.id_contenu,
	                cd2.id_conteneur, cd2.code AS code_deblockage, 
                FROM objets AS o
                LEFT JOIN localisation AS l ON l.id_obj = o.id_obj
                LEFT JOIN cle AS cl1 ON cl1.id_conteneur = o.id_obj
                LEFT JOIN cle AS cl2 ON cl2.id_contenu = o.id_obj
                LEFT JOIN code AS cd1 ON cd1.id_conteneur = o.id_obj
                LEFT JOIN code AS cd2 ON cd2.id_contenu = o.id_obj
                WHERE o.id_obj = $1`;
        $query = pg_query_params($link, $sql, [ $_GET['id'] ]);
    } else {
        $sql = "SELECT id_obj, nom FROM objets";
        $query = pg_query($link, $sql);
    }

    $results = pg_fetch_all($query);
    Flight::json($results);
});

/*
Flight::route('/test-db', function () {
    $host = 'db';
    $port = 5432;
    $dbname = 'mydb';
    $user = 'postgres';
    $pass = 'postgres';

    // Connexion BDD
    $link = pg_connect("host=$host port=$port dbname=$dbname user=$user password=$pass");

    $sql = "SELECT * FROM points";
    $query = pg_query($link, $sql);
    $results = pg_fetch_all($query);
    Flight::json($results);
});
*/

Flight::start();

?>