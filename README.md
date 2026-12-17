# Codex Skills 迁移包

Windows 新电脑登录有此私有仓库权限的 GitHub 账号。在 PowerShell 运行

```powershell
git clone https://github.com/fliu91960-dot/codex-skills-portable.git
cd codex-skills-portable
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

也可用 Code → Download ZIP，完整解压后在含 install.ps1 的目录执行最后一行。重启 Codex，新对话中输入「用 $gpt-video 制作洛阳城市圆弧短片」。

脚本逐卷校验 SHA-256。默认安装 14 项自定义 Skill，按原目录保留 PPT 子技能。已存在的顶层目录会整组跳过。可用 -Destination 指定空目录先检查。7 个系统技能和 1 份旧 PPT 备份随包存档，按需加 -IncludeSystem -IncludeBackup。清单见 inventory.txt。

插件由 Codex 管理，换机后需重新启用和登录。未打包登录凭据、项目输出、本地证书、node_modules 和虚拟环境。运行具体工具时依项目依赖清单安装 Python、Node 依赖及所需字体。若旧说明引用原电脑绝对路径，请按新电脑的 Codex 技能目录解析。视频母版在 gpt-video/assets/datong.zip。
