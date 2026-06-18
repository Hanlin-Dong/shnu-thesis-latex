# 上海师范大学本科毕业论文（设计）LaTeX 模板

[![Build Status](https://github.com/example/shnuthesis/actions/workflows/build.yml/badge.svg)](https://github.com/example/shnuthesis/actions/workflows/build.yml)

## 简介

这是一个为上海师范大学本科毕业论文（设计）设计的 LaTeX 文档模板（理科版，非官方），基本符合学校官方格式要求。

根据 [本科毕业论文（设计）相关材料【202509整理】](https://jwc.shnu.edu.cn/cb/cb/c17031a707531/page.htm)制作。

**主要特点：**

- ✅ 遵循上海师范大学本科毕业论文格式规范
- ✅ 支持中文排版，基于 `ctexart` 文档类
- ✅ 自动生成封面、诚信声明页
- ✅ 美观的章节标题、目录、页眉页脚
- ✅ 支持公式、图表、表格等学术元素
- ✅ 跨平台支持（macOS / Windows / Linux）

## 快速开始

### 环境要求

- **TeX 发行版**: TeX Live 或 MiKTeX
- **编译引擎**: XeLaTeX（推荐）或 LuaLaTeX
- **字体**: 建议使用系统自带中文字体，或在 `fonts/` 目录放置字体文件

### 编译方式

#### 方式一：使用提供的构建脚本（推荐）

```bash
./build
```

脚本会自动执行两次 XeLaTeX 编译（确保交叉引用正确），并清理中间文件。

#### 方式二：手动编译

```bash
xelatex thesis-template.tex
xelatex thesis-template.tex
```

## 项目结构

```
.
├── assets/           # 资源文件
│   └── logo.png      # 学校 LOGO
├── fonts/            # 字体目录（可选）
│   └── .gitkeep
├── build             # 构建脚本
├── shnuthesis.cls    # LaTeX 文档类
├── thesis-template.tex   # 论文模板示例
├── thesis-template.pdf   # 编译输出（示例）
└── thesis-template.docx  # 学校官方模板参考
```

## 使用说明

### 1. 修改论文信息

在 `thesis-template.tex` 文件开头填写论文元数据：

```latex
\title{论文题目}
\etitle{English Title}
\college{学院名称}
\major{年级专业}
\author{学生姓名}
\studentid{学号}
\advisor{指导教师}
\thesisdate{年份}{月份}
```

### 2. 撰写正文

使用标准的 LaTeX 章节命令：

```latex
\section{一级标题}
\subsection{二级标题}
\subsubsection{三级标题}
\paragraph{四级标题}
```

### 3. 插入图表

**图片：**
```latex
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.6\textwidth]{figures/your-image.png}
  \caption{图题}
  \label{fig:label}
\end{figure}
```

**子图（需要 `subcaption` 宏包）：**
```latex
\begin{figure}[htbp]
  \centering
  \begin{subfigure}[t]{0.48\textwidth}
    \centering
    \includegraphics[width=\linewidth]{figures/sub-a.png}
    \caption{子图1}
    \label{fig:sub:a}
  \end{subfigure}
  \hfill
  \begin{subfigure}[t]{0.48\textwidth}
    \centering
    \includegraphics[width=\linewidth]{figures/sub-b.png}
    \caption{子图2}
    \label{fig:sub:b}
  \end{subfigure}
  \caption{多子图示例}
  \label{fig:multi}
\end{figure}
```

**表格：**
```latex
\begin{table}[htbp]
  \centering
  \caption{表题}
  \label{tab:label}
  \begin{tabularx}{\textwidth}{@{}XXX@{}}
    \toprule
    列标题1 & 列标题2 & 列标题3 \\
    \midrule
    数据1 & 数据2 & 数据3 \\
    \bottomrule
  \end{tabularx}
\end{table}
```

### 4. 公式

```latex
\begin{equation}
  E = mc^2
  \label{eq:emc2}
\end{equation}
```

### 5. 参考文献

使用 `natbib` 风格，在正文引用：

```latex
\cite{reference-key}
```

## 模板特点

### 页面设置

- 纸张：A4
- 页边距：上/下 2.54cm，左/右 3.17cm
- 页眉高度：1.5cm，页脚高度：1.75cm

### 字体设置

- 正文：宋体，小四号（12pt）
- 标题：黑体，不同级别字号不同
- 英文：Times New Roman
- 参考文献：仿宋体，五号（10.5pt）

### 行距与缩进

- 正文行距：固定值 20 磅
- 首行缩进：2 字符（24pt）

## 自定义

### 修改封面 LOGO

```latex
\logo{path/to/your-logo.png}
```

### 设置表格字体

在正文开始处调用以下命令，将表格字体设为五号：

```latex
\settablesize
```

## 常见问题

### 字体问题

如果编译时出现字体找不到的错误，可以：

1. 在 `fonts/` 目录放置字体文件（Simsun.ttc, SimHei.ttf, Fangsong.ttf）
2. 或确保系统已安装相应字体（macOS 使用 Songti SC，Windows 使用 SimSun）

### 公式行距问题

模板已优化公式行距，但如果需要调整，可在 `shnuthesis.cls` 中修改相关参数。

## 许可证

本项目采用 MIT 许可证。

## 致谢

感谢上海师范大学提供的官方文档模板参考。