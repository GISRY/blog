# 杨博士数说云境
Dr. Yang’s Yunnan Data Insights in GIS & R

## 首次部署（GitHub 网页端）
1. 新建公开仓库 yunnan-in-r，开启 Add README，默认分支 main。
2. 解压 ZIP，把内部全部普通文件与文件夹上传到仓库根目录；不要上传 ZIP，不要多套一层文件夹。
3. Settings → Pages → Build and deployment → Source 选择 GitHub Actions。
4. 检查 .github/workflows/publish.yml 是否存在。若未上传，在 Code → Add file → Create new file 中输入这个完整路径，复制 ZIP 内同名文件的全部内容并提交。
5. Actions → Publish Quarto website → 查看运行状态。如果未触发，Run workflow → main → Run workflow。
6. 绿色对勾后，在 Settings → Pages 点击 Visit site。

## 日常更新
复制 templates/blog-template.txt 的正文，创建 posts/英文主题/index.qmd。
标题、日期、摘要、分类和正文按模板填写。图件、CSV、R 脚本可上传同一目录。
电子书：在 books/r 或 books/gis 新建编号章节 .qmd，使用 templates/chapter-template.txt。
地图：在 gallery 新建作品目录，包含 index.qmd 与封面图；可链接对应博客。
提交到 main 后自动触发构建。无需修改首页列表。

## 注意
本工程是 Quarto 源码，不是直接部署的单 HTML 文件。单文件预览版另行提供；两者同一品牌、配色与布局方向，但 Quarto 的原生导航和文章排版并非逐像素一致。
当前工作流只排版，普通 r 代码块不会在 GitHub 上执行。请本地执行分析后导出图件。
示例数据、概念图与真实研究成果已区分。示例日期仅用于排序。
联系邮箱会公开显示。捐赠渠道未配置。个人履历待补充。
在当前环境未安装 Quarto，尚未实际渲染或部署；已检查 YAML、文件结构与相对链接。


## V2 更新与编辑示例

- 首页已删除原底部“关于 / 联系·交流合作 / 支持与捐赠”三张卡片，顶部导航、独立页面和其他首页内容不变。
- 已部署旧版时，只想删除首页卡片，可单独替换根目录 `index.qmd`；需要同步模板与样例内容时，可使用此完整 V2 源码包。先保存自己的已发布文章，避免覆盖。
- 修改现有文章：进入 `posts/lake-monitoring-demo/index.qmd`，点击右上角铅笔 Edit this file，只改 title、description 或正文，保留 YAML 两行 `---` 和缩进。点击 Commit changes，提交到 main。
- 示例：把 `title: "描述性统计与科研绘图"` 改为 `title: "湖泊监测数据的描述性统计与科研绘图"`。无需修改文件夹名、首页或 CSS。
- 新增文章：复制 `templates/blog-template.txt` 到新目录 `posts/英文主题/index.qmd`，更新日期和分类。未上传图片时保持 image 注释状态。
- 新增电子书章节：复制 `templates/chapter-template.txt` 到 `books/r/02-topic.qmd` 或 `books/gis/02-topic.qmd`，修改标题和 order。已配置自动目录，首次上线后需检查实际生成的导航和列表。
- 现有三个示例博客与两个示例教材章节已统一结构。HTML 预览用于查看样式、交互，正式内容维护以 Quarto 的 .qmd 为准。
- 所有示例中的 R 分析未在当前环境实际运行；Quarto 也未实际渲染或部署。
