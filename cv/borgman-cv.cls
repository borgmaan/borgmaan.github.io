%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% borgman-cv.cls — Classic Monochrome Academic & Executive CV Class
% Strict pdfLaTeX compatible (BasicTeX / TeX Live / Overleaf)
%
% Typography:
%   - Body serif:   URW Nimbus Roman / Times (ptm) with microtype protrusion
%   - Display/meta: Raleway (tabular lining figures) for crisp hierarchy
%   - Monospace:    Latin Modern Typewriter (lmtt) for package/tool identifiers
%
% Design principles:
%   - Pure monochrome neutral palette (black ink + calibrated neutral grays)
%   - Clear multi-role organization grouping with total tenure + nested roles
%   - Page-break safe (zero fragile floats/boxes; built-in orphan protection)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{borgman-cv}[2026/11/28 v1.0 Classic Monochrome Academic & Executive CV]

\RequirePackage{fix-cm}
\LoadClass[10pt,letterpaper]{article}

%-------------------------------------------------------------------------------
% Core Packages (all standard in BasicTeX / TeX Live / Overleaf)
%-------------------------------------------------------------------------------
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage[
  left=0.54in,
  right=0.54in,
  top=0.46in,
  bottom=0.52in,
  footskip=0.28in
]{geometry}

% Typography: Times/Nimbus Roman body + Raleway display/UI (T1 direct) + Latin Modern mono
\RequirePackage{times}
\newcommand*{\Raleway@scale}{0.90}
\IfFileExists{T1Raleway-TLF.fd}{%
  \renewcommand{\sfdefault}{Raleway-TLF}%
}{%
  \renewcommand{\sfdefault}{Raleway-LF}%
}
\renewcommand{\ttdefault}{lmtt}
\RequirePackage[protrusion=true,expansion=true,tracking=true]{microtype}

\RequirePackage{xcolor}
\RequirePackage{enumitem}
\RequirePackage{tabularx}
\RequirePackage{fancyhdr}
\RequirePackage{ifthen}
\RequirePackage{etoolbox}
\RequirePackage{calc}
\RequirePackage[hidelinks,pdfusetitle]{hyperref}

%-------------------------------------------------------------------------------
% High-Contrast Monochrome Neutral Palette (executive print & screen readability)
%-------------------------------------------------------------------------------
\definecolor{cvink}{HTML}{0D0D0D}       % Primary headings, titles, strong ink
\definecolor{cvbody}{HTML}{181818}      % Body prose (crisp dark charcoal)
\definecolor{cvmuted}{HTML}{454545}     % Dates, locations, secondary metadata
\definecolor{cvsubtle}{HTML}{585858}    % Running footer, citation IDs
\definecolor{cvart}{HTML}{9E9E9E}       % Whisper-subtle ASCII masthead & colophon motifs
\definecolor{cvrule}{HTML}{B0B0B0}      % Section hairline rules
\definecolor{cvsubrule}{HTML}{D4D4D4}   % Company underline hairlines

%-------------------------------------------------------------------------------
% Global Layout & Typography Tuning
%-------------------------------------------------------------------------------
\color{cvbody}
\setlength{\parindent}{0pt}
\setlength{\parskip}{0pt}
\linespread{1.05}
\raggedbottom
\widowpenalty=10000
\clubpenalty=10000

% Semantic monospace style for packages/tools (optically matched to 10pt body)
\newcommand{\cvcode}[1]{{\fontsize{9.2}{11}\ttfamily #1}}

% Dependency-free orphan/widow guard (equivalent to \needspace)
\newcommand{\cvneedspace}[1]{%
  \par\penalty-100%
  \begingroup
    \dimen@\pagegoal
    \advance\dimen@-\pagetotal
    \ifdim\dimen@<#1\relax
      \ifdim\dimen@>\z@
        \vfil\break
      \fi
    \fi
  \endgroup
}

%-------------------------------------------------------------------------------
% Running Header & Footer (Page 1 clean; Pages 2+ minimalist page counter only)
%-------------------------------------------------------------------------------
\AtEndDocument{\label{cv:lastpage}}

\fancypagestyle{cvfirst}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

\fancypagestyle{cvsubsequent}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0.35pt}%
  \renewcommand{\footrule}{{\color{cvsubrule}\hrule width\headwidth height\footrulewidth\vskip 4pt}}%
  \fancyfoot[R]{{\ttfamily\fontsize{8.4}{9.8}\selectfont\color{cvsubtle}Page \thepage\ of \pageref*{cv:lastpage}}}%
}

