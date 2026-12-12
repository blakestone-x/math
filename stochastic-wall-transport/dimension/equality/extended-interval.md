# Larger equality interval around budget 12

The certificate in `stochastic-wall-transport/dimension/equality/reunion.py`
contains a second step function that is more accurate than the function used
by the published interval transfer.  It proves, with exact arithmetic,

\[
 L=1.670126548991\le S_{72},\qquad
 D_{72}(h)\le\frac{J+72}{I^2}=:U,\qquad
 M_t(g)\le0.9996\quad(t\ne25),
\]

where

\[
 I=\frac{388923826872660301862651943}
 {32000000000000000000000000}
\]

and

\[
 J=\frac{27952852037939551517196693296569358314419}
 {160000000000000000000000000000000000000}.
\]

Use the stability estimates (1) and (2) in `Return.tex`.  Exact comparisons in
`extended_interval.py` give

\[
 \sqrt{U-L}<13.95\cdot10^{-6},\qquad
 \|h-1\|_2<0.4275-13.95\cdot10^{-6}.
\]

For \(|c-72|\le1/160\), the restricted optimizer therefore obeys

\[
 \|h_c-h\|_2<r:=13.95\cdot10^{-6}
 +\frac{0.4275}{160\cdot72}.
\]

For every integer squared radius $t\ge21$, $t\ne25$, evaluate both
competitors at parameter 72.  The same $1/4$-Lipschitz estimate used in the
published proof gives

\[
 \|h_c\|_2^2+72M_t(h_c)
 \le \frac J{I^2}+2(0.4275)r+r^2
 +72\left(\frac{0.9998}{I}+\frac r4\right)^2<L.
\]

The exact checker verifies the strict final inequality.  Cancelling the common
norm term shows $M_t(h_c)<M_{25}(h_c)$.  Squared radii $t\le20$ are excluded
independently of the budget by the curvature comparison in the parent paper.
When passed the path to `1200.json`, the checker reconstructs the displayed
$I,J$ directly from the cubic midpoint formula before testing the transfer.
Consequently every dimension has the same optimum on

\[
 |B^2/2-72|\le1/160,
\]

or

\[
 \sqrt{144-1/80}\le B\le\sqrt{144+1/80}.
\]

Numerically this is

\[
 11.99947915536\ldots\le B\le12.00052082203\ldots.
\]

This enlarges the previously certified half-width in $b=B^2/2$ from
$1/500$ to $1/160$, a factor of $3.125$.  It does not determine either
endpoint of the maximal equality component.
