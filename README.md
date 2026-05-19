# ArticleArgon

ArticleArgon提供了一个适用于短篇写作的文档类`article-argon`，以Git子模块方式引入，基于`ctexart`和`article`。

ArticleArgon的命名遵守"功能+同首字母元素名"的规则，Argon为第18号元素氩（Ar）。

ArticleArgon是LumosLaTeX计划的一部分：https://github.com/liyuxuan3003/LumosLaTeX

若需要完整的模板工程，参见ArticleArgonTemplate：https://github.com/liyuxuan3003/ArticleArgonTemplate

推荐搭配Minimus使用：https://github.com/liyuxuan3003/Minimus

## 主要特点

- 灵活地在`ctexart`和`article`间进行中英文切换。
- 使用Noto Serif、Noto Sans、FandolFang的开源中文字体。
- 使用A4纸并调整默认过大的页边距。
- 标题页和目录页自成一页。
- 优化了标题格式和布局。
- 优化了页眉和页脚。
- 添加段间距，移除段缩进（可通过选项开启）。
- 默认加载`hyperref`引入超链接，配置PDF大纲和元数据。

## 文档选项

| 选项 | 默认值 | 说明 |
|------|--------|------|
| `language=` | `zh-cn` | 语言，可选`zh-cn`或`en-us` |
| `indent=` | `false` | 缩进，可选`true`或`false` |

## 引入方式

ArticleArgon以Git子模块的形式引入项目

```bash
git submodule add git@github.com:liyuxuan3003/ArticleArgon.git article-argon
```

在主文件顶层指定输入路径

```latex
\makeatletter\def\input@path{{article-argon}}\makeatother
```

使用文档类

```latex
\documentclass{article-argon}
```
