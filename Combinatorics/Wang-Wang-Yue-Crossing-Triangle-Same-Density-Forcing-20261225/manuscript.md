# The crossing-triangle test becomes quasirandom when edge density is prescribed: a complete structural classification of its graphons

**Internally reviewed mathematical manuscript, December 25, 2026.** The exact v2 source (27,147 bytes, SHA256 fd8f562ba5e3d5d15861126bafd357c797b06972abb1c8e6cc2341950696da5a) passed two independent internal mathematical reviews. The present v3 updates review status and exact checker provenance without changing mathematical results. The bare crossing-triangle question of Janson–Sós and Janson is already answered negatively by Guoqing Wang, Linlin Wang and Jun Yue [1], Proposition 1.7. In [1, after Proposition 1.7 and at the beginning of §6.3], Wang explicitly distinguishes the remaining variant with the limiting edge density prescribed as the same parameter p. The present manuscript answers that strengthened variant positively for every p, by classifying all graphons satisfying the crossing-triangle test. This is not a first answer to the bare question; that priority and its binary graphon construction are fully credited. Direct prior screening of the strengthened variant returned no matching work in the examined catalog; this is provisional. No external review or Lean.

## 1. The exact answer

Fix 0<p<1 and a graphon W:[0,1]²→[0,1]. Suppose that for every measurable A of measure 1/3,

∫_(A²×Aᶜ) W(x,y)W(y,z)W(z,x) dxdydz = p³ (1/3)²(2/3).   (1)

If in addition ∫W=p, then W=p almost everywhere.

Consequently, let G_n be finite simple graphs on v_n→∞ vertices such that 2e(G_n)/v_n²→p and the labelled crossing-triangle counts satisfy

N(K₃,G_n;U,U,V)=p³ |U|²|V|+o(v_n³)

uniformly for all disjoint U,V of sizes floor(v_n/3), floor(2v_n/3). Then (G_n) is p-quasirandom.

We prove more: every graphon satisfying (1) is equivalent almost everywhere to a step graphon with at most four types, with the explicit possible structures described below. In every nonconstant case its edge density differs strictly from p. The structure theorem is for the test (1), not an assertion about all two-class repeated graph tests. The p=0 strengthened result is trivial from ∫W=0 and W≥0; p=1 follows from ∫W=1 and W≤1.

## 2. Exact functional reduction and pointwise representative

We use the nullspace characterization of Janson–Sós [2, §9, equation (9.4) and Problem 9.5], or equivalently Janson [3, Example 5.12, Theorem 5.3, Problem 6.8] and Wang [1, Theorem 2.4]. For the complementary repeated profile (2,1),(1/3,2/3), the only nonzero bad Walsh degree is 2. In these exact hypotheses (1) is equivalent to

T(x,y,z):=W(x,y)W(y,z)W(z,x)
        =p³+g(x,y)+g(y,z)+g(z,x)                          (2)

almost everywhere, for a symmetric measurable pair kernel g with ∫g(x,y)dy=0 for almost every x. Integrating over z shows that necessarily g(x,y)=∫T(x,y,z)dz−p³, so g lies in [−p³,1−p³]. In particular ∫T=p³. This functional reduction is entirely prior; the new question is the rigidity of an actual factorized triangle kernel under the additional density constraint. The converse of (2) to (1) follows directly by Fubini and ∫g=0, since the g terms have coefficient 1−3|A|=0 in the sum.

To use repeated variables legitimately, apply the general removal lemma of Petrov [4], as in Janson–Sós [2, Lemma 5.7], to the compact pair color (W,g)∈[0,1]×[−1,1]. The continuous polynomial relation (2) defines a closed condition on triples of pair colors, satisfied almost everywhere for triples of independent labels. Petrov's theorem gives symmetric measurable representatives of the pair color, unchanged almost everywhere, for which the closed condition holds for all triples, including repeated coordinates. Restrict to a conull set X of vertices with measurable sections of these representatives and satisfying ∫g(x,y)dy=0; integrals here and below are over that conull probability space. The pointwise algebra is valid on X, including its diagonal. We do not presume diagonal values of the original graphon to have been specified or to satisfy any identity.

