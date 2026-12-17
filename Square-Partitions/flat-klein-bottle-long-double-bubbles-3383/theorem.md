# Double bubbles on long flat Klein bottles: all areas and all minimizing types

## Abstract

For the flat Klein bottle with one-sided core length 1 and area at
least 3, the minimum separating perimeter of three prescribed positive
areas is exactly the infinite Möbius-strip score for the two smaller
areas. We determine all minimizing placements and ties. We also prove a
criterion valid on every aspect ratio: the compact minimum is at most
the area if and only if the Möbius score is, and in that case the two
values again agree with the same classification.

The key is to find a pure circle on which to cut. Mere total variation
suffices at area at least 4. To reach 3, we use separate horizontal
projections and vertical arc counts for each label. This treats a regime
of the compact Klein-bottle question of Corneli et al. [C, Remark 6.7],
not all compact Klein bottles.

## 1. Statement

Use the flat quotient
\[
 Q_R=\mathbb R^2/\langle(x,s)\mapsto(-x,s+1),\
                              (x,s)\mapsto(x+2R,s)\rangle,\quad R>0 .
\]
It has area \(2R\). Radially this is \(0\le x\le R,\ s\bmod 2\), with
\(s\sim s+1\) on each of the two endpoint circles separately. These
endpoints give the two one-sided cores. Prescribe positive label areas
\[
                    a\le b\le d,\qquad a+b+d=2R .
\]
Use arbitrary measurable partitions up to null sets, with cost \(P\)
equal to half the sum of their three distributional perimeters. Denote
the minimum by \(I_R(a,b,d)\); it exists by BV compactness on the closed
surface and lower semicontinuity.

Write \(M=\mathbb R^2/\langle(x,s)\mapsto(-x,s+1)\rangle\). We use the
infinite-strip classification [3380], with
\[
 c=\sqrt{8\pi/3-2\sqrt3},\qquad L(a)=2+c\sqrt a,\qquad
 I_M(a,b)=\min\{F(a,b),C(a,b),L(a),4\}.
\]
Here \(F\) is the planar standard double-bubble score, and \(C\) the
symmetric chain score defined by [3380, §2, (1)–(2)], with value
\(+\infty\) for a missing parameter pair.

**Theorem.** For every \(R>0\),
\[
 I_R(a,b,d)\le 2R\quad\Longleftrightarrow\quad I_M(a,b)\le2R .
\]
If either inequality holds, **or if \(R\ge3/2\)**, then
\[
                         \boxed{I_R(a,b,d)=I_M(a,b)} .
\]
In this range all scores attaining the minimum give the indicated
minimizers, and there are no others:

1. **\(F\).** Every standard planar double bubble of areas \(a,b\)
   projected to \(Q_R\) preserving both areas and perimeter. The rest
   has area \(d\).
2. **\(C\).** The single symmetric pair of [3380, §2] centered on either
   one-sided core, with the rest of area \(d\).
3. **\(L\).** Two bands around opposite cores, sharing one interface
   with a lens of area \(a\) inserted in it. In the radial description
   the original interface has coordinate \(w=(b+a/2)/2\) measured
   from the core on the \(b\)-side. The remaining bands have areas
   \(b,d\). The lens is the projected translate of
   \[
               r[B_1(e_x/2)\cap B_1(-e_x/2)],\qquad
                             r=2\sqrt a/c ,
   \]
   centered on the interface, with \(B_1(v)\) the unit disk about \(v\).
4. **\(4\).** The three consecutive radial bands in **any order**.
   A band of area \(v\) uses radial width \(v/2\); two are central
   Möbius bands and one is an annulus.

Include all axial shifts and reflections, exchanges of the two cores
and permutations of tied areas. In particular the three-band arrangement
wins exactly when \(a\ge4/c^2\) in this range, alone above the threshold
and tied only with the lens at equality. For one-sided length \(h\),
normalize all lengths by \(h\) and areas by \(h^2\) first; the long
regime is area at least \(3h^2\).

## 2. Comparing the two smaller masses

We need the following direction of monotonicity, including strictness.
If \(0<a\le b,\ a\le u\le v,\ b\le v\), then
\[
                         I_M(u,v)\ge I_M(a,b).
\]
At equality a winning planar or chain score for \(u,v\) requires
\((u,v)=(a,b)\), and a winning lens score requires \(u=a\).

**Proof.** The statements for each of the scores \(F,L,4\) follow
immediately from strict planar monotonicity [F, Corollary 2.10], strict
monotonicity of \(L\), and constancy of 4. For the chain, suppose
\(C(u,v)\le I_M(a,b)\le4\) and the pairs are distinct. We will decrease
the masses to \(a,b\) along the line segment of sorted pairs. We must
check that the inverse chart cannot end prematurely.

