# PicGo-Core 配置说明

在别的机器上配 picgo-core，指向 Yhaixiong/picbed 图床。

## 安装

```bash
npm install picgo -g
```

## 配置文件

放到 `~/.picgo/config.json`（Windows 是 `C:\Users\你\.picgo\config.json`）。

内容见仓库根目录的 `picgo-config.json`，把 `token` 换成自己的 GitHub token 即可。

Token 生成：GitHub → Settings → Developer settings → Personal access tokens → Fine-grained token，只给 picbed 仓库 Contents: Read and write 权限就够了。

## 使用

```bash
picgo upload 图片.png          # 上传并输出链接
picgo use uploader github      # 切换默认图床（只需一次）
picgo config list              # 查看当前配置
```

## customUrl 说明

`customUrl` 填 `https://cdn.jsdelivr.net/gh/Yhaixiong/picbed`，PicGo 会自动拼上分支和路径。
上传后输出的链接就是 jsDelivr CDN 格式，境外国内都能访问。