Write

a(x)=W(x,x),       H(x,y)=p³+3g(x,y).

Then H is symmetric, its row integrals are identically p³ on X, and (2) reads

T(x,y,z)=[H(x,y)+H(y,z)+H(z,x)]/3.                        (3)

Setting x=y=z gives H(x,x)=a(x)³. Setting two labels equal, with a=a(x), b=a(y), w=W(x,y), gives

H(x,y)=(3a w²−a³)/2=(3b w²−b³)/2.                        (4)

When a≠b this forces

w²=(a²+ab+b²)/3,       H(x,y)=ab(a+b)/2.                  (5)

These identities also handle zeros. We do not initially require that the diagonal function a(x) itself is measurable, since measurability of all relevant type sets will follow from measurable fixed-anchor sections.

For points x,y sharing diagonal value a, and a third point with different diagonal b>0 or b=0, (3) and (5) show, if a>0, that their within-class value w obeys the quadratic

a w²−(2/3)(a²+ab+b²)w−a³/3+(2/3)ab(a+b)=0.

Its two roots are

w=a     or     w=h(a,b):=(2b²+2ab−a²)/(3a).               (6)

For a=0 and a different positive diagonal b, the same triangle equation becomes w b²/3=0, forcing w=0. This follows directly from (3)–(5) without dividing by zero.

We now show that positive p allows at most two distinct diagonal values on X. If there are at least three, take any pair x,y with equal positive diagonal a and two different other values b,c. The second root h(a,b) in (6) is a strictly increasing function of b≥0, hence a pair sharing a must have w=a. The zero-diagonal pairs have w=0 by the previous argument. Along with (5), this yields pointwise for all x,y

W(x,y)²=(a(x)²+a(x)a(y)+a(y)²)/3,
H(x,y)=a(x)a(y)(a(x)+a(y))/2.                              (7)

Fix an anchor y∈X. The right side of the W² identity is strictly increasing as a(x) varies over [0,1] for any fixed a(y)≥0, and its inverse is continuous on its range. Thus (7) and the measurable section at y show that a is measurable. If E a were zero, every row integral of H would be zero, contradicting p>0. Hence E a>0. By (7), the row integral H is (a(x)² E a+a(x) E a²)/2, strictly increasing with a(x)≥0. Its constancy contradicts multiple diagonal values. This proves the claim including potentially exceptional null diagonal classes.

If there are exactly two values a,b, their two type sets are measurable. When both positive, fix an anchor of value a: its between-class weight c=sqrt((a²+ab+b²)/3) differs both from a and, if nonnegative, the second root h(a,b). In fact c=a would force a=b; a direct calculation gives

h(a,b)²−c² = a²(t−1)(t+2)(2t+1)²/9,   t=b/a,             (8)

which is nonzero for t≠1. Thus membership in the opposite class is exactly the level set W(x,anchor)=c. If an anchor has diagonal zero, its within-class weight is 0 and between-class weight is b/√3>0, so the same measurability holds. If either class has zero probability, discard it and proceed with the single diagonal case (all pointwise equations and row integrals persist on the remaining conull set). If both have positive measure and one is zero, (4)–(5) make all H entries incident with zero class equal to zero, again contradicting p>0. Thus in the genuinely two-diagonal case both are strictly positive.

## 3. Equal diagonal: a geometric metric classification

Suppose a(x)=a on X. If a=0, (4) makes H≡0, contradiction. Normalize w(x,y)=W(x,y)/a. Then all its diagonal values equal 1, and (3)–(4) imply for each triple, writing x,y,z for its three nonnegative pair weights,

x²+y²+z²−2xyz=1.                                         (9)

