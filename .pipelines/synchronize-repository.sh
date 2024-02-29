#!/bin/sh

SOURCE_REPOSITORY_NAME=msg-hsc/abap
SOURCE_URL=git@bitbucket.org:msg-hsc/abap.git
TARGET_REPOSITORY_NAME=erp-praktikum/abap
TARGET_URL=git@bitbucket.org:erp-praktikum/abap.git

echo "Current path is"
pwd

eval "$(ssh-agent)"
#ssh-keyscan -t rsa bitbucket.org >> ~/.ssh/known_hosts

#echo "Enabling source ssh key"
#chmod 600 .ssh/key.pub
# Only for local debugging
# git config --local core.sshCommand "/usr/bin/ssh -i .ssh"
#ssh-add .ssh/key.pub

#if [ "$?" != "0" ]; then
    #echo "Failed to load source ssh key"
    #exit 1
#fi

echo "Deleting any old source that may exist"
rm -rf $SOURCE_REPOSITORY_NAME

echo "Checking out the source repository"
git clone --bare $SOURCE_URL

if [ "$?" != "0" ]; then
    echo "Failed to clone source"
    exit 1
fi

echo "Entering the checked out repository"
cd $SOURCE_REPOSITORY_NAME

echo "Downloading the source repository"
git fetch origin --tags

if [ "$?" != "0" ]; then
    echo "Failed to fetch origin"
    exit 1
fi

#echo "Enabling the target ssh key"
#chmod 600 .ssh/key.pub
# Only for local debugging
# git config --local core.sshCommand "/usr/bin/ssh -i ../.ssh"
#ssh-add .ssh/key.pub

#if [ "$?" != "0" ]; then
    #echo "Failed to load target ssh key"
    #exit 1
#fi

echo "Adding the target as mirror remote"
git remote add --mirror=fetch target $TARGET_URL

if [ "$?" != "0" ]; then
    echo "Failed to add target as remote: $TARGET_URL"
    exit 1
fi

if [ "$?" != "0" ]; then
    echo "Failed to fetch target"
    exit 1
fi

echo "Copying all data from the source to the target repository"
git push target --all
git push target --tags

if [ "$?" != "0" ]; then
    echo "Failed to push to target"
    exit 1
fi

cd .. echo "Deleting any old source that may exist"
rm -rf $SOURCE_REPOSITORY_NAME

# Only for local debugging
# git config --local core.sshCommand "/usr/bin/ssh"

