#!/usr/bin/env bash
# Fail if anything other than the build-runner files exists in this public repo.
# App source, keystores and password files must never be committed here.
set -euo pipefail

fail=0
while IFS= read -r -d '' f; do
  case "$f" in
    ./README.md|./.github/workflows/build.yml|./.github/scripts/guard.sh|./privacy.html|./app-ads.txt|./app-config.json|./delete-account.html)
      ;;
    *)
      echo "::error::Forbidden file in public build repo: $f"
      fail=1
      ;;
  esac
done < <(find . -type f -not -path './.git/*' -print0)

# Extra explicit checks (in case the allowlist above is ever loosened).
if find . -type f -not -path './.git/*' \( \
    -iname '*.jks' -o -iname '*.keystore' -o -iname '*.p12' -o -iname '*.pfx' \
    -o -iname '*.pem' -o -iname '*.key' -o -iname 'key.properties' \
    -o -iname 'local.properties' -o -iname 'google-services.json' \
    -o -iname '*.apk' -o -iname '*.aab' \) | grep -q .; then
  echo "::error::Signing material or build output found in public repo."
  fail=1
fi

if [ "$fail" -ne 0 ]; then
  echo "Guard failed. App source and signing material belong in the private repo only."
  exit 1
fi
echo "Guard passed: public repo contains build-runner files only."