Solving in z gives z=xy±sqrt((x²−1)(y²−1)). Therefore no triangle can have one pair strictly below 1 and another pair strictly above 1. In fact all pairs simultaneously are ≤1, or all are ≥1. To see this, if w(A,B)<1 then all w(A,C),w(B,C)≤1 by the discriminant. If any w(C,D)>1, the triple A,C,D cannot contain any pair below 1, so w(A,C)=w(A,D)=1; (9) then forces w(C,D)=1, contradiction. If no pair is below 1, all are ≥1 as required.

In the ≤1 case define the symmetric pseudo-distance d(x,y)=arccos(w(x,y)) in [0,π/2]. In the ≥1 case define d(x,y)=arcosh(w(x,y))≥0, bounded since W≤1 and a>0. The cosine and hyperbolic-cosine addition identities show from (9) that for every triangle one distance is the sum of the other two. More explicitly in either case the possible third distance is |u−v| or u+v; for cosine the range of u+v is [0,π] and the admissible distance must additionally be ≤π/2. Thus the triangle inequality holds. Distance-zero classes have identical distances to every point and hence identical W rows. We may quotient by them as a metric, without any need to assume beforehand a finite number of classes.

We give the elementary complete classification of such metrics. For a finite metric of this kind choose diameter endpoints A,B at distance D>0. Every point x has coordinate t_x=d(A,x)∈[0,D] and d(B,x)=D−t_x, because the third side sum must be the diameter. For any x,y, the degenerate triangle relation with A permits d(x,y)=|t_x−t_y| or t_x+t_y. With B it permits |t_x−t_y| or 2D−t_x−t_y. Thus any pair that is not at line distance necessarily has t_x+t_y=D and d(x,y)=D. Such a pair x,y must lie strictly between A and B in the coordinate. If this pair exists, any additional point z with internal coordinate u not equal to t_x or t_y would have distances |u−t_x|,|u−t_y| to x,y whose sum is strictly less than D, impossible since x,y are another diameter pair. If u=t_x≠t_y, it is identical to x (their alternative exceptional distance cannot occur); similarly for y. If t_x=t_y=D/2 then any new z at the same coordinate distinct from both would have distances D to both, giving a nondegenerate equilateral triple. Hence either every distance is a line distance or the space consists of exactly the four points A,B,x,y with successive cycle side lengths t,D−t,t,D−t and opposite distances D, for some 0<t<D. The latter space is not a line metric.

For an arbitrary bounded metric, if any finite subspace is not a line metric it contains exactly such a four-point subspace; adjoining any new distinct point would make a finite non-line metric with at least five points, contradiction. Otherwise every finite subspace is a line metric. Fix two distinct anchors A,B; orient the line by assigning their coordinates 0,D. Distances to both uniquely determine every other point's line coordinate (which may be outside [0,D]); every finite subset with these anchors embeds isometrically in the oriented line, so the global coordinate is isometric. This proves the classification without requiring that a possibly noncompact infinite metric attains its diameter. Measurability of all fixed-distance classes and line coordinates follows from the measurable sections at fixed representatives in X. Since the underlying graphon is unchanged by discarding sets of measure zero, in any finite classification we may remove all classes having zero probability. In the four-point case, if fewer than four positive-weight classes remain, they form a line metric and are treated below.

By (4) the row integral constraint on H is exactly the condition

∫w(x,y)²dy = constant on X.                               (10)

### Line case

The distance image is a bounded subset of the real line, and w(x,y)=cos(θ_x−θ_y) or cosh(θ_x−θ_y), respectively. The coordinate is measurable as above.

In the cosine case the coordinate diameter is at most π/2. Let Z=E exp(2iθ). The row integral of w² equals (1+Re(exp(2iθ_x) conjugate(Z)))/2. If Z≠0, a level set of this nonconstant sinusoid on a closed interval of length at most π/2 has at most two points (the argument of the sinusoid varies through an interval of length at most π). Thus there are at most two positive-mass types. If Z=0, rotate coordinates to center the closed coordinate interval at zero. Then cos(2θ)≥0 throughout it, and strictly positive except possible endpoints at ±π/4. Its expectation can be zero only if the distribution is supported on those two endpoints, with equal masses because the imaginary mean is zero. Again there are at most two types almost everywhere. This argument also covers an image whose extrema are not attained.

