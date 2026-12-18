# 个人 Skill 库

[直接读取工程审查规则](https://raw.githubusercontent.com/fliu91960-dot/codex-skills-portable/main/skills/engineering-review/SKILL.md) · [全部 14 项的纯文本索引](llms.txt) · [完整离线迁移包](https://github.com/fliu91960-dot/codex-skills-portable/archive/8167d7f7089feb1139a1aa690fc110e1dd95aad2.zip)

给 DeepSeek 或其他助手使用时，复制第二列的原文链接即可。需要看代码时请另附待审查文件。只在追查历史、性能或返工时补充[审查取证指南](skills/engineering-review/references/history-and-performance.md)。

| 浏览规则 | 复制原文链接 | 大小 |
|---|---|---|
| [工程与代码审查](skills/engineering-review/SKILL.md) | [engineering-review](https://raw.githubusercontent.com/fliu91960-dot/codex-skills-portable/main/skills/engineering-review/SKILL.md) | 5.5 KB |
| [城市圆弧视频](skills/gpt-video/SKILL.md) | [gpt-video](https://raw.githubusercontent.com/fliu91960-dot/codex-skills-portable/main/skills/gpt-video/SKILL.md) | 3.6 KB |
| [客户讲稿与自然写作](skills/human-writing/SKILL.md) | [human-writing](https://raw.githubusercontent.com/fliu91960-dot/codex-skills-portable/main/skills/human-writing/SKILL.md) | 15.6 KB |
| [去除AI腔](skills/humanizer/SKILL.md) | [humanizer](https://raw.githubusercontent.com/fliu91960-dot/codex-skills-portable/main/skills/humanizer/SKILL.md) | 30.4 KB |
| [演讲稿](skills/speech-writer/SKILL.md) | [speech-writer](https://raw.githubusercontent.com/fliu91960-dot/codex-skills-portable/main/skills/speech-writer/SKILL.md) | 4.7 KB |
| [写作](skills/writing-skill/SKILL.md) | [writing-skill](https://raw.githubusercontent.com/fliu91960-dot/codex-skills-portable/main/skills/writing-skill/SKILL.md) | 12.8 KB |
| [PPT版式设计](skills/ppt-editorial-design/SKILL.md) | [ppt-editorial-design](https://raw.githubusercontent.com/fliu91960-dot/codex-skills-portable/main/skills/ppt-editorial-design/SKILL.md) | 3.3 KB |
| [PPT完整制作](skills/ppt-master/SKILL.md) | [ppt-master](https://raw.githubusercontent.com/fliu91960-dot/codex-skills-portable/main/skills/ppt-master/SKILL.md) | 10.3 KB |
| [PPT可编辑文字](skills/ppt-master-native-text-support/SKILL.md) | [ppt-master-native-text-support](https://raw.githubusercontent.com/fliu91960-dot/codex-skills-portable/main/skills/ppt-master-native-text-support/SKILL.md) | 1.2 KB |
| [PPT综合工具](skills/pptskill/SKILL.md) | [pptskill](https://raw.githubusercontent.com/fliu91960-dot/codex-skills-portable/main/skills/pptskill/SKILL.md) | 11.8 KB |
| [视觉设计](skills/baoyu-design/SKILL.md) | [baoyu-design](https://raw.githubusercontent.com/fliu91960-dot/codex-skills-portable/main/skills/baoyu-design/SKILL.md) | 10.7 KB |
| [大师PPT](skills/dashi-ppt/SKILL.md) | [dashi-ppt](https://raw.githubusercontent.com/fliu91960-dot/codex-skills-portable/main/skills/dashi-ppt/SKILL.md) | 27.1 KB |
| [PPT生成](skills/ppt-gen/SKILL.md) | [ppt-gen](https://raw.githubusercontent.com/fliu91960-dot/codex-skills-portable/main/skills/ppt-gen/SKILL.md) | 7.0 KB |
| [乐事图鉴发布](skills/lays-atlas-pages/SKILL.md) | [lays-atlas-pages](https://raw.githubusercontent.com/fliu91960-dot/codex-skills-portable/main/skills/lays-atlas-pages/SKILL.md) | 6.4 KB |

## Windows 换机安装

首页只提供规则阅读版。视频母版、字体、脚本和完整参考资料保存在固定版本的迁移包里。下载上方离线迁移包后解压，在安装脚本所在目录运行下面最后一行。也可以浅克隆后在线安装。

```powershell
git clone --depth 1 https://github.com/fliu91960-dot/codex-skills-portable.git
cd codex-skills-portable
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

在线安装按需下载 11 个分卷，合计约 349 MB，逐卷校验 SHA-256。默认还原 14 个自定义技能，已存在的顶层目录整组跳过。系统技能和旧 PPT 备份可按需加 -IncludeSystem 和 -IncludeBackup。插件、账号和运行依赖需单独配置。安装后重启 Codex。旧版本含大文件，普通完整克隆仍会下载历史。
