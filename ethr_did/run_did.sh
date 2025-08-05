#!/bin/bash

# modified
PROJECT_DIR="/home/jhs/eth_private_network/ethr_did"
NODE_LOG="$PROJECT_DIR/logs/did.log"

# Node 서버 실행
echo "Starting Node DID Service..."
nohup node did_service.mjs > "$NODE_LOG" 2>&1 &

echo "All services started successfully."