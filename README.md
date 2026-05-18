# 个人博客

这是一个基于 Hexo 和 Fluid 主题的中文个人博客，适合写个人随笔、技术记录和项目复盘。

## 本地使用

```bash
npm install
npm run server
```

本地预览地址：

```text
http://localhost:4000/blog/
```

## 写文章

```bash
npx hexo new "文章标题"
```

文章会生成在 `source/_posts/` 目录下。

## 部署到 GitHub Pages

1. 在 GitHub 创建名为 `blog` 的仓库。
2. 确认 `_config.yml` 里的 `url` 是 `https://anonhahaha.github.io/blog`。
3. 确认 `_config.fluid.yml` 里的 GitHub 链接和个人信息。
4. 推送到仓库的 `main` 分支。
5. 在仓库 Settings -> Pages 中选择 GitHub Actions。

部署后访问：

```text
https://anonhahaha.github.io/blog/
```

## 一键发布

配置好 GitHub 远程仓库后，可以双击项目根目录里的 `发布博客.cmd`。

也可以用命令发布：

```bash
npm run publish:site -- "更新博客"
```

这个命令会先构建站点，然后提交改动并推送到 GitHub。推送完成后，GitHub Actions 会自动部署。

## 常用命令

```bash
npm run clean
npm run build
npm run server
```
