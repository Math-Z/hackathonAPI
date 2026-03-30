# Hackath API

### Commandes pour lancer / tester l'application :

- symfony :server:start : Démarrer un nouveau serveur sur localhost
- php bin/console make:migration : Création des requêtes SQL pour la création de la base de données Hackathon (si migrations non présentes)
- php bin/console doctrine:migrations:migrate : Exécution des requêtes SQL (migrations)
- php bin/console doctrine:fixtures:load : Exécution des requêtes SQL pour ajouter les champs dans la BDD (définies dans ParticipantFixtures.php)
### Participants :
Fonctionnement de l'application au niveau des participants, à utiliser via Insomnia ou commandes curl (sauf GET qui peuvent êtres utilisés directement) :

**Routes:

- GET : http://127.0.0.1:8000/api/participant/{id} (pour un getOne, remplacer {id} par un id, par example: 50) OU http://127.0.0.1:8000/api/participants/ (pour un getAll)
- PUT : http://127.0.0.1:8000/api/participant/{id}
- POST : http://127.0.0.1:8000/api/participant/
- DELETE : http://127.0.0.1:8000/api/participant/{id}



delimiter //
DROP PROCEDURE IF EXISTS nbParts//
CREATE PROCEDURE nbParts(IN idHackat INT, OUT nbParts INT)
BEGIN
select COUNT(participant_id) into nbParts from inscription where hackathon_id = idHackat;
END
//
delimiter ;

CALL nbParts(1, @nb);

SELECT @nb;


delimiter //
DROP PROCEDURE IF EXISTS eqByProjet//
CREATE PROCEDURE eqByProjet(IN idProjet INT)
BEGIN
select nom from equipe
inner join projet on equipe.projet_id = projet.id
where projet.id = idProjet;
END
//
delimiter ;

CALL eqByProjet(3);

delimiter //
DROP PROCEDURE IF EXISTS eqNbPartsByProjet//
CREATE PROCEDURE eqNbPartsByProjet(IN idProjet INT)
BEGIN
select equipe.nom, count(distinct participant_id) from inscription inner join equipe on equipe_id = equipe.id where projet_id = idProjet group by equipe.nom;
END
//
delimiter ;

CALL eqNbPartsByProjet(4);

delimiter //
DROP PROCEDURE IF EXISTS newInscription//
CREATE PROCEDURE newInscription(IN idH INT, IN idP INT, IN idE INT, IN competence VARCHAR(255))
BEGIN
insert into inscription values(idH, idP, idE, NOW(), competence);
END
//
delimiter ;

CALL newInscription(4);




