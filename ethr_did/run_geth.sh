#!/bin/bash

# modified
PROJECT_DIR="/home/jhs/eth_private_network/ethr_did"
GETH_LOG="$PROJECT_DIR/logs/geth.log"
NODE_LOG="$PROJECT_DIR/did.log"
PASSWORD_FILE="$PROJECT_DIR/password.txt"
ACCOUNT_ADDR="0xd9c15EDFa1b1E1CE93581435935A6FC351b0Fb07"

cd "$PROJECT_DIR" || { echo "Fail to move: $PROJECT_DIR"; exit 1; }
echo "Working in: $(pwd)"

# Geth 실행
echo "Starting Geth..."
nohup geth --datadir ./genesis \
    --networkid 1343 \
    --http --http.addr 0.0.0.0 \
    --http.port 8545 \
    --http.api personal,db,eth,net,web3,txpool,miner,admin \
    --mine \
    --miner.etherbase $ACCOUNT_ADDR \
    --unlock $ACCOUNT_ADDR \
    --allow-insecure-unlock \
    --password "$PASSWORD_FILE" > "$GETH_LOG" 2>&1 &

# Geth 준비 상태 확인 (최대 30초 대기)
echo "Waiting for Geth RPC (localhost:8545)..."
for i in {1..30}; do
    nc -z localhost 8545 && echo "Geth RPC is ready!" && break
    sleep 1
done

# 포트가 열리지 않았다면 종료
if ! nc -z localhost 8545; then
    echo "Geth RPC did not start within timeout. Check geth.log for issues."
    exit 1
fi    