Use \(x,y,z,\beta,\delta,v_\pm,J,M_0\) from [3380, §2], with \(x\)
here denoting chord length rather than radial position. The smaller and
larger masses are \(B,A\), respectively. The derivative signs for
\((A+B,B)\) there give a nonsingular inverse. The formulas extend
smoothly across \(y=1/2\), where the two masses agree and
\(\partial_y(A-B)>0\) by the displayed lower bound there. Thus the
inverse continues locally on sorted pairs, including the diagonal.
In these coordinates
\[
                dC=\frac{2\sin v_-}{z}\,dB+
                    \frac{2\sin v_+}{y}\,dA .
\]
Indeed substitute (1)–(2) of [3380], using \(J'=\sin(v) M_0'\),
\(J-2\sin(v)M_0=\cos v\), and
\(\sin v_-/z-\sin v_+/y=\sin\delta/x\). Both coefficients are
positive. The score therefore decreases strictly.

At a first failure to continue, including a missing final endpoint,
take a convergent subsequence of parameters in the closed rectangle.
The limit cannot have \(x=1\), since \(C>2(1+x)\) and the score has
already strictly decreased below 4. The corner \(x=0,y=1\) gives zero
smaller area. Put \(m=M_0(\beta)=\pi/3-\sqrt3/2<1/5\).

* If \(x\to0,\ y\to y_0<1\), then \(\delta\to0\). The limiting masses
  are \(m(1-y_0)^2,my_0^2\), so comparison with two disks gives
  \(I_M(a,b)\le F(a,b)\le2\sqrt{\pi m}<2J(\beta)\), the limiting
  chain score.
* If \(y\to1,\ x\to x_0>0\), then \(\delta\to\beta\). The limiting
  smaller mass is \(mx_0^2\), so
  \(I_M(a,b)\le2+cx_0\sqrt m<2[J(2\beta)+x_0J(\beta)]\), again
  strictly below the limiting chain score.

Both contradict the score bound on the segment. Thus the inverse
reaches the final pair, giving \(C(a,b)<I_M(a,b)\), impossible.
This proves the comparison. \(\square\)

## 3. Realizing every tying score

Throughout the range of the theorem where the classification is
claimed, it suffices here to assume \(I_M(a,b)\le2R\) or \(R\ge3/2\).
Three radial bands always give 4. For a planar winner the standard
bubble has diameter less than \(F/\pi\) [C, Proposition 5.1.1], hence
less than both \(2\) and \(R\): use \(F\le4\), and \(F\le2R\) when
\(R<3/2\). It fits inside the open radial annulus. All placements
preserving areas and cost of course give the same score.

A chain winner with chord parameter \(x\) has transverse extent from
its core at most \(x/2+1/(2\sqrt3)\). This follows from the outer
half-angles at most \(\pi/3\) and axial chords at most 1. This extent
is less than \(R\), since either \(R\ge3/2\) or \(2R\ge C>2(1+x)\).
Thus it fits at either core.

For a lens winner use the support lines at \(\pm w\) modulo \(2R\)
in the orientation cover, with the lenses exchanged by the glide.
The two adjacent gaps between lines are \(2w\) and
\(2(R-w)=d+a/2\ge2w\). By [3376, §5], since \(L\le F,4\), we have
\(w>r/4\), axial span \(\sqrt3 r<2\), and even \(\sqrt3 r<1\) if
\(w\le r/2\). Thus every lens clears the next support line. Adjacent
lenses are disjoint either by radial separation or by their unit
axial offset, and copies two lines apart have separation
\(2R\ge4w>r\). Each original band loses \(a/2\) downstairs, and
the cost is exactly \(L\) as in [3376]. In particular this construction
does not assume that the lens avoids both cores.

## 4. Cutting at a pure radial level

A radial level \(x\in(0,R)\) is **pure** if its circle of length 2
belongs almost everywhere to one label. All cuts below are chosen
from positive-measure sets of such levels, at typical points where the
slice agrees with both traces and the level carries no perimeter.
We use standard BV slicing, traces and partition structure [BV] in
local flat charts.

**Cut lemma.** Any partition costing \(P\le4\) with a positive measure
of pure radial levels satisfies \(P\ge I_M(a,b)\). At equality it is
one of the listed arrangements.

**Proof.** Fix a typical pure circle of label \(D\), and let the other
two areas in increasing order be \(u,v\). Then \(u\ge a,\ v\ge b\).
Cut there; each piece is a central part of a copy of \(M\), using the
respective core. Extend both by label \(D\) without perimeter cost.
Their costs sum to \(P\).

