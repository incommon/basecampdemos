#!/bin/bash

echo "Linking secrets"
for filepath in /run/secrets/*; do
  label_file=`basename $filepath`
  if [ "$label_file" == "mp_host-key.pem" ]; then
    ln -sf /run/secrets/mp_host-key.pem /etc/pki/tls/private/host-key.pem
  fi
done

rm -f /etc/httpd/logs/httpd.pid /run/httpd/httpd.pid
httpd -DFOREGROUND
