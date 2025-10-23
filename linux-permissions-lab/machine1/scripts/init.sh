#!/bin/bash

echo "=== Initialisation Machine Fedora 1 ==="

mkdir -p /shared
chmod 755 /shared

mkdir -p /shared/public
mkdir -p /shared/confidential
mkdir -p /shared/restricted
mkdir -p /shared/development

chmod 777 /shared/public
chmod 770 /shared/confidential
chmod 750 /shared/restricted
chmod 775 /shared/development

chown alice:developers /shared/development
chown charlie:admins /shared/confidential
chown root:root /shared/restricted

echo "Fichier public accessible à tous" > /shared/public/public-file.txt
echo "Document confidentiel développeur" > /shared/confidential/dev-secret.txt
echo "Fichier restreint administrateurs" > /shared/restricted/admin-only.txt
echo "Code source du projet" > /shared/development/project-code.py

chcon -t public_content_t /shared/public
chcon -t public_content_rw_t /shared/public/*
chcon -t ssh_home_t /shared/confidential
chcon -t etc_t /shared/restricted
chcon -t httpd_sys_content_t /shared/development

#systemctl status auditd

echo "=== Machine fedora 1 prête ==="