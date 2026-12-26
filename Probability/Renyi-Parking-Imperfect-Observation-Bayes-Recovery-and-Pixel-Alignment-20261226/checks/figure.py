"""Emit the manuscript's jump plot on a logarithmic x axis."""

from itertools import combinations_with_replacement
from math import log
from pathlib import Path
from staircase import profile


def coord(a):
    return 13.2 * log(a * 60) / log(45)


events = sorted(
    (0.5 / (i + j + k), k - i)
    for i, j, k in combinations_with_replacement((0, 1, 3, 9), 3)
    if i != k
)
print(r"\begin{tikzpicture}[x=1cm,y=.84cm,font=\small]")
for j in range(6):
    print(r"\draw[ink!14] (0,%d) node[left,ink] {%d} -- (13.2,%d);" % (j, j, j))
print(r"\draw[ink] (0,5.45) -- (0,0) -- (13.3,0);")
for n in [50, 40, 30, 24, 20, 16, 12, 10, 8, 6, 4, 3, 2]:
    print(
        r"\draw[ink] (%.6f,0) -- ++(0,-.08) node[below,font=\scriptsize] {$1/%d$};"
        % (coord(1 / n), n)
    )
print(
    r"\node[anchor=west,ink] at (0,5.87) {Negative log of best mean affinity in units of $I_*$};"
)
print(r"\node[ink] at (6.6,-.96) {Reliability parameter $a$ \enspace (log scale)};")
print(
    r"\draw[sea,very thick] (8,4.9)--++(.7,0) node[right,ink] {Limit on each interval};"
)
print(
    r"\fill[rust] (8.35,4.42) circle (1.5pt) node[right,ink,xshift=10pt] {Value at a threshold};"
)
y = sum(1 / l for _, l in events)
last = 0.0
for a, l in events:
    x = coord(a)
    print(r"\draw[sea,very thick] (%.6f,%.6f) -- (%.6f,%.6f);" % (last, y, x, y))
    print(
        r"\draw[ink!45,densely dotted] (%.6f,%.6f) -- (%.6f,%.6f);"
        % (x, y, x, y - 1 / l)
    )
    y -= 1 / l
    print(r"\fill[rust] (%.6f,%.6f) circle (1.4pt);" % (x, y + profile(l) / l))
    last = x
print(r"\draw[sea,very thick] (%.6f,0) -- (13.2,0);" % last)
print(r"\end{tikzpicture}")