If one piece costs less than 2, its bounded union of non-\(D\) labels
has perimeter less than 2. By [3376, §§1–2] it has a section in the
orientation cylinder \(\mathbb R\times(\mathbb R/2\mathbb Z)\): a
choice of half its lift, exchanged with the other half by the glide,
preserving area and perimeter. The two labels inherit these sections
by intersection. Translate the bounded section far into the cylindrical
end of the other extended piece. It fits there disjointly with a
positive gap and with no added cost. This gives
\[
                        P\ge I_M(u,v)\ge I_M(a,b)
\]
by §2. At equality the finite union cannot occupy both separated
pieces: in every minimizer of [3380] its measure-theoretic support
(the complement of the largest open set of zero occupied measure)
is connected. Hence one original piece has only label \(D\), and
the other, extended by \(D\), is itself a minimizing partition of
\(M\) with masses \(u,v\).

The planar and chain cases require \(u=a,v=b\) by §2. The lens case
requires \(u=a\); its other two masses \(b,d\) occupy opposite sides
of the support circle, with either choice of core. Nested bands give
the radial bands in §1. Each corresponding score ties the minimum.

Otherwise each piece costs 2. Then \(P=4\ge I_M(a,b)\) and equality
requires \(a\ge4/c^2\) by [3380]. We use two observations:

* On \(M\), a cluster of cost at most 2 with two positive bounded
  labels has total bounded area at most \(1/\pi\). Indeed [3380]
  forces the planar score at most 2, and planar isoperimetry applies
  to the union.
* A single bounded label of area greater than \(1/\pi\) and perimeter
  2 on \(M\) must be a central band. It cannot admit a section by
  [3376, (2)], so its complement admits one. The pure-end argument
  of [3376, §2] already spends 2 in absolute \(x\)-variation of
  that section. Hence there is no \(s\)-variation. The resulting line
  profile has just one jump because the circumference is 2. The
  section is a half-cylinder, and subtracting it and its glide mate
  leaves a central band.

If either piece had both bounded labels, each would contribute at
most \(1/\pi\) there. Both would remain positive on the other piece,
with total greater than \(1/\pi\), since \(u,v\ge4/c^2\). This
contradicts the first observation. Each piece must therefore carry
just one distinct bounded label, of full area greater than \(1/\pi\).
The second observation gives the two central bands, with \(D\) the
intervening annulus. \(\square\)

## 5. Why the cut exists

Write \(p_i\) for the perimeter of chamber \(E_i\) of label \(i\), and set
\[
  Y_i=\frac12\int_{\partial^* E_i}|\nu_s|\,d\mathcal H^1,\qquad
  Z_i=\frac12\int_{\partial^* E_i}|\nu_x|\,d\mathcal H^1 .
\]
The absolute components are well defined despite the glide. In
particular
\[
 P=\tfrac12\sum_i p_i\ \ge\ \sum_i\sqrt{Y_i^2+Z_i^2}
                       \ \ge\ \sqrt{(\sum_iY_i)^2+(\sum_iZ_i)^2}.
 \tag{3}
\]
Here \(Y_i\) integrates half the number of jumps of the label's
indicator on the circles \(x=\mathrm{const},\ s\bmod2\), over
\(0<x<R\). Similarly \(Z_i\) integrates half the number on circles
\(s=\mathrm{const},\ x\bmod 2R\), over \(0<s<1\). These formulas
include all seam contributions: one can slice on the orientation
torus of periods \(2R,2\) and divide by two.

Suppose the pure radial levels have measure zero. Then
\(\sum_iY_i\ge2R\). In fact \(P>2R\): equality in (3) would force
every \(Z_i=0\), so on the orientation torus each indicator depends
only on \(s\). By the glide it is 1-periodic, and all three labels
have positive measure. A full vertical circle of length 2 then costs
at least six jumps, a contradiction. This proves the cut exists for
\(P\le2R\), independently of what follows.

We now show it also exists when
\[
                R\ge3/2,\qquad P\le\min\{4,2+c\sqrt a\}.             \tag{4}
\]
Continue assuming almost every radial level is mixed, and put
\(q=P-2\). Then \(1\le q\le2\), and each label has area at least
\(a\ge q^2/c^2>q^2/5\).