\pagestyle{cvsubsequent}

% Semantic tabular monospace date styles (high-contrast right rail)
\newcommand{\cvdate}[1]{{\ttfamily\fontsize{8.6}{10.5}\selectfont\color{cvmuted}#1}}
\newcommand{\cvdatebold}[1]{{\ttfamily\bfseries\fontsize{8.7}{10.5}\selectfont\color{cvink}#1}}

%-------------------------------------------------------------------------------
% Native Zero-Dependency Vector Icons (pdfTeX inline paths; zero external fonts)
%-------------------------------------------------------------------------------
% Location pin
\newcommand{\cviconpin}{%
  \mbox{\raisebox{-0.9pt}{\makebox[6.2pt][l]{\pdfliteral{%
    q 0.271 G 0.64 w 1 J 1 j
    3.0 0.3 m 1.0 2.8 0.7 3.9 0.7 4.8 c 0.7 6.15 1.75 7.1 3.0 7.1 c
    4.25 7.1 5.3 6.15 5.3 4.8 c 5.3 3.9 5.0 2.8 3.0 0.3 c S
    0.271 g 3.0 3.95 m 3.48 3.95 3.85 4.32 3.85 4.8 c 3.85 5.28 3.48 5.65 3.0 5.65 c
    2.52 5.65 2.15 5.28 2.15 4.8 c 2.15 4.32 2.52 3.95 3.0 3.95 c f Q}}}}%
  \hspace{2.6pt}%
}
% Minimal phone device (rounded corners + subtle speaker & home indicator)
\newcommand{\cviconphone}{%
  \mbox{\raisebox{-0.9pt}{\makebox[5.4pt][l]{\pdfliteral{%
    q 0.271 G 0.64 w 1 J 1 j
    1.4 0.3 m 4.0 0.3 l 4.45 0.3 4.8 0.65 4.8 1.1 c
    4.8 6.3 l 4.8 6.75 4.45 7.1 4.0 7.1 c
    1.4 7.1 l 0.95 7.1 0.6 6.75 0.6 6.3 c
    0.6 1.1 l 0.6 0.65 0.95 0.3 1.4 0.3 c S
    2.2 6.15 m 3.2 6.15 l S
    2.1 1.25 m 3.3 1.25 l S Q}}}}%
  \hspace{2.8pt}%
}
% Envelope / email (rounded corners + clean flap)
\newcommand{\cviconmail}{%
  \mbox{\raisebox{-0.7pt}{\makebox[8.2pt][l]{\pdfliteral{%
    q 0.271 G 0.64 w 1 J 1 j
    1.0 0.8 m 7.2 0.8 l 7.55 0.8 7.8 1.05 7.8 1.4 c
    7.8 5.6 l 7.8 5.95 7.55 6.2 7.2 6.2 c
    1.0 6.2 l 0.65 6.2 0.4 5.95 0.4 5.6 c
    0.4 1.4 l 0.4 1.05 0.65 0.8 1.0 0.8 c S
    0.7 5.8 m 4.1 3.15 l 7.5 5.8 l S Q}}}}%
  \hspace{3.2pt}%
}
% ORCID circular iD badge (zero-width \rlap circle + optically centered iD)
\newcommand{\cviconorcid}{%
  \mbox{\raisebox{-1.0pt}{%
    \makebox[7.8pt][l]{%
      \rlap{\pdfliteral{q 0.271 G 0.64 w 0.1 3.7 m 0.1 5.75 1.75 7.4 3.8 7.4 c 5.85 7.4 7.5 5.75 7.5 3.7 c 7.5 1.65 5.85 0.0 3.8 0.0 c 1.75 0.0 0.1 1.65 0.1 3.7 c S Q}}%
      \makebox[7.6pt][c]{\raisebox{2.0pt}{\sffamily\bfseries\fontsize{4.9}{4.9}\selectfont\color{cvmuted}iD}}%
    }%
  }}%
  \hspace{3.2pt}%
}
% Git branch icon (3 nodes + vertical stem + clean branch curve)
\newcommand{\cvicongit}{%
  \mbox{\raisebox{-0.9pt}{\makebox[6.6pt][l]{\pdfliteral{%
    q 0.271 G 0.64 w 1 J 1 j
    1.6 2.3 m 1.6 5.1 l S
    1.6 2.3 m 1.6 3.75 5.2 3.55 5.2 5.1 c S
    1.6 0.5 m 2.1 0.5 2.5 0.9 2.5 1.4 c 2.5 1.9 2.1 2.3 1.6 2.3 c 1.1 2.3 0.7 1.9 0.7 1.4 c 0.7 0.9 1.1 0.5 1.6 0.5 c S
    1.6 5.1 m 2.1 5.1 2.5 5.5 2.5 6.0 c 2.5 6.5 2.1 6.9 1.6 6.9 c 1.1 6.9 0.7 6.5 0.7 6.0 c 0.7 5.5 1.1 5.1 1.6 5.1 c S
    5.2 5.1 m 5.7 5.1 6.1 5.5 6.1 6.0 c 6.1 6.5 5.7 6.9 5.2 6.9 c 4.7 6.9 4.3 6.5 4.3 6.0 c 4.3 5.5 4.7 5.1 5.2 5.1 c S Q}}}}%
  \hspace{3.1pt}%
}
% LinkedIn minimalist rounded-square badge (zero-width \rlap frame + centered in)
\newcommand{\cviconlinkedin}{%
  \mbox{\raisebox{-1.0pt}{%
    \makebox[7.8pt][l]{%
      \rlap{\pdfliteral{%
        q 0.271 G 0.64 w 1 J 1 j
        1.3 0.3 m 6.3 0.3 l 6.85 0.3 7.3 0.75 7.3 1.3 c
        7.3 6.3 l 7.3 6.85 6.85 7.3 6.3 7.3 c
        1.3 7.3 l 0.75 7.3 0.3 6.85 0.3 6.3 c
        0.3 1.3 l 0.3 0.75 0.75 0.3 1.3 0.3 c S Q}}%
      \makebox[7.6pt][c]{\raisebox{2.1pt}{\sffamily\bfseries\fontsize{5.0}{5.0}\selectfont\color{cvmuted}in}}%
    }%
  }}%
  \hspace{3.1pt}%
}

%-------------------------------------------------------------------------------
% Subtle ASCII Motifs (Opening Gaussian density + Closing Topographic & Compass)
%-------------------------------------------------------------------------------
\newif\ifcvshowart
\cvshowarttrue

\newcommand{\cvheaderart}{%
  \ifcvshowart
    \begingroup
      \ttfamily\fontsize{5.6}{6.5}\selectfont\color{cvart}%
      \renewcommand{\arraystretch}{1.0}%
      \begin{tabular}[b]{@{}l@{}}%
        \ \ \ \ \ \ \ \ \ \ \_.-.\_\ \ \ \ \ \ \ \ \ \ \\%
        \ \ \ \ \ \ \ \ .'\ \ :\ \ '.\ \ \ \ \ \ \ \ \\%
        \ \ \ \ \ \ .'\ \ \ \ :\ \ \ \ '.\ \ \ \ \ \ \\%
        {-}{-}{-}..'{-}{-}{-}+{-}{-}:{-}{-}+{-}{-}{-}'..{-}{-}{-}%
      \end{tabular}%
    \endgroup
  \fi
}

\newcommand{\cvmapcolophon}{%
  \ifcvshowart
    \vfill
    \begingroup
      \hfill
      \ttfamily\fontsize{5.6}{6.5}\selectfont\color{cvart}%
      \renewcommand{\arraystretch}{1.0}%
      \begin{tabular}[b]{@{}l@{}}%
        \ \ \ \ \ .{-}{-}{-}{-}{-}.\ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ N\ \ \ \\%
        \ \ .-'\ .{-}{-}{-}.\ '{-}{-}{-}{-}{-}{-}.\ \ \ \ \ \ \ \ \ \ \textbar\ \ \ \\%
        \ (\ \ \ (\ \ +\ \ )\ \ .-.\ \ \ )\ \ \ \ \ \ W{-}{-}+{-}{-}E\\%
        \ \ '-.\ '{-}{-}{-}'\ \ \ '-'\ .'\ \ \ \ \ \ \ \ \ \ \textbar\ \ \ \\%
        \ \ \ \ \ '{-}{-}{-}{-}{-}{-}{-}{-}{-}{-}{-}'\ \ \ \ \ \ \ \ \ \ \ \ S\ \ \ %
      \end{tabular}%
      \par\vspace{2pt}%
    \endgroup
  \fi
}

%-------------------------------------------------------------------------------
% Header Metadata Commands
%-------------------------------------------------------------------------------
\def\@cvname{}
\def\@cvcred{}
\def\@cvsubtitle{}
\def\@cvlocation{}
\def\@cvcoords{}
\def\@cvphone{}
\def\@cvemail{}
\def\@cvorcid{}
\def\@cvgithub{}
\def\@cvlinkedin{}

\newcommand{\cvname}[2][]{%
  \def\@cvname{#2}%
  \def\@cvcred{#1}%
  \hypersetup{pdfauthor={#2},pdftitle={#2 - Curriculum Vitae}}%
}
\newcommand{\cvsubtitle}[1]{\def\@cvsubtitle{#1}}
\newcommand{\cvlocation}[1]{\def\@cvlocation{#1}}
\newcommand{\cvcoords}[1]{\def\@cvcoords{#1}}
\newcommand{\cvphone}[1]{\def\@cvphone{#1}}
\newcommand{\cvemail}[1]{\def\@cvemail{#1}}
\newcommand{\cvorcid}[1]{\def\@cvorcid{#1}}
\newcommand{\cvgithub}[1]{\def\@cvgithub{#1}}
\newcommand{\cvlinkedin}[1]{\def\@cvlinkedin{#1}}

\newcommand{\cvsep}{{\color{cvmuted}\hspace{0.5em}{\rmfamily\textperiodcentered}\hspace{0.5em}}}
\newcommand{\cvmonosep}{{\color{cvrule}\hspace{0.75em}{\rmfamily\textbar}\hspace{0.75em}}}

\newcommand{\makecvheader}{%
  \thispagestyle{cvfirst}%
  \begingroup
    % Masthead row: Name + subtitle on left, whisper-subtle ASCII Gaussian emblem on right
    \noindent
    \begin{minipage}[b]{\dimexpr\linewidth-1.18in\relax}%
      {\sffamily\bfseries\fontsize{20.5}{23}\selectfont\color{cvink}\textls[35]{\@cvname}}%
      \ifx\@cvcred\@empty\else
        {\sffamily\mdseries\fontsize{12.5}{14.5}\selectfont\color{cvmuted},\hspace{0.25em}\@cvcred}%
      \fi
      \par
      \ifx\@cvsubtitle\@empty\else
        \vspace{2.5pt}%
        {\sffamily\fontsize{9.1}{11.0}\selectfont\color{cvmuted}\@cvsubtitle}%
      \fi
    \end{minipage}%
    \hfill
    \cvheaderart
    \par
    % Crisp two-tier rule under masthead
    \vspace{5.0pt}%
    {\color{cvink}\hrule height 1.25pt}%
    \vspace{1.2pt}%
    {\color{cvrule}\hrule height 0.35pt}%
    \vspace{4.5pt}%
    % Two-tier readable monospace coordinate strip with crisp inline vector icons
    {\ttfamily\fontsize{8.5}{10.6}\selectfont\color{cvbody}%
      \noindent
      \ifx\@cvlocation\@empty\else\cviconpin\@cvlocation\ifx\@cvcoords\@empty\else\ {\color{cvsubtle}(\@cvcoords)}\fi\fi
      \ifx\@cvphone\@empty\else\cvmonosep\cviconphone\@cvphone\fi
      \ifx\@cvemail\@empty\else\cvmonosep\cviconmail\href{mailto:\@cvemail}{\@cvemail}\fi
      \par\vspace{2.2pt}%
      \noindent
      \ifx\@cvorcid\@empty\else\cviconorcid\href{https://orcid.org/\@cvorcid}{orcid.org/\@cvorcid}\fi
      \ifx\@cvgithub\@empty\else\cvmonosep\cvicongit\href{https://github.com/\@cvgithub}{github.com/\@cvgithub}\fi
      \ifx\@cvlinkedin\@empty\else\cvmonosep\cviconlinkedin\href{https://linkedin.com/in/\@cvlinkedin}{linkedin.com/in/\@cvlinkedin}\fi
    }%
    \par
  \endgroup
  \vspace{4pt}%
}

%-------------------------------------------------------------------------------
% Section Heading (numbered monospace index + orphan-proof needspace)
%-------------------------------------------------------------------------------
\newcounter{cvsec}
\newcommand{\cvsecnum}{\ifnum\value{cvsec}<10 0\fi\arabic{cvsec}}

\newcommand{\cvsection}[1]{%
  \cvneedspace{7\baselineskip}%
  \stepcounter{cvsec}%
  \vspace{6.5pt}%
  \begingroup
    \noindent{\ttfamily\fontsize{8.9}{10.6}\selectfont\color{cvmuted}\cvsecnum}%
    \hspace{0.55em}%
    {\sffamily\bfseries\fontsize{9.0}{10.6}\selectfont\color{cvink}\textls[110]{\MakeUppercase{#1}}}%
    \par\nobreak
    \vspace{1.8pt}\nobreak
    \noindent{\color{cvink}\rule{1.75em}{1.35pt}}{\color{cvrule}\leaders\hrule height 0.45pt\hfill\kern0pt}%
    \par\nobreak
  \endgroup
  \vspace{4.2pt}\nobreak
  \@afterheading
}

%-------------------------------------------------------------------------------
% Education Entry
%   \cveducation{Institution}{Location}{Degree & Focus}{Dates}{Details line}
%-------------------------------------------------------------------------------
\newcommand{\cveducation}[5]{%
  \cvneedspace{3\baselineskip}%
  \noindent{\sffamily\bfseries\fontsize{10.0}{11.8}\selectfont\color{cvink}#1}%
  \ifthenelse{\equal{#2}{}}{}{{\sffamily\fontsize{8.8}{10.8}\selectfont\color{cvmuted}\hspace{0.45em}{\rmfamily\textperiodcentered}\hspace{0.45em}#2}}%
  \hfill\cvdate{#4}%
  \par\nopagebreak
  \vspace{1pt}%
  \noindent{\bfseries\fontsize{9.9}{11.8}\selectfont\color{cvbody}#3}%
  \ifthenelse{\equal{#5}{}}{}{\hspace{0.45em}{\color{cvrule}\textbar}\hspace{0.45em}{\fontsize{9.6}{11.8}\selectfont\color{cvmuted}#5}}%
  \par\vspace{3.8pt}%
}

%-------------------------------------------------------------------------------
% Company / Organization Container (emphasizes multi-role tenure & continuity)
%   \begin{cvcompany}{Company Name}{Location}{Total Dates}{Total Duration}
%     ... \begin{cvrole} ... or \cvroleline + \begin{cvbullets} ...
%   \end{cvcompany}
%-------------------------------------------------------------------------------
\newenvironment{cvcompany}[4]{%
  \cvneedspace{6\baselineskip}%
  \vspace{1.2pt}%
  \noindent{\color{cvink}\rule[-1.4pt]{2.5pt}{9.8pt}}\hspace{0.55em}%
  {\sffamily\bfseries\fontsize{10.4}{12.2}\selectfont\color{cvink}#1}%
  \ifthenelse{\equal{#2}{}}{}{{\sffamily\fontsize{8.8}{10.8}\selectfont\color{cvmuted}\hspace{0.5em}{\rmfamily\textperiodcentered}\hspace{0.5em}#2}}%
  \hfill
  \cvdatebold{#3}%
  \ifthenelse{\equal{#4}{}}{}{{\hspace{0.4em}\cvdate{(#4)}}}%
  \par\nopagebreak
  \vspace{1.6pt}\nopagebreak
  {\color{cvsubrule}\hrule height 0.4pt}%
  \par\nopagebreak
  \vspace{3.4pt}\nopagebreak
}{%
  \vspace{2.8pt}%
}

%-------------------------------------------------------------------------------
% Individual Role inside a Company (with its own bullet list)
%   \begin{cvrole}{Job Title}{Team / Division (optional)}{Role Dates}
%     \item ...
%   \end{cvrole}
%-------------------------------------------------------------------------------
\newcommand{\cvroleheader}[3]{%
  \cvneedspace{3.5\baselineskip}%
  \noindent\hspace{0.80em}%
  {\color{cvmuted}\rule[1.7pt]{3pt}{3pt}}\hspace{0.55em}%
  {\bfseries\fontsize{10.0}{11.9}\selectfont\color{cvink}#1}%
  \ifthenelse{\equal{#2}{}}{}{{\hspace{0.45em}\color{cvmuted}\textemdash\hspace{0.45em}\itshape\fontsize{9.5}{11.5}\selectfont #2}}%
  \hfill
  \cvdate{#3}%
  \par\nopagebreak
}

% Single stacked role line (for promotions sharing one bullet block, e.g. BMS/Cytel, VARI)
\newcommand{\cvroleline}[3]{%
  \noindent\hspace{0.80em}%
  {\color{cvmuted}\rule[1.7pt]{3pt}{3pt}}\hspace{0.55em}%
  {\bfseries\fontsize{10.0}{11.9}\selectfont\color{cvink}#1}%
  \ifthenelse{\equal{#2}{}}{}{{\hspace{0.45em}\color{cvmuted}\textemdash\hspace{0.45em}\itshape\fontsize{9.4}{11.4}\selectfont #2}}%
  \hfill
  \cvdate{#3}%
  \par\nopagebreak
  \vspace{1.2pt}\nopagebreak
}

% Optional italicized continuity / context note directly under stacked roles
\newcommand{\cvrolenote}[1]{%
  \vspace{0.3pt}\nopagebreak
  \noindent\hspace{1.80em}\parbox[t]{\dimexpr\linewidth-1.80em\relax}{%
    \itshape\fontsize{9.3}{11.2}\selectfont\color{cvmuted}#1%
  }%
  \par\nopagebreak
  \vspace{1.4pt}\nopagebreak
}

% Clean, readable, well-proportioned bullet list aligned under role text
\newenvironment{cvbullets}{%
  \begin{itemize}[
    leftmargin=2.3em,
    labelwidth=0.6em,
    labelsep=0.45em,
    topsep=1.5pt,
    partopsep=0pt,
    itemsep=1.4pt,
    parsep=0pt,
    label={\raisebox{0.12ex}{\fontsize{7.2}{7.2}\selectfont\color{cvmuted}\textbullet}}
  ]%
  \fontsize{9.95}{11.6}\selectfont
}{%
  \end{itemize}%
  \vspace{2.4pt}%
}

\newenvironment{cvrole}[3]{%
  \cvroleheader{#1}{#2}{#3}%
  \begin{cvbullets}%
}{%
  \end{cvbullets}%
}

%-------------------------------------------------------------------------------
% Compact Entry (for Consulting, Teaching, Speaking, Service)
%   \begin{cvitem}{Title / Organization}{Role or Context}{Dates}
%     \item ...
%   \end{cvitem}
%-------------------------------------------------------------------------------
\newenvironment{cvitem}[3]{%
  \cvneedspace{3.5\baselineskip}%
  \noindent{\sffamily\bfseries\fontsize{9.8}{11.6}\selectfont\color{cvink}#1}%
  \ifthenelse{\equal{#2}{}}{}{{\hspace{0.45em}\color{cvmuted}\textemdash\hspace{0.45em}\itshape\fontsize{9.4}{11.4}\selectfont #2}}%
  \hfill\cvdate{#3}%
  \par\nopagebreak
  \begin{itemize}[
    leftmargin=1.4em,
    labelwidth=0.6em,
    labelsep=0.45em,
    topsep=1.4pt,
    partopsep=0pt,
    itemsep=1.3pt,
    parsep=0pt,
    label={\raisebox{0.12ex}{\fontsize{7.2}{7.2}\selectfont\color{cvmuted}\textbullet}}
  ]%
  \fontsize{9.85}{11.5}\selectfont
}{%
  \end{itemize}%
  \vspace{2.5pt}%
}

% Single-line compact entry (for Honors, Service, Affiliations without bullets)
\newcommand{\cvline}[3]{%
  \noindent{\bfseries\fontsize{9.8}{11.6}\selectfont\color{cvink}#1}%
  \ifthenelse{\equal{#2}{}}{}{, {\fontsize{9.8}{11.6}\selectfont\color{cvbody}#2}}%
  \hfill\cvdate{#3}%
  \par\vspace{2.0pt}%
}

%-------------------------------------------------------------------------------
% Peer-Reviewed Publications List (clean hanging indent, monospace IDs)
%-------------------------------------------------------------------------------
\newcommand{\cvpubnum}[1]{\ifnum\value{#1}<10 0\fi\arabic{#1}}
\AddEnumerateCounter{\cvpubnum}{\cvpubnum}{00}

\newenvironment{cvpubs}{%
  \begin{enumerate}[
    leftmargin=2.15em,
    labelwidth=1.65em,
    labelsep=0.5em,
    align=right,
    topsep=1pt,
    partopsep=0pt,
    itemsep=2.6pt,
    parsep=0pt,
    label={\ttfamily\fontsize{8.4}{10.4}\selectfont\color{cvmuted}\cvpubnum*.}
  ]%
  \fontsize{9.3}{11.5}\selectfont
}{%
  \end{enumerate}%
}

\newenvironment{cvproceedings}{%
  \begin{list}{}{%
    \setlength{\leftmargin}{1.5em}%
    \setlength{\itemindent}{-1.5em}%
    \setlength{\labelwidth}{0pt}%
    \setlength{\labelsep}{0pt}%
    \setlength{\topsep}{1pt}%
    \setlength{\partopsep}{0pt}%
    \setlength{\itemsep}{2.6pt}%
    \setlength{\parsep}{0pt}%
  }%
  \fontsize{9.3}{11.5}\selectfont
}{%
  \end{list}%
}

\newcommand{\cvlinkstyle}{\ttfamily\fontsize{8.15}{10.2}\selectfont\color{cvsubtle}\urlstyle{same}}
\g@addto@macro\UrlBreaks{\do\/\do-\do.}
\newcommand{\cvdoi}[1]{{\cvlinkstyle\href{https://doi.org/#1}{doi:\nolinkurl{#1}}}}
\newcommand{\cvpmid}[1]{{\cvlinkstyle\href{https://pubmed.ncbi.nlm.nih.gov/#1/}{PMID:#1}}}
\newcommand{\cvpmcid}[1]{{\cvlinkstyle\href{https://pmc.ncbi.nlm.nih.gov/articles/#1/}{PMCID:#1}}}

%-------------------------------------------------------------------------------
% Key-Value Table for Technical Competencies & Skills
%-------------------------------------------------------------------------------
\newenvironment{cvskills}{%
  \noindent\tabularx{\linewidth}{@{} >{\sffamily\bfseries\fontsize{8.8}{10.8}\selectfont\color{cvink}}p{1.48in} @{\hspace{0.14in}} >{\raggedright\arraybackslash\fontsize{9.55}{11.4}\selectfont\color{cvbody}}X @{}}%
}{%
  \endtabularx%
}
