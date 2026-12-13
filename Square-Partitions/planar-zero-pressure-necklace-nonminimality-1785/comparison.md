# A certified strict competitor for every admissible center area

This proves [Theorem B](theorem.md) independently of the necklace classification. Write $n\ge7$, $a=\pi/3+\sqrt3/2$ and $0\le t\le T_n$. The $n$ equal areas are $a$. We need a comparison of total length strictly below $2na-1/100$, including the cost for the additional area $t$ (if positive).

## 1. Patches

Take regular hexagons of side $s=\sqrt{2a/(3\sqrt3)}$, with centers horizontally $d=\sqrt3\,s$ apart on each row and with an upward vertex. The vertical row spacing is $3s/2$ with offset a half step modulo $d$. Use consecutive runs of $r_1,\ldots,r_m$ hexagons, top to bottom. A pair of adjacent rows of lengths $u,v$ can be positioned to share $\min(2u,2v,u+v-1)$ edges: if unequal, put the shorter run in successive gaps of the longer; if equal, overhang half a step. Each new row can be positioned relative to its predecessor independently. No nonconsecutive rows share edges.

There are $n-m$ shared edges within rows and $\sum_{j<m}(r_j+r_{j+1}-\max(1,|r_j-r_{j+1}|))$ between rows. Subtracting the common edges once from $6n$ gives patch length $(3n+h)s$, with
$$
 h=m+r_1+r_m+\sum_{j<m}\max(1,|r_j-r_{j+1}|).
$$
Use the following rows:
$$
\begin{array}{c|l}
 n & (r_1,\ldots,r_m)\\\hline
 7&(2,3,2)\\
 8&(2,3,3)\\
 9&(2,2,3,2)\\
 10&(2,3,3,2)\\
 11&(3,3,3,2)\\
 12&(3,4,3,2)\\
 13&(3,3,4,3).
\end{array}
$$
For $n\ge14$ use $k=\lceil\sqrt n\rceil$, as many full rows of length $k$ as possible and a last shorter row if needed. In this case $m\le k$ and $h\le 2(m+k)\le4\sqrt n+4$.

## 2. Fitting the extra area

When $n=7$ or $n\ge256$ a detached disk of area $t$ suffices. The added length is $2\sqrt{\pi t}$.

For $n=8$ choose an exposed side of length $s$ lying on a supporting line of the patch: maximize the center coordinate in one of the six outward side-normal directions. Attach a circular segment of chord $w=s$ in the unoccupied half-plane. Write $V=0$.

For $9\le n\le255$ let $j=r_1-1$ and consider the horizontal segment joining the first and last upper vertices of the top row. Its length is $w=jd$. Between this segment and the patch are $j$ triangular valleys of base $d$ and height $s/2$, of total area $V=ja/6$. If $0<t\le V$, fill the bottoms of all these triangles to a common height with the new label, sweeping out the prescribed total area continuously. The added cut length is at most $w$. The triangles need not be connected. If $t>V$, fill all valleys and attach above them a circular segment of chord $w$, area $t-V$. There is no charge for that chord because the two sides have the same new label. The entire segment lies in the free half-plane even if the arc is major. Existing outside edges along the added area simply become interfaces, keeping their old cost.

For a half-angle $0<\beta<\pi$ the segment adds length and area
$$
 L(w,\beta)=\frac{w\beta}{\sin\beta},\qquad
 D(w,\beta)=\frac{w^2(\beta-\sin\beta\cos\beta)}{4\sin^2\beta}.
$$
Both increase continuously, from $w$ and zero respectively, since $\sin\beta-\beta\cos\beta>0$ by differentiation. Thus one trial $\beta$ with
$$
 (3n+h)s+L(w,\beta)<2na-1/100,\qquad V+D(w,\beta)>T_n \tag{1}
$$
works for every required area, not just the endpoint. For $t=0$ one may omit all new construction.

## 3. Reproducible strict bounds

We have
$$
 T_n < U_n=\frac{n^2}{4\pi}+\frac{11\pi}{12}-\frac{na}2 < \frac{n^2}{4\pi}.
$$
The first bound follows from $\cot x<1/x-x/3$ at $x=\pi/n$: the derivative of $(1-x^2/3)\sin x-x\cos x$ equals $x(\sin x-x\cos x)/3>0$. The second uses $n\ge7$.

The [standard-library verifier](check.py) proves the following comparisons with rational arithmetic. Start with $\pi$ between $3.14159265$ and $3.14159266$ by the alternating series in Machin's identity and $\sqrt3$ between $1.73205080$ and $1.73205081$ by squaring. The resulting interval for $s$ lies inside $(.8581374,.8581375)$, again checked by squaring. Use lower bounds for $a$ on the target side and for $V$, upper bounds for $s$ in the patch, and the upper enclosure of $U_n$ using the smaller $\pi$ in the denominator and the larger one in the numerator term.

* For $n=7$ the positive remaining length budget after the stated margin, squared, exceeds $4\pi U_7$.
* For **each** $8\le n\le255$ the script finds one integer $i$, $0<i/4096<\pi$, and certifies both inequalities (1) at $\beta=i/4096$, with $U_n$ in place of $T_n$. Sine and cosine are enclosed by Taylor polynomials through degree 24 and error $\beta^{25}/25!$. The lower area calculation takes the largest of all four endpoint products for $\sin\beta\cos\beta$ and checks positivity before division. Bisection is only a witness finder: the two final strict inequalities are checked separately. The smallest certified area slack is greater than $.00234$.
* For $n\ge256$, $2\sqrt{\pi t}<n$ and $h/n\le4/16+4/256$. The verified rational bound
$$
 2a-3s-1-s(4/16+4/256)>.024
$$
leaves more than the claimed absolute margin.

All cases are included; the real central-area parameter uses monotonicity and the continuous filling construction, not discretization. See [replay output](replay.txt).
