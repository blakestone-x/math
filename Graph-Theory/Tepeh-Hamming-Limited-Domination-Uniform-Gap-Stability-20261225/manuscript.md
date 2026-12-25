# When the limited-domination counting bound is asymptotically sharp: uniform stability in Hamming graphs

Private candidate dated 25 December 2026; prior-corrected v2. Mathematical audit and priority screening required. The entire finite prime-power alphabet saturation criterion, exact dimension threshold and inactive-coordinate lift are prior Bespalov–Krotov–Matiushev–Taranenko–Vorob'ev, and the exact finite-junta assertion is a consequence of Krotov's q-ary Simon–Wegener theorem; He also establishes the binary equality criterion. These are reproduced here to make the proof self-contained. The principal candidate contribution is **uniform-in-dimension near-saturation stability and a dimension-independent strict gap** for every fixed non-admissible capacity; the asymptotic classification follows from this and known finite equality results.

## 1. Statement

Let q>=2 be an integer, k>=1 a fixed integer. Let H(d,q) have vertex set A^d with |A|=q and adjacency between strings differing in exactly one coordinate. A k-limited dominating set D is a dominating set such that every vertex of D has at most k neighbors in its complement. Write \(\gamma_k^L(H(d,q))\) for the minimum size and \(a_{d,q,k}=\gamma_k^L(H(d,q))/q^d\). This agrees exactly with Tepeh's definition in arXiv:2606.22428v2, §2; §5 explicitly seeks further hypercube values and structural understanding of k-limited domination.

Simple edge counting yields \(a_{d,q,k}\ge 1/(k+1)\): each outside vertex has >=1 edge to D, and each selected vertex <=k edges outside. Equality means that every selected vertex has exactly k outside neighbors and every outside vertex has exactly one selected neighbor. Call such a set saturated. In graph-coloring terminology it is an equitable two-coloring with prescribed off-diagonal numbers k and1.

**Theorem 1 (dimension-independent stability and compact equality models).** Part 1 is known in substance from Krotov's q-ary Simon–Wegener theorem; its self-contained proof below is used for the new near-saturation parts 2–3. For every finite alphabet q and fixed k:
1. There exists a finite bound B(q,k), independent of dimension, such that every saturated D depends on at most B(q,k) coordinates. More precisely, there is a subset J of coordinates of size <=B and a saturated set in H(|J|,q) whose inverse image under projection onto J is D.
2. For each epsilon>0 there exists delta=delta(q,k,epsilon)>0 such that, for every d>=1, every k-limited dominating set D with
\[
 |D|/q^d\le 1/(k+1)+\delta
\]
is within normalized symmetric difference epsilon of a saturated set in the same graph H(d,q). The saturated set can be taken to have at most B(q,k) active coordinates.
3. Consequently, either some finite-dimensional saturated set exists and the counting bound is attained in all sufficiently large dimensions, or there exists a constant delta(q,k)>0 such that all dimensions satisfy
\[
a_{d,q,k}\ge 1/(k+1)+\delta(q,k).
\]
In particular no dimensional limiting sequence can approach the counting bound without an exact finite equality model.

**Theorem 2 (complete prime-power alphabet asymptotic classification).** The finite existence criterion and exact threshold below are known from Bespalov et al.; the dimension-independent gap and asymptotic necessity are the contributions under consideration. If q is a prime power then such a saturated set exists in some dimension iff k+1=q^r for a positive integer r. For this capacity, equality holds in every dimension
\[
d\ge (q^r-1)/(q-1).
\]
For all other capacities k, the dimension-independent strict gap in Theorem 1 holds. In particular for binary hypercubes, for every fixed k which is not of form 2^r-1, there is a positive gap independent of d. The normalized minimum a_{d,q,k} is nonincreasing in d and thus has a limit, so this is also a complete characterization of the capacities attaining the asymptotic counting bound. No exact value is asserted for a non-admissible capacity.

For arbitrary integer q (not necessarily prime power), necessary conditions for saturation are k+1 divides q^m for some finite m, q divides k+1, and q−1 divides k. Theorem 1 remains valid without prime-power restriction, but these conditions are not asserted sufficient for composite non-prime-power alphabets.

The stability statement is meaningful also for admissible k: approximate extremizers must be close to some exact bounded-coordinate model. It does not assert that every saturated model is a linear code or unique.

## 2. Product orthogonal decomposition and influence

