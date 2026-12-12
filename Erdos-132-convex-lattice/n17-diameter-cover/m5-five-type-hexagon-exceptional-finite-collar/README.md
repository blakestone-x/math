# Finite exact collar exclusion for the exceptional /6 five-type chart

**Theorem.** In the \(0121342013\) exceptional four-dimensional /6 chart with five retained monic pair-factor types and at most seven nondiameter lengths, the common-center radius \(R=\max(|U|,|V|)\) satisfies
\[
 R>\Gamma:=\frac{\sqrt{\sqrt3/2}-1/\sqrt2}{2}
   =0.1117490389577\ldots .
\]
This is a pure ten-endpoint restriction. The chart at radii beyond \(\Gamma\), other /6 charts, and /9 are not excluded.

Use the coordinates and five strata \(F_1,\ldots,F_5\) of the [band packet](../m5-five-type-hexagon-exceptional-four-dimensional-bands/README.md), with \(U=x+\mathrm i y\), \(V=z(X+\mathrm iY)\), \(z=e^{\pi\mathrm i/6}\), \(P=X+y,\ Q=Y-x\). The [monochromatic-stratum packet](../m5-five-type-hexagon-exceptional-mono-collisions/README.md) proves \(k_i=|F_i|\ge2\) for all five and that \(k_1,k_5\) cannot both equal two. We give a finite algebraic exhaustion on a new, larger neighborhood.

## The path argument reaches \(\Gamma\)

Suppose \(R\le\Gamma\). Write \(s=\sin(\pi/12)\). As lengths, every \(F_1\) value is at most \(s+2R\); every \(F_3\) value belongs to \([1/\sqrt2-2R,\,1/\sqrt2+2R]\). Every \(F_2\) length is at most \(1/2+\sqrt3R\). In \(F_4\) the squares exceed \(1/2\), and in \(F_5\) they strictly exceed \(\sqrt3/2\): this is the physical long-offset bound \(f>2|A|^2-1\), from both long-offset squares being below one. The companion verifies that at \(R=\Gamma\) the following inequalities are still strict:
\[
 s+2R<\frac12,\qquad
 s+2R<\frac1{\sqrt2}-2R,\qquad
 \frac12+\sqrt3R<\frac1{\sqrt2}.
\]
Also \(1/\sqrt2+2R\le\sqrt{\sqrt3/2}\), with possible equality at \(\Gamma\) still below every \(F_5\) length. These inequalities ensure that only the adjacent pairs of strata along \(F_1-F_2-F_3-F_4-F_5\) can have overlapping labels. The statement includes \(R=\Gamma\); it does not use an open-interval numerical test.

In particular \(F_1,F_3,F_5\) are pairwise disjoint and, by the counts already proved, exhaust the seven labels. Necessarily \(k_3=2\), and one of \(k_1,k_5\) is two, the other three. A perpendicular two-set forces \(P Q=0\); writing \(b=\sqrt{P^2+Q^2}>0\), its lower square is \(H=1/2+b^2-b\) and its upper square is \(>1/2\). Every \(F_2\) square is below \(1/2\); its only possible classes in the three-stratum union are \(F_1\) and \(H\). In each signed internal pair the center is \(1/4+3|W|^2\ge1/4\) for \(W=U,V\), whereas every \(F_1\) square is below \(1/4\). Thus each such pair contains \(H\). We have \(b\le2R<1/2\), so
\[
 H\ge1/2+4R^2-2R>1/4+3R^2.
\]
The strict inequality follows from \(1/4+\Gamma^2-2\Gamma>0\) and monotonicity in the relevant range. Therefore \(H\) is the **upper** entry of both internal-short pairs, giving the two square equalities
\[
 \frac14+3(x^2+y^2)+\sqrt3|y|=H,\qquad
 \frac14+3(X^2+Y^2)+\sqrt3|Y|=H.
\]

## Exactly 64 algebraic systems cover the collar

If the acute short stratum has two values and both signed pairs split, both pairs have the same two values, hence the same center and projection magnitude. This also equates their remaining long pairs and merges their named dihedral block types, forbidden. Thus \(T_0=0\) or \(T_1=0\). When the acute long stratum has two values, the same argument forces \(L_0=0\) or \(L_1=0\).

Consequently a candidate satisfies a pair of linear equations: one of \(P=0,Q=0\) and one of \(T_0=0,T_1=0,L_0=0,L_1=0\). After division of the latter form by \(c=\cos(\pi/12)\), the four choices are
\[
 r(X+x)+(Y-y),\qquad -r(X-x)+(Y+y),\qquad
 (X-x)-r(Y+y),\qquad (X+x)+r(Y-y)
\]
with \(r=2-\sqrt3\). Each of the eight combinations has rank two over \(K=\mathbb Q(\sqrt3)\); use exact row reduction to parametrize its plane by two free coordinates.

Write \(J=Q\) if \(P=0\), and \(J=P\) if \(Q=0\). Try eight independent sign choices \(\varepsilon,\eta,\delta\in\{-1,1\}\) for \(|y|,|Y|,|J|\), respectively. Both sides of the two \(F_2\)-upper equations then become quadratics:
\[
\begin{split}
 3(x^2+y^2)+\sqrt3\,\varepsilon y-\frac14-J^2+\delta J&=0,\\
 3(X^2+Y^2)+\sqrt3\,\eta Y-\frac14-J^2+\delta J&=0.
\end{split}
\]
We do not impose sign inequalities after this substitution. Every physical point is in one of the sign charts regardless, and keeping the others only enlarges the algebraic search.

The exact Gröbner basis on each of the \(8\cdot8=64\) planes with signed quadratics has a pure leading power of each free variable. Thus all 64 initial ideals are zero-dimensional; this is also a finite reduction without any palette branching. Reduce all 40 cross squares modulo each basis. A unit ideal is empty; a cross square forced to 0 or 1 is unphysical; fewer than five formal dihedral block classes cannot split under specialization, so is impossible. If at least eight distinct remainders remain, choose eight. A hypothetical seven-value point must make one pair equal. For each pair whose difference is not a nonzero constant, add that difference, compute the exact Gröbner basis, and repeat. Every such child adds a polynomial with nonzero remainder and strictly enlarges the ideal. All coefficient arithmetic and remainder comparisons are over \(K\).

The checker visits 338 exact ideals across these 64 algebraic starts. It closes 104 nodes by the zero/unit cross square guard, 64 by the type guard and 64 by the unit ideal; every other visited node branches. There is no terminal with at most seven formal labels. In particular no sign-assigned chart gives a candidate requiring further physical filtering or a numerical root check. This excludes \(R\le\Gamma\) and proves the strict floor.

## Replay

Run the standalone SymPy 1.14 file. Its two-line receipt records the radical inequalities and the complete exact ideal counts. The proof depends on the already separate monochromatic-stratum exclusion but the new exact checker does not load any companion source.
