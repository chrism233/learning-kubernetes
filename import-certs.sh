#!/bin/bash
# This script imports Windows root CA certificates into Ubuntu's trust store.
# Run with: sudo bash /mnt/c/BitBucket/kubernetes/import-certs.sh

set -e

echo "Creating certificate directory..."
mkdir -p /usr/local/share/ca-certificates/extra

echo "Converting certificates from DER to PEM format..."
count=0
for cert in /mnt/c/temp/certs/*.cer; do
    name=$(basename "$cert" .cer)
    if openssl x509 -inform DER -in "$cert" -out "/usr/local/share/ca-certificates/extra/${name}.crt" 2>/dev/null; then
        count=$((count + 1))
    fi
done

echo "Imported $count certificates."
echo "Updating CA trust store..."
update-ca-certificates

echo "Done! Try running: kubectl get pods"
