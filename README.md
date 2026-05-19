# ArticleArgon

ArticleArgon提供了一个适用于中短篇写作的文档类`article-argon`，以Git子模块方式引入，基于`ctexart`和`article`。

ArticleArgon的命名遵守"功能+同首字母元素名"的规则，Argon为第18号元素氩（Ar）。

若需要完整的模板工程，参见ArticleArgonTemplate：https://github.com/liyuxuan3003/ArticleArgonTemplate。

推荐搭配Minimus使用：https://github.com/liyuxuan3003/Minimus。

## 主要特点

- 灵活地在`ctexart`和`article`间进行中英文切换。
- 使用A4纸，设置3cm统一页边距。
- 使用Noto Serif、Noto Sans、FandolFang的开源中文字体。
- `\maketitle`和`\tableofcontents`后自动分页。
- `\section`使用居中加粗`\LARGE`格式，`\subsection`和`\subsubsection`依次递减。
- 页眉显示章节名，页脚居中显示页码。
- 添加段间距，移除段缩进（可通过`indent=true`选项开启）。
- 默认加载`hyperref`引入超链接，配置PDF大纲和元数据。

## 文档选项

| 选项 | 说明 |
|------|------|
| `language=zh-cn` | 语言，可选`zh-cn`或`en-us` |
| `indent=false` | 首行缩进，可选`true`或`false` |

## 引入方式

ArticleArgon以Git子模块形式引入项目：

```bash
git submodule add git@github.com:liyuxuan3003/ArticleArgon.git article-argon
```

在主文件顶层指定输入路径：

```latex
\makeatletter\def\input@path{{article-argon}}\makeatother
```

使用文档类：

```latex
\documentclass[language=en-us,indent=true]{article-argon}
```
