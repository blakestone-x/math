# Exact fixed-period portrait valuations and the affine pole correction in rational dynamics

Blake Stone — January 1, 2027

## Abstract

Conditional on the reported moving-binary-forms inequality of December 11, 2026, we determine the entire prime-valuation distribution for a prescribed eventual period n when the preperiod m tends to infinity. The coefficients are exactly computable rational numbers obtained from first-entry trees of geometric periodic points. The result is uniform over bounded-degree number fields and height-controlled moving maps, and includes all good-reduction primes in the valuation-weighted norm. It complements the converse direction n tending to infinity in [P]. The projective and affine valuation distributions can differ: a periodic point at infinity with local return-map coincidence multiplicity three can give genuine affine squarefree portraits, even when every corresponding projective valuation is a multiple of three. We give the exact affine correction and an elementary example. Previous conditional existence results and their sufficient admissibility criterion are explicitly credited.

## 1. Statement and source

Fix integers d≥2 and n≥1, a bound E on the number-field degree, and C>0. Let f be a degree-d rational map over a number field K of degree e_K≤E, let a be wandering, let a_j=f^j(a), and use ordinary absolute Weil heights. Define
\[
 A=\widehat h_f(a)>0,\qquad H=1+h(f)+e_K^{-1}\log|\operatorname{Disc}K|,\qquad H\le CA. \tag{1}
\]
The map height is the coefficient height in the actual coordinates, not a minimized moduli height. All asymptotic uniformity below is across inputs satisfying (1).

At a good reduction prime p, say a has portrait (m,n) if its reduced orbit enters its cycle for the first time at step m, and that cycle has minimum period n. For two distinct projective points P,Q let \(\nu_p(P,Q)\) be the integral valuation of the homogeneous determinant of separately locally primitive coordinate pairs. For each r≥1 define
\[
 Z_{m,n,r}=\frac1{e_K}\sum_{\substack{p\ {\rm good}\\
                   \text{portrait}(a\bmod p)=(m,n)\\
                   \nu_p(a_{m+n},a_m)=r}}\log Np. \tag{2}
\]
When a_m and a_{m+n} are both finite affine points, define \(\widetilde Z_{m,n,r}\) by replacing the projective valuation condition in (2) by \(v_p(a_{m+n}-a_m)=r\). Only **positive** affine valuations are included.

Let \(S_n\) be the finite set of geometric points of exact period n for f. For z in this set define \(\mu_z\) as the order of vanishing at z of the coincidence divisor of the two morphisms \(f^n,\operatorname{id}\). A primitive homogeneous lift gives this divisor as the zeros of a nonzero binary form of degree \(d^n+1\). Equivalently use any common local coordinate at z: \(\mu_z=\operatorname{ord}_z(f^n(t)-t)\) in that coordinate. Thus \(1\le\mu_z\le d^n+1\). Write \(b_z=e_z(f^n)\) for the local degree of the return map. If \(b_z>1\), then \(\mu_z=1\). If \(b_z=1\), the multiplicity can be larger only if the return multiplier is 1. Let \(q_z=e_{f^{n-1}(z)}(f)\), the local degree of the cyclic predecessor.

For each L≥1 and each z in \(S_n\), let \(T_{z,L}\) be the set of y whose first entry into the set of periodic points of f occurs at time L and is exactly z. Equivalently \(f^L(y)=z\) and \(f^{L-1}(y)\ne f^{n-1}(z)\). Define
\[
 t_{z,L,s}=|\{y\in T_{z,L}: e_y(f^L)=s\}|,\qquad M_d=2^{2d-2}.
\]
As proved below, all labels s are at most \(M_d\), and
\[
 \xi_{z,s}=\lim_{L\to\infty}d^{-L}t_{z,L,s} \tag{3}
\]
exists and is rational and exactly computable. Extend the sequence by zero at other labels.