Use uniform probability on A^d, real functions, and for i let E_i average coordinate i over A with others fixed. The projections E_i commute. For T subset of [d], the orthogonal component f_T is obtained by applying I−E_i on coordinates i in T and E_i on coordinates outside T; this is the ordinary product ANOVA/Fourier support-level decomposition. Thus f=sum_T f_T in orthogonal L², f_empty=Ef, and for any J the conditional projection onto J retains exactly components T subset J. The graph Laplacian is
\[
L_d f(x)=\sum_{y\sim x}(f(x)-f(y))
=q\sum_i (I-E_i)f(x),
\]
so on f_T it has eigenvalue q|T|.

For Boolean f=1_D let \(h_i=(I-E_i)f\), \(I_i=\|h_i\|_2^2\). Orthogonality gives \(I_i=\sum_{T\ni i}\|f_T\|_2^2\) and
\[
 \sum_i I_i=\sum_T |T|\|f_T\|_2^2
 =q^{-1}E[f L_d f]\le k/q=:M.
 \tag{2}
\]
Indeed f Lf equals the boundary degree on D and vanishes outside. This is a dimension-free total influence bound. The parameter k is fixed; our estimates are not uniform in k growing with dimension.

On a coordinate line on which f is nonconstant, the conditional mean p_i lies in [1/q,1−1/q], hence conditional variance p_i(1−p_i)>=c_q:=(q−1)/q². As h_i vanishes on constant lines and |h_i|<=1, its L^{4/3} norm obeys
\[
 \|h_i\|_{4/3}^2\le (I_i/c_q)^{3/2}.
 \tag{3}
\]
This is just a bound on the probability of mixed lines and uses Booleanity.

## 3. Elementary finite-alphabet hypercontractivity and compactness

We supply the needed fixed-alphabet noise estimate, rather than assume a binary theorem applies to all alphabets. There exists 0<rho_q<1 such that on one uniform q-point space the operator \(T_\rho h=Eh+\rho(h-Eh)\) satisfies
\[
 \|T_{\rho_q}h\|_2\le \|h\|_{4/3}.
 \tag{4}
\]
Proof: write p0=4/3. For nonconstant h of L² norm1, the ratio
\[
 R(h)=\frac{\|h\|_{p_0}^2-(Eh)^2}
                 {\|h\|_2^2-(Eh)^2}
\]
is strictly positive by strict Jensen, because |x|^{p0} is strictly convex. Away from the two constant unit vectors the ratio has positive minimum on compact subsets. Near either constant, write h=a+u with Eu=0. Then a is bounded away from zero, \(\max |u|\to0\) (fixed q), and Taylor expansion uniformly in a near +/-1 gives \(\|a+u\|_{p_0}^2=a^2+(p_0-1)E u^2+o(Eu^2)\). Hence the ratio tends to p0−1>0. An overall positive lower bound follows by compactness. Take rho_q² no larger than this lower bound and rho_q<1; since \(\|T_\rho h\|_2^2=a^2+\rho^2 E u^2\), (4) holds for every h by homogeneity, constants included.

The estimate tensorizes to all d. For completeness, if operators acting on x and y separately are contractions from L^{p0} to L², apply the y inequality at fixed x to \(T_x h\), then use Minkowski
\[
 \big\|\|u(x,y)\|_{L^{p_0}_y}\big\|_{L^2_x}
 \le
 \big\|\|u(x,y)\|_{L^2_x}\big\|_{L^{p_0}_y},
\]
valid because p0<=2, then apply the x inequality at fixed y. Induction gives the same constant rho_q in every dimension. The noise operator is \(\prod_i(E_i+\rho_q(I-E_i))\), acting on each f_T by rho_q^{|T|}. This is the standard fixed-alphabet Bonami-type argument, derived here in full for the scope needed.

