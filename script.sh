#!/bin/hash

# update the machine
 sudo apt update

 # install node js in the machine
 sudo apt install nodejs

 #install npm in the machine
 sudo apt intall npm

 #clone the repository
 git clone https://github.com/dhruv2k02/NodeJs-Aws-Testing.git

 # cd in the folder 
cd "NodeJs-Aws-Testing"
 # npm installation
npm install

npm install pm2

npx pm2 start index.js


