#!/usr/bin/env bash
# Cree les trois buckets d'etat Terraform. A executer une seule fois.
# Seules ressources creees en dehors de Terraform.
set -euo pipefail

REGION="us-east-1"
# Les noms de buckets sont uniques au monde : suffixe propre a ce projet.
SUFFIXE="sahellwl"

for env in dev staging prod; do
  bucket="heh-tfstate-${env}-${SUFFIXE}"

  if aws s3api head-bucket --bucket "$bucket" 2>/dev/null; then
    echo "$bucket existe deja"
  else
    aws s3api create-bucket --bucket "$bucket" --region "$REGION" >/dev/null
    echo "$bucket cree"
  fi

  # Historique des versions, pour revenir a un etat precedent.
  aws s3api put-bucket-versioning --bucket "$bucket" \
    --versioning-configuration Status=Enabled
  aws s3api put-bucket-encryption --bucket "$bucket" \
    --server-side-encryption-configuration \
    '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"}}]}'
  aws s3api put-public-access-block --bucket "$bucket" \
    --public-access-block-configuration \
    BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true
  # Refuse tout acces en HTTP non chiffre.
  aws s3api put-bucket-policy --bucket "$bucket" --policy "{
    \"Version\": \"2012-10-17\",
    \"Statement\": [{
      \"Sid\": \"TlsUniquement\",
      \"Effect\": \"Deny\",
      \"Principal\": \"*\",
      \"Action\": \"s3:*\",
      \"Resource\": [\"arn:aws:s3:::${bucket}\", \"arn:aws:s3:::${bucket}/*\"],
      \"Condition\": {\"Bool\": {\"aws:SecureTransport\": \"false\"}}
    }]
  }"
  echo "$bucket securise"
done

aws s3 ls | grep heh-tfstate
