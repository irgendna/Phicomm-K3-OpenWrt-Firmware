#!/usr/bin/env bash
set -euo pipefail

CONFIG_GENERATE='package/base-files/files/bin/config_generate'
AUTOCORE_INDEX='package/lean/autocore/files/arm/index.htm'
ARGON_SCRIPT='package/lean/luci-theme-argon/htdocs/luci-static/argon/js/script.js'
MINIUPNPD_CONFIG='feeds/packages/net/miniupnpd/files/upnpd.config'

if [[ -n "${MODIFY_HOSTNAME:-}" && -f "${CONFIG_GENERATE}" ]]; then
  echo '>>> Update Hostname >>>'
  sed -i -E "s/hostname='(OpenWrt|LEDE)'/hostname='${MODIFY_HOSTNAME}'/g" "${CONFIG_GENERATE}"
  grep -n "hostname='${MODIFY_HOSTNAME}'" "${CONFIG_GENERATE}" || echo "Hostname pattern not found, skipping"
  echo '<<< Completed Update Hostname <<<'
fi

if [[ -f "${AUTOCORE_INDEX}" ]]; then
  echo '>>> Remove Autocore Benchmark Display >>>'
  sed -i 's/ <%=luci.sys.exec("cat \/etc\/bench.log") or ""%>//g' "${AUTOCORE_INDEX}" || true
  echo '<<< Completed Remove Autocore Benchmark Display <<<'
fi

if [[ -f "${ARGON_SCRIPT}" ]]; then
  echo '>>> Remove Argon Console Log >>>'
  sed -i '/console.log(mainNodeName);/d' "${ARGON_SCRIPT}" || true
  echo '<<< Completed Remove Argon Console Log <<<'
fi

if [[ -f "${MINIUPNPD_CONFIG}" ]]; then
  echo '>>> Update MiniUPnPd Lease Path >>>'
  sed -i 's/\/var\/upnp.leases/\/tmp\/upnp.leases/g' "${MINIUPNPD_CONFIG}" || true
  grep -n 'upnp_lease_file=/tmp/upnp.leases' "${MINIUPNPD_CONFIG}" || echo "upnp_lease_file pattern not found, skipping"
  echo '<<< Completed Update MiniUPnPd Lease Path <<<'
fi
