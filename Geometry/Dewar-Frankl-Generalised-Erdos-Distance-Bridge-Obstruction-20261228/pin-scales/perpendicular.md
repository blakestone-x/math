# Linear pinned counts on sparse arithmetic rectangles from the metric

27 December 2026 · Proposed proof for independent review

This argument is elementary. It uses neither the pinned sieve nor a general incidence or graph theorem. It supplies a conclusion at **every grid pin** for arbitrary subsets under a condition on the metric of the containing grid. We build on the perpendicular-direction count in [Unequal side lengths](../pinned-604-additive-sets/anisotropic.md). We keep track of the arithmetic of the basis even when it changes with the point set.

## 1. Result

Use a rectangle with $m_1,m_2$ integer sites on its sides, $N=m_1m_2$, and any two real-linearly independent generators. In coefficient coordinates its metric is a positive definite Gram matrix up to positive scale. Let $P$ consist of any $n\ge2$ of its points. Let $x$ be **any point of the full infinite lattice** in these coordinates. We use $D_x(P)$ for the number of positive distances from $x$ to $P$.

When the metric is not proportional to a rational matrix, $D_x(P)\ge (n-1)/4$. Otherwise write the metric up to scale as
$$
   B=\begin{pmatrix} a&b\\b&c\end{pmatrix},
   \qquad a,b,c\in\mathbb Z,\quad \gcd(a,b,c)=1,\quad
   D=ac-b^2>0.
$$
Let
$$
 H=\max\{a m_1/m_2,\ |b|,\ c m_2/m_1\},\qquad
 R=\tau(D)\left(\frac1{\sqrt H}+
       \frac{\log(2N)}{H}\log\frac{2H}{\sqrt D}\right),
$$
where $\tau$ counts positive divisors. Thus $H\ge\sqrt D\ge1$. For each pin **in the containing rectangle** we obtain, with absolute implied constants,
$$
     \boxed{\displaystyle D_x(P)\gg \frac{n^2}{n+NR}.}             \tag{1}
$$
For metrics with few divisors we get a second, often stronger conclusion. For any fixed $0<\eta<1$, if
$$
                    H\ge N^\alpha,\qquad n\ge N H^{-1+\eta}
$$
with fixed $\alpha>0$, then $D_x(P)\gg_{\alpha,\eta} n/\tau(D)$ at every pin in the rectangle. See §5 for this estimate and two refinements of (1).

In particular $n\gg NR$ suffices for linear counts at every such pin. There is no density or distribution hypothesis other than this size comparison. The restriction to the rectangle in (1) ensures that the vectors from the pin have controlled coefficient size.

* If $H\ge N^\alpha$ for fixed $\alpha>0$, then $R\le H^{-1/2+o(1)}$ as $N\to\infty$, by the elementary divisor bound and $D\le H^2$. For instance $n\ge N^{1-\alpha/2+\eta}$ for fixed $\eta>0$ suffices. For $H\ge N^{2+\eta}$ every nonempty size in the statement is covered.
* For a simple illustration take a prime $p$ with $p\asymp m$ and the $m$ by $m$ grid with generators $1,i\sqrt p$. Here $D=H=p$ and $\tau(D)=2$, so any set of $\gg m^{3/2}$ of the $m^2$ sites has this linear conclusion, at every grid pin in the rectangle. For this particular diagonal example the elementary congruence modulo $p$ in fact controls all sizes, as a squared norm fixes the first coordinate up to sign modulo $p$ and then the second up to sign. The more general estimate does not require diagonal coordinates.
* More generally $n\gg NR/\sqrt{\log(2n)}$ suffices for the sharp pinned lower scale at every such point. These bounds are not intended to be sharp for a fixed square metric on a square box.

In the linear regime every fixed connected simple graph on $v$ vertices has $\gg_G n^{v-1}$ labeled edge-length vectors of injective drawings, even with a prescribed vertex at a prescribed pin of $P$. The constant may depend on the constant in the size comparison. Simply root a spanning tree there and choose its edges in order, using the lower bound at each new pin, avoiding previously used positions and fixing one placement per choice. Distinct tree records give distinct graph records. As usual take $n$ sufficiently large in terms of $G$ and the parameters.

## 2. Exceptional perpendicular directions