In the hyperbolic case the row integral of w² equals 1/2+(E e^(2θ)e^(−2θ_x)+E e^(−2θ)e^(2θ_x))/4. This is strictly convex as a function of θ_x, so each level set has at most two points. Boundedness of the coordinates ensures finite coefficients. Thus in either line case there are at most two types. If two types have positive weights and different coordinates, their within-type weight is a and between-type weight b≠a. Condition (10) forces weights 1/2,1/2, since their row averages differ by (2α−1)(a²−b²)/a². Their edge density is (a+b)/2 and their triangle integral equals [(a+b)/2]³+[(a−b)/2]³, by the two eigenvalues of the weighted pair matrix, or direct enumeration. This differs from the cube of the edge density if nonconstant. If only one type, W≡a and (1) forces a=p.

### Four-point cycle case

The normalized pair matrix has diagonal 1, two successive side values A,B, and opposite value C; rows can be ordered as

[1 A B C; A 1 C B; B C 1 A; C B A 1].

Here A=f(t), B=f(D−t), C=f(D), with f=cos or cosh and 0<t<D. The probabilities of the four types are positive after deleting null types; pair weights themselves may include zero. The row constraint (10) states that the entrywise square of this matrix maps the vector of the four probabilities to a constant vector. Its three nonconstant Hadamard eigenvalues are

1+A²−B²−C²,   1−A²+B²−C²,   1−A²−B²+C².

For hyperbolic cosine the first two are strictly negative, since A,B>1 and C>A,B. The last is cosh D[cosh D−cosh(2t−D)]>0. For cosine the first two are strictly positive (A,B<1, C<A,B), and the last is cos D[cos D−cos(2t−D)], negative for D<π/2 and zero for D=π/2. These formulae follow from the double-angle and addition identities. Except that last endpoint, all three eigenvalues are nonzero, hence the probabilities all equal 1/4.

When probabilities are uniform, W's integral operator on this four-dimensional type space has eigenvalues a/4 times

1+A+B+C,   1+A−B−C,   1−A+B−C,   1−A−B+C.

The first is the edge density times 4/a. The triangle integral is the sum of cubes of all eigenvalues (the trace of the cube of the finite symmetric weighted matrix). If f=cosh, the second and third displayed values are negative, the fourth positive, and the sum of each of those negative values with the fourth is respectively 2(1−B)<0 and 2(1−A)<0. Positivity of the fourth follows from cosh(t+u)−cosh t−cosh u+1=(cosh t−1)(cosh u−1)+sinh t sinh u>0. Thus the sum of the last three cubes is strictly negative. For cosine, the second and third are positive, the fourth negative, and the corresponding pair sums are strictly positive. Negativity of the fourth follows from 1+cos(t+u)−cos t−cos u=(1−cos t)(1−cos u)−sin t sin u<0, because 0<t,u<π/2 and (1−cos s)<sin s there. Thus the sum of the last three cubes is strictly positive. In neither case can the triangle integral equal the cube of the edge density.

At the exceptional cosine endpoint D=π/2, C=0, A²+B²=1. The probabilities lie in the sum of the constant eigenspace and the one-dimensional zero eigenspace of the entrywise squared matrix, hence have form (1+δ,1−δ,1−δ,1+δ)/4 with |δ|<1 after choosing the displayed row order; allowing |δ|=1 gives a previously handled degenerate case. The squared row average is 1/2. Consequently H's row average is a³/4 by (4) and ∫T=p³=a³/4. The edge density directly equals a[(1+A+B)+(1−A−B)δ²]/4, at most a(1+√2)/4. Its cube is strictly less than a³/4 since (1+√2)³=7+5√2<16. This completes the equal-diagonal classification and the desired strict mismatch.

## 4. Two different diagonals: exactly one balanced split

