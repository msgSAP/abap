#git push https://${USER}:${PW}@bitbucket.org/erp-praktikum/abap.git

echo dachenej
echo ${PW}

git remote set-url origin https://dachenej:${PW}@bitbucket.org/erp-praktikum/abap.git
git push -u origin main

#git push https://dachenej:${PW}@bitbucket.org/erp-praktikum/abap.git