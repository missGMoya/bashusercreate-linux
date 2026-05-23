#!/bin/bash

echo "criação de novos diretórios"

mkdir /publico
mkdir /publico
mkdir /publico
mkdir /publico

echo "adicionando grupos de usuários"

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

echo "criação de usuários"

useradd carlos -m -s /bin/bash -p $ (openssl passwd -cript Senha123) -G GRP_ADM
useradd maria -m -s /bin/bash -p $ (openssl passwd -cript Senha123) -G GRP_ADM
useradd joao -m -s /bin/bash -p $ (openssl passwd -cript Senha123) -G GRP_ADM

useradd debora -m -s /bin/bash -p $ (openssl passwd -cript Senha123) -G GRP_VEN	
useradd sebastiana -m -s /bin/bash -p $ (openssl passwd -cript Senha123) -G GRP_VEN
useradd roberto -m -s /bin/bash -p $ (openssl passwd -cript Senha123) -G GRP_VEN

useradd josefina -m -s /bin/bash -p $ (openssl passwd -cript Senha123) -G GRP_SEC
useradd amanda -m -s /bin/bash -p $ (openssl passwd -cript Senha123) -G GRP_SEC
useradd rogerio -m -s /bin/bash -p $ (openssl passwd -cript Senha123) -G GRP_SEC

echo "Definindo os donos e permissões das pastas"

chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

chmod 770 /adm
chmod 770 /ven
chmod 770 /sec
chmod 777 /publico

