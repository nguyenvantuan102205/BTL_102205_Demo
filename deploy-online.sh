#!/bin/bash

set -e

echo "===== 1. CAI DAT CONG CU ====="

apt-get update
apt-get install -y ca-certificates curl git openssl

echo "===== 2. CAI DAT DOCKER ====="

if ! docker compose version >/dev/null 2>&1; then
    curl -fsSL https://get.docker.com -o /tmp/get-docker.sh
    sh /tmp/get-docker.sh
fi

systemctl enable --now docker

docker --version
docker compose version

echo "===== 3. TAI MA NGUON ====="

cd /opt

git clone https://github.com/nguyenvantuan102205/BTL_102205_Demo.git

cd BTL_102205_Demo

ls -la

echo "===== 4. TAO BIEN MOI TRUONG ====="

umask 077

cat > .env <<EOF
JWT_SECRET=$(openssl rand -hex 32)
ADMIN_PASSWORD=$(openssl rand -hex 12)
DOMAIN=vimaru102205.duckdns.org
EOF

echo "===== 5. KIEM TRA CAU HINH ====="

docker compose -f docker-compose.online.yml config --quiet

echo "===== 6. TRIEN KHAI UNG DUNG ====="

docker compose -f docker-compose.online.yml up -d --build

echo "===== 7. KIEM TRA CONTAINER ====="

docker compose -f docker-compose.online.yml ps

echo "===== HOAN THANH TRIEN KHAI ====="
