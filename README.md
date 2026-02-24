# django-api-template

一个可复用的 **Django + DRF + PostgreSQL** 后端模板项目，用于快速启动“注册/认证/用户管理”类系统。

## 1. 项目目标
- 提供统一注册认证模板（可复用）
- 前后端分离 API First
- 本地开发和部署流程标准化（macOS 优先）

## 2. 推荐仓库命名
- `django-api-template`
- `django-auth-template`
- `orgname-django-starter`

建议新仓库名：**`django-api-template`**。

## 3. 技术栈
- Python 3.11+
- Django + Django REST Framework
- PostgreSQL 14+
- Redis（可选，限流/缓存/异步任务）

## 4. 推荐目录结构
```text
.
├── backend/
│   ├── config/
│   │   ├── settings/
│   │   │   ├── base.py
│   │   │   ├── dev.py
│   │   │   └── prod.py
│   │   ├── urls.py
│   │   ├── asgi.py
│   │   └── wsgi.py
│   ├── apps/
│   │   ├── common/
│   │   ├── users/
│   │   ├── authn/
│   │   └── audit/
│   ├── manage.py
│   └── requirements/
│       ├── base.txt
│       ├── dev.txt
│       └── prod.txt
├── scripts/
│   └── bootstrap_macos.sh
├── .env.example
└── README.md
```

## 5. API 设计（v1）
- `POST /api/v1/auth/register`
- `POST /api/v1/auth/login`
- `POST /api/v1/auth/logout`
- `POST /api/v1/auth/refresh`
- `GET /api/v1/users/me`

## 6. Git 初始化（新项目）
在 GitHub/GitLab 新建空仓库后执行：

```bash
git clone <your-new-repo-url> django-api-template
cd django-api-template
```

将本模板文件拷贝到新仓库后：

```bash
git add .
git commit -m "chore: bootstrap django api template"
git push -u origin main
```

## 7. macOS 本地部署
详见：`scripts/bootstrap_macos.sh`。

快速执行：

```bash
chmod +x scripts/bootstrap_macos.sh
./scripts/bootstrap_macos.sh
```

脚本完成后常用命令：

```bash
source .venv/bin/activate
python -m django --version
# 后续在 backend 目录创建项目并运行
```

## 8. 首批上线清单
- [ ] 自定义 User 模型（邮箱登录）
- [ ] 注册/登录/刷新 Token
- [ ] RBAC（user/admin）
- [ ] 统一错误码与响应结构
- [ ] OpenAPI 文档（drf-spectacular）
- [ ] pytest + CI
