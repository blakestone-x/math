# Rotated squares and a linear bound across different step lattices

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Real shifts](real-shifts.md) · [Rational translates](parabola.md) · [Affine grids](cross-grids.md) · [Checks](check_rotated_squares.py) · [Output](rotated-squares-results.txt)

## 1. Claim

Write $K=\mathbb Q(i)$ and $[M]^2=\{r+is:0\le r,s<M,\ r,s\in\mathbb Z\}$. Take $0<\epsilon,\delta<1$, $A\ge0$ fixed. Partition a set $P$ of $n\ge2$ distinct points among pieces
$$
             P_j\subset a_j+b_j[M]^2,\qquad 1\le j\le m,\qquad
             n\ge\delta mM^2,\qquad m\le M^{2-\epsilon}.
$$
The shifts $a_j$ are arbitrary and the steps $b_j$ are nonzero complex numbers. Allow a common similarity. The principal example is **arbitrary rotations of equal squares**, $|b_j|=1$. More generally assume in these coordinates
$$
                     L_j=|b_j|^2\in\mathbb Q,\qquad \operatorname{ht}(L_j)\le M^A .         \tag{1}
$$
Here $\operatorname{ht}((a+ib)/c)=\max(|a|,|b|,c)$ in relatively prime integers with $c>0$, and $\operatorname{ht}=\infty$ off $K$. Thus polynomial-height rational ratios of step lengths are allowed, as are polynomial-height rational ratios of **squared** step lengths. It suffices to compare to one reference length and rescale.

The affine rational span of piece $j$ means the line $\mathcal L_j=a_j+b_jK$, even for a thinned piece. The step lattices of $h,j$ are commensurable exactly when $b_h/b_j\in K$. Write $D_x(P)$ for the number of distinct positive distances from $x$ into $P$ and $S(P)=\sum_{x\in P}D_x(P)$.

We propose there is a constant $C=C(A)$ such that, for every fixed $\gamma>0$,
$$
 \begin{split}
 \#\{(x,y)\in P_h\times P_j\text{ over all }h,j:
       \mathcal L_h\ne\mathcal L_j\text{ or } \operatorname{ht}(b_h/b_j)>M^C\}
          \ \ge\ \gamma n^2
 \quad\Longrightarrow\quad
                    S(P)\gg_{\epsilon,\delta,A,\gamma} n^2 .              \tag{2}
 \end{split}
$$
In fact **any** selection of at least $\gamma n^2$ arms counted on the left gives $\gg_{\epsilon,\delta,A,\gamma} n^2$ distinct pin–distance pairs on those arms. In particular (2) applies to a positive density of arms between noncommensurable rotations. The range includes $m\le n^{1/2-\eta}$ for each fixed $\eta>0$ by $n\le mM^2$. This improves the piece range of [Affine grids §1](cross-grids.md) in this setting. The more general affine grids there need no assumptions like (1).

The proof uses the local arguments of [Real shifts §§2–5](real-shifts.md) (RS), [Rational translates §§2–3](parabola.md) (RT), and the line count of [Field cosets §3](field-cosets.md) (FC), as internal proof candidates with the dependencies given there. We give the modifications for (1). At a fixed pin we use different coordinate systems for different targets. The resulting rational multipliers need not be the physical rotations. The variation of the **pin** within its piece controls this discrepancy in §4.

## 2. Normalization at the target

Fix a pin $x$. For a target $y=a_j+b_j v$ use its normalized displacement
$$
               D_j(v)=(y-x)/b_j=f_j+v,\qquad f_j=(a_j-x)/b_j.
$$
The squared length is $L_j|D_j(v)|^2$. Grouping always starts by pin and positive length. We require the following two reductions, applied separately to any subfamilies.

1. For arms with $D_j(v)\notin K$, for every fixed $\xi>0$ we can delete at most $\xi n$ arms at this pin for large $M$ and split each group into $O_{\epsilon,\delta,A,\xi}(1)$ parts so that within a part
$$
                         D_k(w)=u D_j(v),\qquad u\in K^\times .           \tag{3}
$$
2. There are constants $B,C_0$ depending only on $A$ for which the same holds for arms with $D_j(v)\in K$ and $\operatorname{ht}(D_j(v))>M^B$, with at most two parts and $o(n)$ deletions. Here $\operatorname{ht}(u)\le M^{C_0}$ and for given target pieces $j,k$ there is at most one such $u$ across all these within-part comparisons at this pin.

