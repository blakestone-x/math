# Exact multiple covering of tori by open rectangular boxes of reciprocal-integer side lengths

January 2, 2027. A companion to Liran Rotem, Alon Schejter and Boaz A. Slomka, *The complex Illumination problem*, Combinatorica 46 (2026), Article 3, DOI 10.1007/s00493-025-00195-7. Their Theorem 1.6 and Propositions 2.3 and 2.7 determine the ordinary covering number of a flat torus by open cubes with equal reciprocal-integer side lengths, and Section 1.2 of their Appendix discusses the more general torus covering question. Here we give an exact formula for all unequal reciprocal-integer side lengths, simultaneously for every positive integer covering multiplicity. The construction is a single explicit sorted mixed-radix progression of distinct translates. We also quantify a left-neighborhood of side lengths on which the exact count is unchanged, and transfer the result to a coordinate-dependent finite-distance point-illumination problem for polydiscs, in the convention of their Appendix A. The equal-side ordinary theorem and the geometric reduction are credited, not claimed as new.

## 1. Statements

Write \(\mathbb T=\mathbb R/\mathbb Z\), and give \(\mathbb T^d\) Haar probability measure. For positive side lengths \(0<\epsilon_j\le1\), let
\[
 Q(\epsilon)=\prod_{j=1}^d(0,\epsilon_j)\subset\mathbb T^d,
\]
where each interval is projected into \(\mathbb T\). In particular \((0,1)\) means the circle with the endpoint class 0 removed, not the entire circle. For a positive integer \(k\), define \(N_k(Q)\) as the smallest size of a finite family of translates of \(Q\) such that every point of \(\mathbb T^d\) lies in at least \(k\) members of that family, counted with occurrences. We allow repetitions in the definition; the optimal construction below in fact has pairwise distinct translates. Let \(N_1\) be the usual translative covering number.

**Theorem A (exact reciprocal rectangular multicovers).** For integers \(m_1\ge m_2\ge\cdots\ge m_d\ge1\), define \(A_1=1,\ A_j=\prod_{i<j}m_i\) for \(j=2,\ldots,d+1\). Then
\[
 \boxed{\quad N_k\!\left(\prod_{j=1}^d(0,1/m_j)\right)
    = kA_{d+1}+\sum_{j=1}^d A_j
    = k m_1\cdots m_d+1+m_1+\cdots+m_1\cdots m_{d-1}.\quad}
 \tag{1}
\]
For arbitrary ordering of the side lengths, first sort their reciprocals in nonincreasing order in this formula (coordinate permutation preserves the covering number). There is an optimal family of distinct translates with explicit translation vectors
\[
 v_i=(A_1 i/B,\ldots,A_d i/B)\in\mathbb T^d,
 \qquad 0\le i<B,\qquad B=kA_{d+1}+\sum_{j=1}^d A_j.       \tag{2}
\]
If all the denominators equal \(m\ge2\), this is \(k m^d+(m^d-1)/(m-1)\); at \(k=1\) it is exactly the prior Rotem–Schejter–Slomka theorem. If every \(m_j=1\), the value is \(k+d\).

There is also an explicit plateau in the unequal-side parameter space. For each \(j\), write
\[
 P_j=\sum_{i<j}A_i,\qquad
 \eta_j=\frac1{m_j}
    -\frac{A_j-(m_j-1)P_j}{m_jB}.
 \tag{3}
\]
The quantities \(\eta_j\) are strictly positive and strictly smaller than \(1/m_j\). For every vector \(\epsilon\) with
\[
                    \eta_j<\epsilon_j\le1/m_j
                    \quad(1\le j\le d),                    \tag{4}
\]
the exact same value \(N_k(Q(\epsilon))=B\) holds, with the same translates (2). The threshold \(\eta_1=b_1/B\) for the first sorted coordinate is exact on the left, if the other side lengths remain no larger than their reciprocal values: decreasing that side to \(\eta_1\) or below forces the covering number to increase. When all denominators equal, all \(\eta_j\) coincide and this gives the sharp entire left rectangular plateau in the coordinatewise lower region. We do not claim optimality of the remaining unequal-denominator plateau endpoints, or a general exact formula for arbitrary real side lengths.

