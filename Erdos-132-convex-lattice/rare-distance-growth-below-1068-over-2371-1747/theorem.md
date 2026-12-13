# A three-dimensional comparison bound for rare distances

Call a positive distance in an $n$-point planar set $A$ **rare** if
it occurs on at most $n$ unordered pairs and at least once. Write
$K(A)$ for the number of such lengths. If $J$ is a positive integer
at most the number of distinct positive lengths, let $F_J$ be the
graph of the pairs at the $J$ largest distinct lengths. Set
$$
             \alpha_0=\frac{1068}{2371}=0.45044285\ldots .
$$

**Theorem.** For every fixed $\delta>0$, along every sequence with
$n\to\infty$, $K(A)\le n/128$, $J\to\infty$ and $J=O(n^{\alpha_0-\delta})$,
$$
                         e(F_J)=o(nJ).
$$
In particular all but $o(J)$ lengths of the prefix are rare.

**Corollary.** For every fixed $\delta>0$,
$$
      \frac{\min_{|A|=n} K(A)}{n^{\alpha_0-\delta}}\longrightarrow\infty .
$$
No estimate at $\delta=0$ is asserted. This is an asymptotic
statement for [Erdős–Pach #132](https://www.erdosproblems.com/132),
not a proof for all finite sizes or an evaluated cutoff.

The new ingredient relative to
[1740](../rare-distance-nine-twentieths-growth-1740/theorem.md) is
[the three-dimensional Gram family, 1745](../gram-difference-projective-conic-family-1745/theorem.md)
in the one-sided comparison step. The exponent improves on $4501/10000$
by up to $8129/23710000$ (not inclusive). We also retune the lower
shell and the two pins. The proof below checks the affected estimates;
the cited geometric arguments are used with their original hypotheses,
not by applying their numerical conclusions beyond range.

## 1. Parameters and pool

It suffices to prove both claims for $0<\delta\le 1/10000$.
Larger $\delta$ only restrict the allowed prefix sizes and decrease
the denominator in the corollary. Fix such a small $\delta$ and put
$$
\begin{gathered}
 \alpha=\alpha_0-\delta,\quad \varepsilon=\delta/40,\quad L=\log(2n),\\
 \gamma=2329/4742,\quad \sigma=360/2371,\quad
 h=510/2371=\tfrac5{14}(\alpha_0+\sigma),\quad
 \kappa=1-\alpha+\sigma.
\end{gathered}
$$
In particular the incidence loss $\varepsilon$ is **fixed** through
the argument; constants may depend on $\delta$.

Suppose the prefix assertion on edges fails. On a subsequence
$D=e(F_J)/n\gg J$; take $J\ge n^{1/4}$ by 1740 for smaller
growing prefixes. Pair counting gives at most $n/2+K(A)+1\le n$
distances including zero eventually. Use the ordered-pool construction
in [1740 §2](../rare-distance-nine-twentieths-growth-1740/theorem.md#2-the-ordered-pool):
with $H_0=J\log(2J)$ the hereditary bound gives $D\ll H_0$,
$D\to\infty$, $H_0/D\ll L$, and removing points on heavily occupied
circles costs $O(n^{11/12})=o(nD/H_0)$. Original witnesses are
retained in the supporting-line tests. For some degree scale
$D/8\le d\ll H_0$ the ordered pool $P$ has size $m$ and integer
violation-degree bound $B$ satisfying
$$
 m\gg nD/\sqrt{dH_0}\gg n/L,\qquad
 n^{1/4}\ll B\asymp H_0^2/d\ll JL^2\le n^{\alpha+o(1)}.
$$
In horizontal lexicographic order steep pairs are included in this
degree, each line has $O(B)$ sites and each circle $O(n^{3/4})$.
On every ordered subsequence each fixed displacement occurs on
$O(B)$ ordered pairs with index gap at least $2B+2$.
These conclusions precede the use of the shell exponent.

## 2. Lowering the shell cutoff

Write $t=n^\gamma$. The sites on positive-radius circles about $v$
containing more than $t$ sites of $P$ each have total number
$o(n/L^6)$ uniformly in $v$. To verify this, use the proof of
[1738](../uniform-radial-shell-weighted-circles-1738/theorem.md)
with the following changes. A contrary sequence yields a dyadic shell
of occupancies $(T,2T]$ carrying $m'\gg n/L^7$ sites. Rebuild the
groups and parts on these sites; $q'=n/m'=n^{o(1)}$ and
$X'=B(q')^4\le n^{\alpha+o(1)}$. Use local size $\lceil n^\zeta\rceil$,
with $n^{\rho_-}\le T\ll n^{\rho_+}$:
$$
(\zeta,\rho_-,\rho_+)=
\begin{cases}
(109/2371,\gamma,57/100),&T\le n^{57/100},\\
(21/100,57/100,3/4),&T>n^{57/100}.
\end{cases}
$$
Both sizes tend to infinity and are $o(B)$; $B=o(m')$ and
$\zeta<\rho_-$. The latter ensures the nonradial total curve weight
is at most $n^2$ eventually. Radial frames number $O(m')$, giving
weight at most $n^3$ for their pulled-back circles as in 1738.

Here are all the required strictly negative powers, suppressing $o(1)$.
The radial extraction, repeated-direction pruning and equal-center
deletion in 1738 §§2–4 require
$$
 2\alpha-\zeta-1,\quad \alpha+(\alpha-\zeta)/2-1,\quad
 \rho_++\alpha-1-\zeta.
$$
The four costs in 1738 (7), with the first cubed and second raised
to power eleven, give
$$
 3(\alpha-\zeta)-1-\rho_-,\quad
 33\varepsilon+\tfrac{17}2(\alpha-\zeta)-7\rho_-,\quad
 \rho_++2(\alpha-\zeta)-2,\quad
 (\alpha-\zeta)/2-\rho_- .
$$
The nonradial ellipse estimates in 1738 §5 give
$$
 (\alpha-\rho_-)/3,\quad
 (2+2\alpha+\zeta-6\rho_-)/8+2\varepsilon,\quad
 \rho_+-1+(\alpha-\zeta)/2,\quad -\rho_- .
$$
At the formal endpoint $\delta=0$ the upper-range maxima in the
three displays are $-1133/118550,-42657/94840,-73291/1896800$.
The lower-range first display has maximum $-6053/237100$.
In each of the other two displays for the lower range only the
second entry reaches zero. With $\delta>0$ these two entries are
$-307\delta/40$ and $-\delta/5$, respectively. No other entry
increases. This proves the required uniform bound by the radial
and nonradial contradictions of 1738. The endpoint calculations
check signs only; the incidence theorem is never used at zero loss.

## 3. Frame constraints

On all of $P$ let $s=\lceil n^\sigma\rceil$, $q=n/m$ and $X=Bq^4$.
Suppose $1\le r_0=O(ms)$ distinct direct isometries $g_i$ have
$g_i^{-1}(0)\in P$ and sets $D_i\subseteq g_i(P)$ with
$$
 \sum_i|D_i|\gg r_0m/L^2,\qquad
 \eta=\max(1,|\bigcup_i D_i|/m)\le n^{h+o(1)}.
$$
Take subsequential limits $\rho=\lim\log_n r_0$,
$e=\lim\log_n\eta$. Then
$$
 \rho-e<\kappa,\qquad e\ge\max(0,(\rho-\gamma)/3).
\tag{1}
$$

Indeed use [1740 §3](../rare-distance-nine-twentieths-growth-1740/theorem.md#3-a-constraint-on-the-density-of-a-single-shape),
using the single-pin estimate and motion lemma, **not** the
final two-pin substitution of 1731. The first pin and cap at the
$\lfloor n^{49/50}\rfloor$ largest sets leave at least
$n^{C-o(1)}$ frames, $C=\min(49/50,\rho-e)$, density $\gg L^{-3}$
and union parameter at most $n^{e/2+o(1)}$. The frame count at input
is below $n^2$ eventually. With $a_1$ frames after capping, large
inverse classes have total membership at most $2a_1$. Deleting their
coincidence points and the images of the corresponding rich-shell
sites costs $o(a_1n/L^6)=o(a_1m/L^3)$. Small classes have size at
most $2n^{49/100}<t$ eventually. In a large class, the second pin
has distinct preimages on one positive-radius circle of occupancy
at most $t$ by these deletions. Thus the motion lemma applies
with class cap $t$ after the second pin. Frame count, density and
union parameter are then at least $n^{C-e/2-o(1)}$, at least
a constant times $L^{-4}$, and at most $n^{e/4+o(1)}$, respectively.

Consequently at least one of the following upper powers is nonnegative:
$$
 \alpha-C+e,\quad(\alpha-1+e)/2,\quad
 3(\alpha-C)/4+7e/8,\quad -C/4+5e/8,\quad
 2\gamma-2C+3e/2,\quad 1/6+\gamma/2-C+e .
$$
If $\rho-e\ge\kappa$, use $C\ge\kappa$ since $\kappa<49/50$,
and $e\le h$. The third power is at most $-3\delta/2$; the others
are strictly negative even at the formal endpoint and do not
increase. If $\rho=\gamma+\tau$, $\tau>0$, and $e\le\tau/3$,
use $C\ge\gamma+2\tau/3$ since
$(2(1+\sigma)+\gamma)/3<49/50$. The fifth power is at most
$-5\tau/6$. The other five are strictly negative at both
$\tau=0,1+\sigma-\gamma$ even with $\alpha=\alpha_0$ and
are affine in $\tau$. This proves (1); when $\rho\le\gamma$
only $e\ge0$ is needed for its second inequality.

## 4. Density layer and comparison

The parts of [1740 §§4–5](../rare-distance-nine-twentieths-growth-1740/theorem.md#4-local-placement-families)
apply since $s=o(B)$, $B=o(m)$; all $P$ remain tests. If
parts with at least half their sites on a line contain at least
half the covered sites, the collinear extraction applies since
$2\alpha-\sigma-1<0$. It gives the stated frame hypotheses with
$\eta\ll\min(Xr_0/(ns),\sqrt{X/s})$: indeed
$(\alpha-\sigma)/2<h$. Then $\rho-e\ge\kappa$, impossible.

Otherwise there are $M\asymp ms^2$ ordered noncollinear placements
in the other parts. Use incidences of rank width at most
$W=\lceil C_1q\sqrt{Bs}\rceil$ for sufficiently large $C_1$.
There are $\gg Mm$ of them on at most
$V\ll nW^2\le n^{1+\alpha+\sigma+o(1)}$ ordered records.
As in 1740 choose one dyadic layer with $N\gg Mm/L^2$ incidences,
indexed by shape multiplicity $[R,2R)$ and within-shape frequency
$[D_*,2D_*)$ of the record, both before choosing an orientation.
Here $R=O(ms)$ and at most $b=M/R$ shapes occur. One shape
carries $\gg Rm/L^2$ incidences, and at least half of those
have a common normalized orientation. These yield $\gg R/L^2$
and at most $2R$ distinct direct frames with the required density.
There are at most $2Rm/D_*$ distinct records of the shape before
the orientation choice. Hence $\eta\ll R/D_*$ by uniqueness of
a normalized image. The second bound
$\eta\ll qW^{5/7}\le n^{h+o(1)}$ uses the fixed noncollinear
anchors and the three neighboring rank blocks of 1740 §5,
since $5(\alpha+\sigma)/14\le h$ and $W=o(n)$.

Taking common subsequences gives $\rho=\lim\log_n R$ and
$\nu=\lim\log_n D_*$ with $e\le\rho-\nu$. Therefore by (1)
$$
 \nu<\kappa,\qquad
 \nu\le\min\{\rho,(2\rho+\gamma)/3\}.
\tag{2}
$$
For the **entire** layer, including both orientations, the
within-shape frequency cap remains $2D_*$. Noncollinear placements
give a unique test per record. The comparison bound of
[1745 (3)](../gram-difference-projective-conic-family-1745/theorem.md)
applies since $b\le M\le n^2$ eventually. For the ordered collision
count $Q$ in this layer it yields
$$
 \frac{N^2}{V}\le Q\ll_{\varepsilon}MD_*
 \left(m+b+(mb)^{2/3}+n^{2\varepsilon}m^{6/11}b^{9/11}\right).
$$
The left side has lower exponent $3+3\sigma-\alpha$. The four
right-side exponents minus this lower exponent are
$$
\begin{aligned}
 &\nu-\kappa<0,\\
 &\alpha+\sigma-1+\nu-\rho\le \alpha+\sigma-1<0,\\
 &\alpha+\sigma/3-2/3+\nu-2\rho/3
       \le \alpha+\sigma/3-2/3+\gamma/3<0,\\
 &\alpha+7\sigma/11-7/11+2\varepsilon+\nu-9\rho/11
       \le \alpha+(7\sigma-7+2\gamma)/11+2\varepsilon
       =-19\delta/20.
\end{aligned}
$$
For the last line the maximum allowed by the second bound in
(2) is at $\rho=\gamma$. This contradiction proves the theorem.

Finally, each nonrare length contributes more than $n$ edges.
If $K(A)=O(n^\alpha)$ along some sequence, the prefix with
$J=\max(2K(A)+2,\lceil n^{1/4}\rceil)$ exists eventually because
$b$ positive distances allow at most $2b^2+2$ sites by fixing
two anchors, and $\alpha<1/2$. At least half the prefix would
be nonrare, contradicting the theorem. This gives the corollary.

**Checks.** Run `python3 -B verify.py` with assertions enabled to
check the affine inequalities at their endpoints by rational
arithmetic. This is a check of the scale transfer, not a replacement
for the geometric proofs or a claim of formal verification.