Define the projective coefficients and the affine coefficients
\[
 \begin{aligned}
 \kappa_{n,r}(f)&=d^{-n}\sum_{z\in S_n}\sum_{s:\,\mu_zs=r}\xi_{z,s},\\
 \widetilde\kappa_{n,r}(f)&=d^{-n}\sum_{z\in S_n}\sum_{s:\,\tau_zs=r}\xi_{z,s}, \qquad r\ge1, \\
 \tau_z&=\begin{cases}
       \mu_z,&z\ne\infty,\\
       \max(0,\mu_z-2),&z=\infty,\ b_z=1,\\
       0,&z=\infty,\ b_z>1 .
       \end{cases}
 \end{aligned}\tag{4}
\]
Here zero affine labels are simply omitted from the positive-valuation distribution. This convention is only used when infinity is itself in \(S_n\).

**Theorem 1.** Assume the moving-binary-forms inequality [O, Theorem B], stated in (11) below. Uniformly over (1), for fixed d,n,E,C,
\[
 \lim_{m\to\infty}\sum_{r\ge1}r
       \left|\frac{Z_{m,n,r}}{d^{m+n}A}-\kappa_{n,r}(f)\right|=0. \tag{5}
\]
For pairs with both selected iterates affine, uniformly in the same regime,
\[
 \lim_{m\to\infty}\sum_{r\ge1}r
       \left|\frac{\widetilde Z_{m,n,r}}{d^{m+n}A}
                          -\widetilde\kappa_{n,r}(f)\right|=0. \tag{6}
\]
Both coefficient sequences are nonnegative rational vectors of support at most \((d^n+1)M_d\); they can be computed exactly from the algebraic map f alone. Their weighted masses satisfy
\[
 \sum_r r\kappa_{n,r}
 =d^{-n}\sum_{z\in S_n}\mu_z(1-q_z/d),\qquad
 \sum_r r\widetilde\kappa_{n,r}
 =d^{-n}\sum_{z\in S_n}\tau_z(1-q_z/d). \tag{7}
\]
In particular the projective or affine squarefree coefficient is positive precisely when at least one eligible endpoint z has respectively \(\mu_z=1\) or \(\tau_z=1\) and an infinite simple entry tree. Whenever either coefficient is positive, it is at least a positive constant depending only on d,n. When its coefficient is zero, the corresponding normalized squarefree mass tends to zero; we do not infer from this limit that absolutely no such prime can occur.

The classical primary result underlying this direction is Ghioca–Nguyen–Tucker [DP], Definition 1.5(ii), Proposition 7.11 (p. 19), Theorem 1.8. They formulate the sufficient admissibility set \(A_2(f)\) for affine squarefree portraits, using a finite affine periodic point z of exact period n with \(x-z\) a simple factor of \(f^n(x)-x\), and a simple off-cycle predecessor dynamically unramified over itself. Their Proposition 7.11 establishes conditional existence for fixed n in that set and sufficiently large m, assuming a Vojta conjecture on \(\mathbb P^1\times\mathbb P^1\), not the moving binary form alone. Our theorem quantifies all projective and all positive affine valuations, with uniformity across varying maps and fields under (1). It also treats the extra affine contribution at a periodic infinity. We do not claim first existence, nor a new proof of the moving-forms assumption. [P] treats the opposite direction \(n\to\infty\), uniformly in m, and is a separate dependency for the broader two-index portrait result.

## 2. First-entry coefficients

Because all points of a periodic cycle are periodic and \(f\) permutes that cycle, the only periodic preimage of z is its cyclic predecessor. The equivalence in the definition of \(T_{z,L}\) follows: if an earlier iterate were periodic then its \((L-1)\)st iterate would be this predecessor; conversely that predecessor gives an earlier periodic entry. All \(T_{z,L}\) are disjoint across both z and L. On a first-entry path the L pre-endpoint points are distinct, as any repetition would already be periodic. Accordingly the product of their local degrees is at most \(M_d\) by Riemann–Hurwitz and \(q\le2^{q-1}\) for every integer critical degree q≥2.