Now let a,b>0 be two distinct diagonal values, both of positive probability. Equation (5) fixes the between-class weight. Within the a class, all pair weights are either a or h(a,b) from (6), and the analogous statement holds in the b class. If the alternate h is negative, it is inadmissible and the class has a single constant type. If h≥0, h≠a since a≠b; classify the class's pairs as marked if their weight is h. Equations (3)–(4) restricted to triples within this class give (9) after dividing by the appropriate a. For a triple with exactly one marked pair, the left side of (9) exceeds 1 by (h/a−1)². With exactly three marked pairs, equality would require (h/a−1)²(2h/a+1)=0, also impossible. With zero or two marked pairs it is satisfied. Thus the number of marked pairs in each triple is even. Fix an anchor in the class; a measurable 0/1 label indicates whether its pair with the anchor is marked. The triple parity identity implies a pair is marked exactly when its labels differ. This proves a measurable two-subclass representation, with within-subclass weight a and across-subclass weight h. If one subclass has zero probability, discard it, obtaining a single unsplit type. Otherwise the two subclasses must have equal weights within the class: their contributions to the row integrals of H differ by their weight imbalance times (3a/2)(a²−h²), which is nonzero unless the weights are equal because h≥0 and h≠a. The other diagonal class makes identical row contributions for both by (5).

We therefore have either an unsplit diagonal class or a balanced split class for each diagonal value. Denote their within-class H-average values by H_A,H_B. In an unsplit a class H_A=a³; in a split a class H_A=(a³+3a h(a,b)²)/4. The common between-class H is H_c=ab(a+b)/2. If α is the a class probability, equality of H row integrals is precisely

α(H_A−H_c)=(1−α)(H_B−H_c).                                (11)

For a<b, divide all weights by a and put t=b/a>1, so we may test signs for a=1. Let h=(2t²+2t−1)/3, k=(2+2t−t²)/(3t) be alternate weights for the a and b classes in these units, and H_c=t(1+t)/2. If unsplit, the respective differences are

1−H_c=−(t−1)(t+2)/2<0,
t³−H_c=t(t−1)(2t+1)/2>0.

If split, they are exactly

(1+3h²)/4−H_c=(t−1)(t+2)(2t²+2t−1)/6>0,
(t³+3t k²)/4−H_c=(t−1)(2t+1)(t²−2t−2)/(6t)≤0,

where the last inequality holds whenever k≥0 is an admissible alternate weight. Thus (11) with 0<α<1 rules out both unsplit, both split, and the zero-difference boundary. Exactly one class is balanced split, and no split with alternate zero can meet (11). This yields precisely three positive-mass types. Relabel the split class as A; normalize its diagonal weight to a=1 for computation, so now t is the ratio of the unsplit diagonal to the split diagonal and can be below or above 1. All normalized formulas are homogeneous, and comparison of the original edge density cubed and triangle integral just multiplies by the positive a³.

Let h=(2t²+2t−1)/3>0 be the split's alternate weight, and c=sqrt((1+t+t²)/3) the cross weight. Thus t>(sqrt(3)−1)/2>9/25 and t≠1. Introduce

N=3t(2t+1),
P=(t+2)(2t²+2t−1),
H=N+P,
C=c²=(1+t+t²)/3,
H_c=t(t+1)/2.

All of N,P,H,C are positive. Solving (11) exactly gives α=N/H; indeed the factor t−1 cancels from both differences (for t<1 they are both negative), and their ratio is P/N. The masses of the three types are α/2, α/2, 1−α. Within the split class the mean pair weight is (1+h)/2=C. The other class is unsplit t. The normalized edge density m and triangle integral T₀ therefore satisfy

m=(N² C+P²t+2NP c)/H²,
T₀=(N H_c+P t³)/H.                                       (12)

The latter uses the unsplit row of H, whose average is the total triangle integral by (3). For clarity, we now give an exact arithmetic sign certificate (polynomial identities plus strictly positive coefficient lists, not numerical estimates).

