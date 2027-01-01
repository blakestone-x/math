# Rational-angle spherical coordinates and distances in every dimension: exact classification by 2-adic valuations

Blake Stone — January 1, 2027

## Abstract

The modern Diophantine question suggested by al-Battānī's ninth-century astronomical distance formula asks which spherical distances, latitudes and longitudinal separations can all be rational numbers of degrees. The recent historical collection *Forgotten open questions II* gives the earlier classification of the right or equatorial slices, but leaves open whether a genuine solution with both latitudes nonzero and separation different from ninety degrees can exist. Our December 30, 2026 paper already gave the complete negative answer by a Mann torsion bound and exact finite-field/cyclotomic sweeps. Here we give a new, short, self-contained proof of the same classification, replacing that computational and torsion-order apparatus by a single 2-adic valuation comparison. The seven-cosine equation needs no classification of length-24 vanishing sums of roots of unity: at a place above 2, the two terms on its factored right side have unequal valuations, and the smaller valuation is at most \(3/2\), whereas the left side has valuation at least 2. The same argument determines all boundary slices. Moreover the valuation mechanism extends to give a complete classification of two points in arbitrary-dimensional standard hyperspherical coordinates whose coordinate latitudes, longitudinal separation and mutual angular distance are rational multiples of \(\pi\). The higher-dimensional statement restricts all nonzero coordinate latitudes to one elementary support pattern, or to a second pattern with exactly one deepest shared latitude; it is proved by a unique smallest valuation among the terms of the nested cosine law. The two-dimensional result is equivalently a complete classification of spherical triangles whose three sides and one specified interior angle are rational multiples of \(\pi\). We explicitly credit the prior Conway–Jones/Myerson classifications of the degenerate slices. The historical problem is the modern question prompted by al-Battānī's work, not a Diophantine question he himself posed.

## 1. Exact source and classification