At depth 1 the total local multiplicity in \(T_{z,1}\) is \(d-q_z\). Each further layer is the full preimage of the preceding layer, because a preimage of a nonperiodic point cannot be periodic. Thus
\[
 \sum_s s\,t_{z,L,s}=(d-q_z)d^{L-1}. \tag{8}
\]
Write \(t_{z,L}\) as a vector on labels 1 through \(M_d\). Its initial value is \((d-q_z)\mathbf e_1\), corrected by \(\mathbf e_q-q\mathbf e_1\) for each critical off-cycle preimage of degree q. At a later layer, \(t_{z,L+1}=d\,t_{z,L}+C_{z,L}\), where one critical child of degree q of a point at label s contributes \(\mathbf e_{sq}-q\mathbf e_s\). Each critical point can supply a correction at most once in the entire collection, because it first enters the periodic set at at most one endpoint and one depth. The norm of its contribution is \(q+1\le3(q-1)\). The sum of all unweighted norms of all critical corrections, including depth 1, is at most \(6d-6\). After depth 1 there are no other corrections.

Dividing the recurrence by the relevant power of d and summing gives both existence and the uniform estimate
\[
 \sum_{z\in S_n}\sum_s s\,|\xi_{z,s}-d^{-L}t_{z,L,s}|
 \le M_d(6d-6)d^{-L-1}. \tag{9}
\]
Only finitely many nonzero corrections occur for a fixed f. Their indices can be determined by exact algebraic arithmetic: enumerate the critical points and geometric roots of the coincidence form for \(f^n,\operatorname{id}\), test exact periods using divisors of n, and run each critical orbit to detect its first entry into the periodic set. It suffices to detect entry into \(S_n\), and if some other orbit repeats it cannot first enter \(S_n\) later. If an iterate escapes a height cutoff exceeding \(M(f)/(d-1)\) and the heights of all target periodic points, the effective lower bound \(h(f(x))\ge d h(x)-M(f)\) implies it cannot later hit that set. A bounded-height orbit in its fixed algebraic number field repeats by Northcott. Dovetail exact equality and lower rational height approximations to handle equality at the cutoff. The same computation detects critical predecessor membership. Thus the finite rational sum \(\xi\) is exactly computable; this is not a complexity assertion. Equation (8) gives its weighted mass \(1-q_z/d\). This proves (7) by the definitions.

The simple coordinate \(\xi_{z,1}\) is positive exactly when some simple off-cycle predecessor has infinitely many unramified backward paths. If no such subtree exists, finitely many depth levels of simple first entries occur, so the coordinate is zero. Conversely suppose the simple first-entry tree is infinite. Each level is nonempty because the nodes have only finitely many children. In the entire simple tree at most \(2d-2\) parent nodes have a critical preimage, since these preimages are all distinct across levels. In particular at most \(2d-2\) levels are affected. Among the first \(B=(2d-1)k+1\) levels there is a stretch of k consecutive unaffected child-generation steps, where choose k so that \(d^k>2(6d-6)/d\). All these steps multiply the simple-node count by d. At its final depth \(j\le B+1\), the count is at least \(d^k\). The unweighted post-j correction bound is at most \((6d-6)d^{-j-1}\), so (3) has simple-coordinate lower bound
\[
 \xi_{z,1}\ge d^{-j}(d^k-(6d-6)/d)>d^{-B-1}. \tag{10}
\]
This crude positive lower bound depends only on d. The equivalence and uniform positive gap for (4) follow from nonnegativity of all entries and the fact that label 1 can only be a product of two ones. For the affine coefficient, eligible finite endpoints give exactly the sufficient case in [DP, Definition 1.5(ii)]. An eligible infinity can alternatively satisfy \(\tau_\infty=1\), hence \(\mu_\infty=3,\ b_\infty=1\); this is a distinct possibility.

## 3. Arithmetic input and fixed-depth factors

