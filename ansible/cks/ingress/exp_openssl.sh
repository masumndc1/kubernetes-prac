#!/bin/bash

# create the tls key and cert
openssl req -nodes -new -x509 \
  -keyout accounting.key -out accounting.crt \
  -subj "/CN=accounting.tls"
