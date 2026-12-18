---
name: lays-atlas-pages
description: 更新乐事薯片袋图鉴并发布到现有 GitHub Pages 仓库，复用固定网址，管理发布文件、版本和上线验证。用于此图鉴项目的网页发布与版本更新。
---

# 乐事图鉴发布

项目：`~/Documents/ChatGPT/乐事薯片袋图鉴小程序`。
仓库：https://github.com/fliu91960-dot/lays-bag-atlas 。先检查当前仓库状态，再更新现有仓库，不另建同类站点。
固定网址：https://fliu91960-dot.github.io/lays-bag-atlas/ 。2026-11-17 首次部署及匿名浏览器测试已通过；每次更新仍需确认实际部署和匿名访问结果。

用户已要求每次完成本项目的更改后同步更新上述固定网址，并验证线上结果。

## 生成和更新

- 先读项目 AGENTS.md、package.json 和当前 Git 状态，保留用户改动。业务源文件在 miniprogram/utils/core.js，浏览器界面在 designs/local-atlas；不要只改生成目录。
- 运行项目 scripts/export-github-pages.cjs 生成 outputs/github-pages。查看脚本当前实现后执行；输出应包含根目录 index.html、.nojekyll 及 assets，资源使用相对路径以适配 /lays-bag-atlas/。
- 公开发布只上传生成目录的静态文件。原始收集表、本地收藏数据库、投稿照片、临时研究资料、凭证不随整个工作区上传。
- 当前公开版收藏保存在访客浏览器，不能声称跨设备同步。新增数据保留稳定图鉴 ID；核实浏览器已有数据库的迁移逻辑，避免新版只对首次访客生效。
- 使用现有 main 分支发布，Pages 来源为 main / (root)。若实际配置不同，先理解配置，不擅自切换部署方式。
- 每版保存 Git 提交，记录内容、验证结果和对应远端提交。确认最新远端状态后再推送，不强推覆盖历史。

## 按首页顺序分批补图

1. 运行 `node scripts/image-queue.cjs`。它复用首页的默认排序，列出前 12 个缺图位置和稳定 ID；可传数字调整窗口。先处理前端连续空白，同系列合并搜索。单款暂缺可靠图时，把已查来源和不匹配原因按 ID 留在本地 artifacts/research，再处理窗口内下一款。
2. 先复用本地候选和同系列已确认来源，再用中文袋面全称、系列名或英文译名批量找商品页、品牌报道或收藏者实拍；小红书、抖音也可提供线索。以原帖或商品页定位原图，按 ID 排成对照图一次核对。逐款确认市场、口味、系列与袋装或罐装；联名或历史版还要确认版面。商品页同时展示多规格时，图示克重以袋面为准，无法辨认填“待核实”。发行年份另存证据。
3. 每批已核实的图片写入 designs/local-atlas/assets 与 data/image-manifest.json，保存来源页、原图地址、核对日期、图示规格。检查详情页 safeSource 是否接受新增来源域名。一批已齐即可发布，未决条目留给下批。
4. 读取当前 initialState().fixtureRevision，补图发布时显式传入下一版号运行 `node scripts/apply-image-manifest.cjs <下一版号>`。脚本缺省版号是 7。在 tests/catalogue-import.test.cjs 核对本批预期数量，并核对导出器中的 updatedAt。运行 `node --test tests/catalogue-import.test.cjs`。发布脚本已包含同步与导出。
5. 使用下文的 Git 发布命令。推送后运行 `node tests/image-release-smoke.cjs`（本机 Playwright 依赖从配套 Node 的 node_modules 加载）。测试等待线上修订号，逐条比对公开数据，再验证手机宽度下的卡片和图片解码。等候构建时可继续整理下一批候选，保留本批用于校验的源文件版本直至验证结束。

## 连接与上传

2026-11-17 已完成 Git Credential Manager 独立授权，并实测 Git 推送成功。本项目后续优先运行 `scripts/publish-pages.ps1`，使用 `.runtime/pages-release` 专用发布仓库，保持完整开发目录私有。`-PrepareOnly` 用于准备；检查后 `-PublishPrepared` 发布已准备的一批。不要切回逐文件浏览器上传。

公共数据随 `catalogue.json` 发布，图片匹配清单在 `data/image-manifest.json`。分批核对、分批发布；每批发布需确认公开数据和新增图片都已上线。公开JSON不是支持用户写入的数据库。

Git凭据失效时可用 `git credential-manager github login --device --no-ui`（使用PTY以显示设备码），在用户已登录的Chrome打开官方GitHub设备授权页，由用户完成确认。设备码来自本机该命令，不索要用户密码、验证码或Token。


优先使用可完成任务的 GitHub 连接器或已授权 Git。连接器不支持建仓库或 Pages 设置时，使用 CUA 浏览器界面；不能把浏览器登录 Cookie 提取为命令行凭证。

浏览器连接失败时读 browser-troubleshooting 文档；保持已选浏览器，重新列出标签，再取当前句柄。空标签列表时在同一浏览器开新标签；运行超时后先检查可见结果，避免重复提交。一次操作后再读状态，长时间批量调用可能在已完成部分动作后超时。

网页上传前读 file-uploads 文档，通过 filechooser 上传本地绝对路径。根目录网页文件与 assets 内图片分批上传到各自目录，防止图片被摊平到根目录。新仓库 assets 目录可用 assets/.gitkeep 建立。普通版本更新沿用原目录。

登录失效让用户在页面完成登录；不索要密码或验证码。Skill 本身不授予任何额外发布或账号操作权限。

## 验证与交付

运行与改动有关的项目检查。现有 tests/github-pages-smoke.cjs 验证项目子路径；tests/public-smoke.cjs 可通过 ATLAS_PUBLIC_URL 指向实际在线地址，先检查脚本再运行。

等待 Pages 构建结束，匿名访问实际网址，检查图片解码、搜索筛选、详情、收藏及手机布局。只收到部署成功状态时，不能据此声称所有网络均可访问。提供真实网页链接、仓库链接、版本提交及验证结果；未上线则明确卡在哪一步。

后续更新保持同一仓库名和 Pages 地址。账号会话无法保证永久有效；把仓库和发布配置写入项目文档即可在重新登录后继续。
