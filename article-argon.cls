\ProvidesClass{article-argon}

% -------------------------------- %
% Load package <etoolbox> : Toolbox for class and package
\RequirePackage{etoolbox}
% Load package <xparse> : New way to define command and environment
\RequirePackage{xparse} 

% -------------------------------- %
% Load package <kvoptions> : Process key value options
\RequirePackage{kvoptions}
% Define kvoptions prefix
\SetupKeyvalOptions{family=argon,prefix=argon@}
% Define key
\DeclareStringOption[zh-cn]{language}
\DeclareBoolOption[false]{indent}
% Process key
\ProcessKeyvalOptions{argon}

% -------------------------------- %
% Load document class <ctexart> 
% For language=zh-cn
% a4paper -> Use A4 Paper (Default: US Letter)
\ifdefstring{\argon@language}{zh-cn}%
{%
    \LoadClass[a4paper]{ctexart}%
}{}%

% Load document class <article> 
% For language=en-us
% a4paper -> Use A4 Paper (Default: US Letter)
\ifdefstring{\argon@language}{en-us}%
{%
    \LoadClass[a4paper]{article}%
    % Load package <indentfirst>
    % For indent the first paragraph after section
    \RequirePackage{indentfirst}%
}{}%

% -------------------------------- %
% Font Setting
% For language=zh-cn
\ifdefstring{\argon@language}{zh-cn}%
{%
    \setCJKmainfont[AutoFakeSlant]{Noto Serif CJK SC}%
    \setCJKsansfont[AutoFakeSlant]{Noto Sans CJK SC}%
    \setCJKmonofont[AutoFakeBold,AutoFakeSlant]{FandolFang}%
}{}%

% -------------------------------- %
% Load Package <hyperref> : Hyperlinks for ref/cite/toc
% hidelinks -> Hide box of hyperlinks
\PassOptionsToPackage{hidelinks}{hyperref}
\RequirePackage{hyperref}

% Show number of chapter and section in PDF Outline
\hypersetup{bookmarksnumbered=true}

% Set title and author of PDF
\hypersetup{pdftitle=\@title}
\hypersetup{pdfauthor=\@author}

% -------------------------------- %
% Load Package <geometry> : Set margin of page
\RequirePackage{geometry}

% Set left/right/top/bottom margin of page
\geometry{left=3.0cm,right=3.0cm,top=3.0cm,bottom=3.0cm,footnotesep=0.8cm}

% -------------------------------- %
% Load Package <fancyhdr> : Adjust style of page header and footer
\RequirePackage{fancyhdr}

% \pagestyle in preamble -> Pagestyle for global
% \pagestyle in document -> Pagestyle for current page
% Use \maketitle,\chapter{} will automatically use \pagestyle{plain}
% "fancy" -> Most pages
% "plain" -> Special pages (front page, first page of a chapter)

% Set global page style to "fancy"
\pagestyle{fancy}

% Modify pagestyle "fancy" 
% It is special so no need for \fancypagestyle{fancy}
% ----------------
% Clear the header and footer
\fancyhf{}
% Header Left  -> Chapter name                                       
\lhead{\sffamily\leftmark}
% Header Right -> Section name             
\rhead{\sffamily\rightmark}
% Footer Center -> Page number (looks like -42-)
\cfoot{--\thepage--}
% Define the width of header rule width
\renewcommand{\headrulewidth}{0.4pt}
% Define the width of header region
\setlength{\headheight}{13.0pt}

% Modify pagestyle "plain"
\fancypagestyle{plain}
{
    % Clear the header and footer
    \fancyhf{}
    % Footer Center -> Page number
    \cfoot{--\thepage--}
    % No header rule
    \renewcommand{\headrulewidth}{0.0pt}
}

% -------------------------------- %
% Load Package <footmisc> : Set footnote format
% multiple -> Change continuous footnote mark from "12" to "1,2"
% perpage  -> Numbering will restart from 1 for every new page
\PassOptionsToPackage{multiple,perpage}{footmisc}
\RequirePackage{footmisc}

% Disable indent of footnote
% For indent=false
\ifbool{argon@indent}{}{\setlength{\footnotemargin}{0.0pt}}

% Disable indent of paragraph
% For indent=false
\ifbool{argon@indent}{}{\setlength{\parindent}{0.0pt}}

% -------------------------------- %
% Load package <tocbibind> : Add unnumbered section into toc
% Ensure \tableofcontents,\listoffigures,\listoftables,\bibliography will be in toc
\RequirePackage{tocbibind}

% Set the toc depth to subsection
\setcounter{tocdepth}{2}

% -------------------------------- %
% Add newpage to \maketitle
\NewCommandCopy{\maketitleold}{\maketitle}
\RenewDocumentCommand{\maketitle}{}{\maketitleold\newpage}

% Add newpage to \tableofcontents
% Parskip should be enable after \tableofcontents
% Caution: The redefine of \tableofcontents should be after loading tocbibind
\NewCommandCopy{\tableofcontentsold}{\tableofcontents}
\RenewDocumentCommand{\tableofcontents}{}{\tableofcontentsold\newpage\setlength{\parskip}{6.0pt}}

% -------------------------------- %
% Load package <titlesec> : Modify format of section commands
\RequirePackage{titlesec}

% Set the counter depth to subparagraph
\setcounter{secnumdepth}{5}

% ----------------
% Modify format of section commands

% Format of \section
\titleformat{\section}[block]
{\centering\bfseries\LARGE}
{\thesection}
{1.0em}{}

% Format of \subsection
\titleformat{\subsection}[hang]
{\bfseries\Large}
{\thesubsection}
{1.0em}{}

% Format of \subsubsection
\titleformat{\subsubsection}[hang]
{\bfseries\large}
{\thesubsubsection}
{1.0em}{}

% Format of \paragraph
\renewcommand\theparagraph{\arabic{paragraph}}
\titleformat{\paragraph}[hang]
{\bfseries\normalsize}
{\theparagraph.}
{0.2em}{}

% Format of \subparagraph
\renewcommand\thesubparagraph{\theparagraph.\arabic{subparagraph}}
\titleformat{\subparagraph}[runin]
{\bfseries\normalsize}
{}
{0.0em}{}
\titlespacing*{\subparagraph}{0.0em}{0.0pt}{1.0em}