Combine (3),(4):
\[
 \sum_{T\ni i,\,|T|\le m}\|f_T\|_2^2
 \le \rho_q^{-2m}\|T_{\rho_q}h_i\|_2^2
 \le \rho_q^{-2m}c_q^{-3/2} I_i^{3/2}.
 \tag{5}
\]
Now permute coordinates so their I_i are nonincreasing. From (2), every i>K has \(I_i\le M/(K+1)\). Components involving some coordinate outside the first K with degree<=m have total weight at most the sum of (5) over i>K, which is
\[
 \rho_q^{-2m}c_q^{-3/2} M^{3/2}/\sqrt{K+1}.
\]
Components of degree>m have total weight at most M/(m+1) by (2). Therefore
\[
 \sum_{T\not\subseteq [K]}\|f_T\|_2^2
 \le \frac M{m+1}+
      \frac{\rho_q^{-2m}c_q^{-3/2}M^{3/2}}{\sqrt{K+1}}.
 \tag{6}
\]
Take all dimensions as functions on one countable product by ignoring unused coordinates. For dimensions d<K interpret components beyond d as zero. The bound is uniform in d and in the feasible f after permutation, and tends arbitrarily close to zero by first choosing m large and then K large. Thus bounded total influence Boolean functions here are precompact in L² after sorting coordinates, exactly the junta compactness that is needed. We derived the particular finite-alphabet version instead of using a uniform compactness assertion without proof.

Here are explicit details: for each K the projection onto the first K coordinates belongs to a fixed finite-dimensional L² unit ball; by successive subsequences and diagonalization these projections converge simultaneously for each fixed K. Given any epsilon>0 choose m,K in (6) to make the squared projection error smaller than epsilon² uniformly. The chosen subsequence is then L² Cauchy by convergence of its fixed projection and the triangle inequality. Completeness gives an L² limit f. It is Boolean, for example an L²-convergent sequence has a subsequence converging almost everywhere, and {0,1} is closed. It also has \(\sum_i I_i(f)\le M\) by convergence of every fixed-coordinate projection and finite partial sums. No assertion that the selected coordinate sets in an arbitrary junta approximation were nested is needed.

## 4. Saturation and rigidity of limits

Let \(u=|D|/q^d\). For f=1_D define the nonnegative pointwise slack
\[
 g=(k+1) f-1-L_df.
 \tag{7}
\]
If f=1 this equals k minus the outside degree, >=0. If f=0 it equals the inside degree minus1, >=0 by domination. Thus \(E g=(k+1)u-1\), expressing exactly the surplus in the counting bound. For every nonconstant product component T,
\[
 g_T=(k+1-q|T|)f_T .
 \tag{8}
\]
This formula is legitimate regardless of dimension or maximum pointwise slack; we only use the L¹ norm Eg, not a false dimension-independent L² bound on g.

Consider any sequence of feasible sets with u tending to 1/(k+1). Permute and pass to the L²-convergent subsequence from Section 3, with Boolean limit f. The mean of f is exactly 1/(k+1). For each fixed nonempty finite coordinate set T, every fixed normalized basis element of its product component space is a bounded function depending on the fixed coordinates. Pairing g with this basis is bounded in absolute value by Eg times its finite sup norm (uniform in dimension once those coordinates exist, with unused components zero). From (8), if k+1−q|T| is nonzero then the corresponding coefficient of f must vanish. Since cylinder functions are dense in countable-product L², f has no other components. If q does not divide k+1, all nonconstant components vanish; f would be constant of value 1/(k+1), impossible for Boolean f and k>=1. Otherwise write j=(k+1)/q>=1, an integer; then f has degree at most j, indeed all nonconstant components lie on level j.

We next show any Boolean limit of degree <=j is a finite junta, in the precise countable-product setting. The inequality (4) and the diagonal noise representation extend to the countable product: approximate a given L² function by its conditional projections onto finite coordinate prefixes; these converge in L² and hence in L^{4/3}; the noise operator is an L² contraction defined by the component multipliers, so take limits in (4). The mixed-line variance argument (3) also holds on the countable product by Fubini, since a Boolean function restricted to a q-element line is Boolean for almost every choice of other coordinates. Therefore for each i, the same (5) applies to the Boolean f with |T|<=j, and all its mass involving i lies there. Consequently
\[
 I_i\le A_{q,j} I_i^{3/2},\qquad
 A_{q,j}:=\rho_q^{-2j}c_q^{-3/2}.
\]
An active coordinate (I_i>0) must satisfy \(I_i\ge A_{q,j}^{-2}\). Since \(\sum I_i\le M\), there are at most \(B(q,k)=\lceil M A_{q,j}^2\rceil\) active coordinates. If q does not divide k+1, there are no saturated models and take B=0. Inactive coordinates have no nonzero components, so the function depends only on this finite active set, by the orthogonal decomposition. This proof also applies directly to any saturated finite-dimensional indicator: (7) vanishes exactly, so degree and influence satisfy the same bounds.