Let \(X_i\) be the measure of the set of \(s\bmod1\) whose horizontal
circle has positive length of label \(i\). Call this projection full
if \(X_i=1\). For a nonfull projection,
\[
                            |E_i|\le X_iY_i.                       \tag{5}
\]
Indeed at a typical radial level each occupied arc of \(i\) projects
modulo 1 into this set up to a null set, by Fubini and the glide
identification. Such an arc must have length less than 1 and projects
injectively, so has length at most \(X_i\). Since the level is mixed,
the number of these arcs is half the number of indicator jumps.
Integrate to obtain (5).

There must be a full projection: otherwise each mixed radial circle
has at least three arcs since none has length 1 or more. This gives
\(P\ge3R>4\). If all three projections are full, then
\(\sum_i Z_i\ge3\), so \(P\ge\sqrt{(2R)^2+9}>4\). It remains to
consider two cases. The terminating decimals below are exact rationals;
each pair of coefficients used to bound a Euclidean norm has squared
sum at most 1.

**Two full projections.** Denote these labels by \(U,V\) and the
third by \(W\). Both \(Z_U,Z_V\ge1\), and \(Z_W\ge X_W\).
Let \(T=Y_W>0\). By (3), using \(Y_U+Y_V\ge2R-T\), and then (5),
\[
 \begin{aligned}
 P&\ge .88T+.47X_W+.65(2R-T)+.75\cdot2\\
  &\ge 3.45+.23T+.094q^2/T\\
  &\ge 3.45+2\sqrt{.23\cdot.094}\,q
         >3.45+.29q>2+q ,
 \end{aligned}
\]
impossible since \(q\le2\).

**One full projection.** Call this label \(W\) and the others \(U,V\).
Then \(Z_U\ge X_U,\ Z_V\ge X_V\), and
\(Z_W\ge\max(X_U,X_V)\). Set \(T=Y_U+Y_V\). By (5),
\[
            X_U+X_V\ge\frac{q^2}{5}(1/Y_U+1/Y_V)
                          \ge\frac{4q^2}{5T}.
\]
Let \(e\) be the measure of radial levels missing \(W\). These mixed
circles have at least four arcs: only \(U,V\) occur, alternating,
and each arc has length less than 1. Every other typical radial level
has at least one arc of \(W\) and at least one of the other labels.
Therefore
\[
        T\ge R+3e,\qquad Y_W\ge R-e\ge (4R-T)/3 .
\]
Applying (3) with the indicated rational coefficients gives
\[
 \begin{aligned}
 P&\ge .84 T+.54(X_U+X_V)+.95(4R-T)/3+.31(X_U+X_V)/2\\
  &\ge1.9+(.84-.95/3)T+.556q^2/T .
 \end{aligned}
\]
Completing the square gives \(.556q^2/T-q\ge-T/(4\cdot.556)\).
But \(.84-.95/3-1/(4\cdot.556)>1/15\), and \(T\ge R\ge3/2\).
Hence \(P>2+q\), another contradiction. This proves the cut under
(4).

## 6. Conclusion and scope

If \(I_M(a,b)\le2R\) or \(R\ge3/2\), §3 realizes every winning score,
so \(I_R\le I_M\le4\). A minimizer has a pure cut by §5, since either
its cost is at most \(2R\) or (4) applies. The cut lemma gives the
opposite inequality and all equality cases. Conversely if
\(I_R\le2R\), a minimizer costs at most 4 by the radial competitor,
has a cut by §5, and hence gives \(I_M\le I_R\le2R\). This proves
the theorem.

The theorem does not settle the range \(R<3/2,\ I_M(a,b)>2R\).
In particular it gives no general exclusion of competing windings on
shorter compact quotients.

## References

* [3380] [The double-bubble problem on the infinite flat Möbius strip](https://github.com/blakestone-x/math/blob/2da281b572d1ff821f6cacc63ed1f1974ffeaf7b/Square-Partitions/flat-mobius-double-bubble-classification-3380/theorem.md).
* [3376] [Double bubbles on the infinite flat Möbius strip: a sharp band threshold and the two outer regimes](https://github.com/blakestone-x/math/blob/5939a4f3303acb9f6304015e9968c2cbcd2015de/Square-Partitions/mobius-double-bubble-band-threshold-3376/theorem.md).
* [C] J. Corneli et al., [The Double Bubble Problem on the Flat Two-Torus](https://arxiv.org/pdf/math/0308262), especially Remark 6.7 and Proposition 5.1.1.
* [F] J. Foisy et al., [The standard double soap bubble in R² uniquely minimizes perimeter](https://msp.org/pjm/1993/159-1/pjm-v159-n1-p03-p.pdf), Corollary 2.10.
* [BV] L. Ambrosio, N. Fusco, D. Pallara, *Functions of Bounded Variation and Free Discontinuity Problems*, Oxford, 2000.

No priority, external peer review or formal verification is asserted.