At a lattice pin let $d,e$ denote displacement vectors of two targets from it. For equal radii with $d\ne\pm e$, the nonzero vectors $d-e,d+e$ give an unordered pair of perpendicular rational lines for $B$. A pair of primitive integer representatives $v,w$ of these lines satisfies $v^t B w=0$, one linear equation on the three entries of a symmetric matrix. Distinct unordered line pairs give independent equations. Indeed the coefficient row represents the binary polynomial $(v_1 X+v_2 Y)(w_1 X+w_2 Y)$, unique up to scale and factor order. Two equations would therefore force a rational metric. One unordered pair permits at most two choices of $e$ per fixed $d$, by changing the sign of one orthogonal component. This proves the irrational case, including $e=\pm d$ and allowing the pin itself to be removed.

For the rational case normalize the shape by
$$
    S=\operatorname{diag}(\sqrt{m_2/m_1},\sqrt{m_1/m_2}),\qquad
    h(v)=\|Sv\|_\infty,\qquad B_0=S^{-1}BS^{-1}.
$$
Then $\det S=1$ and the maximum absolute entry of $B_0$ is $H$. Write $r=h(v)h(w)$, independent of the choice of primitive signs. We have $r\ge1/2$ by the determinant of $v,w$. There is **at most one** unordered pair with $r<\sqrt H/4$.

To see this, cross the two independent integral rows from two different pairs. The cross product is a nonzero integral multiple of $(a,b,c)$ by primitivity. Replacing $v,w$ by $Sv,Sw$ multiplies the rows on the right by the diagonal matrix with entries $m_2/m_1,1,m_1/m_2$ and determinant one. Thus their cross product becomes the same integer multiple of $(a m_1/m_2,b,c m_2/m_1)$. Each transformed row has entries bounded by $2r$ for its pair. Hence $H\le 8r_1 r_2$, proving the claim. Set aside this possible pair. As in the irrational case, it costs at most $2n$ collisions at a pin.

## 3. An index for the perpendicular map

Write $J$ for rotation of coefficient space by a quarter turn and $A=JB$. For each primitive $v$ choose the primitive perpendicular $w=Av/g$ with
$$
                  g=\gcd((Av)_1,(Av)_2).
$$
Then $g\mid D$ by the adjugate identity, and $Aw=-(D/g)v$ since $A^2=-D I$. Count directions without distinguishing opposite signs. For this fixed $g$, $v$ lies in the sublattice $Av\equiv0\bmod g$ of index $g$ by the Smith normal form $(1,D)$. The perpendicular representatives lie in a sublattice of index $D/g$ by the same argument. In normalized coordinates
$$
                    S A S^{-1}=J B_0 .
$$

Here are two counting estimates for directions with a fixed $g$.

**Individual boxes.** For $h(v)\in[U,2U)$ and $h(w)\in[V,2V)$ the number is
$$
         \ll 1+\min\{U^2/g,\ g V^2/D,\ UV/H\}.                    \tag{2}
$$
In the $Sv$ plane take the intersection of the box of radius $2U$ with its second constraint $\|JB_0 Sv\|_\infty\le 2gV$. Its area is at most a constant times each of $U^2$, $g^2 V^2/D$ and $UgV/H$. The last bound uses a row containing an entry of magnitude $H$ and slices along that coordinate. The lattice there has covolume $g$. For at least two directions order one representative of each up to sign by angle in a half-plane. The successive triangles with zero as third vertex have disjoint interiors, are contained in the convex intersection, and have area at least $g/2$ each. This proves (2).

**Counting occupied boxes.** In a dyadic range $r\in[R_0,2R_0)$ the number of nonempty dyadic $(U,V)$ boxes is $O(\log(2+R_0))$, and is $O(1)$ when $R_0\le H^{3/4}$. For two distinct directions in the range, write $h_j=h(v_j)$, $h'_j=h(w_j)$. The index bounds give
$$
           h_1h_2\ge g/2,\qquad h'_1h'_2\ge D/(2g),\qquad
           h_1h_2\le 8R_0^2g/D .                                  \tag{3}
$$
Fixing one direction leaves all the other $h_j$ in an interval with endpoint ratio at most $16R_0^2/D$. Each dyadic choice for $h_j$ allows only a bounded number of dyadic choices for $h'_j$. This gives the first assertion even if the fixed direction is an outlier.

