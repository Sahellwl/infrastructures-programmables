#!/usr/bin/env bash
# Masque tout numero de compte AWS (12 chiffres), seul ou dans un ARN.
sed -E 's/(^|[^0-9])[0-9]{12}($|[^0-9])/\1************\2/g; s/(^|[^0-9])[0-9]{12}($|[^0-9])/\1************\2/g'
