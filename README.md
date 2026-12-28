# picbed — GitHub 图床

图片仓库 + CDN 加速链接，境外/国内都能正常访问。

## 用法

```bash
./upload.sh 图片.png [更多图片...]
```

自动输出 raw / jsDelivr / fastly 三种链接和 Markdown 格式。

无 gh 登录时：`PICBED_TOKEN=ghp_xxx ./upload.sh a.png`

## 链接规则

| 域名 | 格式 | 说明 |
|---|---|---|
| raw 直连 | `https://raw.githubusercontent.com/Yhaixiong/picbed/main/img/文件名` | 境外最稳，国内需代理 |
| jsDelivr | `https://cdn.jsdelivr.net/gh/Yhaixiong/picbed@main/img/文件名` | 全球 CDN，推荐日常用 |
| fastly | `https://fastly.jsdelivr.net/gh/Yhaixiong/picbed@main/img/文件名` | jsDelivr 备用节点 |

## 注意事项

- 单文件 ≤ 100MB（jsDelivr 限制 20MB）
- 文件名用英文或数字，避免中文编码问题
- jsDelivr 有缓存，新图偶尔要等几分钟
- 仓库保持 public，图片才能被 CDN 访问