For the second, reconstruct $JB_0$ from its action on the two columns $Sv_1,Sv_2$. The determinant of this input matrix has magnitude at least $g$ and its output columns are $gSw_1,gSw_2$. The inverse formula gives
$$
      H\le h'_1 h_2+h'_2 h_1\le 2R_0 (h_2/h_1+h_1/h_2).
$$
Thus for $R_0\le H^{3/4}$ two different directions have their $h$ values separated by a factor at least $H^{1/4}/4$. For sufficiently large $H$ only boundedly many such values can fit into the interval in (3), since $16R_0^2/D\le16H^{3/2}$. For bounded $H$ the previous estimate suffices.

## 4. Summation and proof of (1)

For a pin in the rectangle, $\|S(d\pm e)\|_\infty\le 2\sqrt N$. Consequently $r\le4N$. Each ordered primitive direction pair costs $O(N/r)$ collisions by counting the possible nonzero multiples on both lines. A specified difference and sum recover $d,e$. Use this bound for the nonexceptional pairs only.

For the term 1 in (2), sum the occupied boxes in dyadic product ranges $R_0\ge\sqrt H/8$ up to $4N$. Equivalently one can subdivide a product range by the dyadic $U,V$ intervals intersecting the actual pairs in it, applying (2) on the whole of each box. The contribution after dividing by $N$, at fixed $g$, is
$$
       \ll\sum_{\sqrt H/8\le R_0\le H^{3/4}}\frac1{R_0}
          +\sum_{R_0>H^{3/4}}\frac{\log(2+R_0)}{R_0}
       \ll 1/\sqrt H.
$$
For the area term, put $t=U/(g V)$. The summand after dividing by $N$ is
$$
                       O\left(\min(t,1/(Dt),1/H)\right).
$$
For each fixed dyadic product range there are boundedly many boxes with a given dyadic ratio $U/V$. The sum over this ratio is $O(\log(2H/\sqrt D)/H)$, by geometric tails outside $1/H\le t\le H/D$ and counting the powers of two in between. Since $r\ge1/2$ there are only $O(\log(2N))$ product ranges. Summing over $g\mid D$ and restoring the exceptional and real-sign pairs proves that the ordered collision count is $O(n+NR)$. Apply Cauchy–Schwarz to the $n$ or $n-1$ positive-distance targets. This proves (1).

The argument does not supply the sharp general lower bound for small $H$ at low density. Its key saving is obtained by separating one possibly large contribution from the other perpendicular pairs.

## 5. Strengthening the estimate

**Setting aside several directions.** For fixed $g$ and $Z\le H/4$, all directions with $r\le Z$ satisfy the two-direction calculations simultaneously. For any two of them
$$
        g/2\le h_1 h_2\le 2 Z^2 g/D,\qquad
        H\le Z(h_1/h_2+h_2/h_1).
$$
Fixing one direction, the other $h$ values are in an interval of endpoint ratio at most $4Z^2/D$, and are pairwise separated by a factor of at least $H/(2Z)$. Therefore there are
$$
             O\left(1+\frac{\log(2+Z^2/D)}{\log(H/(2Z))}\right)
$$
such directions. Set each aside at cost $2n$, since fixing a perpendicular pair leaves at most two choices of the second displacement. For large $H$ take $Z=H^{1-\eta/2}$, giving $O_\eta(1)$ directions per divisor. For the remaining directions sum the term 1 in (2) only above $Z/2$, which costs $O(N\tau(D)\log(2+Z)/Z)$ by the occupied-box estimate. Use the original area term. When $H\ge N^\alpha$ and $n\ge N H^{-1+\eta}$ both remainders are $O_{\alpha,\eta}(n\tau(D))$. This proves the second conclusion of §1. In particular, for bounded $\tau(D)$ this gives linear counts and hence the full graph power in this enlarged size range.

