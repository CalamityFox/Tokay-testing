clear
set -eou pipefail
echo -e '\e[1;96mRolling back to previous deployment...'
sleep 2s
rpm-ostree rollback
