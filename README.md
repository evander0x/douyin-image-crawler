# 抖音图文采集工具

基于 [f2](https://github.com/Johnserf-Seed/f2) 的抖音图文作品下载工具，一键下载无水印图片。

## 快速开始

```bash
# 1. 克隆项目
git clone https://github.com/evander0x/douyin-image-crawler.git
cd douyin-image-crawler

# 2. 一键安装
./setup.sh

# 3. 配置 cookie（浏览器登录 douyin.com → F12 → Network → 复制 Cookie）
echo "你的cookie" > .cookie.txt

# 4. 下载图文
./download.sh "https://v.douyin.com/xxxxx/"
```

## 功能

| 功能 | 命令 |
|---|---|
| 下载单个图文 | `./download.sh "链接"` |
| 下载作者主页 | `f2 dy -u "主页链接" -M post -k "$(cat .cookie.txt)" -p ./downloads` |
| 按日期筛选 | `-i "2026-06-23\|2026-07-15"` |

支持三种链接格式：
- 短链：`https://v.douyin.com/xxxxx/`
- 图文链：`https://www.douyin.com/note/xxxxx`
- 主页链：`https://www.douyin.com/user/self?modal_id=xxxxx`

## 项目结构

```
douyin-image-crawler/
├── download.sh    # 下载脚本
├── setup.sh       # 一键安装脚本
├── README.md
├── .gitignore
└── LICENSE
```

## 环境要求

- Python 3.11+
- macOS / Linux（Windows 需 WSL）
- 抖音账号（用于获取 cookie）

## 原理

通过 [f2](https://github.com/Johnserf-Seed/f2) 调用抖音 web API，自动处理 `a_bogus` 签名，下载无水印原图。图文作品以 `.webp` 格式保存，附带 `desc.txt` 文案文件。

## 如何获取 Cookie

1. 浏览器打开 [douyin.com](https://www.douyin.com) 并登录
2. 按 `F12` 打开开发者工具 → `Network` 标签页
3. 刷新页面，找到任意请求，复制请求头中的 `Cookie` 值
4. 将 cookie 保存到项目根目录的 `.cookie.txt` 文件中

## 致谢

- [f2](https://github.com/Johnserf-Seed/f2) — 抖音 API 逆向工具

## License

[MIT](./LICENSE)
