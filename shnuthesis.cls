% ===========================================================================
% shnuthesis.cls
% 上海师范大学本科毕业论文（设计）LaTeX 文档类
% ===========================================================================

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{shnuthesis}[2025/06/17 v1.0 Shanghai Normal University Thesis Class]

% ---------- 选项传递 ----------
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessOptions\relax

% ---------- 加载基类 ----------
\LoadClass[zihao=-4,UTF8,linespread=1.0,fontset=none]{ctexart}

% ---------- 宏包 ----------
\RequirePackage{geometry}
\RequirePackage{amsmath,amssymb,amsfonts}
\RequirePackage{graphicx}
\RequirePackage{array}
\RequirePackage{booktabs}
\RequirePackage{longtable}
\RequirePackage{multirow}
\RequirePackage{tabularx}
\RequirePackage[labelsep=space,tableposition=above,figureposition=below]{caption}
\RequirePackage{xcolor}
\RequirePackage{setspace}
\RequirePackage{titlesec}
\RequirePackage{tocloft}
\RequirePackage{fancyhdr}
\RequirePackage[colorlinks=true,linkcolor=black,citecolor=black,urlcolor=black,unicode]{hyperref}
\RequirePackage[backend=biber,style=gb7714-2015]{biblatex}
\addbibresource{references.bib}
\RequirePackage{enumitem}
\RequirePackage{indentfirst}
\RequirePackage{subcaption}

