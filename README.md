# ArticleArgon

基于`ctexart`（中文）和`article`（英文）的文章文档类，适用于论文、报告等中短篇写作。

ArticleArgon的命名遵守"功能+同首字母元素名"的规则，Argon为第18号元素氩（Ar）。

若需要完整的模板工程，参见ArticleArgonTemplate：https://github.com/liyuxuan3003/ArticleArgonTemplate。

推荐搭配Minimus使用：https://github.com/liyuxuan3003/Minimus。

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