**Theorem B (coordinate-dependent finite-distance illumination of the polydisc).** Put \(D=\{z\in\mathbb C:|z|\le1\}\), let \(m_1\ge\cdots\ge m_d\ge3\), and allow point light sources
\[
             v=(v_1,\ldots,v_d),\qquad |v_j|\le R_j,
             \qquad R_j=\sec(\pi/m_j).
\]
A light source illuminates a boundary point \(x\in\partial D^d\) in the usual point-source sense if \(x+t(x-v)\in\operatorname{int}D^d\) for some \(t>0\). Require every boundary point to be illuminated by at least \(k\) light sources. Then the exact minimum number of sources (even if repetitions are permitted) is the value \(B\) in (1); there is an optimal collection of distinct sources with \(|v_j|=R_j\). The same exact count applies throughout the interval of radii whose angular widths \(\epsilon_j=\arccos(1/R_j)/\pi\) satisfy (4) with \(R_j>1\). In the equal-distance, ordinary case this is the precise source interpretation in Appendix A.1; the coordinate-dependent and integer-multiplicity extensions follow from Theorem A.

## 2. The lower bound, with the strict endpoint correction

For any positive integers \(m_1,\ldots,m_d\) (in any order), let
\[
 b_d=k,\qquad b_{j-1}=m_j b_j+1,\quad j=d,d-1,\ldots,1.
 \tag{5}
\]
We show that \(b_0\) is a lower bound for the \(k\)-covering problem by \(Q=\prod(0,1/m_j)\).

The trivial zero-dimensional torus is a point, and a \(k\)-fold cover of it requires \(k\) members. For the inductive step, distinguish one arbitrary box of any proposed finite family. Suppose its first-coordinate start is \(t\in\mathbb T\). Consider the \(m_1\) slices at first coordinates
\[
                t,\ t+1/m_1,\ \ldots,\ t+(m_1-1)/m_1 .
\]
The distinguished box meets none of these slices: its first-coordinate interval is open with endpoints at the first two slice values (if \(m_1=1\), it is the circle missing \(t\)). Every other translate of the same box can meet at most one such slice, since any two slice values have circular separation at least \(1/m_1\), while its first-coordinate interval is open of length \(1/m_1\). For \(m_1=1\) the last assertion is trivial. On each slice, the intersections of all boxes meeting it are translates of the remaining \((d-1)\)-dimensional box, and form a \(k\)-fold cover of that slice by the original hypothesis. By induction each slice requires at least \(b_1\) occurrences. The disjoint collections of boxes hitting the different slices together with the distinguished box therefore give at least \(m_1b_1+1=b_0\) members. The proof works with repeated translates, counting occurrences, as stipulated.

For completeness, the strict open-endpoint correction can also be seen from a general multiplicity argument. A finite \(k\)-cover by arbitrary open box side lengths \(\epsilon_j\) has, on every first-coordinate slice, at least \(N_k\) for the remaining sides. Let this latter integer be \(c\). If the original family has cardinality \(F\), integrate the slice active-box count to get \(F\epsilon_1\ge c\). Equality is impossible: at an endpoint of one projected interval that interval is absent, while the at least \(c\) other open intervals containing the endpoint all contain a common neighborhood. On the interior side of the omitted interval this would give multiplicity at least \(c+1\) on a nonempty interval, contradicting an almost everywhere constant count \(c\). Thus \(F>\!c/\epsilon_1\), giving the integer recursion \(\lfloor c/\epsilon_1\rfloor+1\). For equal sides and \(k=1\), the corresponding recursive lower bound is already Rotem–Schejter–Slomka Proposition A.3; the ordinary reciprocal slicing proof is their Proposition 2.3. We explicitly retain the strict endpoint correction for the integer multicover and unequal-side cases.

Unwinding (5) gives
\[
 b_0=k\prod_{j=1}^d m_j+
      1+m_1+m_1m_2+\cdots+m_1m_2\cdots m_{d-1}.
\]
The same lower bound is available for any permutation of the coordinate order. Among those permutations the nonincreasing order of denominators maximizes the prefix-product sum: swapping any adjacent out-of-order pair affects only the prefix ending at the first element of the pair, and putting the larger element first increases or preserves that prefix; all longer prefixes and the full product stay the same. Hence we use the nonincreasing arrangement in Theorem A.

## 3. Exact sorted mixed-radix construction