We recall the exact conditional input. For a nonzero homogeneous binary form G, and P not a zero, let \(v_p(G;P)\) be its value valuation with separately locally primitive coefficient and point tuples. Let \(N(G,P)=e_K^{-1}\sum_p v_p(G;P)\log Np\), \(N^{(1)}\) its unweighted positive contact mass, and \(N^{=1}\) its exactly-one mass. The product formula gives \(N(G,P)\le r h(P)+h(G)+\log(r+1)\) for a form of degree r. The reported theorem [O, Theorem B], for a squarefree form of fixed r≥3 and fixed E and η>0, gives
\[
 (r-2-\eta)h(P)\le N^{(1)}(G,P)
    +O_{E,r,\eta}(1+h(G)+\delta_K),\qquad
 \delta_K=e_K^{-1}\log|\operatorname{Disc}K| . \tag{11}
\]
Separately primitive form and point coordinates are essential in this statement. By using η=1, \(N^{=1}\ge2N^{(1)}-N\), and \(v\le2(v-1)\) for \(v\ge2\), we obtain
\[
 \begin{aligned}
 |N^{=1}(G,P)-r h(P)|&\le6h(P)+O_{E,r}(1+h(G)+\delta_K),\\
 \sum_{v_p(G;P)\ge2}\frac{v_p(G;P)\log Np}{e_K}
   &\le6h(P)+O_{E,r}(1+h(G)+\delta_K).
 \end{aligned}\tag{12}
\]
For r=1,2 these weaker bounds follow directly from the product-formula upper bound. Constant forms are ignored.

Fix L≥1 and put \(x=a_{m-L}\), for m>L. All degrees in what follows are bounded by a constant depending only on fixed d,n,L. Let \(B_{L,n}\) be the nonzero determinant binary form of \(f^{L+n}\) and \(f^L\), using homogeneous compositional lifts. It has degree \(d^{L+n}+d^L\). For any geometric z fixed by \(f^n\), composition with \(f^L\) shows that its depth-L preimages in this form have multiplicities \(\mu_z e_y(f^L)\); the assertion uses the common local-coordinate coincidence equation and the chain rule for vanishing orders. Since the orbit of a is wandering, \(x\) is not a root of \(B_{L,n}\).

Group the roots of \(B_{L,n}\) into the allowed roots \(y\in T_{z,L}\) with \(z\in S_n\), and all other, excluded roots. The allowed set is Galois invariant. Further subdivide allowed roots by their label \(s=e_y(f^L)\), their endpoint multiplicity \(\mu_z\), and whether \(z=\infty\). Thus finite endpoint roots of given s and μ form a Galois-invariant set, and infinity roots can be grouped separately. Their squarefree products give forms \(G_j\) over K, with label \(r_j=s\mu_z\), and degree \(g_j\), the number of roots of the given group. Let \(\widetilde r_j=s\tau_z\) denote the affine label, possibly zero. All these labels and the number of groups are bounded solely by d,n; this bound is independent of L. The exact factorization up to a nonzero scalar is
\[
 B_{L,n}=\left(\prod_j G_j^{r_j}\right)B_-, \tag{13}
\]
where \(B_-\) has only the excluded roots with their original multiplicities. A constant excluded form is permitted. Distinct \(G_j\)'s are coprime to one another and to \(B_-\).

For fixed L,n, all iterate lifts, coincidence forms, and factors in (13) have projective coefficient height \(O_{d,n,L}(1+h(f))\): composition gives polynomial coefficient expressions of bounded degree and factor heights follow from finite-place Gauss norm multiplicativity and the bounded-degree archimedean coefficient/Mahler comparison. Nonzero pairwise resultants bound the logarithmic weight of primes where any two distinct allowed factors or an allowed and excluded factor have common roots in reduction by \(O_{d,n,L}(H)\). We may use the squarefree support of \(B_-\) in this bound. Include these primes and all bad reduction primes of f in a set \(\mathcal R\) of normalized logarithmic weight \(O_{d,n,L}(H)\). The latter estimate uses the homogeneous pair resultant. All estimates are for locally primitive coefficients and follow from multihomogeneous resultant bounds and the product formula, as detailed in [P, §2].

