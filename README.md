# 新安回响 · 合作方项目介绍

深圳南头古城实景解密寻迹 · 城屿回响工作室 B2B 合作介绍。

## 在线访问（GitHub Pages）

部署完成后访问：

**https://tingatingating.github.io/xinan-huixiang-partner/**

## 一键部署

### 第一次（只需做一次）

1. 在 GitHub 新建空仓库：`xinan-huixiang-partner`（不要勾选 README）
2. 本机安装并登录 GitHub CLI（推荐）：
   ```bash
   brew install gh
   gh auth login
   ```
   或配置 SSH 密钥：<https://docs.github.com/zh/authentication/connecting-to-github-with-ssh>

### 每次更新后部署

```bash
cd "/Users/dingting/Documents/新安回响"
chmod +x scripts/deploy_github_pages.sh
./scripts/deploy_github_pages.sh tingatingating
```

首次推送后，在 GitHub 仓库 **Settings → Pages** 中：
- Source：**Deploy from a branch**
- Branch：**main** / Folder：**/docs**
- 保存后等待 1–3 分钟生效

## 本地预览

```bash
cd docs && python3 -m http.server 8080
# 浏览器打开 http://localhost:8080
```

## 文件说明

| 文件 | 说明 |
|------|------|
| `docs/index.html` | 网页版介绍（GitHub Pages 入口） |
| `docs/assets/` | 图片资源（已打包，可独立分享） |
| `文档/新安回响——合作方项目介绍（网页版）.pdf` | 由 HTML 导出的 PDF |
| `scripts/html_to_pdf.py` | 重新生成网页版 PDF |

## 重新导出 PDF

```bash
python3 scripts/html_to_pdf.py
```
