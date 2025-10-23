#!/bin/bash

echo "=== Initialisation Machine Fedora 2 ==="

mkdir -p /shared
chmod 755 /shared

mkdir -p /shared/audit
mkdir -p /shared/guest-area

chmod 755 /shared/audit
chmod 777 /shared/guest-area

chown david:auditors /shared/audit
chown eve:guests /shared/guest-area

echo "Rapport d'audit" > /shared/audit/audit-report.txt
echo "Zone publique invités" > /shared/guest-area/welcome.txt

chcon -t auditd_log_t /shared/audit
chcon -t public_content_t /shared/guest-area

echo "=== Machine Fedora 2 prête ==="