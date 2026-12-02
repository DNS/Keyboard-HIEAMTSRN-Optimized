#!/bin/sh
# curl -fsSL https://example.com/install.sh | sh

# curl -fsSL -H 'Cache-Control: no-cache' -H 'Pragma: no-cache' https://raw.githubusercontent.com/DNS/Keyboard-HIEAMTSRN-Optimized/refs/heads/master/install.sh | sh

# FreeBSD 15: console (working), xkb (not working).


if [ "$(whoami)" != "root" ]; then
    echo 'Please run as root'
    exit 1
fi

os_id=$(cat /etc/os-release | grep -i '^ID' | cut -d= -f2 | tr -d '"')
#latest=$(curl -fsSL https://api.github.com/repos/DNS/Keyboard-HIEAMTSRN-Optimized/releases/latest | grep -oE '"browser_download_url": *"[^"]+"' | grep -oE 'https://[^"]+')

if (echo $os_id | grep -qiE 'debian|ubuntu'); then
	echo 'debian'

	# download the latest release for Linux console and X11 XKB
	#apt install -y console-data
	
	#curl -O https://github.com/DNS/Keyboard-HIEAMTSRN-Optimized/blob/master/linux-console/hieamtsrn.kmap
	#gzip -k hieamtsrn.kmap
	#cp -f hieamtsrn.kmap.gz /usr/share/keymaps/i386/qwerty/hieamtsrn.kmap.gz
	
	#echo '' >> ~/.profile
	#echo 'loadkeys hieamtsrn' >> ~/.profile
elif (echo $os_id | grep -qiE 'freebsd'); then
	echo 'FreeBSD'
	# download the latest release for FreeBSD console and X11 XKB (not working)
	curl -O https://raw.githubusercontent.com/DNS/Keyboard-HIEAMTSRN-Optimized/refs/heads/master/freebsd-console/hieamtsrn.kbd
	curl -O https://raw.githubusercontent.com/DNS/Keyboard-HIEAMTSRN-Optimized/refs/heads/master/freebsd-console/install.sh

	chmod +x install.sh
	./install.sh
	echo 'keymap="/usr/share/syscons/keymaps/hieamtsrn.kbd"' >> /etc/rc.conf

	rm hieamtsrn.kbd
	rm install.sh
elif (echo $os_id | grep -qiE 'netbsd'); then
	echo 'NetBSD'
	# download the latest release for NetBSD console and X11 XKB
	#curl -O https://github.com/DNS/Keyboard-HIEAMTSRN-Optimized/blob/master/netbsd-console/hieamtsrn.mapfile
	#cp hieamtsrn.mapfile /usr/share/wscons/keymaps/hieamtsrn.mapfile
	#echo 'mapfile /usr/share/wscons/keymaps/hieamtsrn.mapfile' >> /etc/wscons.conf
fi
