-- LuaSnip snippets for the mypaper class.
-- Install: copy to  ~/.config/nvim/LuaSnip/tex.lua  (for the lua loader)
--   require("luasnip.loaders.from_lua").load({ paths = "~/.config/nvim/LuaSnip" })
-- or `return` is picked up automatically by the from_lua loader.
-- Alternatively, in a normal config:  require("luasnip").add_snippets("tex", dofile("<path>/mypaper_snippets.lua"))

local ls = require("luasnip")
local s, t, i, c, f = ls.snippet, ls.text_node, ls.insert_node, ls.choice_node, ls.function_node
local fmta = require("luasnip.extras.fmt").fmta
local rep = require("luasnip.extras").rep

-- Whole-manuscript skeleton (main.tex), mirrors the original preamble structure.
local paper = s(
  { trig = "paper", dscr = "mypaper main.tex skeleton" },
  fmta(
    [[
\documentclass{mypaper}
\bibfile{<bib>}

\title{<title>}
\author[1*]{<a1>}
\author[1]{<a2>}
\affil[1]{<aff>}
\date{}

\begin{document}
\maketitle
\input{01_Abstract/abstract.tex}
\clearpage
\input{02_Introduction/Introduction.tex}
\input{03_Results/Results.tex}
\input{04_Discussion/Discussions.tex}
%TC:ignore
\input{05_Methods/Methods.tex}
\section*{Acknowledgments}
<ack>
\section*{Author Contributions}
<contrib>
\clearpage
\printbibliography
\clearpage
\input{06_SI/Suplementary.tex}
%TC:endignore
\end{document}
]],
    {
      bib = i(1, "Bibliography.bib"),
      title = i(2, "Title"),
      a1 = i(3, "First Author"),
      a2 = i(4, "Second Author"),
      aff = i(5, "Department, University, Address"),
      ack = i(6),
      contrib = i(7),
    }
  )
)

-- Class options
local docclass = s(
  { trig = "dcl", dscr = "\\documentclass{mypaper} with options" },
  fmta([[\documentclass[<opts>]{mypaper}]], {
    opts = c(1, { t("nolinenumbers"), t("singlespacing"), t("draft"), t("nolinenumbers,singlespacing") }),
  })
)

-- Author / affiliation
local author = s(
  { trig = "au", dscr = "authblk author" },
  fmta([[\author[<aff>]{<name>}]], { aff = i(1, "1"), name = i(2, "Name") })
)
local affil = s(
  { trig = "aff", dscr = "authblk affiliation" },
  fmta([[\affil[<n>]{<text>}]], { n = i(1, "1"), text = i(2, "Department, University, Address") })
)

-- Sections (class uses run-in sub/subsubsections, no numbering)
local sec = s({ trig = "sec", dscr = "section" }, fmta([[\section{<>}]], { i(1) }))
local sub = s({ trig = "ssub", dscr = "run-in subsection" }, fmta([[\subsection{<>} ]], { i(1) }))
local subsub = s({ trig = "sssub", dscr = "run-in subsubsection" }, fmta([[\subsubsection{<>} ]], { i(1) }))

-- Citations: superscript (autocite) and name + superscript (cite)
local ac = s({ trig = "ac", dscr = "autocite (superscript)" }, fmta([[\autocite{<>}]], { i(1) }))
local tc = s({ trig = "tc", dscr = "textcite (Author et al.^n)" }, fmta([[\cite{<>}]], { i(1) }))

-- Chemistry / units shortcuts defined in the class
local ch4 = s({ trig = "ch4", dscr = "CH4 macro", snippetType = "autosnippet" }, { t("\\ch ") })
local dch4 = s({ trig = "dch4", dscr = "d13CH4 macro", snippetType = "autosnippet" }, { t("\\dch ") })
local fu = s({ trig = "fun", dscr = "flux units" }, { t("\\funits{}") })
local ru = s({ trig = "run", dscr = "rate units (umol m-3 d-1)" }, { t("\\runits{}") })
local cu = s({ trig = "cun", dscr = "concentration units (mmol m-3)" }, { t("\\cunits") })

-- siunitx
local SI = s({ trig = "SI", dscr = "\\SI{}{}" }, fmta([[\SI{<>}{<>}]], { i(1), i(2) }))
local si = s({ trig = "si", dscr = "\\si{}" }, fmta([[\si{<>}]], { i(1) }))
local rng = s({ trig = "rng", dscr = "\\SIrange" }, fmta([[\SIrange{<>}{<>}{<>}]], { i(1), i(2), i(3) }))

-- Figures
local fig = s(
  { trig = "fig", dscr = "figure" },
  fmta(
    [[
\begin{figure}[<pos>]
  \centering
  \includegraphics[width=<w>\textwidth]{<file>}
  \caption{<cap>}
  \label{fig:<lab>}
\end{figure}
]],
    {
      pos = i(1, "H"),
      w = i(2, "0.9"),
      file = i(3),
      cap = i(4),
      lab = i(5),
    }
  )
)

-- Table (booktabs)
local tab = s(
  { trig = "tab", dscr = "booktabs table" },
  fmta(
    [[
\begin{table}[<pos>]
  \centering
  \caption{<cap>}
  \label{tab:<lab>}
  \begin{tabular}{<cols>}
    \toprule
    <head> \\
    \midrule
    <body> \\
    \bottomrule
  \end{tabular}
\end{table}
]],
    {
      pos = i(1, "H"),
      cap = i(2),
      lab = i(3),
      cols = i(4, "lcc"),
      head = i(5),
      body = i(6),
    }
  )
)

-- Cross-references via cleveref
local cr = s({ trig = "cr", dscr = "cleveref" }, fmta([[\cref{<>}]], { i(1) }))

-- Supplementary-style and todo notes
local todo = s({ trig = "todo", dscr = "todonote" }, fmta([[\todo{<>}]], { i(1) }))

-- Word-count exclusion (TeXcount)
local tcig = s(
  { trig = "tcign", dscr = "TeXcount ignore block" },
  fmta(
    [[
%TC:ignore
<>
%TC:endignore
]],
    { i(1) }
  )
)

return {
  paper, docclass, author, affil, sec, sub, subsub, ac, tc,
  ch4, dch4, fu, ru, cu, SI, si, rng, fig, tab, cr, todo, tcig,
}
