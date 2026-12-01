#!/bin/sh

# FreeBSD console works fine,
# but XKB installation not working on FreeBSD 15 + KDE

# old path: /usr/local/share/xkeyboard-config-2
# new path: /usr/local/share/xkeyboard-config-2



if [ "$(whoami)" != 'root' ]; then
	echo "This script must be run as root."
	exit 1
fi


if [ ! -e /usr/local/share/xkeyboard-config-2/rules/evdev.xml.OLD ]; then
	cp -f /usr/local/share/xkeyboard-config-2/rules/evdev.xml /usr/local/share/xkeyboard-config-2/rules/evdev.xml.OLD
fi

if [ ! -e /usr/local/share/xkeyboard-config-2/rules/evdev.lst.OLD ]; then
	cp -f /usr/local/share/xkeyboard-config-2/rules/evdev.lst /usr/local/share/xkeyboard-config-2/rules/evdev.lst.OLD
fi

if [ ! -e /usr/local/share/xkeyboard-config-2/symbols/us.OLD ]; then
	cp -f /usr/local/share/xkeyboard-config-2/symbols/us /usr/local/share/xkeyboard-config-2/symbols/us.OLD
fi


####################

if grep -q '<name>HIEAMTSRN</name>' /usr/local/share/xkeyboard-config-2/rules/evdev.xml; then
	echo "HIEAMTSRN already exists in /usr/local/share/xkeyboard-config-2/rules/evdev.xml. Skipping replacement."
else
	# Insert the HIEAMTSRN <variant> block before the <variant> that holds the chr entry
	sed -i.bak '
/^        <variant>$/{
N
N
/\n          <configItem>\n            <name>chr<\/name>$/{
i\
\        <variant>\
\          <configItem>\
\            <name>HIEAMTSRN</name>\
\            <!-- Keyboard indicator for HIEAMTSRN Optimized layouts -->\
\            <shortDescription>HIEAMTSRN</shortDescription>\
\            <description>HIEAMTSRN Optimized</description>\
\            <languageList>\
\              <iso639Id>HIEAMTSRN</iso639Id>\
\            </languageList>\
\          </configItem>\
\        </variant>
}
}
' /usr/local/share/xkeyboard-config-2/rules/evdev.xml && rm -f /usr/local/share/xkeyboard-config-2/rules/evdev.xml.bak
fi


####################

if grep -q 'HIEAMTSRN' /usr/local/share/xkeyboard-config-2/rules/evdev.lst; then
	echo "HIEAMTSRN already exists in /usr/local/share/xkeyboard-config-2/rules/evdev.lst. Skipping replacement."
else
	sed -i.bak 's/^  chr             us: Cherokee$/  HIEAMTSRN       us: English (HIEAMTSRN)\
&/' /usr/local/share/xkeyboard-config-2/rules/evdev.lst && rm -f /usr/local/share/xkeyboard-config-2/rules/evdev.lst.bak
fi


####################

if grep -q 'HIEAMTSRN' /usr/local/share/xkeyboard-config-2/symbols/us; then
	echo "HIEAMTSRN already exists in /usr/local/share/xkeyboard-config-2/symbols/us. Skipping replacement."
else
	printf '\n\n\n' >> /usr/local/share/xkeyboard-config-2/symbols/us
	cat ./HIEAMTSRN.xkb >> /usr/local/share/xkeyboard-config-2/symbols/us
fi

####################