For equal squares the first assertion is RS §§2–5 in the coordinates of the separate targets. At this fixed pin these coordinates are translated copies of the same integer grid. Even if different sites now coincide in the normalized plane, the arguments are per **piece** or per ordered pair of pieces. Keep their indices throughout. In particular a rotation mapping a normalized input to one fixed normalized output can be counted once for those two pieces. The incidence theorem of RS §6 is not used in this reduction.

### The local conics with unequal scales

For the first assertion separate the arms by condition (A) of RS §2 on $D_j(v)$. That condition bounds the field degree by four, the size of a common integer clearing the two coordinates to algebraic integers by $M^B$, and the absolute values at every embedding by $M^B$. First consider those failing it. The second assertion uses a separate family of high rational arms. In either family the equation at pieces $j,k$ is
$$
           L_j|f_j+v|^2=L_k|f_k+w|^2 .                                   \tag{4}
$$
Use the RT deletion lemma with this weighted form. In the following discussion small rational data have heights $M^{O_A(1)}$ independent of $B$. We explain why the argument still gives
$$
               O_{A,\sigma}(m^2M^\sigma+mM^{1+\sigma})                    \tag{5}
$$
deletions at the pin and at most two small rational linear maps for each ordered pair of pieces on the remaining comparisons. Each map takes the first normalized displacement to the second and preserves the weighted squared lengths.

