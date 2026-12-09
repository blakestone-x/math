# The exceptional /6 five-type 3+2 chart must leave an explicit neighborhood

**Scope.** Consider the fixed projective hexagon five-subset \(Q=(0,1,2,3,4)\) and its exact four-dimensional midpoint chart from type word \(0121342013\), with the two within-coset factor classes kept separate. Assume ten distinct endpoints of five unit segments, all 40 other endpoint pairs strictly shorter than one, exactly five retained monic pair-factor types, and at most seven distinct nondiameter lengths. This is **only** this exceptional /6 chart. Its large-radius part remains open. No result about /9, the other /6 midpoint charts, or seven extra points is assumed.

Let \(\omega=e^{-2\pi\mathrm i/3}\), \(z=e^{\pi\mathrm i/6}\). The midpoints in this chart consist of a full orbit \(A_i=\omega^i U\) for \(i=0,1,2\), and a two-point orbit section \(B_j=\omega^j V\) for \(j=0,1\), about a common center taken to be zero. Their unit direction representatives are respectively \(\omega^i\) and \(z\omega^j\). Put \(R=\max(|U|,|V|)\).

**Conclusions.** A qualifying configuration needs at least three repeated-label incidences across the five distance strata below and at least two different overlapping pairs of strata. Its radius obeys the explicit bound
\[
 R\ \ge\ \frac{1/4+d^2}{\sqrt{5+2\sqrt3}+\sqrt2+2\sqrt3\,d}
 \ =\ 0.05810260437\ldots,\qquad d=\frac1{\sqrt2}-\frac12.
\]
Moreover, if \(R<1/6\), some overlap must occur among the four strata other than the within-coset long stratum. When \(R<3/50\) the overlap among those four is necessarily between a within-coset short length and a perpendicular cross length.

## Chart coordinates and five strata

In the diameter order \(A_0,B_0,A_1,B_1,A_2\), the lexicographic pair-block word is \(0121342013\), with equal letters recording the same retained monic \(D_4\) type. Put the first midpoint \(m_0=0\) temporarily. The five reference equalities selecting this atlas branch are
\[
\begin{array}{ll}
m_4-m_0=z^{10}(m_2-m_0),&m_3-m_2=z^8(m_1-m_0),\\
m_4-m_2=z^8(m_2-m_0),&m_4-m_3=z^8(m_2-m_1),\\
m_4-m_1=z^{10}(m_3-m_0).&
\end{array}
\]
The equalities use both original within-coset classes: \(A\)-internal pairs are one type, the \(B\)-internal pair is a separate type. Since \(z^8=\omega\) and \(z^{10}=1+\omega=-\omega^2\), the first two equations freely determine \(m_4,m_3\) from \(m_1,m_2\); the other three follow. Write \(m_2=(\omega-1)U\) and \(m_1=V-U\). The five midpoint coordinates are then \(0,V-U,\omega U-U,\omega V-U,\omega^2 U-U\). Translating by \(U\) gives exactly the common-center orbit model; \(U,V\) are independent complex parameters in the linear chart.

Write \(U=x+\mathrm iy\) and \(V=z(X+\mathrm iY)\), with all four coordinates real. Let
\[
 c=\cos(\pi/12),\quad s=\sin(\pi/12),\quad r=s/c=2-\sqrt3 .
\]
By rotating the pair blocks simultaneously, all cross-coset blocks are represented by \(A_i,B_0\) for \(i=0,1,2\). The first two have projective angle \(\pi/6\) and the last is perpendicular. In frames whose real axes are the two acute long offsets, their acute midpoint differences have components
\[
\begin{array}{ll}
 L_0=c(X-x)-s(Y+y),& T_0=s(X+x)+c(Y-y),\\
 L_1=c(X+x)+s(Y-y),& T_1=-s(X-x)+c(Y+y).
\end{array}
\]
Indeed the frames are rotated by \(\pi/12\) and \(\pi/4\), and the acute direction representative of \(A_1\) is \(-\omega\). The perpendicular midpoint difference \(V-\omega^2U\), in the frame \(z,\mathrm iz\), has components \(P=X+y,\ Q=Y-x\), since \(\omega^2=\mathrm iz\). Write \(D_i=L_i^2+T_i^2\).

