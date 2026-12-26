#!/usr/bin/env bash
set -euo pipefail

echo '>>> Update Passwall TProxy Dependencies >>>'
find . -path '*/luci-app-passwall/root/usr/share/passwall/app.sh' -type f \
  -exec sed -Ei 's/(^| )iptables-mod-socket( |$)/ /g; s/  +/ /g' {} +
echo '<<< Completed Update Passwall TProxy Dependencies <<<'
