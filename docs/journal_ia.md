# Journal d'usage de l'IA

Projet réalisé avec Claude Code, avec l'accord de l'enseignant. Claude Code a écrit le
code, les workflows et la documentation. De mon côté : démarrage du Learner Lab, création
des accès (GitHub App, clé Infracost), relecture et fusion des Pull Requests, approbation
de prod.

| Date et étape | Demande à l'IA | Ce qui a été retenu | Ce qui a été vérifié |
|---|---|---|---|
| 22/12/2026, fiches 1 à 3 | Buckets d'état, modules Terraform dev, CI | Modules propres au projet, un état par composant | fmt, validate, Checkov, actionlint |
| 22/12/2026, fiche 4 | Workflow de deploiement continu | Plan enregistre puis applique, artefact chiffre, approbation par issue | Execution reelle, pause puis approbation, controle HTTP |
| 22/12/2026, fiche 4 | Ajout de staging et approbation reservee a prod | Memes modules, nouvelles valeurs | HTTP, CIDR, types d'instance, port 22 ferme, destruction |
| 22/12/2026, fiche 5 | Detection des composants modifies et workflows dynamiques | Matrice construite par script, network en premier, ajout de prod sans toucher aux workflows | Test local du script (9 cas) et cinq Pull Requests d'essai |
| 22/12/2026, fiche 5 | Deploiement de prod par le pipeline dynamique | Seuls les deux dossiers de prod ajoutes | Deux approbations, deux NAT Gateways, HTTP, puis destruction |
| 22/12/2026, livrables | Verification du depot et des captures avant publication | Captures recadrees, README complete | Recherche de numero de compte par reconnaissance de texte sur le poste |