The 40 nonmatching squared distances take exactly the values supplied by these five lists, allowing numerical repeats:
\[
\begin{array}{c|l}
F_1\text{ (acute cross short)}&s^2+D_i\pm2sT_i,\quad i=0,1\\
F_2\text{ (intra short)}&1/4+3|U|^2\pm\sqrt3\,y,\quad 1/4+3|V|^2\pm\sqrt3\,Y\\
F_3\text{ (perpendicular cross)}&1/2+P^2+Q^2\pm P\pm Q,\quad\text{independent signs}\\
F_4\text{ (intra long)}&3/4+3|U|^2\pm3x,\quad 3/4+3|V|^2\pm3X\\
F_5\text{ (acute cross long)}&c^2+D_i\pm2cL_i,\quad i=0,1 .
\end{array}
\]
For example, a unit-pair block with midpoint difference \(p\) has short and long offset vectors \((u-v)/2,(u+v)/2\) after picking acute direction representatives. The two signed norms for each offset give the displayed list. Internally the midpoint displacement is \((\omega-1)U\) or \((\omega-1)V\); its norm factor is \(\sqrt3\), and its long offset has magnitude \(\sqrt3/2\). The symmetric block positions supply every sign as required.

Throughout, let \(k_i\) count the distinct numerical values in \(F_i\); counted in lengths or squared lengths the results are the same. The co-centered zero \(U=V=0\) has just one block type per angle, hence at most three types, so it is not our solution. Also
\[
 R<\frac1{2\sqrt3}.
\]
Indeed the same-sign endpoint orbit distances in either coset are \(\sqrt3\,|W\pm e/2|\), with \(W=U,e=1\) or \(W=V,e=z\). Both signs give nondiameters. Averaging their squared upper bounds gives \(|W|^2+1/4<1/3\).

## Monochromatic strata force a third value elsewhere

Monochromatic means \(k_i=1\). The equations for a monochromatic stratum imply
\[
\begin{array}{c|l}
F_1&y=rX,\quad Y=-rx,\quad Xx=0;\\
F_2&y=Y=0,\quad x^2=X^2;\\
F_3&X=-y,\quad Y=x;\\
F_4&x=X=0,\quad y^2=Y^2;\\
F_5&X=ry,\quad x=-rY,\quad Yy=0 .
\end{array}
\]
For \(F_1\), equating the signed values in each block gives \(T_0=T_1=0\), or the first two relations. Then \(L_0,L_1=c(1-r^2)(X-x),c(1-r^2)(X+x)\), respectively, and \(D_0=D_1\) is exactly \(Xx=0\). For \(F_5\) the corresponding calculation sets \(L_0=L_1=0\) and gives \(T_0,T_1=c(1-r^2)(Y-y),c(1-r^2)(Y+y)\). The other rows follow directly from their signed formulas. Any two rows already have four independent *linear* conditions and force \(U=V=0\); the companion checks the ten nonzero determinants over \(\mathbb Q(\sqrt3)\).

For a nonzero physical chart, the following consequences are enough:

* If \(F_2\) or \(F_4\) is monochromatic, then \(P,Q\) are both nonzero and equal in absolute value, so \(F_3\) has exactly three values.
* If \(F_3\) is monochromatic, then \(F_2,F_4\) each have the number of distinct signed components in \(\{\pm x,\pm y\}\). This is at least three unless \(|x|=|y|\ne0\). In that exception,
  \[
   (L_0,T_0,L_1,T_1)=(c+s)(-x-y,x-y,x-y,x+y).
  \]
  The two \(D_i\) are equal and, in each of \(F_1,F_5\), one block contributes its central value and the other two distinct signed values. Thus \(k_1=k_5=3\).