For the limiting finite junta, regard f as a Boolean function on its finite active coordinate set J. That function has mean 1/(k+1), and its components satisfy exactly (8) with zero nonconstant g and also zero constant slack. Hence on the finite cube on J,
\[
 L_{|J|} f=(k+1) f-1.
\]
This holds everywhere since it is an identity on a finite uniform space. Consequently every selected vertex has k outside neighbors and every outside vertex exactly one selected neighbor, i.e. it is a saturated finite model. Conversely, extending it by ignoring other coordinates preserves this identity.

## 5. Uniform stability and gap

Suppose the stability assertion fails for some epsilon>0. Then for each positive integer n choose a feasible indicator f_n in dimension d_n with density <=1/(k+1)+1/n but at symmetric-difference distance at least epsilon from every saturated model in that same dimension (vacuously if no model). Apply the compactness and rigidity argument. After permutation and subsequence f_n tends in L² to a saturated finite-junta model f supported on J. If d_n is unbounded, pass to a subsequence with d_n→infinity, so all coordinates of J exist in all sufficiently large dimensions. If dimensions are bounded, pass to a constant dimension subsequence, and its limit uses only coordinates in that dimension because the coordinate projections are closed. Thus in either case, for all sufficiently large n, the limit itself lifted by ignoring extra coordinates is a saturated model in dimension d_n. Undo permutation to view it in the original coordinate order. For Boolean indicators, L² distance squared is normalized symmetric difference. The distance tends to zero, contradiction. This proves uniform stability, with the bounded-coordinate model of Section 4.

If no saturated finite model exists, the same sequence argument disproves the possibility of densities approaching 1/(k+1), establishing a strictly positive dimension-independent gap (choose any fixed epsilon, e.g. 1/2, in Theorem 1). If a saturated finite model exists, its lift attains the counting bound in all dimensions at least that model's dimension. Also lifting any feasible indicator by an ignored coordinate preserves feasibility and density, so the normalized optimum is nonincreasing with d. Its infimum is its limit. This proves all claims in Theorem 1. No explicit sharp numerical stability modulus or positive-gap constant is asserted by the compactness proof.

## 6. Classification of capacity parameters for prime-power alphabets

Suppose a saturated finite model exists. Counting gives \(1/(k+1)=|D|/q^d\), so k+1 divides q^d. The spectral identity already gives q|(k+1). A further elementary condition comes from the complete coordinate lines defining the Hamming graph. A coordinate line that contains at least one outside vertex and at least two D vertices would make that outside vertex adjacent to at least two D vertices, impossible. Therefore for any D vertex every coordinate line through it either lies entirely in D or has exactly one D vertex (itself). The outside degree of this D vertex is thus a multiple of q−1. Since it equals k, we have q−1|k.

Now suppose q=p^a with p prime and a>=1. The divisibility k+1|q^d implies k+1=p^s for some s>=1 (because k>=1). The condition q−1|k gives p^a−1 divides p^s−1. This implies a|s, by Euclidean division (or \(\gcd(p^a-1,p^s-1)=p^{\gcd(a,s)}-1\)): write s=ta+b with 0<=b<a; modulo p^a−1, p^s−1≡p^b−1, whose value is in [0,p^a−2], forcing b=0. Thus k+1=q^r for positive r.

Conversely let k=q^r−1 and let d0=(q^r−1)/(q−1) be the number of one-dimensional subspaces of \(\mathbb F_q^r\). Choose a nonzero representative vector of every such subspace and use those as the columns of a parity-check matrix P with r rows, d0 columns and rank r. Let C=ker P subset of \(\mathbb F_q^{d_0}\). For any word y outside C its nonzero syndrome Py is a unique nonzero multiple of a unique listed representative, so exactly one change in one coordinate produces syndrome zero. Each word inside C has all d0(q−1)=k neighbors outside C, since no single coordinate change has zero syndrome. Hence C is saturated, of size q^{d0−r} and density q^{-r}=1/(k+1). In dimension d>=d0 take C times \(\mathbb F_q^{d-d_0}\): all new-coordinate neighbors preserve membership and the off-diagonal degrees remain exact. This is the classical q-ary Hamming-code construction. It requires q prime power, and is not itself a new coding construction.

