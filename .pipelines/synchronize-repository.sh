#git push https://${USER}:${PW}@bitbucket.org/erp-praktikum/abap.git

git config --global --unset https.proxy


git remote add old https://dachenej:${PW}@bitbucket.org/erp-praktikum/abap.git
git fetch --unshallow old

git push --force https://dachenej:${PW}@bitbucket.org/erp-praktikum/abap.git


#git config julius.dacheneder@msg.group 8tr5874vuu7bne13aphw4ag829iowh@bots.bitbucket.org

#git push git@bitbucket.org:erp-praktikum/abap.git

#git remote set-url origin https://dachenej:${PW}@bitbucket.org/erp-praktikum/abap
#git push -u origin main

#git push https://dachenej:${PW}@bitbucket.org/erp-praktikum/abap.git