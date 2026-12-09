clear
set -eou pipefail
echo -e '\e[1;96mUpdating apps...'
sleep 2s
flatpak update --noninteractive
echo -e '\e[1;96mUpdating system...'
sleep 2s
rpm-ostree update