At every good reduction prime even in \(\mathcal R\), the primitive contact of \(B_{L,n}\) equals \(\nu_p(a_{m+n},a_m)\): both iterates have primitive evaluation tuples on primitive input, and the determinant form has primitive coefficient tuple. Indeed in good reduction its reduction is not the zero form, since a rational map of degree \(d>1\) cannot satisfy \(f^n\circ f^L=f^L\) as maps over the residue field. The same holds for the corresponding earlier-time or shorter-period forms.

We check exactly the portrait filtering. If an excluded root y reduces to x at a good prime, then either its geometric endpoint \(f^L(y)\) has period a proper divisor of n, or the geometric path is already periodic at \(f^{L-1}(y)\). In either case reduction, which commutes with f, implies that the reduced starting point does not have portrait (m,n). This remains true when roots of different factors collide. Formally any positive contact with \(B_-\) means x in its zero set modulo the prime, and some geometric root y specializes to it after an extension of the valuation: homogeneous linear factors have primitive coordinates and reduction commutes with forming their product by Gauss multiplicativity. Therefore every true portrait good prime has zero \(B_-\) contact.

Conversely suppose a good prime outside \(\mathcal R\) has contact with an allowed \(G_j\). The reduced \(a_m\) then has period dividing n. If that period is a proper divisor k of n, \(x\) is a root of the reduction of \(B_{L,k}\), the determinant of \(f^{L+k},f^L\). The entire geometric root set of the latter lies in the excluded set in (13). Because both forms have primitive reductions in good reduction, common-root contact with that excluded set contradicts our resultant exclusion. If the preperiod is less than m, the reduced \(a_{m-1}\) is already periodic with period dividing n. Equivalently \(x\) is a root of the reduction of \(B_{L-1,n}\), whose geometric root set is again entirely excluded. This gives the same contradiction. Thus the prime has true portrait (m,n). Outside \(\mathcal R\) at most one allowed group has positive contact, and its projective valuation is exactly \(r_j\,v_p(G_j;x)\). At all portrait good primes irrespective of \(\mathcal R\), the projective valuation is exactly the sum of these allowed contacts with multiplicities; no excluded factor contributes.

## 4. Projective weighted law

For each group j let \(U_j\) be the logarithmic mass of primes outside \(\mathcal R\) whose \(G_j\) contact is exactly one. The preceding paragraph means each such prime has true portrait and actual projective valuation \(r_j\). The groups' successful primes are disjoint. Estimate (12) and the small weight of \(\mathcal R\) imply
\[
 |U_j-g_j h(x)|\le6h(x)+O_{d,n,L,E}(H). \tag{14}
\]
All remaining portrait primes outside \(\mathcal R\) have contact at least two with their unique group. Inside \(\mathcal R\), all portrait valuations are still bounded by the sum of allowed contacts with multiplicities; the higher contacts satisfy (12) over all primes, while the unit contacts contribute at most \(w(\mathcal R)\sum_jr_j\). Therefore the full projective weighted mass not counted by the \(U_j\)'s is at most
\[
 6h(x)\sum_j r_j+O_{d,n,L,E}(H)
      = O_{d,n}(h(x))+O_{d,n,L,E}(H). \tag{15}
\]
This is the key uniformity: the label sum is bounded in terms of fixed d,n, independent of L. Equations (14),(15), collecting group successes at the same label, yield
\[
 \sum_{r\ge1}r\left|Z_{m,n,r}
       -h(x)\sum_{j:r_j=r}g_j\right|
 \le O_{d,n}(h(x))+O_{d,n,L,E}(H). \tag{16}
\]
Because \(h(x)=d^{m-L}A+O_d(H)\) by canonical height comparison, normalizing by \(d^{m+n}A\) and using (1) changes the right side to
\(O_{d,n}(d^{-L})+O_{d,n,L,E,C}(d^{-m})\). Replacing the normalized geometric degree vector by \(\kappa_n\) costs \(O_{d,n}(d^{-L})\) by (9), since the fixed relabeling by \(\mu_z\) multiplies the weighted norm by at most \(d^n+1\). The height error in the geometric term is bounded by its total multiplicity at most \((d^n+1)d^L\), which is a fixed constant for the chosen L. Choosing L large first and m large afterward proves (5).

