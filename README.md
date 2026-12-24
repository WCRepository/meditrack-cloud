# MediTrack Cloud Deployment

Projet GreenOps Solutions - Bachelor Administrateur Systeme DevOps.

## Objectif
Automatiser le deploiement d'une infrastructure AWS et la configuration d'un serveur web.

## Organisation
- terraform/ : infrastructure AWS
- ansible/ : configuration du serveur EC2
- site/ : fichiers statiques MediTrack Online

## Technologies
Terraform, Ansible, Ubuntu, Nginx, AWS CLI, VPC, EC2, S3 et CloudFront.

## Deploiement
1. Configurer AWS CLI et les autorisations IAM.
2. Generer la cle SSH et definir admin_cidr dans un fichier tfvars local.
3. Executer terraform init, plan et apply.
4. Adapter l'inventaire Ansible et executer le playbook.
5. Envoyer les fichiers du site dans S3 avec AWS CLI.

## Site web
https://d1a6z4efdvo0pn.cloudfront.net

Projet de demonstration ne contenant aucune donnee medicale reelle.

Modele Photon - HTML5 UP.