Use (5) henceforth for the sorted denominators. For each \(j\), the recursion gives the useful identity
\[
             B=b_0=P_j+A_j b_{j-1},\qquad
             A_j=\prod_{i<j} m_i,\quad P_j=\sum_{i<j} A_i .
 \tag{6}
\]
For \(j=1\) the sum is empty and zero. A decisive elementary inequality is
\[
                         A_j>(m_j-1)P_j.                   \tag{7}
\]
If \(m_j=1\) this simply says \(A_j>0\). Otherwise, because all previous denominators are at least \(m_j\), we have
\[
 \frac{P_j}{A_j}
   =\sum_{i<j}\frac1{m_i m_{i+1}\cdots m_{j-1}}
   \le\sum_{l=1}^{j-1}m_j^{-l}<\frac1{m_j-1}.
\]
This is exactly where the sorted order matters for the upper construction.

Consider the \(B\) translation vectors (2); their first coordinates are pairwise distinct modulo 1, so they are distinct translates (in the case \(m_j=1\) the corresponding projected intervals still each have a unique omitted endpoint). Fix any target \(x=(x_1,\ldots,x_d)\in\mathbb T^d\). We will exhibit at least \(k\) distinct original indices \(i\) whose vector \(v_i\) satisfies
\[
     x_j\in (v_i)_j+(0,1/m_j)\qquad (1\le j\le d).            \tag{8}
\]
Equivalently, the phase \(A_j i/B\) modulo 1 must belong to the open interval \((x_j-1/m_j,x_j)\).

Initially all indices \(0,\ldots,B-1\) are retained, and their first-coordinate phases form a full uniform circle grid with individual cyclic gaps \(1/B\). Inductively at step \(j\) we have \(b_{j-1}\) retained indices, all of which satisfy (8) for coordinates below \(j\). Their current phases \(A_j i/B\bmod1\) are distinct and have individual cyclic gaps at least
\[
                            \delta=A_j/B.
\]
The initial case \(j=1\) has \(b_0=B,\ A_1=1\).

Start the increasing cyclic order of these phases at or immediately after the target endpoint \(x_j\). If an actual phase equals \(x_j\), place it first in that order; it is not selected. Retain only the **last \(b=b_j\)** indices in the cyclic order. Since \(b_{j-1}=m_jb+1\), the forward arc from \(x_j\) to the first selected index includes at least \(b_{j-1}-b=(m_j-1)b+1\) whole consecutive gaps. Its length is therefore at least
\[
                       M_j=((m_j-1)b+1)\frac{A_j}{B}.
 \tag{9}
\]
This lower bound is strictly greater than \(1-1/m_j\). To see it, multiply the desired inequality by \(m_j B\) and use (6):
\[
\begin{split}
 m_j B M_j-(m_j-1)B
 & =m_j((m_j-1)b+1)A_j
       -(m_j-1)\big(P_j+A_j(m_jb+1)\big)\\
 &=A_j-(m_j-1)P_j>0 ,
\end{split}
\]
by (7). Consequently the backward distance from every selected phase to \(x_j\) is strictly less than \(1/m_j\), and is nonzero (since any coincident phase was placed first and at least one index was omitted). This proves membership in the needed open interval (8), so all retained indices now satisfy the first \(j\) coordinates.

If \(j=d\), there are \(b_d=k\) such indices and we are done. If \(j<d\), their next-coordinate phases are obtained by multiplication by \(m_j\), because \(A_{j+1}=m_jA_j\). The current selected block lies in an open interval of length \(1/m_j\); multiplication by \(m_j\) is injective on it modulo 1 and preserves its linear cyclic order within that block. Thus its \(b-1\) internal gaps are all multiplied by \(m_j\).

