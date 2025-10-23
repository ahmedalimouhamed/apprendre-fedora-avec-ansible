#!/bin/bash

echo "=== Configuration SELinux ==="

sestatus

echo "Création de politiques SELinux personnalisées..."

semanager fcontext -a -t httpd_sys_content_t "/shared/development(/.*)?"
restorecon -R /shared/development

semage fcontext -a -t audit_log_t "/shared/audit(/.*)?"
restorecon -R /shared/audit

echo "=== Configuation SELinux terminée ==="