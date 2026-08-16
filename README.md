# StarWork 蓝色系统蓝图 PPT Skill

一套面向中文内容的图片版 PPT 制作 Skill。

它把复杂的培训内容、方法论、AI 系统、业务流程、提案和报告，转化为结构清晰、逻辑完整的 16:9 演示文稿。

## 视觉风格

- 暖米白纸张背景
- 极淡蓝色工程网格
- 单色钴蓝标题、正文与线条
- `语义栏目标题 + 观点标题` 两级标题
- 流程图、平行轨道、对比页、业务地图与蓝图成果页
- 克制、专业、清楚，不做普通企业模板或强营销海报

![风格缩略图板](starwork-blueprint-ppt/assets/reference-thumbnail-board.png)

## 它解决什么问题

- 防止 AI 为了页面简洁而过度提炼，丢失关键逻辑。
- 防止流程关系画错，例如把三条并行学习线画成先后顺序。
- 固定整套 PPT 的标题层级、色彩、线条、圆角和留白。
- 先确认大纲与逐页提示词，再使用 Image2 逐页出图。
- 图片确认后再组装为图片版 PPTX，避免空白、裁切和比例错误。

## 最快安装：把这句话发给 AI

复制下面这段话，发送给支持本地文件操作的 AI 编程助手：

```text
请帮我安装这个 Skill：https://github.com/JennieWei/starwork-blueprint-ppt

请克隆仓库，只安装其中的 starwork-blueprint-ppt 文件夹：
1. 优先安装到全局 Skills 目录 ~/.codex/skills/；
2. 如果当前项目使用 .agents/skills/，则安装到当前项目的 .agents/skills/；
3. 不要把仓库根目录的 README.md 当成 Skill；
4. 安装后检查 SKILL.md 的 YAML 头信息和引用文件是否完整；
5. 最后告诉我安装位置，并给我一条可以直接调用它的中文提示词。
```

## 命令行安装

### 安装到 Codex 全局 Skills

```bash
git clone --depth 1 https://github.com/JennieWei/starwork-blueprint-ppt.git
cd starwork-blueprint-ppt
./install.sh --global
```

默认安装到：

```text
~/.codex/skills/starwork-blueprint-ppt
```

### 安装到当前项目

在仓库目录执行：

```bash
./install.sh --project /你的/项目路径
```

安装到：

```text
/你的/项目路径/.agents/skills/starwork-blueprint-ppt
```

### 安装到 Claude Code

```bash
./install.sh --claude
```

安装到：

```text
~/.claude/skills/starwork-blueprint-ppt
```

## 调用示例

```text
使用 $starwork-blueprint-ppt，把这份 Markdown 做成 10 页 16:9 中文图片版 PPT。
```

```text
沿用 StarWork 蓝色系统蓝图风，保留完整逻辑，不要过度提炼。先输出大纲和逐页提示词，我确认后再生成图片。
```

## 标准工作流

1. 读取源材料，识别不能丢失的重要逻辑。
2. 输出 `outline.md`，确认每页的栏目标题、观点标题和页面关系。
3. 输出 `prompts.md`，写明完整 Style Lock 和所有可见中文。
4. 先生成缩略图板，锁定整套 PPT 的节奏与组件。
5. 使用 Image2 逐页生成 16:9 高清页面。
6. 用户确认所有图片后，组装图片版 PPTX。

## 仓库结构

```text
starwork-blueprint-ppt/
├── README.md
├── install.sh
└── starwork-blueprint-ppt/
    ├── SKILL.md
    ├── agents/openai.yaml
    ├── references/
    │   ├── style-lock.md
    │   ├── page-patterns.md
    │   └── prompt-template.md
    └── assets/
        └── reference-*.png
```

## 环境说明

- 最终页面默认使用 Image2 或具备稳定中文排版能力的图像生成模型。
- 最终 PPTX 为图片版，每页使用一张完整幻灯片图片。
- 如果当前 AI 环境无法生成高质量中文页面，应先停止出图并说明限制，不要用粗糙的 HTML 截图替代。