## 5. Exact affine correction

Assume both selected orbit points are finite affine points, as required in [DP, Definition 1.1]. Their positive affine difference valuation can occur only when they have equal reduction. At such a prime their affine difference valuation is at most their projective coincidence valuation; explicitly the two locally normalized tuples give
\[
 v_p(a_{m+n}-a_m)=\nu_p(a_{m+n},a_m)
          -v_p(\text{primitive denominator of }a_{m+n})
          -v_p(\text{primitive denominator of }a_m). \tag{17}
\]
This proves the upper control by the already bounded mass of exceptional and higher-contact primes. We now classify the successful unit contacts.

We may augment \(\mathcal R\) at logarithmic cost \(O_{d,n,L}(H)\) as follows. If infinity lies in \(S_n\), add the primes where the leading local coefficients at infinity of \(f^n\), of its coincidence equation, or their denominators are not units. In the chart \(u=1/z\) these are coefficients of the two bounded-degree homogeneous iterate lifts and their difference after selecting the first nonzero coefficient. Their heights as ratios of bounded-degree polynomials in map coefficients are \(O_{d,n}(1+h(f))\). The return map \(u\mapsto T(u)=1/f^n(1/u)\) has \(T(0)=0\), numerator of order \(b=e_\infty(f^n)\), denominator with nonzero constant coefficient, and \(T(u)-u\) vanishes to order \(\mu=\mu_\infty\). Outside this additional set, the relevant normalized coefficients and local denominator constants are units and all remaining coefficients integral. Hence for every \(v_p(u)>0\),
\[
 v_p(T(u))=b\,v_p(u),\qquad
 v_p(T(u)-u)=\mu\,v_p(u). \tag{18}
\]
If b>1 then necessarily μ=1. If b=1, this remains true for any multiplier, with the first nonzero coefficient of \(T(u)-u\) used. The constant-coefficient and first-nonzero-coefficient exclusions are enough in the nonarchimedean setting; higher terms have strictly larger valuation.

Also add primes where any finite geometric period-n endpoint can have reduction infinity. This is the leading-coefficient contact of the squarefree homogeneous product of the finite period-n roots evaluated at \([1:0]\); the product is Galois invariant over K, its value at that point nonzero, and its normalized contact weight is bounded by its coefficient height. This costs \(O_{d,n}(H)\). Thus at an allowed finite endpoint success the common reduction is finite and affine valuation equals projective valuation exactly. If infinity is not itself in \(S_n\), there are no other successful endpoints.

For infinity roots, refine \(\mathcal R\) by the common-root primes of each allowed group leading to infinity and every distinct squarefree factor of the denominator form for \(f^L\), grouping that denominator by local root multiplicities. There are only fixed-depth factors and all coprime pairs have bounded resultant height. If an infinity group has contact order t at x outside \(\mathcal R\), the pole order of \(a_m=f^L(x)\) equals s t, where s is its geometric local degree group, because the corresponding squarefree group divides the denominator form precisely with multiplicity s. All other denominator factors that could contribute have disjoint reduction from this group after the exclusion. If a denominator multiplicity factor includes this group plus other roots, split it into this group and its complementary squarefree product before excluding intersections. Good reduction assures the evaluated homogeneous pair is primitive, so there is no cancellation in the pole order. A finite endpoint group has no such pole.

For the infinity group write \(u=1/a_m\). Equations (17),(18), or direct subtraction of reciprocals, give
\[
 v_p(a_{m+n}-a_m)
 =v_p(T(u)-u)-v_p(T(u))-v_p(u)
 =(\mu-b-1)s t. \tag{19}
\]
If b>1 this equals \(-b s t<0\); if b=1 it equals \((\mu-2)s t\). Therefore for unit contact, every positive affine success has precisely label \(\widetilde r_j=s\tau_z\) defined in (4). Zero or negative affine successes are ignored entirely. This is why the positive affine histogram is a different observable rather than an unweighted deletion of primes from the projective histogram.

