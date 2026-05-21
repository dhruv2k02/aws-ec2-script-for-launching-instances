#!/bin/hash

# update the machine
 sudo apt update

 # install node js in the machine
 sudo apt install nodejs

 #install npm in the machine
 sudo apt intall npm

 #clone the repository
 git clone https://github.com/dhruv2k02/NodeJs-Aws-Testing.git /home/ubuntu/project

 # cd in the folder 
cd home/ubuntu/project
 # npm installation
sudo npm install

sudo npm install pm2

sudo npx pm2 start index.js


