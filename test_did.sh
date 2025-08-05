#!/bin/bash

# SERVERIP="localhost"
# # create
# curl -X POST http://$SERVERIP:3000/create-did \
#   -H "Content-Type: application/json" \
#   -d '{"password": "1234"}' -OJ

# verify
curl -X GET "http://localhost:3000/verify-did?did=did:ethr:devnet:0xcd8d132bed285d74fc2afb0a22321afbd6a04cf6"