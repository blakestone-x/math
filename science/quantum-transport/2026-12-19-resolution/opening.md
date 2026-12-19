---
title: "Calibration limits for a thermoelectric switch"
subtitle: "Common spectral shifts, outlier detection and finite energy bins"
date: "19 December 2026"
geometry: margin=0.88in
fontsize: 11pt
colorlinks: true
urlcolor: teal
linkcolor: teal
header-includes: |
  ~~~{=latex}
  \usepackage{microtype}
  \usepackage{titlesec}
  \definecolor{ink}{HTML}{162F44}
  \definecolor{teal}{HTML}{00756C}
  \titleformat*{\section}{\Large\sffamily\bfseries\color{ink}}
  \titleformat*{\subsection}{\large\sffamily\bfseries\color{ink}}
  \titleformat*{\subsubsection}{\normalsize\sffamily\bfseries\color{ink}}
  \setlength{\emergencystretch}{3em}
  \raggedbottom
  ~~~
---

**AI-assisted research draft for independent review.** A reciprocal switch can route carriers through two floating Fermi probes and recover more power than an ideal direct channel near Carnot efficiency. How much of that gain survives an uncertain displacement of the entire energy filter?

![](resolution.png)

The curves give optimized leading power coefficients relative to an ideal direct one-mode device. Take $T_H=2$, $T_C=1$, a relative Carnot deficit $\delta$, zero systematic offset and an RMS displacement limit of $S_0 T_H\delta/(1-\delta)$. The markers at $S_0=0.50$ show how strongly the answer depends on the assumed error distribution. With a fixed standardized shape the six-pole switch reaches about 1.70 times the direct coefficient. The guarantee over every centered distribution with the same RMS bound falls to about 1.05 times direct. A four-pole switch falls below direct in this more demanding comparison.

**Scope.** The probabilities are averaged over stationary elastic shifts before balancing the probes. The leading coefficient uses the small-deficit limit first at fixed determinant pole count and scaled tolerances. The results below do not account for independent shifts of individual resonances, sidebands or dynamics of the probes. No hardware has been tested.

**Reading guide.** The first two parts establish the power limit and quantify the sample cost of screening for rare excursions. The last two parts analyze energy bins used to measure an otherwise ideal filter, first on characteristic scales and then uniformly in the bin width. Each part uses local notation and equation numbers.
