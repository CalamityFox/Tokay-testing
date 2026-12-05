clear
echo
echo -e "\e[1;96m      Thank you for installing deca!"
echo -e "\e[1;96m      A few things that need to be done:"
echo
echo -e "\e[1;96m    - Install the apps located at \e[1;33m/usr/share/deca/flatpaks.txt"
echo -e "\e[1;96m    - Import the configuration files from \e[1;33m/usr/share/deca/home/"
echo -e "\e[1;96m    - Make sure deca is on the latest version"
echo
echo -e "\e[1;96m      Type \e[1;33m'deca'\e[1;96m to start\e[0m"
echo
set -eou pipefail
read answer
if [[ $answer == "deca" ]]; then
    echo
    echo -e "    \e[1;35mThis may corrupt your home directory,"
    echo -e "    \e[1;35mso make sure you have a working backup!"
    echo
    echo -e "    \e[1;35mI am not responsible for you losing your data"
    echo -e "    \e[1;35mand your personal data will remain accessible in\e[0m \e[1;96mdeca\e[0m"

    echo -e "    \e[1;34mType\e[0m \e[1;35m'\e[0m\e[1;96mcontinue\e[0m\e[1;35m'\e[0m \e[1;34mto confirm you've understood\e[0m"
    echo
    read answer
    if [[ $answer == "continue" ]]; then
        flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
        while IFS= read -r flatpak; do
         flatpak install -y --noninteractive flathub "$flatpak"
        done < /usr/share/deca/flatpaks.txt
       
        sudo flatpak override --filesystem=/usr/share/icons
        sudo flatpak override --filesystem=/usr/share/themes
        
        rm -r /usr/share/plymouth
        cp --force --recursive /usr/share/deca/home/* $HOME
        
        hostnamectl set-hostname deca
        dracut -f
        rpm-ostree update
        
        rpm-ostree kargs --append-if-missing=zram.enabled=0 --delete-if-present=rhgb
        rpm-ostree initramfs --enable
        
        
        --stateroot=STATEROOT             Operate on provided STATEROOT
  --deploy-index=INDEX              Modify the kernel args from a specific deployment based on index. Index is in the form of a number (e.g. 0 means the first deployment in the list)
  --reboot                          Initiate a reboot after operation is complete
  --append=KEY=VALUE                Append kernel argument; useful with e.g. console= that can be used multiple times. empty value for an argument is allowed
  --replace=KEY=VALUE=NEWVALUE      Replace existing kernel argument, the user is also able to replace an argument with KEY=VALUE if only one value exist for that argument 
  --delete=KEY=VALUE                Delete a specific kernel argument key/val pair or an entire argument with a single key/value pair
  --append-if-missing=KEY=VALUE     Like --append, but does nothing if the key is already present
  --delete-if-present=KEY=VALUE     Like --delete, but does nothing if the key is already missing
  --unchanged-exit-77               If no kernel args changed, exit 77
  --import-proc-cmdline             Instead of modifying old kernel arguments, we modify args from current /proc/cmdline (the booted deployment)
  --editor                          Use an editor to modify the kernel arguments
  --lock-finalization               Prevent automatic deployment finalization on shutdown
  --sysroot=SYSROOT                 Use system root SYSROOT (default: /)
  --peer                            Force a peer-to-peer connection instead of using the system message bus
  --version                         Print version information and exit
  -q, --quiet                       Avoid printing most informational messages

        systemctl reboot
    else
    echo
    echo -e "  \e[1;91mOPERATION CANCELLED BY USER\e[0m"
    exit
fi
else
    echo
    echo -e "  \e[1;91mOPERATION CANCELLED BY USER\e[0m"
    exit
fi
