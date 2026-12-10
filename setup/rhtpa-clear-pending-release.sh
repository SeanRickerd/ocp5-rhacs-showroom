#!/usr/bin/env bash
# Clear a stuck Helm release so the Trusted Profile Analyzer operator can reconcile.
# A pending-upgrade secret makes the operator report
# "another operation (install/upgrade/rollback) is in progress" and stop.
# The deployed release is left in place.
set -euo pipefail

ns="${RHTPA_NAMESPACE:-trusted-profile-analyzer}"
release="${RHTPA_RELEASE:-trustedprofileanalyzer}"

mapfile -t pending < <(oc get secret -n "${ns}" \
  -l "owner=helm,status=pending-upgrade,name=${release}" \
  -o name 2>/dev/null || true)

if ((${#pending[@]} == 0)); then
  echo "No pending-upgrade Helm secret for ${release} in ${ns}."
  exit 0
fi

for secret in "${pending[@]}"; do
  echo "Deleting stuck ${secret}"
  oc delete -n "${ns}" "${secret}"
done

echo "Pending release removed. The operator can reconcile. The deployed release was not deleted."
