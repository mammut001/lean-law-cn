# 网站

lean-law-cn 的交互网站：民法典引用弧线图、全语料方块图、废止法律时间线、经济补偿计算器、法定继承顺序、条文浏览器和全部发现。

Next.js 16（App Router，全部页面静态生成）+ Tailwind CSS 4 + shadcn/ui。

## 数据

`src/data/` 和 `public/data/` 下的 JSON 都由 `tools/build.py`（经 `tools/export_web.py`）生成，请勿手改。
重新生成全部数据：

```bash
python3 -I tools/build.py --flk data/flk --lawrefbook data/laws
```

## 本地运行

```bash
cd web
npm install
npm run dev        # http://localhost:3000
npm run build      # 生产构建
```

## 部署到 Vercel

1. 在 Vercel 导入 GitHub 仓库 `mammut001/lean-law-cn`；
2. Root Directory 选 `web`，Framework Preset 会自动识别为 Next.js；
3. 其他保持默认，部署。

推送到默认分支会更新正式站点，其他分支会生成预览地址。