The entire finite prime-power criterion, including the lower threshold d>=k/(q−1) (immediate because degree must be at least k), is known from Bespalov et al., Theorems 3.3, 3.4 and 5.2. For binary q=2 this also recovers the known exact equality criterion from He. The genuinely new candidate conclusion is that for any other fixed capacity, the counting bound is separated from the optimum by a positive **dimension-independent** density gap, and the stability result that close-to-bound sets must approximate a bounded-coordinate exact solution. Similarly in all prime-power alphabets with k+1 not a power of the alphabet size. Necessary conditions for composite non-prime-power alphabets are stated without sufficiency.

## 7. Prior work and novelty guard

* Aleksandra Tepeh, *On k-limited domination: complexity and Cartesian products*, arXiv:2606.22428v2, primary https://arxiv.org/pdf/2606.22428, §2 definitions, §4 counting/product bounds (Theorem 7), §5 and Table 3 hypercube questions. Problem 14 concerns exact product equality for k=1, a different question already refuted by TruReturing; the present manuscript does not claim any result on that problem. It fills a structural asymptotic question for the hypercube family, not every blank in Table 3.
* Zixuan He, *Capacity and slack in limited domination*, WRS-P011993-v1 (21 December 2026), immutable https://worldresearchstate.com/research/papers/WRS-P011993/v/1/. Direct prior check found §3 proves finite binary equality iff partition by face closed neighborhoods, in particular k+1 power2 and converse by Hamming code, which we credit. It also gives exact small hypercube cases and an even-k parity slack bound of the form \(N-m\le h[(k+1)m-N]\), with h=d−2+epsilon where epsilon is a parity bit; for fixed k the resulting density lower bound exceeds the elementary bound by order 1/d, not by a constant. Its further scaling addresses k growing, not the fixed-k dimension-independent separation or uniform stability proved here. We do not claim priority for the binary equality classification, small cases, or the elementary Hamming-code lift.
* Evgeny A. Bespalov, Denis S. Krotov, Aleksandr A. Matiushev, Anna A. Taranenko and Konstantin V. Vorob'ev, *Perfect 2-colorings of Hamming graphs*, arXiv:1911.13151v4, J. Combinatorial Designs 29 (2021), 367–396, DOI 10.1002/jcd.21771. Direct primary https://arxiv.org/pdf/1911.13151v4, §3 Proposition 3.1 (q divides b+c), Theorem 3.3 (density denominator divisibility), Theorem 3.4 (c=1 implies q−1 divides b), Theorem 5.2 (prime-power q and b'+c'=q^r sufficiency), and Corollary 5.1 (inactive-coordinate extension) together already give the complete finite prime-power classification and its exact minimal dimension for the present off-diagonal parameters b=k,c=1. This is mandatory prior, not merely related coding literature; no finite existence, threshold or Hamming-code novelty is claimed.
* Denis Krotov, *Low-degree colorings without non-essential arguments*, arXiv:2412.04461v2 (12 November 2026), https://arxiv.org/pdf/2412.04461v2, §3 Theorem 3, q-ary Simon–Wegener bound for every q>=2. A saturated indicator has maximum sensitivity k (or max(k,1)=k), so bounded active-coordinate count is already a direct consequence of this theorem; Section 4's auxiliary quantitative hypercontractive argument is included for the stability proof, not as a first exact finite-junta result.
* Božović et al., *On k-limited domination in graphs*, Comp. Appl. Math. 46, 43 (2027), DOI 10.1007/s40314-026-03902-2, arXiv:2606.22422, introduces the model and basic count bounds. Standard coding and equitable partition theory is prior: orthogonal product eigenspaces and perfect Hamming codes are classical.
* E. Friedgut, *Boolean functions with low average sensitivity depend on few coordinates*, Combinatorica 18 (1998), 27–35: classical binary junta theorem related to Section 3. Section 3 gives an elementary finite alphabet compactness proof using the familiar noise estimate and influence decomposition, not a priority assertion for Friedgut-type arguments. Standard tensorized hypercontractivity is classical.

Direct Left To Solve public search: exact source 2606.22428 no /p/ hits; author/model queries 'Tepeh hypercube limited domination' and 'Hamming graph limited domination sphere bound' gave unrelated graph, coding, or domination entries, not this fixed-k uniform gap/stability theorem. Direct WRS exact source identified He above; indexed alternate terminology searches under Tepeh, limited domination hypercube, one-sided sensitivity domination, Hamming graph equitable partition/1-perfect code found the above adjacent literature, no exact uniform fixed-capacity gap/stability statement. Further direct WRS specific title/fulltext gate and independent audit required before priority claims. No external acceptance, no Lean verification, and no full computation of every non-Mersenne gamma value claimed.
