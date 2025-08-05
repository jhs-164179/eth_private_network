#!/bin/bash

# modified
PROJECT_DIR="/home/jhs/eth_private_network/ethr_did"
GETH_LOG="$PROJECT_DIR/logs/geth2.log"
NODE_LOG="$PROJECT_DIR/did2.log"
PASSWORD_FILE="$PROJECT_DIR/password.txt"
ACCOUNT_ADDR="0xd9c15EDFa1b1E1CE93581435935A6FC351b0Fb07"
ENODEINFO="enode://b04a4eca25f56f2e33231c838635fcc93efcb6f640f421bd2174c2ebb84d17f270c4735fb07c95acd918b6787bc6dbaa364cd0e12d6edd97fb3d3f1a86abb7f1@183.105.74.129:30303"


echo "Working in: $(pwd)"

# Geth 실행
echo "Starting Geth..."
nohup geth --datadir ./node2 \
    --networkid 1343 \
    --port 30305 \
    --authrpc.port 8553 \
    --http --http.addr 0.0.0.0 \
    --http.port 8565 \
    --http.api personal,db,eth,net,web3,txpool,miner,admin \
    --unlock $ACCOUNT_ADDR \
    --allow-insecure-unlock \
    --bootnodes "$ENODEINFO" \
    --password "$PASSWORD_FILE" > "$GETH_LOG" 2>&1 &

# Geth 준비 상태 확인 (최대 30초 대기)
echo "Waiting for Geth RPC (localhost:8565)..."
for i in {1..30}; do
    nc -z localhost 8565 && echo "Geth RPC is ready!" && break
    sleep 1
done

# 포트가 열리지 않았다면 종료
if ! nc -z localhost 8565; then
    echo "Geth RPC did not start within timeout. Check geth.log for issues."
    exit 1
fi    