#!/usr/bin/env bash
set -euo pipefail

REPO=${1:?Uso: bash scripts/apply-settings.sh OWNER/REPO}

echo '1/5 Métodos de merge y limpieza de ramas'
gh repo edit $REPO --enable-squash-merge --enable-merge-commit --enable-rebase-merge=false --delete-branch-on-merge
                   
echo '2/5 Alertas y actualizaciones de seguridad de Dependabot'
gh api --method PUT repos/$REPO/vulnerability-alerts
gh api --method PUT repos/$REPO/automated-security-fixes

echo '3/5 Secret scanning y push protection'
gh api --method PATCH repos/$REPO -f 'security_and_analysis[secret_scanning][status]=enabled' -f 'security_and_analysis[secret_scanning_push_protection][status]=enabled' || echo 'No disponible en este repo (plan o visibilidad). Actívalo manualmente si aplica.'

echo '4/5 Permisos de Actions en solo lectura'
gh api --method PUT repos/$REPO/actions/permissions/workflow -f default_workflow_permissions=read -F can_approve_pull_request_reviews=false

echo '5/5 Ruleset de main'
gh api --method POST repos/$REPO/rulesets --input .github/rulesets/protect-main.json

echo Listo. Verifica en Settings del repositorio.
