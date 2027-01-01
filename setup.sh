#!/bin/bash
if [ $# -eq 0 ]; then
   echo "Usage: sudo ./setup.sh N"
fi
N=$1

#groups
for g in sales$N hr$N;do
    if getent group $g > /dev/null; then
       echo "group $g already exists"
    else
       groupadd $g
    fi
done
#sales users
for u in ali$N sara$N; do
    if id $u > /dev/null 2>&1; then
        echo "user $u already exists"
    else
        useradd -m $u
    fi
    usermod -aG sales$N $u
done 

# hr users
for u in omar$N zara$N; do
    if id $u > /dev/null 2>&1; then
        echo "user $u already exists"
    else
        useradd -m $u
    fi
    usermod -aG hr$N $u
done

# team folders: 2 = new files get the team's group
for g in sales$N hr$N; do
    mkdir -p /srv/$g
    chown root:$g /srv/$g
    chmod 2770 /srv/$g
done

#backup folder : root only
mkdir -p /srv/backups
chown root:root /srv/backups
chmod 700 /srv/backups

