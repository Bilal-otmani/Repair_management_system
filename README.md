# Repair Management System

Projet Spring Boot Java pour la gestion d'un système de réparation de matériel.

## Description

Application web Java Spring Boot avec :
- Spring MVC + JSP
- Spring Security
- Spring Data JPA
- MySQL
- Spring Validation
- JWT + Mail support
- Interface d'inscription et d'authentification, gestion des profils, réinitialisation de mot de passe

## JWT

- Génération de tokens JWT via `JwtUtils`
- Validation de tokens JWT via `JwtAuthenticationFilter`
- Secrets et durée de vie configurables dans `application.properties`

## Fonctionnalités

- Inscription et authentification des propriétaires
- Connexion avec validation des champs
- Gestion de profil utilisateur
- Changement de mot de passe
- Réinitialisation de mot de passe par email (laragon Mailpit)
- Déconnexion sécurisée
- Gestion des rôles utilisateur
- Interface JSP responsive

## Stack technique

- Java 17
- Spring Boot 4.0.6
- Spring Data JPA
- Spring Security
- Spring Boot Starter Web
- Spring Boot Starter Validation
- Tomcat embed Jasper + JSTL
- MySQL Connector/J
- Lombok
- JJWT
- Spring Boot Starter Mail
- Apache Commons Lang

## Prérequis

- Java 17
- Maven 3.x
- MySQL
- Une base de données MySQL nommée `repair_management`

## Configuration

Les paramètres principaux sont dans `src/main/resources/application.properties`.
L'application peut également charger les variables d'environnement depuis un fichier `.env` grâce à `spring.config.import=optional:dotenv:`.

Exemple de configuration de base :

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/repair_management?useSSL=false&serverTimezone=UTC
spring.datasource.username=root
spring.datasource.password=root
```

### Jetons JWT

```properties
app.jwt.secret=mySecretKeyForJWTGeneration2024SecureAndLongEnoughKey
app.jwt.expiration=86400000
```

### Mail local de développement

L'application est configurée pour utiliser Mailpit/SMTP local sur le port `1025`.



## Accès

Ouvrez le navigateur sur :

```
http://localhost:8080/login
```

## Notes

- Le dossier des vues JSP se trouve dans `src/main/webapp/WEB-INF/views/`.
- La page de login utilise `/login` et la page d'inscription `/register`.
- Le logout est géré par la route `/signout` dans l'application.

## Informations utiles

- Port du serveur : `8080`
- Contexte : `/`
- CRUD utilisateur et authentification gérés via Spring Security
- La configuration actuelle active le mode de débogage SQL et Spring Security