Put B₀=N² C+P²t and B₁=2NP. Expanding the cube in (12), using c²=C, gives

H⁶(T₀−m³)=U+Vc,
U=H⁵(N H_c+P t³)−B₀³−3 B₀ B₁² C,
V=−3 B₀² B₁−B₁³ C.

Here V<0 throughout the admissible t range. Define the exact polynomial

R(t)=[U(t)²−V(t)² C(t)]/(1−t)³.                           (13)

The quotient is exact. The two polynomials U and R have degrees 20 and 37, respectively. Both are strictly positive for t≥9/25. A directly reproducible coefficient certificate consists of the four polynomials

U(1+y), R(1+y),
(1+y)^20 U((9/25+y)/(1+y)),
(1+y)^37 R((9/25+y)/(1+y)).

Every coefficient of each is strictly positive. The author-supplied Python standard-library script, independent of floating-point arithmetic (2,336 UTF-8 bytes, SHA256 c91c38f5a1745ec7568bd45c706feea2c86fdbeb67b1f4873355b26da038b854), checks exact polynomial division in (13), computes each coefficient by finite binomial expansion, and verifies the positivity assertions. Its output reports 21,38,21,38 positive coefficients; minima for the two shifted polynomials are 384 and 294912. The Möbius substitution parametrizes t∈[9/25,1); the shifted polynomials cover [1,∞). This is an exact finite rational coefficient certificate for the sign inequality. In the repository packet the script is checker.py. A separate independent SymPy implementation (963 bytes, SHA256 86cc72610ac614fbc8980d248e4ef0f88059e0f8ceca7968930b313fce6dbd65) independently confirmed these exact arithmetic certificates.

Since U>0,V<0,c>0, sign(U+Vc) equals sign(U²−V² C), which by (13) is sign(1−t) for t≠1. Thus T₀≠m³ in every genuinely two-diagonal case, and the sign is explicitly positive when the split diagonal is the larger and negative when it is the smaller. In original scales this difference is multiplied by a³>0. This proves strict mismatch for all unequal diagonal structures.

## 5. Completion, graph sequence implication, and exact prior scope

The single- and double-diagonal cases exhaust the representative on the conull set. In every nonconstant case p³=∫T differs from (∫W)³, whether or not the type parameters satisfy the additional graphon bound W≤1 after normalization (the bound only limits the admissible family). Therefore the same edge-density requirement ∫W=p forces a constant graphon W=p.

The classification of the possible structures is also constructive in the following sense: the forms above with admissible entries in [0,1], positive type probabilities, the stated balance conditions, and row H-average p³ satisfy the repeated-label equations and triangle relation (3). For the equal diagonal families this follows from (9) for all triangles in a line with ≤2 types or the four-point cycle metric; for the two diagonal family all within-class triples obey the even-parity identity and every triple meeting both classes contains two of one class and one of the other, where (6) gives exactly (3). Hence the displayed structures characterize all solutions to (1) up to null changes and type relabeling; we do not merely give a necessary list of candidates. The graphon bound and the stated row average must be retained as parameter restrictions.

For finite graphs, use standard compactness in the cut metric and continuity of the triangle count under cut convergence, uniformly on prescribed vertex subsets (the graph-sequence-to-graphon transfer in [2,3], or Wang [1, Lemmas 2.2–2.3]). Any subsequential cut limit W has (1) and ∫W=p, so W=p. Compactness then forces the whole sequence to converge to p in cut metric, which is the usual p-quasirandom property. The uniform requirement on the prescribed subsets, not merely a single random cut, is essential.

