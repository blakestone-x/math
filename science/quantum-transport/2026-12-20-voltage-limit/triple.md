# A three-line voltage excess at global maximum power

Use the hot temperature unit and the [normalized voltage](../2026-12-20-optimal-bias/voltage.md) $w=|\mu_C-\mu_H|/(T_H-T_C)$. Let $r=T_C/T_H$. For three lines at $0,D,2D$ with masses $1,A,1$, set
$$
               D=13.01640479237,\qquad A=1.003140632442 .
$$
At global maximum power over both potentials the excess over the single-line optimum satisfies
$$
        3.67090844756\cdot10^{-8}<
           \lim_{r\uparrow1}(w-w_0(r))<
        3.67090844757\cdot10^{-8}.                           \tag{1}
$$
The lower bound on the limit also holds as a lower bound on the supremum over three disjoint full-transmission intervals with a unique optimum. The improvement over the [equal pair](pair.md) comes from increasing the mass at the middle line until its own competing power peak is almost as high as the outer peak. The power difference deciding between them is very small.

## 1. All competing settings

By reflection consider $\mu_C>\mu_H$. As in the pair proof, divide power by $(1-r)^2$ and use its continuous extension to $r=1$. A unit line of hot offset $X$ then contributes
$$
             p(X,w)= w(X-w)g(X),\qquad
             g(X)=\frac{1}{4\cosh^2(X/2)} .
$$
In this section take $r=1$. The positive optimum exists since a positive contribution requires $0<w<X$ and is at most $M(X)=X^2g(X)/4$, which decays in the tail. The triple strictly beats the single optimum since at the latter settings on its leftmost line both other lines have positive power. Thus the first line with $X>w$ is either the leftmost or the middle one, since the rightmost alone could earn at most one single optimum.

Write $x$ for the hot offset of this first positive line. For each possibility and for the single-line comparison a global maximizer satisfies
$$
                  2<x<3,\qquad |w-x/2|<.14.                    \tag{2}
$$
Indeed the global value exceeds $.10978$ from the single trial below. The function $M$ on positive offsets is unimodal with maximum less than $.10982$, and $M(2),M(3),M(13)$ are less than $.1051,.102,.000096$ respectively. These bounds follow as in the pair proof. The other positive contributions are beyond $13$ in hot offset. Outside $(2,3)$ the total is thus bounded above by $1.004(.1051+2\cdot.000096)<.10978$. Within this interval use $g(x)\ge g(3)>.045$ and $p(x,w)=M(x)-(w-x/2)^2g(x)$. Failure of the second condition gives an upper bound
$$
     1.004(.10982-.045\cdot.14^2+2\cdot.000096)<.10978 .
$$

## 2. Certification of the comparison

For each candidate in (2) write $P(x,w)$ for the sum of the weighted lines with offsets $x+\delta$, using shifts $(0,D,2D)$ for the outer peak, $(-D,0,D)$ for the middle peak and just $(0)$ for the single line. On the entire closed strip the Hessian of each objective is strictly below $-.001 I$. The [checker](triple.py) uses $H=\tanh(X/2)$ and the Hessian entries of a single unit line
$$
 \begin{aligned}
  p_{XX}&=wg(X)[(X-w)(3H^2-1)/2-2H],\\
  p_{Xw}&=g(X)[1-(X-2w)H],\qquad p_{ww}=-2g(X).
 \end{aligned}
$$
Splitting $x,w-x/2$ in steps of $.01$, the checker adds $.001$ to the diagonals of the full Hessian and verifies a negative first diagonal and positive determinant on each box. It uses the integer intervals of [pair.py](pair.py), evaluating exponentials of nonnegative arguments at half the argument and squaring once more. Parity handles the negative offsets.

For each of the three trial pairs in the script it verifies $\|\nabla P\|_1<10^{-37}$ from $p_X=wg(X)[1-(X-w)H]$ and $p_w=(X-2w)g(X)$. By strong concavity on this convex strip, the maximum exceeds the trial power by at most $(10^{-37})^2/(2\cdot.001)$ and any interior stationary point lies within Euclidean distance $10^{-34}$ of its trial pair. The outer trial beats the middle trial by over $1.46\cdot10^{-13}$. Thus the outer peak wins, is unique at positive polarity, and the two voltage enclosures for outer and single give (1). Run with assertions enabled and the pair checker alongside.

~~~sh
python3 -B triple.py
~~~

The [output](triple.txt) reports the power difference and the voltage interval.

For $r<1$ close enough to one, the divided powers converge in $C^2$ on compact sets by the integral representation in the pair proof. The bound $M(X)/r$ on positive contributions gives uniform localization. Uniqueness at positive polarity and nondegeneracy at the limit therefore ensure convergence of the positive optima and their uniqueness near the limit. Reflection preserves the absolute voltage at the other optimum. This proves the stated limit.

To select the positive polarity, increase the left mass by an arbitrarily small positive amount at fixed $r<1$ sufficiently close to one. At the positive optimum the contribution per unit left mass strictly exceeds that of the right line by the bounds in Section 1 and continuity, and reflection exchanges them at the other optimum. Thus the first variation selects a unique global peak. Now approximate the lines by full intervals of proportional vanishing lengths as in [Section 4 of the threshold proof](../2026-12-20-optimal-bias/voltage.md), preserving the unique peak and the strict excess bound. Choosing the mass perturbation and lengths sufficiently small for each $r$ also gives a family whose excess tends to the same limit.
