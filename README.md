# Infrastructures programmables

Déploiement d'une infrastructure AWS avec Terraform et GitHub Actions : un VPC, deux
sous-réseaux publics et deux privés sur `us-east-1a` et `us-east-1b`, des NAT Gateways
et une instance EC2 servant une page Nginx.

## Organisation

```
scripts/                 amorçage des buckets d'état, masquage du numéro de compte
terraform/modules/       network (VPC) et application (security group, EC2)
terraform/environments/  un dossier par environnement et par composant
.github/workflows/       intégration et déploiement continus
```

Chaque composant a son propre état. `application` lit les sorties de `network` avec
`terraform_remote_state` : déployer `network` d'abord, détruire `application` d'abord.
Les environnements ne diffèrent que par `terraform.tfvars` et le bucket d'état.

## Buckets d'état

Les noms de buckets S3 sont uniques au monde : un suffixe est ajouté partout
(`heh-tfstate-dev-sahellwl`, `-staging-`, `-prod-`), dans `scripts/create_bucket.sh`,
les fichiers `backend.tf` et la variable `state_bucket`.

```bash
./scripts/create_bucket.sh
```

## Utilisation locale

```bash
cd terraform/environments/dev/network
terraform init && terraform plan
terraform apply
```

Puis la même chose dans `dev/application`. La sortie `public_dns` donne l'adresse de la page.

## Choix techniques

- Modules écrits pour ce projet, limités aux ressources de l'architecture.
- Sous-réseaux calculés depuis `vpc_cidr` (`cidrsubnet`) : une seule valeur change par
  environnement.
- Security group par défaut du VPC vidé, IMDSv2 obligatoire, disque chiffré.
- Aucun accès SSH.

## Exceptions Checkov

Déclarées dans le code, à côté de la ressource concernée.

| Règle | Raison |
|---|---|
| CKV_AWS_260, CKV_AWS_382, CKV_AWS_88 | HTTP public, sortie libre et IP publique imposés par l'architecture |
| CKV2_AWS_11 | Les flow logs demandent un rôle IAM, impossible à créer dans le Learner Lab |
| CKV2_AWS_41 | Aucun rôle IAM nécessaire sur l'instance |
| CKV2_AWS_19 | L'adresse Elastic IP sert à une NAT Gateway |

## Intégration continue

À chaque Pull Request, pour chaque composant : format, initialisation, validation, plan,
Checkov, Infracost, puis un commentaire avec les résultats. Le job `check` (alls-green)
résume le tout et est le seul statut exigé sur `main`.

Terratest n'est pas demandé par les consignes. Les identifiants sont ceux, temporaires, du
Learner Lab, conservés dans les secrets GitHub. Les Pull Requests venant d'un fork ne
reçoivent aucun secret.

## Déploiement continu

À chaque fusion dans `main` : plan enregistré, résumé lisible, artefact, puis application de ce
même plan, affichage des sorties et contrôle HTTP de la page. Dev et staging sont déployés sans
approbation ; tout composant de `prod/` attend un commentaire `approve` sur une issue
(`trstringer/manual-approval`), et seul le propriétaire du dépôt peut l'approuver.

Le dépôt est public : le numéro de compte AWS est masqué, et le plan binaire est chiffré
(secret `PLAN_PASSPHRASE`) et conservé un jour. Pour le relire :

```bash
openssl enc -d -aes-256-cbc -pbkdf2 -in tfplan.enc -out tfplan
```

Limite du workflow statique : ajouter staging a demandé d'ajouter deux entrées à la matrice de
la CI et deux jobs au CD.

## Protection de `main`

Pull Request obligatoire, une approbation, statut `check` réussi, règles appliquées aussi à
l'administrateur.

## Pull Requests

Les Pull Requests sont ouvertes par une GitHub App dédiée et approuvées par moi : GitHub
interdit à l'auteur d'une Pull Request de l'approuver lui-même.