% ---------- 图片占位框 ----------
% 用法：\placeholder{宽度}{上下留白}{文字}
\newcommand{\placeholder}[3]{%
  \begingroup\setlength{\fboxsep}{0pt}%
  \colorbox{gray!20}{\parbox{#1}{\centering\vspace{#2}#3\vspace{#2}}}%
  \endgroup}

% ---------- 页面设置 ----------
\geometry{
  paper       = a4paper,
  top         = 2.54cm,
  bottom      = 2.54cm,
  left        = 3.17cm,
  right       = 3.17cm,
  headheight  = 1.5cm,
  footskip    = 1.75cm,
}

% ---------- 字体（优先项目 fonts/ 目录，其次系统） ----------
\IfFileExists{./fonts/Simsun.ttc}{
  % 使用项目 fonts/ 目录自带的字体文件
  \setCJKmainfont{Simsun}[
    Path       = ./fonts/,
    Extension  = .ttc,
    UprightFont= *,
    BoldFont   = SimHei,
    BoldFeatures={Path=./fonts/, Extension=.ttf}
  ]
  \setCJKsansfont{SimHei}[Path=./fonts/, Extension=.ttf, BoldFont=*]
  \setCJKmonofont{Fangsong}[Path=./fonts/, Extension=.ttf]
  \setCJKfamilyfont{zhsong}{Simsun}[
    Path       = ./fonts/,
    Extension  = .ttc,
    UprightFont= *,
    BoldFont   = SimHei,
    BoldFeatures={Path=./fonts/, Extension=.ttf}
  ]
  \setCJKfamilyfont{zhhei}{SimHei}[Path=./fonts/, Extension=.ttf, BoldFont=*]
  \setCJKfamilyfont{zhfs}{Fangsong}[Path=./fonts/, Extension=.ttf]
  \setCJKfamilyfont{zhkai}{STKaiti}
  \newfontfamily\timesfont{Times New Roman}
}{
  % 回退：按系统检测
  \IfFontExistsTF{Songti SC}{
    % macOS 系统字体
    \setCJKmainfont{Songti SC}[BoldFont=*,BoldFeatures={FakeBold=4}]
    \setCJKsansfont{Heiti SC}[BoldFont=*]
    \setCJKmonofont{STFangsong}
    \setCJKfamilyfont{zhsong}{Songti SC}[BoldFont=*,BoldFeatures={FakeBold=4}]
    \setCJKfamilyfont{zhhei}{Heiti SC}[BoldFont=*]
    \setCJKfamilyfont{zhfs}{STFangsong}
    \setCJKfamilyfont{zhkai}{STKaiti}
    \newfontfamily\timesfont{Times}
  }{
    \IfFontExistsTF{SimSun}{
      % Windows 系统字体
      \setCJKmainfont{SimSun}[BoldFont=SimHei]
      \setCJKsansfont{SimHei}[BoldFont=*]
      \setCJKmonofont{FangSong}
      \setCJKfamilyfont{zhsong}{SimSun}[BoldFont=SimHei]
      \setCJKfamilyfont{zhhei}{SimHei}[BoldFont=*]
      \setCJKfamilyfont{zhfs}{FangSong}
      \setCJKfamilyfont{zhkai}{KaiTi}
      \newfontfamily\timesfont{Times New Roman}
    }{
      % Linux / 其他：尝试通用名称
      \setCJKmainfont{Noto Serif CJK SC}[BoldFont=*,BoldFeatures={FakeBold=4}]
      \setCJKsansfont{Noto Sans CJK SC}[BoldFont=*]
      \setCJKmonofont{Noto Sans Mono CJK SC}
      \setCJKfamilyfont{zhsong}{Noto Serif CJK SC}[BoldFont=*,BoldFeatures={FakeBold=4}]
      \setCJKfamilyfont{zhhei}{Noto Sans CJK SC}[BoldFont=*]
      \setCJKfamilyfont{zhfs}{Noto Sans Mono CJK SC}
      \setCJKfamilyfont{zhkai}{Noto Serif CJK SC}[BoldFont=*,BoldFeatures={FakeBold=4}]
      \newfontfamily\timesfont{Times New Roman}
    }
  }
}
\newcommand{\songti}{\CJKfamily{zhsong}}
\newcommand{\heiti}{\CJKfamily{zhhei}}
\newcommand{\fangsong}{\CJKfamily{zhfs}}
\newcommand{\kaishu}{\CJKfamily{zhkai}}

% 英文字体
\IfFontExistsTF{Times}{
  \setmainfont{Times}
}{
  \setmainfont{Times New Roman}
}
\setsansfont{Arial}
\setmonofont{Courier New}

% ---------- 正文行距与缩进 ----------
\setlength{\baselineskip}{20pt}
\setlength{\parskip}{0pt}
\setlength{\parindent}{24pt}

\AtBeginDocument{%
  \setlength{\abovedisplayskip}{4pt plus 2pt minus 2pt}%
  \setlength{\belowdisplayskip}{4pt plus 2pt minus 2pt}%
  \setlength{\abovedisplayshortskip}{4pt plus 2pt minus 2pt}%
  \setlength{\belowdisplayshortskip}{4pt plus 2pt minus 2pt}%
}

\DeclareCaptionFont{shnucap}{\zihao{-5}}
\captionsetup{font=shnucap,skip=8pt}
\captionsetup[subfigure]{font=shnucap}

\ctexset{
  secnumdepth    = 4,
  tocdepth       = 3,
  punct           = quanjiao,
  space           = auto,
  autoindent      = true,
}

% ---------- 标题格式 ----------
\titleformat{\section}
  {\centering\heiti\zihao{3}\bfseries\linespread{2}\selectfont}
  {\sffamily\thesection}{1em}{}
\titlespacing*{\section}{0pt}{0pt}{0pt}

\titleformat{\subsection}
  {\heiti\zihao{-3}\bfseries\linespread{1.5}\selectfont}
  {\sffamily\thesubsection}{1em}{}
\titlespacing*{\subsection}{0pt}{0pt}{0pt}

\titleformat{\subsubsection}
  {\heiti\zihao{4}\bfseries\linespread{1.5}\selectfont}
  {\sffamily\thesubsubsection}{1em}{}
\titlespacing*{\subsubsection}{\parindent}{0pt}{0pt}

\titleformat{\paragraph}
  {\heiti\zihao{-4}\bfseries\selectfont\setlength{\baselineskip}{20pt}}
  {\sffamily\theparagraph}{1em}{}
\titlespacing*{\paragraph}{\parindent}{0pt}{0pt}

% ---------- 目录格式 ----------
\renewcommand{\contentsname}{目\quad 录}

% 使用 LaTeX hook 在 \begin{document} 末尾最后覆盖 \tableofcontents
\AddToHook{begindocument/end}{%
  \renewcommand{\tableofcontents}{%
    \newpage
    \vspace*{1cm}
    \centerline{\heiti\zihao{3}\bfseries 目\quad 录}
    \vspace{28pt}
    \setlength{\baselineskip}{20pt}%
    \setlength{\parskip}{0pt}%
    \@starttoc{toc}%
  }%
}

% 目录字体：宋体小四，不加粗
\renewcommand{\cftsecfont}{\songti\zihao{-4}}
\renewcommand{\cftsecpagefont}{\songti\zihao{-4}}
\setlength{\cftsecindent}{10.5pt}
\setlength{\cftsecnumwidth}{12pt}

\renewcommand{\cftsubsecfont}{\songti\zihao{-4}}
\renewcommand{\cftsubsecpagefont}{\songti\zihao{-4}}
\setlength{\cftsubsecindent}{21pt}
\setlength{\cftsubsecnumwidth}{18pt}

\renewcommand{\cftsubsubsecfont}{\songti\zihao{-4}}
\renewcommand{\cftsubsubsecpagefont}{\songti\zihao{-4}}
\setlength{\cftsubsubsecindent}{31.5pt}
\setlength{\cftsubsubsecnumwidth}{18pt}

% 点线前导符：更密（默认 4.5，越小越密）
\renewcommand{\cftdotsep}{1.5}
\renewcommand{\cftsecdotsep}{\cftdotsep}
\renewcommand{\cftsubsecdotsep}{\cftdotsep}
\renewcommand{\cftsubsubsecdotsep}{\cftdotsep}
\renewcommand{\cftsecleader}{\cftdotfill{\cftsecdotsep}}
\renewcommand{\cftsubsecleader}{\cftdotfill{\cftsubsecdotsep}}
\renewcommand{\cftsubsubsecleader}{\cftdotfill{\cftsubsubsecdotsep}}

% 取消 toc 条目之间的额外弹性间距
\renewcommand{\cftsecafterpnum}{}
\renewcommand{\cftsubsecafterpnum}{}
\renewcommand{\cftsubsubsecafterpnum}{}
\setlength{\cftbeforesecskip}{0pt}
\setlength{\cftbeforesubsecskip}{0pt}
\setlength{\cftbeforesubsubsecskip}{0pt}

% ---------- 页眉页脚 ----------
\pagestyle{fancy}
\fancyhf{}
\fancyfoot[C]{\zihao{-5}\thepage}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0pt}

% ---------- 参考文献格式 ----------
% 使用 biblatex-gb7714-2015 宏包，符合中国国家标准 GB/T 7714-2015
% 参考文献字体：仿宋体，五号（10.5pt），1.5 倍行距
\setlength{\bibitemsep}{0pt}
\setlength{\bibhang}{21pt}
\AtBeginBibliography{%
  \fangsong\zihao{5}%
  \setlength{\baselineskip}{15.75pt}%
}

% ---------- 附录格式 ----------
\newenvironment{appendixcontent}{%
  \fangsong\zihao{5}\setlength{\baselineskip}{15.75pt}%
  \setlength{\parindent}{21pt}
}{}

% ---------- 内部存储变量 ----------
\makeatletter
\newcommand{\shnu@title}{}
\newcommand{\shnu@etitle}{}
\newcommand{\shnu@college}{}
\newcommand{\shnu@major}{}
\newcommand{\shnu@author}{}
\newcommand{\shnu@studentid}{}
\newcommand{\shnu@advisor}{}
\newcommand{\shnu@year}{}
\newcommand{\shnu@month}{}
\newcommand{\shnu@logo}{assets/logo.png}

% ---------- 用户接口 ----------
\renewcommand{\title}[1]{\gdef\shnu@title{#1}\gdef\@title{#1}}
\newcommand{\etitle}[1]{\gdef\shnu@etitle{#1}}
\newcommand{\college}[1]{\gdef\shnu@college{#1}}
\newcommand{\major}[1]{\gdef\shnu@major{#1}}
\renewcommand{\author}[1]{\gdef\shnu@author{#1}\gdef\@author{#1}}
\newcommand{\studentid}[1]{\gdef\shnu@studentid{#1}}
\newcommand{\advisor}[1]{\gdef\shnu@advisor{#1}}
\newcommand{\thesisdate}[2]{\gdef\shnu@year{#1}\gdef\shnu@month{#2}}
\newcommand{\logo}[1]{\gdef\shnu@logo{#1}}

% ---------- 封面 ----------
\newcommand{\makecover}{
  \thispagestyle{empty}
  \begin{titlepage}
    \centering
    % 学校模板的基线间距为 15.6pt

    % 学校 LOGO
    \vspace{47.2pt}
    \includegraphics[height=55.14pt]{\shnu@logo}

    % 大标题
    \vspace{31.2pt}
    {\heiti\fontsize{28pt}{28pt}\selectfont\bfseries
     本\hspace{0.5em}科\hspace{0.5em}毕\hspace{0.5em}业\hspace{0.5em}论\hspace{0.5em}文（设\hspace{0.5em}计）
    \par}

    % 题目
    \vspace{93.6pt}
    {\heiti\zihao{-3}
     \noindent
     \begin{minipage}[t][96pt][t]{\textwidth}
       \begin{tabularx}{\textwidth}{@{}p{7em} @{}X@{}}
         \makebox[7em][r]{题目（中文）：} &
         \shnu@title \\
         \cline{2-2}
         \multicolumn{2}{@{}l@{}}{\vspace{2pt}}\\
         \makebox[7em][r]{（英文）：} &
         \shnu@etitle \\
         \cline{2-2}
       \end{tabularx}
     \end{minipage}
    }

    % 信息栏
    \vspace{58pt}
    {\renewcommand{\arraystretch}{2.5}
     \songti\zihao{4}
     \hspace{30pt}%
     \begin{tabular}{r @{\hspace{0em}} l}
       学\hspace{2em}院 &
         \underline{\makebox[9cm]{\shnu@college}} \\
       年级专业 &
         \underline{\makebox[9cm]{\shnu@major}} \\
       学生姓名 &
         \underline{\makebox[9cm]{\shnu@author}} \\
       学\hspace{2em}号 &
         \underline{\makebox[9cm]{\shnu@studentid}} \\
       指导教师 &
         \underline{\makebox[9cm]{\shnu@advisor}} \\
     \end{tabular}
    }

    % 完成日期
    \vspace{101.4pt}
    {\songti\zihao{3}\bfseries
     完\hspace{0.5em}成\hspace{0.5em}日\hspace{0.5em}期%
     \hspace{2em}%
     {\songti\zihao{4} \shnu@year \kern0.1em%
      {\songti\zihao{3}\bfseries 年\kern0.1em%
      \songti\zihao{4} \shnu@month\kern0.1em%
      \songti\zihao{3}\bfseries 月}}\hfill
    }\par

  \end{titlepage}
}

% ---------- 诚信声明 ----------
\newcommand{\makedeclaration}{
  \newpage
  \pagenumbering{Roman}
  \setcounter{page}{1}
  \setstretch{1.0}
  \setlength{\parindent}{0pt}

  \vspace{22pt}

  {\centering
   {\songti\zihao{-2}\bfseries 上海师范大学本科毕业论文（设计）}\par\vspace{13.2pt}
   {\songti\zihao{-2}\bfseries 诚信声明}\par
  }
  \vspace{46.8pt}

  \setlength{\parindent}{28pt}%
  \songti\zihao{4}
  \setlength{\baselineskip}{31.2pt}

  本人郑重声明：所呈交的毕业论文（设计）《%
  \shnu@title\nobreak
  》是本人在指导教师的指导下，进行研究工作所取得的成果。对本文的研究做出重要贡献的个人和集体，均已在文中以明确方式注明。本论文（设计）不包含任何其他个人或集体已经发表或撰写过的作品成果。所用软件工具（含AI工具）在本论文（设计）中仅用于辅助性工作，论文核心观点、研究结论及原创性内容均由本人独立完成，未通过软件工具生成论文主体内容或伪造研究数据。\par

  本人完全意识到本声明应承担的法律责任。\par

  \vspace{3cm}

  \begin{flushright}
    \setlength{\baselineskip}{22pt}
    \songti\zihao{4}
    作者签名：\makebox[12em]{}\\[0.5cm]
    日期：\hspace{1.5em}年\hspace{1.5em}月\hspace{1.5em}日
  \end{flushright}
}

% ---------- 中文摘要 ----------
\newcommand{\cnabstracttitle}{%
  {
    \newpage
    \vspace*{1cm}
    {\centering\heiti\zihao{3} 摘要\par}
    \vspace{0.5cm}
  }
}

\newenvironment{cnabstract}{%
  \cnabstracttitle
  \songti\zihao{-4}
  \setlength{\parindent}{24pt}
  \setlength{\baselineskip}{20pt}
  \setlength{\parskip}{0pt}
}{%
  \par
}

\newcommand{\cnkeywords}[1]{%
  \setlength{\parskip}{0pt}%
  \setlength{\parindent}{28pt}
  {\heiti\zihao{4} 关键词：}%
  {\songti\zihao{-4} #1}%
  \par
}

% ---------- 英文摘要 ----------
\newcommand{\enabstracttitle}{%
  \newpage
  \vspace*{1cm}
  {\centering\heiti\zihao{3} Abstract\par}
  \vspace{0.5cm}
}

\newenvironment{enabstract}{%
  \enabstracttitle
  \timesfont\zihao{4}
  \setlength{\parindent}{24pt}
  \setlength{\baselineskip}{20pt}
  \setlength{\parskip}{0pt}
}{%
  \par
}

\newcommand{\enkeywords}[1]{%
  \setlength{\parskip}{0pt}%
  \setlength{\parindent}{28pt}
  {\heiti\zihao{4}\bfseries Keywords: }%
  {\timesfont\zihao{4} #1}%
  \par
}

% ---------- 正文表格字号 ----------
% 使用方法：在正文开始处调用 \settablesize 将表格字体设为五号
% 仅影响调用后的表格，不影响封面页
\RequirePackage{etoolbox}
\newcommand{\settablesize}{\AtBeginEnvironment{tabular}{\zihao{5}}}
\makeatother
