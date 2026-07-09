#!/bin/bash
read -p "Enter your username: " username
read -p "Enter y or Y if you want to add HOME directory: " ishomedirectory
read -p "Enter a group name your user to be assigned: " isusergroup

# if [[ $name != '' &&  $password != '' ]]; then
#     echo "User can be created"
# else
#     echo please enter the username and password first"
# fi

#  && $password != ''
if [[ $username != '' ]]; then
    if [[ $ishomedirectory != '' && $isusergroup != '' ]]; then
        if grep -q "^${isusergroup}:" /etc/group; then
            if [[ "$ishomedirectory" =~ ^[yY]$ ]]; then sudo useradd -g "$isusergroup" -s /bin/bash -c "user is from SRE group" -m -d "/home/$username" "$username"; fi
        else
            sudo groupadd $isusergroup
            if [[ "$ishomedirectory" =~ ^[yY]$ ]]; then sudo useradd -g "$isusergroup" -s /bin/bash -c "user is from SRE group" -m -d "/home/$username" "$username"; fi
        fi
    else
        echo -e "$RED Please enter input correctly $ENDCOLOR" 
    fi
else
    echo -e "$RED Username or password missing $ENDCOLOR"
fi