* The affine terms of (4) still determine both offsets from the two linear coefficients, by division by $2L_j,2L_k$ with the appropriate signs. Rank four of the affine span of the matches is impossible. At rank three use the same rational one-parameter system as RT §2 for the offsets and the constant $L_j|f_j|^2-L_k|f_k|^2$. A nonidentity would give a root of a nonzero polynomial of degree at most two with small coefficients. This contradicts the failure of (A) by RS §2, or the rational height threshold by RT §2. In the identity case the two direction vectors $d,d'$ satisfy $L_j|d|^2=L_k|d'|^2>0$. Comparing the linear terms gives the same horizontal coordinates in the bases $d,id$ and $d',id'$. Thus the two rational maps taking these bases to each other with either vertical sign suffice.
* The line argument is identical with this change of bases. On a plane with zero quadratic part the injective projection gives a rational similarity of the required scale. At quadratic rank two the conic count still applies. Indeed the three independent solutions determine the lower coefficients over $\mathbb Q$, and the projected conic has the same rank conditions as in RT.
* At quadratic rank one the radical gives $d,d'$ with the same weighted norm equality. In these bases (4) becomes $X^2+Y^2=(X')^2+(Y')^2$ exactly. The radical and the second direction are as in RT §3. In particular the small linear terms are recovered at each match from two independent differences. Orient to have $e_2\ne0$ there. The common-basis and common-polynomial arguments of RT (4)–(5) use only a nonzero polynomial of degree at most four with small coefficients to force the first displacement into (A), or below the rational height threshold. Either orientation gives this contradiction in the respective family. Consequently the same rational square test RT (6) holds across all parabolas at the first piece. The first basis is a similarity of the ordinary integer indices $v$, so the conic slices there still give $O_{A,\sigma}(M^{1+\sigma})$ first-target deletions in total at that piece.

These are fixed-size calculations. The rational-root bound or the algebraic clearing and embedding bounds in RS §2 allow $B$ to be chosen larger than all required exponents. This proves (5), which is $o(n)$ with $\sigma=\epsilon/2$. Group by determinant sign of a surviving map from a reference target at each length, taking the identity at the reference. In a part the ratios are direct similarities, giving (3) with $\operatorname{ht}(u)\le M^{C_0}$ for a fixed $C_0=C_0(A)$ independent of $B$.

In the high rational family, two distinct such $u,u'$ for the same ordered pair imply
$$
                 (u-u')f_j=w-w'-uv+u'v'.
$$
This would make the first displacement small. Increase $B$ once to exclude it. This proves the second reduction and finishes the failure-of-(A) case of the first.

## 3. The algebraic part of the first reduction

Consider the arms satisfying (A) with $D_j(v)\notin K$. We give the details of the large prime records because the factors $L_j$ can introduce valuations even when the normalized displacement is integral.

At a fixed target piece $j$ the real field $F_j$ generated by both coordinates of $D_j(v)$ is fixed. The two-embedding test RS (4) deletes $O(mM)=o(n)$ arms per pin and gives
$$
                   F_j=\mathbb Q(|D_j(v)|^2)=\mathbb Q(s),
                \qquad s=L_j|D_j(v)|^2 .
$$
The last equality uses (1). Thus within a length group we can use the field $E=\mathbb Q(s)(i)$ of degree at most eight. It is fixed across *all* remaining comparisons between any two fixed pieces, since it equals $F_j(i)$ and $F_k(i)$. The embedding and fractional ideal bounds of RS §3 hold for $D_j(v)$ and for $s$ with exponents depending on $A,B$.

Put $X=M^\theta$, with $\theta>0$ small in terms of $\epsilon,\delta,A,\xi$. Write $v_{\mathfrak p}$ for the integral additive ideal valuation in $E$, and let the involution over $\mathbb Q(s)$ send $\mathfrak p$ to $\bar{\mathfrak p}$. At rational primes $p>X$ impose the following deletions on the normalized displacements.

* As in RS §4 forbid strictly opposite signs at $\mathfrak p,\bar{\mathfrak p}$.
* At primes dividing the numerator or denominator of $L_j$ forbid every positive valuation above $p$.

There are only $O_{A,B,\theta}(1)$ candidate prime ideals per piece at the pin. Indeed the negative parts of $(D_j(v))$ are fixed by $f_j$, and both denominator and scale have polynomial norm. Each relevant positive order costs $O(1/p+1/M)$ of the full box by RS (5), or cannot occur. These deletions cost $o(n)$ per pin.

For each group record the valuations of $D_j(v)$ at **all** ideals above $p>X$ where $v_{\mathfrak p}(s)\ne0$. This gives boundedly many parts because the support of this record has bounded size for fixed $s$, and the individual orders are bounded by the polynomial norm bounds and $p>X$. At unrecorded ideals, if $v_{\mathfrak p}(L_j)=0$ then both orders of $D_j(v)$ are zero by their common weak sign and
$$
      v_{\mathfrak p}(s)=v_{\mathfrak p}(L_j)
               +v_{\mathfrak p}(D_j(v))+v_{\bar{\mathfrak p}}(D_j(v)).
$$
If the scale has nonzero valuation there, both orders are nonpositive, hence fixed by the piece. It follows that for a ratio in (3), initially taken in $E$, its part at $p>X$ is fixed by the pair of pieces across all lengths. To see this explicitly, at a prime on either scale's support, that piece's fixed orders already determine $v_{\mathfrak p}(s)$ for every comparison of the pair. If this value is nonzero the record makes the ratio order zero. Otherwise both pieces have fixed orders there. Outside both scale supports the ratio order is always zero.

At $p\le X$ impose RS (6) on each normalized displacement with cutoff $(\epsilon/10)\log M$. The same free-coordinate average and Markov bound give loss at most $\xi n/2$ by choosing $\theta$ small enough. The negative parts through $X$ are fixed by the pieces. Thus as in RS §5 there are $O(M^{4\epsilon/10})$ possible fractional ideals of the ratio per ordered pair of pieces, and $O_{A,B}((1+\log M)^8)$ generators per ideal under the embedding bounds. For each ratio outside $K$ at most one pair of indices can work by subtraction in (3). Deleting first arms of all these comparisons costs
$$
                        O_{A,B}(m^2 M^{4\epsilon/10}(1+\log M)^8)=o(n)
$$
per pin. This finishes the first reduction.

## 4. Comparing across pin positions

Use $s\in[M]^2$ for the pin index in this section. Take a pin piece $h$ and two ordered target pieces $j,k$. Write
$$
 \begin{gathered}
        x=a_h+b_h s,\quad r=b_h/b_j,\quad t=b_h/b_k,\qquad
        U=u b_k/b_j=u r/t,\\
        A_j=(a_j-a_h)/b_j,\qquad A_k=(a_k-a_h)/b_k .
 \end{gathered}
$$
Then (3) gives
$$
                (t-ur)s=A_k-u A_j+w-uv,\qquad |U|=1 .                     \tag{6}
$$
The physical relation is $z-x=U(y-x)$.

We use a counting observation. Suppose on some collection of comparisons for these three pieces each $u$ in (6) determines at most one pin, and each pin has at most one $u$. Order the two targets so $|b_j|\le |b_k|$, breaking ties consistently and paying a factor at most two for ordered comparisons. Then $|u|=|b_j|/|b_k|\le1$. For $u=\alpha/\beta$ in reduced Gaussian terms put $q=|\beta|^2$. For fixed pin and $u$ the successful $v$ lie in a coset of $(\beta)$, by subtracting solutions for $w$. By spacing $\sqrt q$ there are $O(1+M^2/q)$ choices, each with one $w$.

There are $O(D)$ possible $u$ of this fixed modulus with $D\le q<2D$. Indeed distinct fractions have separation at least $1/(2D)$ and lie on a circle of circumference at most $2\pi$. Sum up to $q=M^2$ in dyadic ranges. For larger $q$ use the bound of $M^2$ multipliers from the pin count. The total cost for these three pieces is therefore
$$
                              O(M^2\log(2M)).                              \tag{7}
$$
Reversing target order preserves the two uniqueness properties, replacing $u$ by $1/u$.

### Noncommensurable steps

Restrict both arms to have step lattice noncommensurable with the pin's, so $r,t\notin K$. For given $h,j$ at most one pin index has $A_j-rs\in K$, by subtraction. Omit these arms at cost $O(m^2M^2)=o(n^2)$ over all pins. Apply the first reduction of §§2–3 at every pin.

For fixed $h,j,k$ and a pin under consideration, two different $u$ in (6) would put $A_j-rs\in K$, by subtracting the two equations (3). Thus each pin gives at most one $u$ between these target pieces. If $t-ur\notin K$, each $u$ also gives at most one pin by subtraction in (6). This part costs (7).

In the remaining case $t-ur\in K$ exclude $y=z$, so $U\ne1$. Then
$$
                    c=-\frac{u}{t-ur}
                        =-\frac{U}{r(1-U)}\in K,
                       \qquad \Re(cr)=1/2 .                              \tag{8}
$$
There is at most one $c$ for the fixed pin and first target **pieces**, regardless of the second target piece. Indeed two distinct Gaussian rational coefficients satisfying the last equation would be independent over $\mathbb Q$ since one cannot be a real multiple of the other. Their two linear equations would force $r\in K$. Hence $U$ is uniquely determined by $h,j$ whenever this alternative occurs. For each actual arm there is at most one second target of this kind, even summing over all pieces. This is the affine alternative of [Affine grids §5](cross-grids.md) in complex coordinates.

### Commensurable steps with a large ratio height

Suppose now both target pieces have the same affine rational span as the pin piece, and both ratios with the pin have height above $M^C$. Choose $C$ large enough in terms of $A$, as follows. All $A_j,r$ are now in $K$. For a pin piece and first target piece omit arms at any pin with some $\operatorname{ht}(D_j(v))\le M^B$. There is at most one such pin. Indeed two different $s$ give $r$ of height $M^{O(B+1)}$ by subtracting their equations $D_j(v)=A_j-rs+v$. This is impossible for $C$ sufficiently large. Apply the second reduction of §2 on the remaining family.

We need only distinct targets. Each pin now gives at most one $u$ for the fixed target pieces by §2. If the same $u$ works at two distinct pins, (6) implies $t-ur$ has height $M^{O_A(1)}$ by subtraction and the height bound on $u$. Thus $c$ in (8) is a small Gaussian rational. Since $r\in K$ and $|r|^2=L_h/L_j$ has polynomial height by (1), the two conditions on $cr$,
$$
                  \Re(cr)=1/2,\qquad
              \Im(cr)^2=|c|^2 L_h/L_j-1/4,
$$
force $r$ of polynomial height with exponent depending only on $A$. This follows by taking a rational square root and dividing by the nonzero $c$. Increase $C$ above this bound too. Consequently each $u$ gives at most one pin, and (7) applies.

## 5. Different affine spans with a common step span

Restrict to arms with $r\in K$ but $A_j\notin K$. Their normalized displacements are outside $K$ at every pin. Use the first reduction and compare only within this family. Then $t\in K$ as well, so the physical multiplier $U$ in (6) belongs to $K$. Partition sites into classes by the rational step span $b_hK$ of their assigned pieces. For each class of $n'$ sites the $K$-line through such a pin and target contains at most one site of each assigned piece in that class. Indeed its direction is outside $b_hK$.

By FC §3 the comparisons in this class, including diagonals, number at most
$$
            O\left(\sum_{\substack{2\le d\le m\\d\ {\rm dyadic}}}
                   ((n')^2/d^3+n'/d)d^{7/3}\right)
                           =O((n')^2+n'm^{4/3}).
$$
This uses complex point-line incidences on a generic projection of the vector space over $K$, and the planar bisector count on each rich line in the original geometry. Summing over disjoint classes gives $O(n^2)$, since $m\le\sqrt n$ at large $M$ by the density and piece bound.

## 6. Conclusion and the remaining commensurable case

Select at least $\gamma n^2$ arms on the left of (2) and denote the number of distinct pin–distance pairs on them by $S_*$. These arms belong to the three disjoint families in §§4–5. Some family has at least $\gamma n^2/3$ selected arms. Use the corresponding reductions with $\xi=\gamma/12$. We retain $\gg_\gamma n^2$ arms in at most $O_{\epsilon,\delta,A,\gamma}(S_*)$ groups. In §4, (7) summed over the piece triples gives
$$
                O(m^3M^2\log(2M))=o(n^2).
$$
The affine alternative and diagonals contribute $O(n^2)$. Section 5 gives the same total bound for its family. Cauchy–Schwarz on the group sizes proves (2). Bounded $M$ with $n\ge2$ is absorbed by the constant.

For example if the largest affine rational span carries $o(n)$ assigned sites, every two fixed positive fractions of the sites as pins and targets give $\gg n^2$ distinct pin–distance pairs. Indeed the arms inside one span, summed over all spans, are $o(n^2)$. This yields $\gg n^{v-1}$ distinct labeled length records on injective drawings of each fixed tree on $v$ vertices, by the nested pools argument in [Field cosets §4](field-cosets.md).

More generally, (2) shows that if $S(P)=o(n^2)$, one can select a reference piece such that all but $o(n)$ sites are assigned to pieces with the **same affine rational span** and $\operatorname{ht}(b_h/b_j)\le M^C$ for the reference $h$. Indeed average the omitted ordered pairs in (2) over the first site. After translating and dividing by the reference step, these pieces have Gaussian rational shifts and Gaussian rational steps of polynomial height.

One can also obtain individual bounds $\log(2\operatorname{ht}(a_j))=O_{\epsilon,\delta,A}(\log^3(2M))$ on pieces carrying a fixed positive proportion of the sites in this normalization, allowing one further translation. Here are details to specify the dependence on the piece count. Keep the preceding common class with its normalized steps of height $M^{O_A(1)}$ (take reciprocals). If a fixed fraction $\eta>0$ of the arms there have physical displacement of height above $M^{C_\eta\log^2(2M)}$, then for large $M$ their normalized displacements are above the second threshold of §2. Apply that reduction at each pin, keeping symmetry by also deleting reversed arms. The physical multipliers within each part have height $M^{O_A(1)}$ by (6). These are the inputs of [Shift heights §§3–5](shift-heights.md) as in RT §4. The step matrices have polynomial height, $n\le M^4$ and the piece count is at most $\sqrt n$. Hence the generation with $O_\eta(\log(2m))$ variables and determinant bound there force a quadratic pin sum for $C_\eta$ sufficiently large, a contradiction. Take $\eta=1/4$, average in the pin, and restore within-piece offsets of polynomial height. Translating by that pin proves the stated bounds.

This extends to all but $o(n)$ sites in the same normalization. Indeed we have individual height bounds for at least $2n/3$ sites for large $n$. Every pin with $D_x(P)<n/4$ is the circumcenter of three of these sites, by the pigeonhole principle. The two independent linear equations defining the center preserve the stated height bound up to a constant factor in the logarithm. There are only $o(n)$ other pins. Intersect with the pieces of polynomial step height already found and keep every such piece containing at least one of these bounded sites. Subtracting that site's grid offset bounds the shift of the piece.

If $S(P)=o(n^2/\sqrt{\log(2n)})$, one can sharpen the individual log-height bound to
$$
        O_{\epsilon,\delta,A}\left(
             \log(2M)\left(1+\frac{\log(2m)}{\log\log(3n)}\right)^2
                                  \right).
$$
Use the refinement with $k=\lceil\sqrt{\log(2n)}\rceil$ in Shift heights §5 in the same generation argument, adjusting the displacement threshold accordingly. All multipliers still have polynomial height independent of $k$. The circumcenter argument now gives this bound on the sites with at most $o(n/\sqrt{\log(2n)})$ exceptions, without claiming this smaller exceptional set for the polynomial step-height conclusion.

These conclusions leave open the sharp $n^2/\sqrt{\log(2n)}$ estimate for many **different** commensurable Gaussian step lattices of polynomial height. Even for rational rotations, clearing the step denominators can cause an unbounded loss in the density of the square on the finer lattice. A next question is how to use the common affine span while retaining the free coordinates of each separate piece. The general planar [Erdős problem 604](https://www.erdosproblems.com/604) remains open.

Run [the exact checks](check_rotated_squares.py) and compare with [the output](rotated-squares-results.txt). They test weighted bases, the pin and rotation uniqueness alternatives, Gaussian denominator counts, exceptional affine coefficients and the large-prime records for unequal step lengths. The finite checks do not certify the incidence, sieve or limiting estimates of the cited works.
