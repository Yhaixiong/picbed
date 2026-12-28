# PicGo-Core 配置说明

在别的机器上配 picgo-core，指向 Yhaixiong/picbed 图床。

## 安装

```bash
npm install picgo -g
```

## 配置文件

放到 `~/.picgo/config.json`（Windows 是 `C:\Users\你\.picgo\config.json`）。

内容见仓库根目录的 `picgo-config.json`，把 `token` 换成自己的 GitHub token 即可。

### Token 怎么生成（重要）

推荐用 **Fine-grained token**（更安全）：

1. GitHub → Settings → Developer settings → Fine-grained tokens → Generate new token
2. Repository access 选 **Only select repositories** → 选 `Yhaixiong/picbed`
3. Permissions → Repository permissions → **Contents: Read and write**（必须勾这个！）
4. 生成后复制 token，填到 config.json 的 `token` 字段

或者用 **Classic token**（更简单）：

1. GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. 勾选 **repo** 权限
3. 生成后复制，填到 config.json

### 常见坑

- **401 Bad credentials**：token 没填对。检查 config.json 里 `picBed.github.token` 字段是不是空的、有没有多余空格换行、token 是否过期
- **Fine-grained token 权限不够**：创建时默认只有 Metadata: Read-only，必须手动勾 **Contents: Read and write**
- **422 文件已存在**：picgo 上传同名文件会报错（不自动覆盖），改个文件名就行

## 使用

```bash
picgo upload 图片.png          # 上传并输出链接
picgo use uploader github      # 切换默认图床（只需一次）
picgo config list              # 查看当前配置
```

## customUrl 说明

`customUrl` 填 `https://cdn.jsdelivr.net/gh/Yhaixiong/picbed`，PicGo 会自动拼上路径。
上传后输出的链接就是 jsDelivr CDN 格式，境外国内都能访问。
