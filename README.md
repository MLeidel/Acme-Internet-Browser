# Internet Browser for Linux

### Technical Reference

**Acme** is an Internet browser developed in Python. The engine is WebKitGtk.

The python code is free and open source.
It is as secure as the sites you direct it too. 


## Features

### Implements:

        developer tools
        persistent history
        bookmarking
        cookie management
        cache management
        user settings
        window geometry
        agressive ad blocking
        downloads (with right-click link)
        standard video media like Youtube, Audio files, ...
        
### Does not implement:

        extentions
        password manager and form data
        proprietary streaming like Netflix, HBO, ...
            Acme does not have the DRM components you get with browsers like Chrome and Firefox.
        
## files

cookies.sqlite

        database of active cookies

neo.dat

        config data for user settings
            homepage, search engine, defaults font info, and Alt key snippets

acme.py

        source code for Acme browser

goodcookie.txt

        contains list of cookie host names that you mantain.
        These cookies will NOT be removed from the cookies database
        whey you click "reset cookies". Cookies can also be deleted
        from the "cookie manager" button.

listcook.py

        prints out a list of unique active cookie host names  
        to help you manage the goodcookie.txt file

browser_history.txt

        persistent history limited to N recent URLs

---

## Sorce Code Installation

Your system will require these files:

```bash
sudo apt update
sudo apt install python3-gi python3-gi-cairo libgirepository1.0-dev gir1.2-gtk-3.0 gir1.2-webkit2-4.1
sudo apt install gstreamer1.0-plugins-base gstreamer1.0-plugins-good gstreamer1.0-plugins-bad 
sudo apt install gstreamer1.0-plugins-ugly gstreamer1.0-libav
```

## Binary Installation

[Download Acme.zip](https://michaelleidel.net/acme/Acme.zip "Download Acme Binary")

Expand the zip file and

        cd acme
        ./acme
    
Run python3 lsetupy.py to create a desktop launcher.

---

## A note about settings

Acme has 14 settings you can change:
    
1. Your homepage URL (you have to pick one, the browser doesn't have one)
2. The search engine with query string of your choice
3. numeric - Limit of persistent history items to allow
4. yes/no - Jump to new tabs when opened
5. Default browser font family name
6. Default browser font size
7. Default browser monospace font family name
8. Default browser monospace font size
9. Book marks path
10. zoom percentage 0-100
11. Alt-1
12. Alt-2
13. Alt-3
14. Alt-4
    
Alt-1 through 4 can be any kind of text you with to insert into an HTML input text field.  


## Keyboard

| keys      | action |
| :---     | :--- |
| ctrl-Q | quit |
| ctrl-W | close tab |       
| ESC | close tab
| ctrl-N | new tab |
| ctrl-F | find text |
| ctrl-H | history |
| shift-ctrl-I | developer tools |
| ctrl- + | scale up |
| ctrl- - | scale down |


## Running on Windows WSL

Running on Windows WSL can be tricky, but this is what worked well for me.  
This example assumes you expanded the Acme.zip (acme binary) file in your C: directory.

1. Make sure WSL is activated and you can get to the Linux shell (any distro is fine)
2. In the root of your Linux user directory create a bash file (runacme.sh) with this:
    
        #!/usr/bin/bash
        
        cd /mnt/c/acme
        export GTK_THEME=Adwaita:dark
        export GTK_APPLICATION_PREFER_DARK_THEME=1
        ./amce
              
3. In your Windows user directory create this command (acme.cmd) file:
        
        wsl.exe --cd ~ -- bash -l -c "./runacme.sh"
        
4. Then create a shorcut on your desktop that will execute the acme.cmd file in 3
    which will run the a bash file you created in 2 which will run acme in WSL.

---

![Pic](images/AcmePIC1.png "Acme buttons")

![Pic](images/acme_buttons.jpeg "Acme buttons")

---

