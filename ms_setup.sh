#!/bin/env bash

cat << 'EOF'
OPEN THIS SCRIPT IN YOUR "APPS" DIRECTORY
SCRIPT WILL CREATE "Acme" DIRECTORY

-----------------------------
 Will install the following:
-----------------------------

Debian Linux
sudo apt update
sudo apt install python3-gi python3-gi-cairo libgirepository1.0-dev gir1.2-gtk-3.0 gir1.2-webkit2-4.1

HIT CTRL-C TO QUIT OR ENTER TO CONTINUE
EOF
read -n 1

if [[ "$EUID" -ne 0 ]] && ! id -nG "$(id -un)" | grep -qw sudo; then
    echo "You must be a member of the sudo group."
    echo "A root user can run:"
    echo "    usermod -aG sudo $(id -un)"
    echo "Then log out and back in, and rerun this installer."
    exit 1
fi

# Check Python 3
if command -v python3 >/dev/null 2>&1; then
    echo "OK: python3 is installed"
else
    echo "MISSING: python3"
    sudo apt install python3 python3-pip python3-venv
fi

# Check Tkinter for Python 3
if command -v python3 >/dev/null 2>&1 &&
   python3 -c "import tkinter" >/dev/null 2>&1; then
    echo "OK: tkinter is installed"
else
    echo "MISSING: tkinter"
    sudo apt install python3-tk -y
    sudo apt-get install python3-pil.imagetk -y
fi

# Check pip or pip3
if command -v pip3 >/dev/null 2>&1; then
    echo "OK: pip3 is installed"
else
    echo "MISSING: pip3"
    sudo apt install python3-pip -y
fi

echo "---------------------------------------"

echo __________________________________
echo Begin installing needed packages
echo ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

sudo apt update
sudo apt update
sudo apt install python3-gi python3-gi-cairo libgirepository1.0-dev gir1.2-gtk-3.0 gir1.2-webkit2-4.1
sudo apt install python3-gi python3-gi-cairo libgirepository1.0-dev gir1.2-gtk-3.0 gir1.2-webkit2-4.1
sudo apt install gstreamer1.0-plugins-base gstreamer1.0-plugins-good
sudo apt install gstreamer1.0-plugins-bad gstreamer1.0-plugins-ugly gstreamer1.0-libav

sleep 2

python3 lsetup.py

cat << 'EOF'
__________________________________
VVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVV
There should be a new icon on
your desktop.
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
EOF