**Joint packing across divisors.** One can replace $\tau(D)/\sqrt H$ in (1) by $\sqrt{\tau(D)/H}$. The normalized coefficient rows in §2 lie in the same plane through zero. Representatives of distinct unordered pairs are nonparallel, and their cross products have magnitude $\ge H$. For $R_0\le r<2R_0$ each has norm $O(R_0)$. The triangle argument in this plane gives $O(1+R_0^2/H)$ rows, counting directions up to sign. For $\sqrt H/8\le R_0\le H^{3/4}$ this bound is $O(R_0^2/H)$. At the same time (2) and the occupied-box estimate give $O(\tau(D))$ directions there, since $UV/H\ll1$. Sum the minimum of the two bounds divided by $R_0$, breaking at $\sqrt{\tau(D)H}$, to get $O(\sqrt{\tau(D)/H})$. The larger ranges contribute the original area term and at most $O(\tau(D)\log(2H)/H^{3/4})$ from the term 1, absorbed by the new bound since $\tau(D)\ll D^{1/8}\le H^{1/4}$.

**A density-dependent strip.** In conjunction with the preceding improvement one may replace $\log(2H/\sqrt D)$ in (1) by $\min(\log(2H/\sqrt D),\log(2N/n))$. Write $\rho=n/N$. For $H>\sqrt N$ the entire original area term is $O(\sqrt{\tau(D)/H})$ by the same divisor bound. Otherwise $\min(m_1,m_2)\ge\sqrt{N/H}\ge N^{1/4}$. If $\rho\min(m_1,m_2)<8$ the original log is already $O(\log(2/\rho))$.

In the remaining case take a unit eigenvector $e_0$ for the largest eigenvalue of $B_0$, which is at least $H$. Retain displacements $d$ with $|e_0\cdot Sd|\ge c_0\rho\sqrt N$. The removed strip costs at most $(2\sqrt2 c_0\rho+1/\min(m_1,m_2))N$ points by varying a coordinate with eigenvector component of magnitude $\ge1/\sqrt2$. Take $c_0$ small to keep at least half the points. For a retained collision, one of $d+e,d-e$ has normalized projection of magnitude $\ge c_0\rho\sqrt N$. Its normalized infinity norm is $\le2\sqrt N$. Thus either $|e_0\cdot Sv|\gg\rho h(v)$ or $|e_0\cdot Sw|\gg\rho h(w)$. In the first case $g h(w)\gg H\rho h(v)$, and in the second $(D/g)h(v)\gg H\rho h(w)$, by the perpendicular map in §3. Consequently $t\ll1/(H\rho)$ or $t\gg H\rho/D$ in the dyadic argument. Only $O(\log(2/\rho))$ ratios survive on the plateau $[1/H,H/D]$, and the geometric tails are unchanged. Apply Cauchy–Schwarz to the retained displacements.

## 6. A complementary estimate for pins on the infinite lattice

Let $M$ be any divisor of $\prod_{p^k\Vert D} p^{\lceil k/2\rceil}$, and let $\ell$ be any nonzero vector of $B\mathbb Z^2+M\mathbb Z^2$. Put $W=m_1|\ell_1|+m_2|\ell_2|$. For every lattice pin, including those outside the rectangle,
$$
        D_x(P)\ge\frac{n-1}{2^{1+\omega(M)}(1+W/M)}.                \tag{4}
$$
Here $\omega$ counts distinct prime divisors. For $Q(d)=d^t B d$, the determinant identity
$$
    (v^t B d)^2+D\det(v,d)^2=Q(v)Q(d)
$$
implies that equal radii give equal squares of $v^t B d$ modulo $D$. For each $p^k\Vert D$ one of the sum and difference of the two values must be divisible by $p^{\lceil k/2\rceil}$. Choose $v$ with $Bv\equiv\ell\bmod M$. Comparing to one fixed displacement on the circle now allows at most $2^{\omega(M)}$ residues of $\ell\cdot d$ modulo $M$, in an interval of width at most $W$. Each value cuts a line and hence at most two points on the circle, proving (4).

Smith normal form gives the lattice of $\ell$ index $M$. Put $U=\sqrt{NM}$. The box of integers $0\le j_i\le U/m_i$ has more than $M$ points. Subtracting two in the same class produces a choice with $W\le2U$. Consequently a prime divisor of $D$ at least $N$, or any such $M\gg N$ with bounded $\omega(M)$, gives linear pinned counts for every subset size, hence the full graph power. In the diagonal example of §1 take $\ell=(1,0)$ and $M=p$ directly.

[Finite checks](check_perpendicular.py) · [Output](perpendicular-results.txt)

