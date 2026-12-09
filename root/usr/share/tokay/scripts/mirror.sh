clear
set -eou pipefail
mkdir -p $HOME/.tokay
DATE=$(date +%Y%m%d)
LOOKUP="$HOME/.tokay/mirror-directory"

if [[ ! -f $LOOKUP ]]; then
  echo
  echo -e "\e[1;96m  Select the directory to mirror 'home/$(whoami)' to:\e[0m"
  read -rp "  " TARGET

  while [[ ! -d ${TARGET:-} ]]; do
    echo -e "\e[1;35m  Error: '$TARGET' is not a directory\e[0m" >&2
    read -rp "  " TARGET
  done
  
  echo "$TARGET" > $HOME/.tokay/mirror-directory
  echo -e "\e[1;96m  Mirror directory set to \e[1;92m$TARGET/$(whoami)\e[0m"
  echo -e "\e[1;96m  To change this, edit \e[1;92mhome/$(whoami)/.tokay/mirror-directory\e[0m"
  echo
fi

MIRROR=$(cat $LOOKUP)
echo -e "\e[1;96mMirroring home/$(whoami) to $MIRROR/$(whoami)\e[0m"
sleep 2s

rsync -aSHAXv \
  --acls \
  --delete-after \
  --devices \
  --dirs \
  --executability \
  --hard-links \
  --links \
  --owner \
  --perms \
  --recursive \
  --sparse \
  --specials \
  --times \
  --xattrs \
  --exclude ".cache" \
  --exclude "*/Trash" \
  "$HOME/" "$MIRROR/$(whoami)"
  
echo "Latest mirror at $(date +%Y-%m-%d--%H:%M:%S)" > $MIRROR/$(whoami)/latest-mirror.tokay

echo -e "\e[1;96m  Data backed up successfully!\e[0m"
echo
