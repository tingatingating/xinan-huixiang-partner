# 新安回响 · 合作方项目介绍

深圳南头古城实景解密寻迹 · 城屿回响工作室 B2B 合作介绍页。

## 在线访问

部署 GitHub Pages 后，访问地址为：

**https://\<你的GitHub用户名\>.github.io/xinan-huixiang-partner/**

## 本地预览

```bash
cd docs
python3 -m http.server 8080
```

浏览器打开 http://localhost:8080

## 目录说明

| 路径 | 说明 |
|------|------|
| `docs/index.html` | 合作方介绍主页（GitHub Pages 入口） |
| `docs/assets/` | 页面图片资源 |
| `文档/新安回响——合作方项目介绍（网页版）.pdf` | 由 HTML 导出的 PDF |

## 重新导出 PDF

```bash
python3 scripts/html_to_pdf.py
```
