#!/bin/sh

if [ "$(whoami)" != "root" ]; then
	echo 'Please run as root'
	exit 1
fi

cp hieamtsrn.kbd /usr/share/syscons/keymaps/hieamtsrn.kbd
#echo 'keymap="/usr/share/syscons/keymaps/hieamtsrn.kbd"' >> /etc/rc.conf
sysrc keymap="/usr/share/syscons/keymaps/hieamtsrn.kbd"