To verify the remaining cyclic gap, the omitted block consists of \(b_{j-1}-(b-1)\) consecutive old gaps, whose total length \(R\) satisfies
\[
 R\ge (b_{j-1}-b+1)\delta
      = M_j+\delta.
\]
The span of the retained block before multiplication is \(1-R\). After multiplication its span is \(m_j(1-R)<1\), so the new closing gap is \(1-m_j(1-R)\). Since \(M_j>1-1/m_j\), this gives
\[
 1-m_j(1-R)\ge1-m_j+m_j M_j+m_j\delta>m_j\delta .
\]
All internal multiplied gaps are at least \(m_j\delta\) as well. This proves the spacing invariant for the next coordinate with \(\delta'=A_{j+1}/B\), for any retained block. The same reasoning works when \(m_j=1\), in which case multiplication is just the identity and the open interval omits its endpoint class as required.

Together with the inductive cardinalities, the construction finds \(k\) distinct indices meeting all the open-coordinate conditions for every target point. Thus (2) is a \(k\)-fold cover by the specified number \(B\) of boxes. With the lower bound in §2 this proves (1).

## 4. An explicit left plateau for the side lengths

The selection proof just given controls the backward distance of a selected phase to the target by at most \(1-M_j\), with \(M_j\) as in (9). From the exact algebra above,
\[
 1-M_j=\frac1{m_j}
       -\frac{A_j-(m_j-1)P_j}{m_jB}=\eta_j .
\]
These values are positive: \(M_j=(b_{j-1}-b_j)\delta\), where the original circle has \(b_{j-1}\) gaps at least \(\delta>0\), so \(M_j\le 1-b_j\delta<1\). They are strictly less than \(1/m_j\) by (7).

Now suppose \(\eta_j<\epsilon_j\le1/m_j\) for all \(j\). The very same selection at every step has backward distance at most \(\eta_j<\epsilon_j\), hence satisfies the smaller target interval in that coordinate. The multiplication and gap arguments in §3 use only the retained block and the original reciprocal threshold, which is still at least \(\epsilon_j\); they therefore continue to hold without change. This proves the upper bound \(B\) for the smaller box. The lower bound follows simply by inclusion of the smaller boxes in the original reciprocal boxes under the same translates, since the latter already require \(B\). This proves the explicit plateau (4).

For equal denominators \(m\ge2\), the formula \(A_j-(m-1)P_j=1\) is immediate from summing the geometric series; thus the construction gives the uniform explicit interval
\[
           1/m-1/(mB)<\epsilon_j\le1/m
\]
in every coordinate, even independently when the \(\epsilon_j\)'s are unequal. For equal ordinary sides, existence of a left-neighborhood with constant covering count already follows from the compactness argument of Rotem–Schejter–Slomka Lemma A.2; the present explicit interval and its mixed and multiple-cover version describe what the sorted radix grid itself guarantees. This endpoint is in fact exact on the left when all denominators are equal. More generally, for the first sorted coordinate we have \(P_1=0,A_1=1\) and \(B=m_1b_1+1\), so \(\eta_1=b_1/B\). If \(\epsilon_1\le b_1/B\) and the other side lengths are no larger than their original reciprocal values, then every first-coordinate slice needs at least \(b_1\) members by Theorem A for the reciprocal remaining sides and monotonicity. The general strict slice-count bound of §2 now gives \(N_k(Q(\epsilon))\ge\lfloor b_1/\epsilon_1\rfloor+1\ge B+1\). When all denominators equal, permutation of the coordinates proves the same obstruction on lowering any one side to or below its common \(\eta\). Thus the displayed tensor plateau is exact among side vectors bounded above by the equal reciprocal widths (in particular the uniform left interval is exact). In the ordinary equal-side case the sharp threshold also follows from the original source radix construction and its lower recursion, and is not claimed as a new ordinary equal-side result. For unequal denominators we do not claim optimality of the other individual endpoints.

## 5. Coordinate-dependent point illumination

Consider allowed light sources with \(|v_j|\le R_j\), \(R_j>1\), for the product body \(D^d\) as in Theorem B. At an extreme point \(x\) of \(D^d\), each \(|x_j|=1\). The \(j\)-th coordinate of the illuminating ray is \(x_j+t(x_j-v_j)\), and
\[
 |x_j+t(x_j-v_j)|^2
 =1+2t(1-\Re(\overline{x_j}v_j))+t^2|x_j-v_j|^2.
\]
Hence some positive step enters the \(j\)-th open unit disc precisely when \(\Re(\overline{x_j}v_j)>1\). Simultaneously in all coordinates a single sufficiently small positive step works whenever all these inequalities hold. In particular an allowed source with some \(|v_j|\le1\) illuminates no product extreme point, so is irrelevant for any lower bound using these points. Otherwise increasing each modulus to \(R_j\), with the same phase, only enlarges its illuminated extreme-point set.

For each extremal-modulus source \(v_j=R_j e^{2\pi i\alpha_j}\), its illuminated extreme points, parameterized by the angle vector \(\beta\) with \(x_j=e^{2\pi i\beta_j}\), are exactly those satisfying
\[
 \operatorname{dist}_{\mathbb T}(\alpha_j,\beta_j)
      <\frac1{2\pi}\arccos(1/R_j)\quad\text{for every }j .
\]
Thus these are translates of an open rectangular box of side lengths
\(\epsilon_j=\arccos(1/R_j)/\pi\).
Conversely any translating vector of this box, shifted to its midpoint in each coordinate, is realized by such a source, independently in all coordinates. This is the exact coordinate-dependent extension of the point-source angular reduction in Rotem–Schejter–Slomka Proposition A.1.

A family illuminating all boundary points at least \(k\) times must in particular have this covering property for the extreme-point angle torus. The preceding enlargement to full coordinate moduli therefore gives
\(N_k(Q(\epsilon))\)
as a lower bound for the number of original sources (even when enlargements coincide, because the lower covering bound allows repetitions). Conversely take a \(k\)-fold torus covering with the explicit distinct translation vectors from §3 or §4, and realize the translated boxes by point sources at the respective maximal moduli. Every product extreme point is illuminated by at least \(k\) distinct such sources. If a boundary point has some coordinates strictly inside their discs, extend its boundary coordinates to a tuple with every coordinate on the unit circle, keeping the active coordinate values unchanged. The \(k\) sources illuminating that extreme tuple have strictly inward rays at all of the original point's active coordinates. At each of its inactive coordinates the current value is already interior, so remains interior for all sufficiently small steps by continuity. Thus each of the \(k\) sources also illuminates the original boundary point. This proves the converse without presupposing a separate general point-source reduction for multiplicities.

When \(m_j\ge3\) and \(R_j=\sec(\pi/m_j)>1\), these side lengths are exactly \(1/m_j\). Applying Theorem A proves the stated point-illumination formula with \(B\) distinct sources, and (4) gives the additional plateau in coordinate-dependent radii. The geometric statement concerns this product constraint on source coordinates, not a bound on Euclidean distance to the body.

## Prior and scope

* L. Rotem, A. Schejter and B. Slomka, [*The complex Illumination problem*](https://link.springer.com/article/10.1007/s00493-025-00195-7), Combinatorica 46 (2026), Article 3, DOI 10.1007/s00493-025-00195-7. Theorem 1.6 and Propositions 2.3 and 2.7 give the exact ordinary equal-side reciprocal formula and its torus radix construction. Proposition A.3 gives the arbitrary equal-side nested-floor lower bound; Lemma A.2 gives a qualitative left-neighborhood for ordinary open cubes; Proposition A.1 identifies ordinary and fractional distance-constrained polydisc illumination with equal-side torus rectangles (cubes). These are antecedents of our sorted mixed-radix and multiple-cover extension; neither the prior equal-side ordinary formula nor the prior ordinary geometric reduction are claimed as new.
* R. J. McEliece and H. Taylor, *Covering tori with squares*, Journal of Combinatorial Theory A 14 (1973), 119–124, DOI \(10.1016/0097\text{-}3165(73)90069\text{-}1\); equal-side torus square covering and the nested-ceiling volume/slicing lower bound for closed cubes, as cited in the original source. I. I. Bogdanov, O. R. Grigoryan and M. E. Zhukovskii, *On Coverings of Tori with Cubes*, Doklady Mathematics 105 (2022), 75–77, DOI 10.1134/S1064562422020077 and its erratum; equal-side arbitrary-\(\epsilon\) dimension-three bounds. We do not replace those general side-length results.

The exact formula (1) treats reciprocal integer lengths, including unit open intervals, and any integer multiplicity in all finite dimensions. It allows repeated translates for the lower bound and attains it without repetitions; (4) additionally gives the stated left plateau. It is not an exact solution of the source's full arbitrary-real equal-side torus covering question, nor of the arbitrary-real mixed-side problem.

Current-source and internal verification: Rotem–Schejter–Slomka Combinatorica 46 (2026), Article 3, Theorem 1.6, Propositions 2.3 and 2.7, Appendix A.1 and A.3 and Lemma A.2 were directly checked, alongside the earlier McEliece–Taylor equal-side torus result and Bogdanov–Grigoryan–Zhukovskii equal cube results. Canonical repository broad alias screening passed. Fresh live WRS/AIRR at 08:47 UTC January 2, 2027 (14,045 and 5,368 records respectively) and targeted direct current searches found no matching anisotropic reciprocal-rectangle integer-multicover theorem. Four independent mathematical cold reconstructions (director and three reviewers) checked the complete mixed-radix proof, strict multiplicity lower bound, explicit plateau and sharp equal-side/first-coordinate endpoints, and coordinate light-source reduction in the 20,458-byte core. These are internal mathematical checks, not external peer review or a machine-checked proof.