The primary modern statement is F. Alderliefste, *Forgotten open questions II. Twenty more problems from classical works, al-Battānī to Ernst Steinitz*, Hexagon 2612.08091v1 (December 2026), [printed p.4, Question 1](https://hexagonmath.org/pdf/2612.08091v1#page=4). It asks for all rational multiples of \(\pi\)
\[
 \beta_1,\beta_2,\Delta,d,
 \qquad -\pi/2<\beta_i<\pi/2,\quad
 0<\Delta<\pi,\quad 0<d<\pi
\tag{1}
\]
satisfying the classical astronomical spherical law of cosines
\[
 \cos d=\sin\beta_1\sin\beta_2+
                      \cos\beta_1\cos\beta_2\cos\Delta .
\tag{2}
\]
Question 1(1) asks for the complete classification except its indicated trivial families. Question 1(2) asks in particular whether there is any solution with \(\beta_1,\beta_2\ne0\) and \(\Delta\ne\pi/2\). The source reports the known three-cosine classifications when one latitude is zero or \(\Delta=\pi/2\), and says that no candidate in the remaining seven-cosine case was found on its tested rational grids. Our previous December 30, 2026 manuscript [P] already answered both parts completely. Its proof used a refined Mann bound, ruled out positive-dimensional torsion families and reduced to four exact grids, followed by certified finite-field elimination and integer cyclotomic survivor verification. The theorem below is the same classification. The new proof is independent of those computations, the torsion-order bound and the positive-dimensional-family analysis: it does not impose or derive a denominator cutoff.

**Theorem 1.** All solutions of (1)–(2) in rational multiples of \(\pi\) are precisely the following, with exchange of the two latitudes allowed:

1. \(\beta_1=\beta_2=0\), and \(d=\Delta\).
2. \(\beta_1=0\), \(\Delta=\pi/2\), and \(d=\pi/2\), with arbitrary allowed rational latitude \(\beta_2\).
3. \(\beta_1=0\), \(\beta_2=\pm\pi/4\), and
\[
 (\Delta,d)=(\pi/4,\pi/3)\quad\text{or}\quad
                (3\pi/4,2\pi/3).
\tag{3}
\]
4. \(\Delta=\pi/2\), \(\beta_1,\beta_2\in\{\pi/4,-\pi/4\}\), and
\[
 d=\begin{cases}
     \pi/3,&\beta_1,\beta_2\text{ have the same sign},\\
     2\pi/3,&\beta_1,\beta_2\text{ have opposite signs}.
    \end{cases}
\tag{4}
\]
In particular the answer to Question 1(2) is no.

The families 1 and 2 may overlap harmlessly. The sporadic cases 3 and 4 are precisely the previously known three-cosine slice solutions, expressly credited in the source to Conway–Jones and Myerson. The assertion that there are no other cases is already our earlier theorem [P]. The new contribution is the direct valuation proof with no finite enumeration. It also recovers the earlier slices directly.

The colatitudes \(a=\pi/2-\beta_1\), \(b=\pi/2-\beta_2\), the opposite side \(c=d\), and specified included angle \(C=\Delta\) translate (2) exactly into
\(\cos c=\cos a\cos b+\sin a\sin b\cos C\).
Thus, in the usual nondegenerate domain \(0<a,b,c,C<\pi\), the theorem also classifies rational spherical side lengths \(a,b,c\) and one rational interior angle \(C\). In particular at least one of \(a,b,C\) must be a right angle. By spherical polarity one obtains the dual statement for three rational angles and one rational side in the nondegenerate polar domain. We do not replace this with a classification of triangles whose area is rational, or of triangles with rational sines and cosines; those are different problems.

## 2. A valuation fact for roots of unity

Let \(K\subset\mathbb C\) be a number field containing the finitely many roots of unity in question. Fix a nonarchimedean place over the rational prime \(2\), and let \(v\) be its additive valuation normalized by \(v(2)=1\), with \(v(0)=+\infty\). Every root of unity is an algebraic unit, so its valuation is zero. Every algebraic integer has nonnegative valuation.

We use the following elementary fact.

**Lemma.** If \(\zeta\) is a root of unity and \(\zeta\notin\{1,-1,i,-i\}\), then
\[
 v(\zeta+\zeta^{-1})=v(\zeta-\zeta^{-1})
                 =:A_\zeta,\qquad 0\le A_\zeta\le\tfrac12 .
\tag{5}
\]
Moreover equality \(A_\zeta=1/2\) holds exactly when \(\zeta\) has order 8.

*Proof.* Decompose the order of \(\zeta\) into its odd part and its power of 2. An odd-order root of unity retains its exact order in the residue field of characteristic 2: all of its powers have prime-to-2 order, and a prime-to-2 root reducing to 1 is 1. For example, if \(\eta=1+t\) with \(v(t)>0\) and \(\eta\) has odd order \(m\), the binomial expansion of \((1+t)^m-1\) has a unique term of smallest valuation, namely \(mt\), and cannot vanish unless \(t=0\). A root of unity of 2-power order, on the other hand, reduces to 1, since a field of characteristic 2 has no nontrivial root of \(X^{2^k}-1=(X-1)^{2^k}\).

If \(\zeta\) has nontrivial odd-order component, its square retains a nontrivial odd-order component in reduction. Hence both \(1+\zeta^2\) and \(1-\zeta^2\) are units, since in characteristic 2 their reductions coincide and are nonzero. Multiplication by the unit \(\zeta^{-1}\) proves (5) with \(A_\zeta=0\).

Otherwise \(\zeta\) has exact order \(2^k\), with \(k\ge3\) by the four exclusions. Then \(\zeta^2\) and \(-\zeta^2\) each have exact order \(2^{k-1}\), since \(k-1\ge2\). For a primitive \(2^l\)-th root \(\omega\) (\(l\ge1\)), the values \(v(1-\omega^j)\) are equal for all odd \(j\): the ratio \((1-\omega^j)/(1-\omega)\) is the sum of \(j\) powers of \(\omega\), reducing to \(j=1\) in the characteristic-2 residue field. Their product over the primitive roots is \(\Phi_{2^l}(1)=2\), where \(\Phi_{2^l}(X)=X^{2^{l-1}}+1\). It follows that \(v(1-\omega)=1/2^{l-1}\). Apply this to the two roots of order \(2^{k-1}\). Thus
\[
 v(1+\zeta^2)=v(1-\zeta^2)=2^{-(k-2)}
\]
and multiplication by \(\zeta^{-1}\) again gives (5). Its value is at most \(1/2\), with equality exactly for \(k=3\). This proves the lemma. \(\square\)

The valuation fact is classical. The key is its simultaneous application to *both* terms of the factored spherical cosine equation.

## 3. The genuine seven-cosine case is impossible

Define roots of unity
\[
 x=e^{i\beta_1},\quad y=e^{i\beta_2},\quad
 z=e^{i\Delta},\quad w=e^{id}.
\tag{6}
\]
Their being roots of unity follows from the rational-multiple-of-\(\pi\) assumption. Equation (2), after multiplying by 8 and substituting
\(\sin t=(e^{it}-e^{-it})/(2i)\) and
\(\cos t=(e^{it}+e^{-it})/2\), becomes exactly
\[
 4(w+w^{-1})
 =-2(x-x^{-1})(y-y^{-1})
       +(x+x^{-1})(y+y^{-1})(z+z^{-1}).
\tag{7}
\]
In particular the sign of its first right-hand term uses \(i^2=-1\). The identity is a finite Laurent equation over the integers and may be evaluated at our place above 2 without any choice of complex argument.

Suppose \(\beta_1,\beta_2\ne0\) and \(\Delta\ne\pi/2\). The strict ranges (1) imply
\[
 x,y,z\notin\{1,-1,i,-i\}.
\]
Indeed the allowed latitude roots lie on the open arc with arguments between \(-\pi/2\) and \(\pi/2\), where only the root 1 among these four occurs, and nonzero latitude excludes it. The separation root lies on the open upper semicircle, where only \(i\) among these four occurs, and the stated assumption excludes that. Thus each of the factors on the right of (7) is nonzero and the lemma applies to \(x,y,z\).

The first summand on the right of (7) has valuation
\[
                 1+A_x+A_y;
\]
the second has valuation
\[
                 A_x+A_y+A_z .
\]
Since \(A_z\le1/2<1\), these two valuations are unequal, with the second strictly smaller. By the exact ultrametric property for unequal valuations, the valuation of their sum is therefore
\[
             v(\mathrm{RHS\ of\ }(7))=A_x+A_y+A_z
                                      \le 3/2 .
\tag{8}
\]
The left side, however, has valuation at least 2, because \(w+w^{-1}\) is a sum of algebraic integers. If \(w+w^{-1}=0\), its valuation is \(+\infty\) and the contradiction is still immediate. Otherwise the same lower bound 2 applies. This contradicts (8).

Thus no genuine solution can satisfy (1)–(2), over arbitrary roots-of-unity orders. This gives an independent proof of the negative answer already established in [P] to Question 1(2), and reduces Question 1(1) to the known slices. It also explains why the individual coefficients in the factored Laurent relation are more informative here than the total weight of its expanded vanishing sum.

## 4. Complete boundary analysis

We include a direct proof of the known slice classifications, so that the full theorem does not require an external enumerated list.

If both latitudes are zero, (2) becomes \(\cos d=\cos\Delta\). Since cosine is injective on \((0,\pi)\), this gives family 1. If one latitude is zero and \(\Delta=\pi/2\), (2) gives \(\cos d=0\), hence \(d=\pi/2\), family 2.

Next suppose \(\beta_1=0\), \(\beta_2\ne0\), and \(\Delta\ne\pi/2\). Now (2) is \(\cos d=\cos\beta_2\cos\Delta\), equivalently
\[
               2(w+w^{-1})=(y+y^{-1})(z+z^{-1}).
\tag{9}
\]
The right-hand factors are nonzero by the ranges, and their valuation is \(A_y+A_z\le1\). The left-hand valuation is at least 1, or \(+\infty\) if it vanishes. Thus it is finite and both right-hand factors have valuation \(1/2\). By the lemma both \(y\) and \(z\) have exact order 8. Their allowed argument ranges force
\[
      \beta_2=\pm\pi/4,\qquad
                       \Delta=\pi/4\text{ or }3\pi/4 .
\]
The real trigonometric values give respectively \(\cos d=1/2\) and \(\cos d=-1/2\). The restriction \(0<d<\pi\) gives exactly (3).

Finally suppose \(\Delta=\pi/2\) and both latitudes are nonzero. Then (2) is \(\cos d=\sin\beta_1\sin\beta_2\), equivalently
\[
               2(w+w^{-1})=-(x-x^{-1})(y-y^{-1}).
\tag{10}
\]
Again both right-hand factors are nonzero, their valuation is at most 1 by (5), and the left side has valuation at least 1. Thus \(A_x=A_y=1/2\) and the two roots have order 8. The ranges give \(\beta_1,\beta_2=\pm\pi/4\). Their sine product equals \(1/2\) for equal signs and \(-1/2\) for opposite signs, yielding exactly (4).

Substituting verifies every listed family, and all cases are exhausted by §3 and these slice computations. The theorem is proved.

## 5. New all-dimensional classification

The valuation proof removes the computational apparatus from the two-dimensional result [P]. More significantly, it gives a dimension-free new theorem for the analogous rational angular-coordinate problem, without requiring that any intermediate projected distance be rational.

Use the ordinary latitude-recursive coordinates on the unit sphere \(S^m\subset\mathbb R^{m+1}\), \(m\ge2\). For \(r=m-1\), latitudes \(a_1,\ldots,a_r\in(-\pi/2,\pi/2)\) and longitude \(\lambda\) specify
\[
 P(a,\lambda)=\left(
 \sin a_1,\ 
 \cos a_1\sin a_2,\ \ldots,\
 \left(\prod_{l<r}\cos a_l\right)\sin a_r,\
 \left(\prod_{l\le r}\cos a_l\right)\cos\lambda,\
 \left(\prod_{l\le r}\cos a_l\right)\sin\lambda
 \right).
\tag{11}
\]
The analogous convention defines \(P(b,\lambda')\). We require that all the latitudes \(a_j,b_j\), the principal longitude separation \(\Delta\in(0,\pi)\), and the angular distance \(d\in(0,\pi)\) be rational multiples of \(\pi\). The two absolute longitudes do not need to be rational individually, since only their difference enters the inner product. Taking the dot product in (11) gives exactly
\[
 \cos d=\sum_{j=1}^r
       \left(\prod_{l<j}\cos a_l\cos b_l\right)\sin a_j\sin b_j
       +\left(\prod_{l=1}^r\cos a_l\cos b_l\right)\cos\Delta .
\tag{12}
\]

**Theorem 2 (all-dimensional classification).** In this domain the complete possibilities are:

(a) If \(\Delta\ne\pi/2\), either every latitude is zero and \(d=\Delta\), or there is exactly one nonzero latitude among the entire list of \(2r\) coordinates. In the latter case it is \(\pi/4\) or \(-\pi/4\), and the pairs \((\Delta,d)\) are exactly those of (3). The location of this single latitude may be any one of the \(2r\) coordinate positions.

(b) If \(\Delta=\pi/2\) and there is no index \(j\) with \(a_j b_j\ne0\), then \(d=\pi/2\), with otherwise arbitrary rational latitudes in the stated open intervals subject to that disjoint-support condition.

(c) If \(\Delta=\pi/2\) and there is some index with both latitudes nonzero, let \(j_*\) be the largest such index. Necessarily
\[
 \begin{cases}
 a_l=b_l=0,&l<j_*,\\
 a_{j_*},b_{j_*}\in\{\pi/4,-\pi/4\},&l=j_*,\\
 a_l b_l=0,&l>j_* .
 \end{cases}
\tag{13}
\]
The later latitudes may otherwise be arbitrary allowed rationals. The angular distance is \(\pi/3\) for equal signs at the shared index \(j_*\), and \(2\pi/3\) for opposite signs.

Every listed configuration satisfies the distance equation. For \(m=2\) this is exactly the theorem in §1. In particular, in every ambient sphere dimension, there can be no rational-coordinate solution with nonzero latitudes at both points and non-right longitude separation.

*Proof.* Work in a number field containing \(i\) and the roots of unity of all latitudes, \(\Delta\), and \(d\), at a place over 2 with normalization as in §2. Absolute longitudes are not needed; equation (12) is in this number field.

For a nonzero latitude \(t\) in the allowed open interval, \(e^{it}\) avoids the four excluded roots, so (5) and the expressions for sine and cosine imply
\[
 v(\sin t)=v(\cos t)=A_{e^{it}}-1=-c(t),
 \qquad \tfrac12\le c(t)\le1 .
\tag{14}
\]
Here \(c(t)=1/2\) holds precisely when \(t=\pi/4\) or \(-\pi/4\) in the stated interval. At \(t=0\) define \(c(t)=0\), so the cosine has valuation zero and the sine vanishes. If \(\Delta\ne\pi/2\), exactly the same lemma in its open interval gives
\[
 v(\cos\Delta)=-c_\Delta,\quad
 \tfrac12\le c_\Delta\le1,\quad
 c_\Delta=1/2\iff
            \Delta=\pi/4\text{ or }3\pi/4 .
\tag{15}
\]
If \(\Delta=\pi/2\), the cosine vanishes. Finally, because \(e^{id}\) is a root of unity, the expression
\(\cos d=(e^{id}+e^{-id})/2\) has valuation at least \(-1\), even if it vanishes.

Put \(C_j=\sum_{l\le j}(c(a_l)+c(b_l))\), with \(C_0=0\). A sine-product summand at index \(j\) in (12) is nonzero exactly when both latitudes at \(j\) are nonzero. Its valuation is then \(-C_j\), by (14). These valuations strictly decrease as the nonzero sine-product summands are taken in increasing index order: each later such index contributes at least one to \(C_j\). Zero sine-product terms contribute nothing, and the cosine products multiplying them are always nonzero in the open latitude domains.

If \(\Delta\ne\pi/2\), the terminal cosine summand has valuation \(-C_r-c_\Delta\). This is strictly smaller than every preceding nonzero summand valuation, because \(C_r\ge C_j\) and \(c_\Delta>0\). Hence the unique-minimum rule for a finite nonarchimedean sum gives
\[
                       v(\cos d)=-C_r-c_\Delta .
\tag{16}
\]
In particular the lower bound \(-1\) on the left forces \(C_r+c_\Delta\le1\). Each nonzero latitude costs at least \(1/2\), as does the longitude separation factor. Thus there can be at most one nonzero latitude. If there is exactly one, its cost and that of the separation are each \(1/2\). Formulas (14),(15) force the claimed angles, and (12) reduces to their cosine product giving (3). If there are none, (12) gives \(d=\Delta\). This proves (a).

If \(\Delta=\pi/2\), the terminal summand is zero. When there is no index with both latitudes nonzero, every summand in (12) vanishes, giving (b). Otherwise its nonzero summand with largest index \(j_*\) has strictly smallest valuation, giving
\[
                       v(\cos d)=-C_{j_*}.
\tag{17}
\]
The lower bound \(-1\) forces \(C_{j_*}\le1\). Both nonzero latitudes at that index cost at least \(1/2\), so both costs equal \(1/2\) and every earlier latitude has cost zero. By (14), this is exactly the first two restrictions in (13). The last restriction follows by the definition of \(j_*\). In (12) all terms now vanish except the sine product at \(j_*\), with all earlier cosine multipliers equal to 1. Thus \(\cos d=\sin a_{j_*}\sin b_{j_*}=\pm1/2\), yielding precisely the claimed distances. This also verifies sufficiency for every choice of the later, disjointly supported latitudes.

This completes the proof with no induction on rational projected distances: all cancellations were controlled at once by the unique minimum valuation. \(\square\)

The exact valuation statements (16),(17) in fact hold even without assuming that the resulting angular distance is rational, since their left side is still the algebraic number computed by (12). They expose the obstruction directly: once the stipulated rational coordinate angles force that number's 2-adic valuation strictly below \(-1\), it cannot be the cosine of any rational multiple of \(\pi\).

Theorem 2 concerns the explicit coordinate convention (11), admitting arbitrary allowed rational latitude orders. It is not a classification of all spherical simplices with rational geodesic edges, nor of coordinate-free rotations. It gives a new arbitrary-dimensional extension of the historical two-angle formula. The elementary two-dimensional proof was presented separately above to make the original question transparent.

### 5.1 Closed coordinate ranges, including poles and coincident longitude endpoints

The strict nonpole convention of Theorem 2 is the direct extension of the historical source domain. There is also a finite reduction covering the closed latitude intervals \([-\pi/2,\pi/2]\) and longitude separation and distance in \([0,\pi]\). In this convention the coordinates may represent a pole nonuniquely, but the dot product formula (12) remains valid.

**Corollary 3.** For arbitrary rational angular coordinates in those closed ranges, there is a complete exact classification by the following finite reduction to Theorem 2 and elementary angle operations.

If either point has a pole latitude, take the **first** index \(j\) where \(a_j\) or \(b_j\) is equal to \(\pm\pi/2\). One cosine factor vanishes at that index, so the recursion (12) inside that layer terminates with value \(\sin a_j\sin b_j\). Because at least one sine is \(\pm1\), this value equals \(\cos\theta\) for a rational multiple \(\theta\) of \(\pi\) in \([0,\pi]\): if \(a_j=\varepsilon\pi/2\), take \(\theta=\pi/2-\varepsilon b_j\), and use the symmetric formula if \(b_j\) is a pole. All layers at and after \(j\) can thus be deleted, leaving only the strictly nonpole earlier latitudes with new terminal separation \(\theta\). If neither point has a pole, start with \(\theta=\Delta\) and all original latitudes.

Whenever the remaining terminal separation is \(0\) or \(\pi\), and at least one latitude layer remains, combine it with the deepest remaining pair \(a,b\). If \(\theta=0\), the terminal recursion is \(\sin a\sin b+\cos a\cos b=\cos(a-b)\), so replace the pair and separation by \(\theta'=|a-b|\). If \(\theta=\pi\), the value is \(\sin a\sin b-\cos a\cos b=-\cos(a+b)\), so replace them by \(\theta'=\pi-|a+b|\). These new separations are rational multiples of \(\pi\) in \([0,\pi]\). Delete the pair and continue.

At every step the original dot product is preserved exactly by the corresponding trigonometric identity. Either all pairs are deleted, when the actual distance is the final rational separation, or the remaining latitudes are strictly inside their intervals and the terminal separation lies in \((0,\pi)\). In the latter case Theorem 2 gives precisely the rational-distance cases and their values. The resulting distance is necessarily interior: the two normalized-coordinate points have strictly positive final two-coordinate magnitudes and their final planar directions have separation strictly between 0 and \(\pi\), so the two unit vectors are neither equal nor opposite. If a proposed endpoint distance conflicts with this, it is rejected. Each reduction deletes at least one pair, and no test involves anything other than rational angle comparison and the exact classification of Theorem 2. Conversely, every tuple accepted by this reduction has the stated rational distance, by preservation of the cosine and injectivity on \([0,\pi]\). This proves the complete closed-domain reduction.

## 6. Sources and scope

* [P] B. Stone, *Rational-degree spherical triangles: a complete classification using a torsion bound and exact finite-field elimination*, December 30, 2026, [immutable manuscript](https://github.com/blakestone-x/math/blob/f956a72b55cd873ebc61e5b34bd04c059935c0d8/Number-Theory/AlBattani-RationalSphericalAngles-ForgottenQuestionsIIQ1-CompleteClassification-20261230/manuscript.tex), [README](https://github.com/blakestone-x/math/blob/f956a72b55cd873ebc61e5b34bd04c059935c0d8/Number-Theory/AlBattani-RationalSphericalAngles-ForgottenQuestionsIIQ1-CompleteClassification-20261230/README.md). The actual abstract and theorem give exactly the same twelve isolated tuples and two trivial families. Its §§2 onward refine Mann's torsion lemma and exclude continuous angular lines, then use four finite grids and exact computer certificates. The present two-dimensional text is a new proof and not a new claim to that classification or first resolution of the modern questions; Theorem 2 is its separate all-dimensional extension.

* Muḥammad ibn Jābir al-Battānī, *Kitāb al-Zīj al-Ṣābiʾ*, chapter 26, c. 880, Latin edition C. A. Nallino, *Opus Astronomicum*, vol. I (Milan 1903), pp.38–40. The source collection gives the relevant primary extracts and the astronomical formula. The Diophantine rational-angle question is not claimed to have been asked historically by al-Battānī.
* F. Alderliefste, *Forgotten open questions II. Twenty more problems from classical works, al-Battānī to Ernst Steinitz*, Hexagon 2612.08091v1, December 2026, https://hexagonmath.org/pdf/2612.08091v1#page=4 . Actual printed p.4 states Questions 1(1)–(2), explicitly credits the known three-cosine slice classification, expands the remaining equation into a 24-root-of-unity relation, and reports finite-grid searches without genuine candidates. The proof here answers precisely those two modern questions.
* J. H. Conway and A. J. Jones, *Trigonometric Diophantine equations (On vanishing sums of roots of unity)*, Acta Arithmetica 30 (1976), 229–240, DOI 10.4064/aa-30-3-229-240, https://mathweb.ucsd.edu/~tgrubb/trig_dio.pdf ; G. Myerson, *Rational products of sines of rational angles*, Aequationes Mathematicae 45 (1993), 70–82, DOI 10.1007/BF01844426, https://researchers.mq.edu.au/en/publications/rational-products-of-sines-of-rational-angles/ . The source collection credits their classifications for the three-cosine slices. We give an independent short proof of those slices from the same valuation fact, not a first classification of them.
* The cyclotomic valuation formula and the ultrametric equality when valuations are unequal are standard algebraic-number-theoretic facts. Their proofs in the special form required here are elementary and were included for reproducibility.

Theorem 1 is an independent proof of the complete classification [P] in the domain (1), not a new classification; Theorem 2 extends the classification to arbitrary dimension in the stated angular-coordinate convention. Neither is a finite order search or a proof restricted to angles whose denominators are powers of two. The argument excludes arbitrary odd-order components automatically. It does not assert a classification of rational-area spherical triangles or of all rational tetrahedral angle lists.

Current direct historical and related-primary searches checked the precise formulation and the distinction from the earlier rational-area and rational-sine questions. Fresh raw WRS 14,045-record and AIRR 5,212-record catalog screening and native LeftToSolve searches found no matching distinct antecedent. The current own full-tree check discovered the exact earlier classification [P], whose primary TeX and README were directly read and are explicitly credited. The higher-dimensional extension passed fresh broad current-primary and raw WRS/AIRR screening and a second untruncated own-category tree review at f956a72b55cd873ebc61e5b34bd04c059935c0d8 (including Geometry and Number-Theory), whose sole relevant hit was the same two-dimensional [P]. Independent mathematical cold reviews by the root and peer lanes reconstructed the two-dimensional proof, the arbitrary-dimensional strict-coordinate theorem and the closed-coordinate reduction without finding a gap. Novelty scope is the elementary replacement proof of [P] and its all-dimensional extension, not first resolution of the original two-dimensional questions.
