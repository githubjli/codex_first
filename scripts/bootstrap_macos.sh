#!/usr/bin/env bash
set -euo pipefail

echo "[1/7] 检查 Homebrew..."
if ! command -v brew >/dev/null 2>&1; then
  echo "请先安装 Homebrew: https://brew.sh"
  exit 1
fi

echo "[2/7] 安装 Python/PostgreSQL/Redis..."
brew install python@3.11 postgresql@14 redis

echo "[3/7] 启动数据库与 Redis 服务..."
brew services start postgresql@14 || true
brew services start redis || true

echo "[4/7] 创建 Python 虚拟环境..."
python3.11 -m venv .venv
source .venv/bin/activate

pip install --upgrade pip

echo "[5/7] 安装 Django/DRF 依赖..."
pip install django djangorestframework psycopg[binary] django-cors-headers djangorestframework-simplejwt python-dotenv

echo "[6/7] 生成 .env.example（如不存在）..."
if [ ! -f .env.example ]; then
cat > .env.example <<'EOT'
DEBUG=True
SECRET_KEY=change-me
ALLOWED_HOSTS=127.0.0.1,localhost
DB_NAME=django_api_template
DB_USER=postgres
DB_PASSWORD=
DB_HOST=127.0.0.1
DB_PORT=5432
EOT
fi

echo "[7/7] 初始化完成。"
echo "下一步："
echo "  source .venv/bin/activate"
echo "  django-admin startproject config backend"
echo "  cd backend && python manage.py runserver"