* If \(F_1\) is monochromatic, then just one of \(x,X\) is nonzero. One coset has radius \(R\) and only its real component nonzero; the other has radius \(rR\) and only its own imaginary component nonzero. The three candidate values \(3/4+3R^2\pm3R\) and \(3/4+3r^2R^2\) in \(F_4\) cannot coalesce at nonzero physical \(R\): a cross equality would require \(R=1/(1-r^2)>1\). Thus \(k_4=3\). In \(F_2\) the corresponding values are \(1/4+3R^2\) and \(1/4+3r^2R^2\pm\sqrt3\,rR\); they give \(k_2=3\) unless \(R=r/(\sqrt3(1-r^2))=1/6\), by the exact tangent double-angle identity.
* If \(F_5\) is monochromatic, one coset instead has its imaginary component of magnitude \(R\), and the other has its real component of magnitude \(rR\). In \(F_2\) the values are \(1/4+3R^2\pm\sqrt3 R\) and \(1/4+3r^2R^2\). A cross equality would require \(R=1/(\sqrt3(1-r^2))>1/\sqrt3\). This is unphysical, so \(k_2=3\).

Hence, globally, \(\sum_{i=1}^5 k_i\geq10\): there is at most one monochromatic stratum, and that occurrence forces at least three values in another. If the union has at most seven values, its cardinality is at least three less than this sum. If there were only one pair of intersecting strata, they would have at least three shared values and the three other disjoint strata would contribute at least \(1+2+2\), making at least eight distinct values. Thus two different pairs of strata must intersect.

For \(R<1/6\), the same consequences also show \(k_1+k_2+k_3+k_5\geq8\). With no monochromatic one of these four this is immediate. In the remaining cases the bullet for the one monochromatic stratum forces another stratum **among these four** to have at least three values: the additional \(R<1/6\) condition handles the \(F_1\) bullet. Therefore at least two of these four strata share a value in any seven-value configuration with \(R<1/6\).

## An explicit radical radius floor

In lengths, the four relevant strata \(F_1,F_2,F_3,F_5\) have offset baselines \(s,1/2,1/\sqrt2,c\), respectively. The perturbation bounds from their midpoint displacements are \(2R,\sqrt3R,2R,2R\), respectively, by the triangle inequality in both directions. If \(R<3/50\), all pairs among the four interval bands are disjoint except possibly \(F_2,F_3\). For example, the successive inequalities needed besides that possible overlap are
\[
\begin{aligned}
 s+2R&<1/2-\sqrt3R,&s+2R&<1/\sqrt2-2R,\\
 1/2+\sqrt3R&<c-2R,&1/\sqrt2+2R&<c-2R .
\end{aligned}
\]
They follow already by checking at \(R=3/50\) over the exact radicals (the companion does so). Thus a putative solution in this range needs an \(F_2/F_3\) equality.

Write \(W=U\) or \(V\) for the coset contributing that \(F_2\) value, and \(\xi=y\) or \(Y\) for its relative imaginary coordinate. An equality \(1/4+3|W|^2+\varepsilon\sqrt3\xi=1/2+P^2+Q^2+\sigma P+\eta Q\) gives
\[
 \frac14=3|W|^2-(P^2+Q^2)+\varepsilon\sqrt3\xi-\sigma P-\eta Q.
\]
The linear part is at most \(LR\), with \(L=\sqrt{5+2\sqrt3}+\sqrt2\). Indeed, for \(W=U\), the coefficient vectors on \((x,y)\) and \((X,Y)\) are \((\eta,\varepsilon\sqrt3-\sigma)\) and \((-\sigma,-\eta)\); their norms are at most \(\sqrt{5+2\sqrt3}\) and \(\sqrt2\). For \(W=V\) the roles are reversed. Independently, the shared length is at most \(1/2+\sqrt3R\) by its \(F_2\) description. Its \(F_3\) description gives a lower bound \(1/\sqrt2-\sqrt{P^2+Q^2}\) by the reverse triangle inequality. Thus
\[
 \sqrt{P^2+Q^2}\geq d-\sqrt3R>0,\qquad d=1/\sqrt2-1/2.
\]
Consequently
\[
 \frac14\leq 3R^2-(d-\sqrt3R)^2+LR=-d^2+(L+2\sqrt3\,d)R.
\]
This proves the stated bound below \(3/50\); it is automatic above \(3/50\), since the exact radical bound is smaller. The argument has not used the seven exterior vertices, and does not exclude \(R\) above this explicit floor.

## Companion check

The standalone SymPy file checks the five linear atlas equations, identifies all 40 cross squares with the stated strata, verifies the ten linear monochromatic determinants and the diagonal and \(1/6\) identities, and checks the radical comparisons used in the proof. It performs no floating-point search or root cut.