Now repeat (14) after the enlarged exceptional set. All failures' positive affine valuation-weighted mass is bounded by their projective mass using (17), hence by (15); enlarging the set only changes the \(O_{d,n,L,E}(H)\) term in that bound. The effective label sum for successes is at most the projective label sum, since \(0\le\widetilde r_j\le r_j\). The analogue of (16) follows with tildes, and exactly the same height and recurrence estimates prove (6).

## 6. Example and comparison with the source

Consider \(f(z)=z+1/z\) over Q, \(a=1\), and n=1. The starting orbit is wandering since its positive real iterates strictly increase. The homogeneous determinant of f and the identity is a nonzero scalar multiple of \(Y^3\): the sole geometric fixed point is infinity of coincidence multiplicity three. In the infinity chart \(T(u)=u/(1+u^2)\), we have \(b_\infty=1\) and \(\mu_\infty=3\). The cyclic predecessor is infinity itself with \(q_\infty=1\). Its only off-cycle predecessor is 0, a simple pole. The two finite critical points ±1 have forward orbits of increasing positive or negative real absolute value, never reaching 0 or infinity. No critical point enters the first-entry tree of infinity. Thus \(t_{\infty,L,1}=2^{L-1}\) at every L≥1, and \(\xi_{\infty,1}=1/2\), all other entries zero. Theorem 1 gives, normalized by \(2^{m+1}\widehat h_f(1)\), projective logarithmic mass \(1/4\) at valuation three and zero at other labels, whereas the affine logarithmic mass is \(1/4\) at valuation one and zero at other positive labels. This agrees directly with the identity \(f(a_m)-a_m=1/a_m\). The finite affine eligible endpoint in [DP, Definition 1.5(ii)] is absent for n=1 in this example. Its sufficient condition does not cover this pole contribution. We make no allegation of an error in their sufficient existence theorem; their illustrative nonexistence discussion in Example 1.7 is explicitly restricted to polynomials, and the projective/affine distinction is specific to the rational-map setting.

The arithmetic theorem is conditional on (11). All geometric coefficient identities, the local affine correction, and their exact computation are unconditional. The result does not assert uniformity for arbitrary varying n while m tends to infinity; its complementary large-period direction is [P]. In particular it does not treat a coordinate-dependent affine pole as if it were a projective simple root. Uniform moving-field height control is explicit in (1).

The accompanying exact BigInt diagnostic enumerates 21 map-period combinations at backward depths up to three, with 192 multiplicity, excluded-fiber and global critical-budget checks. It also checks the projective/affine pole valuation relation exactly at 16 prime-time pairs for the example in §6. These tests do not verify the general height inequality or the analytic proof.

[DP] D. Ghioca, K. D. Nguyen and T. J. Tucker, *Squarefree doubly primitive divisors in dynamical sequences*, Math. Proc. Cambridge Philos. Soc. 164 (2018), 551–572, https://arxiv.org/abs/1608.01361 ; actual PDF https://arxiv.org/pdf/1608.01361 , Definition 1.1 p. 2, Definition 1.5(ii) and Example 1.7 pp. 3–4, Proposition 7.11 p. 19, Theorem 1.8. Conditional fixed-period existence and finite affine sufficient admissibility credited.

[O] OpenAI, *The abc conjecture*, December 11, 2026, family 383, Theorem B (reported moving-binary-forms inequality), immutable primary statement https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L188-L198 .

[P] B. Stone, *Exact doubly primitive valuation distributions for rational-map portraits*, January 1, 2027, companion on the \(n\to\infty\) direction, immutable https://github.com/blakestone-x/math/blob/3300ed3b27db86fe41189a60603cab9821a966e1/Number-Theory/GhiocaNguyenTucker-RationalMapPortraits-ExactDoublyPrimitiveValuationMass-GlobalOrbitDefectBudget-20270101/paper.md , with global critical-orbit defect budget and uniformity over m. Earlier exact primitive and all-valuation histogram companions cited therein.
