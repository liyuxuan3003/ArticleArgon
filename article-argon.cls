\ProvidesClass{article-argon}

% -------------------------------- %
% Load package <etoolbox> : Toolbox for class and package
\RequirePackage{etoolbox}
% Load package <xparse> : New way to define command and environment
\RequirePackage{xparse} 

% -------------------------------- %
% Load document class <ctexbook>
% a4paper -> Use A4 Paper (Default: US Letter)
% raggedbottom -> Allow white space at bottom of page
\LoadClass[a4paper,raggedbottom]{ctexart}

% -------------------------------- %
% Font Setting
\setCJKmainfont[AutoFakeSlant]{Noto Serif CJK SC}
\setCJKsansfont[AutoFakeSlant]{Noto Sans CJK SC}
\setCJKmonofont[AutoFakeBold,AutoFakeSlant]{FandolFang}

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
\setlength{\footnotemargin}{0.0pt}

% -------------------------------- %
% Disable indent of paragraph
\setlength{\parindent}{0.0pt}

% % Define the behaviour after calling \frontmatter
% \NewCommandCopy\frontmatterold\frontmatter
% \RenewDocumentCommand{\frontmatter}{}%
% {%
%     % Whatever \frontmatter used to do
%     \frontmatterold%
%     % Add spaces between pargraphs
%     \setlength{\parskip}{1.0pt}%
%     % Set page number style to upper roman (I,II,III,IV)
%     \pagenumbering{Roman}%
% }%

% % Define the behaviour after calling \mainmatter
% \NewCommandCopy\mainmatterold\mainmatter
% \RenewDocumentCommand{\mainmatter}{}%
% {%
%     % Whatever \mainmatter used to do
%     \mainmatterold%
%     % Add spaces between pargraphs
%     \setlength{\parskip}{6.0pt}%
%     % Set page number style to arabic (1,2,3,4)
%     \pagenumbering{arabic}%
% }%

% -------------------------------- %
% Load package <tocbibind> : Add unnumbered section into toc
% Ensure \tableofcontents,\listoffigures,\listoftables,\bibliography will be in toc
\RequirePackage{tocbibind}

% Set the toc depth to subsection
\setcounter{tocdepth}{2}

% -------------------------------- %
% Load package <titlesec> : Modify format of section commands
\RequirePackage{titlesec}

% Set the counter depth to subparagraph
\setcounter{secnumdepth}{5}

% ----------------
% Modify format of section commands

% % Format of \part
% \titleformat{\part}[display]
% {\raggedright\bfseries\fontsize{40}{60}}
% {\Huge 第\chinese{part}部分\mdseries\hfill\dag\arabic{part}}
% {0.0em}{\vspace{4pt}\titlerule\vspace{8pt}}

% % Format of \chapter
% \titleformat{\chapter}[block]
% {\centering\bfseries\Huge}
% {\IfAppendix{\appendixname\thechapter}{第\chinese{chapter}章}}
% {1.0em}{}

% % Format of \section
% \titleformat{\section}[block]
% {\centering\bfseries\LARGE}
% {\thesection}
% {1.0em}{}

% % Format of \subsection
% \titleformat{\subsection}[hang]
% {\bfseries\Large}
% {\thesubsection}
% {1.0em}{}

% % Format of \subsubsection
% \titleformat{\subsubsection}[hang]
% {\bfseries\large}
% {\thesubsubsection}
% {1.0em}{}

% % Format of \paragraph
% \renewcommand\theparagraph{\arabic{paragraph}}
% \titleformat{\paragraph}[hang]
% {\bfseries\normalsize}
% {\theparagraph.}
% {0.2em}{}

% % Format of \subparagraph
% \renewcommand\thesubparagraph{\theparagraph.\arabic{subparagraph}}
% \titleformat{\subparagraph}[runin]
% {\bfseries\normalsize}
% {}
% {0.0em}{}
% \titlespacing*{\subparagraph}{0.0em}{0.0pt}{1.0em}
