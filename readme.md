# 📺 TVlogo · 高清电视台台标库

<p align="center">
  <strong>📡 收集 · 整理 · 分享</strong>
  <br>
  一个持续整理和维护的电视台 Logo 图标资源库
</p>

---

## 🌟 项目介绍

TVlogo 是一个专门收集、整理和分享电视台台标（Logo）的开源资源库。

📁 项目收录了国内外常见电视频道的台标图片，方便 IPTV、TVBox、电视直播系统及其他项目调用。

🎯 希望为 IPTV 爱好者和开发者提供一个稳定、便捷、免费的台标资源库。

## 📊 资源信息

| 项目 | 说明 |
|---|---|
| 📺 项目名称 | TVlogo |
| 🖼️ 资源类型 | 电视台 Logo / 台标 |
| 📦 图片格式 | PNG |
| 📂 存储方式 | GitHub 仓库 |
| 🌐 分发方式 | Cloudflare Pages |
| 💰 使用费用 | 免费 |
| 🔄 更新方式 | 持续维护与更新 |

## 📂 目录结构

```text
TVlogo/
├── README.md
└── png/
    ├── CCTV1.png
    ├── CCTV2.png
    ├── CCTV3.png
    └── ...
```

## 🚀 台标调用

通过 Cloudflare Pages 部署后，可以直接使用 CDN 地址调用台标。

**🌍访问地址：**

```url
tvlogo.gaoops.top/{name}.png
```

**项目config中的配置方法：**

```config.ini
logo_url = https://tvlogo.gaoops.top
logo_type = png
open_subscribe_logo = False
```

**自己部署调用格式：**

```text
https://你的域名/png/图片名称.png
```

**示例：**

```text
https://你的域名/png/CCTV1.png
```

将对应地址填写到 IPTV 或 TVBox 配置中，即可调用台标。

## 💡 项目特点

- 🆓 完全免费，方便个人及开发者使用。
- 🖼️ PNG 图片格式，兼容性好。
- 📡 适用于 IPTV、TVBox 等电视直播项目。
- ⚡ 通过 Cloudflare Pages 提供静态资源访问。
- 🔧 方便维护、扩展和更新。
- 🌍 支持通过公网 CDN 地址调用。

## 🤝 参与贡献

欢迎大家参与台标资源的整理与完善。

如果发现台标缺失、错误或需要补充，可以通过 GitHub Issues 或 Pull Requests 提交反馈。

## ⚠️ 免责声明

本项目仅用于技术交流、学习研究及个人收藏。

所有台标及相关商标的版权归原权利人所有。如有侵权，请联系项目维护者处理。

## ❤️ 支持项目

如果这个项目对你有所帮助，欢迎点亮 ⭐ Star！

你的支持是项目持续维护的动力。

---

<p align="center">
  📺 TVlogo · 让电视台标管理更简单
  <br>
  ❤️ 免费 · 开源 · 持续更新
</p>