As a consequence, every complementary two-class triangle profile (2,1),(α,1−α), 0<α<1, is forcing with the same edge density p. Indeed, the Walsh bad-index criterion of [1, Theorem 2.4] gives degree 1 bad only at α=2/3, degree 2 bad only at α=1/3, and degree 3 never bad. This also follows by integrating the three centered one-, two-, and three-coordinate kernels over A²×Aᶜ, yielding multipliers α(2−3α), 1−3α, and −1, respectively. For α≠1/3, the prior additive rigidity theorem [1, Corollary 3.8] supplies forcing without the edge density assumption. At α=1/3, the theorem proved here gives the remaining same-density case. The swapped multiplicities (1,2) follow by complementing A. No result here claims the entire complementary two-class classification Problem 6.2 in Wang–Wang–Yue for arbitrary F. All complementary triangle profiles with edge density p are resolved; the stronger full structural classification is specific to the α=1/3 nontrivial model. The bare Janson–Sós/Janson question was already resolved negatively by the prior binary construction [1]; that is not repeated as a new solution. The proof relies on established Petrov removal and the previous Walsh-nullspace result, plus the new repeated-index algebra, degenerate metric classification and exact finite unequal-diagonal sign certificate.

## References and screening

[1] Guoqing Wang, Linlin Wang and Jun Yue, *Quasirandomness from balanced and repeated subgraph counts*, arXiv:2610.28124v3 (26 October 2026), https://arxiv.org/html/2610.28124v3 ; also Valency Hub https://hub.valency.io/works/W_enmdjdxn . Proposition 1.7 and §6 (especially §6.3 "The remaining two-class problem"). This is the direct prior resolution of the bare crossing-triangle question and all-p binary example. It explicitly states that its construction has different limiting edge density and does not settle the variant with edge density p also required. Its Theorems 1.2,1.4,1.5 and §2 also solve other Janson conjectures, not claimed here.

[2] S. Janson and V. T. Sós, *More on quasi-random graphs, subgraph counts and graph limits*, European Journal of Combinatorics 46 (2015), 134–160, DOI 10.1016/j.ejc.2015.01.001, arXiv:1405.6808. Equations (9.4), Problem 9.5, and Lemma 5.7. https://www2.math.uu.se/~svantejs/papers/sj294.pdf

[3] S. Janson, *Quasi-random graphs, subgraph counts and graph limits, again*, arXiv:2606.20186v1, https://arxiv.org/html/2606.20186v1 . Problem 6.8 and Example 5.12, functional bad set {2}; Conjecture 6.7 is already refuted by [1].

[4] F. Petrov, *General removal lemma*, arXiv:1309.3795v1 (2013), https://arxiv.org/abs/1309.3795; compact color version, measurable symmetric pair representative satisfying the closed constraints for all sequences, including repetitions. The precise statement is also used in [2, Lemma 5.7]. Our pair color is just a point of a compact rectangle, and the triangle polynomial is continuous.

[5] Standard graphon cut compactness, quasirandomness, Walsh decomposition, finite weighted trace expansions, and elementary trigonometric identities are credited prior. In particular this is not a new general removal result or Walsh-nullspace result.

Internal GitHub exact code searches 2606.20186 and 2610.28124 both returned no result at time of research. Conventional exact author/title/identifier searches found [1] and its explicit remaining same-density variant; direct comparison of §6 read the full prior construction. Direct source arXiv:2610.28124v3, §6.3 confirms the stronger variant remains unsolved in that version. Independent direct WRS targeted queries 'crossing triangle same edge density quasirandom', 'Wang crossing triangle graphon classification', and 'Janson triangle cut edge density forcing' returned zero. Indexed exact-title/identifier, author co-occurrence, Hexagon and LeftToSolve queries identified the cited source, but no exact strengthening. No absolute priority assertion. Independent mathematical reviews of the unchanged v2 proof: skeptical review by Predual3, 9,652 bytes SHA256 c87f3a3b8f14e8f74247e5ebf93e3f02c25bb574b41c46e446a80238ebad1d2a; geometric and independent coefficient review by Geometry2, 6,600 bytes SHA256 8da418536d129def5b6cbf738a692a22cb3e71614ab6e7cc5df654b41a40a939. Both passed and accompany the repository packet. No Lean or external peer review; these audits are not priority certification.

**End of manuscript.**
