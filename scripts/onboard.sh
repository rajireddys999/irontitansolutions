#!/usr/bin/env bash
# Usage: bash scripts/onboard.sh --github-handle <handle> --box-email <email>
# Requires env vars: GITHUB_ORG, BOX_ROOT_FOLDER_ID, BOX_ACCESS_TOKEN
# Requires: gh CLI (https://cli.github.com) and curl
set -euo pipefail

GITHUB_ORG="${GITHUB_ORG:-}"
BOX_ROOT_FOLDER_ID="${BOX_ROOT_FOLDER_ID:-}"
BOX_ACCESS_TOKEN="${BOX_ACCESS_TOKEN:-}"

github_handle=""
box_email=""

usage() {
  echo "Usage: $0 --github-handle <handle> --box-email <email>"
  exit 1
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --github-handle) github_handle="$2"; shift 2 ;;
    --box-email)     box_email="$2";     shift 2 ;;
    *) usage ;;
  esac
done

[[ -z "$github_handle" || -z "$box_email" ]] && usage
[[ -z "$GITHUB_ORG" ]]          && { echo "ERROR: set GITHUB_ORG env var";          exit 1; }
[[ -z "$BOX_ROOT_FOLDER_ID" ]]  && { echo "ERROR: set BOX_ROOT_FOLDER_ID env var";  exit 1; }
[[ -z "$BOX_ACCESS_TOKEN" ]]    && { echo "ERROR: set BOX_ACCESS_TOKEN env var (Box admin user token)"; exit 1; }

echo "→ Inviting @${github_handle} to GitHub Org: ${GITHUB_ORG}"
gh api --method PUT "orgs/${GITHUB_ORG}/memberships/${github_handle}" -f role=member
echo "  GitHub invite sent."

echo "→ Adding ${box_email} as Box collaborator on folder ${BOX_ROOT_FOLDER_ID}"
curl -sf -X POST "https://api.box.com/2.0/collaborations" \
  -H "Authorization: Bearer ${BOX_ACCESS_TOKEN}" \
  -H "Content-Type: application/json" \
  -d "{
    \"item\":          {\"type\": \"folder\", \"id\": \"${BOX_ROOT_FOLDER_ID}\"},
    \"accessible_by\": {\"type\": \"user\",   \"login\": \"${box_email}\"},
    \"role\":          \"editor\"
  }"
echo "  Box collaborator invite sent."

echo ""
echo "Remaining manual steps (open in browser):"
echo "  1. Netlify  → Team Settings → Members → Invite ${box_email}"
echo "  2. Supabase → Organization → Members → Invite ${box_email}"
