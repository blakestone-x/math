# Complete characterization of even orbital chromatic roots of connected graphs

## Abstract

A complex number is a root of an orbital chromatic polynomial of a connected finite simple graph under a group consisting exclusively of even automorphisms if and only if it is a nonnegative integer or a noninteger algebraic integer all of whose real conjugates exceed one. This extends the recent ordinary chromatic root theorem of Qin and Zhang (arXiv:2612.25865v1, December 16, 2026) to an orbital setting in which the ordinary threshold 32/27 is replaced by the sharp threshold one. The new ingredient is a paired symmetric-group action preserving parity, whose conditional colour-orbit counts are rising factorials. This creates a two-terminal ratio of arbitrary magnitude at every real point strictly between one and two, precisely overcoming the missing real interval in the ordinary theorem. The algebraic embedding and nonnegative-cone assembly portions of our proof adapt Qin and Zhang's construction, expressly credited. All graphs in this theorem are connected; we do not claim the same characterization for 2-connected graphs.

## 1. The exact theorem and necessity

Let X be a connected finite simple graph of at least one vertex, G ≤ Aut(X), with every g∈G even as a vertex permutation. The orbital chromatic polynomial O_{X,G} counts G-orbits of proper q-colourings for positive integers q. Burnside gives
\[
 |G|O_{X,G}(q)=\sum_{g\in G}\chi_{X/g}(q),
\qquad \text{(1)}
\]
with loops making the quotient polynomial identically zero and parallel edges suppressed. Every quotient is connected after ignoring loops. The identity term is monic of degree |V(X)|, all nonidentity terms have smaller degree, and every term has integer coefficients. Thus the unnormalized polynomial is monic over the integers, even though the orbital polynomial generally has rational coefficients.

**Theorem.** The following conditions on a complex number x are equivalent.

(i) x is a zero of O_{X,G} for some connected nonempty finite simple graph X and some even automorphism group G.

(ii) Either x is a nonnegative integer, or x is a noninteger algebraic integer and every real algebraic conjugate of x lies in (1,∞).

For necessity, (1) proves the algebraic integrality and the inheritance by all conjugates. If q<0, the ordinary chromatic polynomial of a nonempty graph on n vertices has sign (−1)^n. If 0<q<1, the ordinary chromatic polynomial of a connected graph on n vertices has sign (−1)^{n−1}. These standard strict sign results also follow from deletion–contraction and the alternating-sign theorem for the first interval, and the connected block decomposition with deletion–contraction for the second. In (1), a loop-free quotient X/g has c(g) vertices, the cycle count of g. Since g is even, c(g)≡|V(X)| modulo 2. Thus all nonzero terms in (1) have the same strict sign on each of the two intervals; the identity term is nonzero. There can be no root in either interval. A noninteger algebraic integer cannot have 0 or 1 among its conjugates because its minimal polynomial is irreducible of degree at least two. This proves necessity. Every nonnegative integer k already occurs using the connected clique K_{k+1} with trivial group.

In the remaining proof, x is a noninteger algebraic integer with the indicated real-conjugate restriction. No conjugate is rational. We use K=Q(x) and D=[K:Q].

## 2. Orbital conditional counts and composition

By a rooted graph we mean a connected finite simple graph H with two distinct designated terminal vertices s,t, together with a group L of even automorphisms which fixes s and t individually. For integer q≥2, let A(q),B(q) count the L-orbits of extensions of a prescribed pair of terminal colours, equal for A and different for B. Colour permutations commute with L, so these counts do not depend on the particular colours used. They are polynomials over Q: the same Burnside argument on the fibre gives an average of the ordinary conditional-count polynomials of the loop-free quotients, with zero for impossible assignments.

When s,t are nonadjacent we have the identities
\[
 qA(q)=O_{H/st,L'}(q),\qquad
 q(q-1)B(q)=O_{H+st,L}(q).
\qquad \text{(2)}
\]
Here H/st identifies the terminals, suppresses parallel edges, and L' is the induced group fixing their merged vertex. The original action fixes each terminal, so its action on the remaining vertices is unchanged and even, and its induced action on H/st remains even. It is faithful because any automorphism that is the identity on the remaining vertices also fixed both terminals originally. The first identity counts the compatible same-colour assignments, the second the different-colour assignments. Both graphs remain connected and simple. If either conditional count of a rooted graph with nonadjacent terminals vanishes at any conjugate of x, (2) immediately supplies a connected even orbital witness at x by conjugacy. We henceforth make all divisions only after testing this possibility. For the rooted edge, the same-colour count is identically zero and the different-colour count is one; it will occur only as a harmless path component.

For nonadjacent terminals B is not identically zero since a fixed pair of different terminal colours can be extended with sufficiently many colours. Define R(q)=A(q)/B(q). The following identities from ordinary rooted graphs extend exactly to orbital counts:

* Parallel composition of graphs having nonadjacent terminals identifies both terminal pairs, using disjoint interiors and the product action. Conditional counts multiply, so ratios multiply.
* Series composition identifies one terminal from each of two graphs, fixes the merged vertex, and takes the product action. For fixed endpoint colours, sum over the colour of the shared vertex to obtain respectively A_1A_2+(q−1)B_1B_2 and A_1B_2+B_1A_2+(q−2)B_1B_2. Thus the ratio of two equal-ratio factors in series is S_q(u)=(u²+q−1)/(2u+q−2).
* Let J_b consist of two nonadjacent terminals and a clique of b common neighbours, with the trivial action. Its ratio is C_b(q)=(q−1)/(q−b−1). Joining a disjoint fixed clique K_c to all vertices of H, including its terminals, changes its ratio to C_c(q)R_H(q−c), by colouring the fixed clique first.
* An ordinary path of length l has ratio R_l(q)=1+q/((1−q)^l−1), from the elementary path-colouring recurrence. The length-two path is J_1.

All compositions here preserve connectedness and simple graphs. They also preserve evenness of the action: any shared vertex is individually fixed, each factor acts on a disjoint set of interior vertices, and each factor's restriction there has positive sign. The extra clique vertices are fixed. In particular the group in every composite step is an actual subgroup of the automorphism group and not a formal weight.

To assemble several rooted graphs H_1,...,H_k with nonadjacent terminals, use disjoint interiors, identify their first terminals to a single apex v, and identify their second terminals to distinct vertices u_1,...,u_k of a clique. Take the product of their terminal-fixing groups, fixing v and the clique. Conditioning on fixed clique colours and on the colour of v gives the exact identity
\[
 O(q)=(q)_k\left(\prod_{j=1}^k B_j(q)\right)
 \left(q+\sum_{j=1}^k(R_j(q)-1)\right),
\qquad \text{(3)}
\]
where (q)_k=q(q−1)...(q−k+1). Indeed, for each of the q−k colours of v outside the clique's palette, all conditional pairs are different and give the product of B_j. For v taking the colour of u_i, just the i-th factor switches to A_i. Because the clique and apex are fixed by the entire product group, no orbits cross different assignments of these colours. The product action counts Cartesian products of conditional orbits exactly. These polynomial identities first hold for sufficiently large integer q and thus identically.

Identity (3) therefore realizes x as an orbital root whenever a finite list of such graphs, with defined ratios at x, gives total contribution ∑(R_j(x)−1)=−x. The final graph is connected because each attached rooted graph is connected, and its group is even.

## 3. The new paired symmetric action

For m≥1, take two nonadjacent terminals s and t. For each i=1,...,m, introduce distinct vertices u_i,v_i, with u_i adjacent to both s,t, and v_i adjacent only to s. There are no further edges. This connected simple rooted graph is denoted T_m. Let S_m act by simultaneously permuting the labels of the u_i and the v_i, fixing s,t. Its action on the two second-level sets is two copies of the same permutation, so every element has sign +1. The graph is connected, but its v_i are pendant; we explicitly do not claim 2-connectedness.

Given fixed equal terminal colours at a positive integer q, the colour pair (colour of u_i, colour of v_i) has (q−1)^2 possibilities, independently for each i. Given fixed different terminal colours, it has (q−2)(q−1) possibilities. The action is permutation of the m pair positions, so an orbit is exactly a multiset of m ordered colour-pairs. Writing a(q)=(q−1)^2 and b(q)=(q−1)(q−2), this yields the polynomial identities
\[
 A_{T_m}(q)=\frac{a(q)^{\overline m}}{m!},\qquad
 B_{T_m}(q)=\frac{b(q)^{\overline m}}{m!},
 \quad
 R_{T_m}(q)=\frac{a(q)^{\overline m}}{b(q)^{\overline m}},
\qquad \text{(4)}
\]
where \(a^{\overline m}=a(a+1)\cdots(a+m-1)\) is the rising factorial (so the multiset formula also gives zero for integer alphabet size zero and m≥1). Equivalently, each cycle of the permutation forces one common colour pair and Burnside's cycle-index sum for S_m is exactly the rising factorial.

Fix a real number z∈(1,2). Then a(z)>0, −1<b(z)<0, and a(z)−b(z)=z−1>0. Both conditional counts are nonzero. Thus
\[
 |R_{T_m}(z)|=\frac{a(z)}{|b(z)|}
 \prod_{j=1}^{m-1}\frac{j+a(z)}{j+b(z)}\longrightarrow\infty.
\qquad \text{(5)}
\]
For completeness, each factor is 1+(z−1)/(j+b(z)); its logarithm is (z−1)/j+O_z(j^{-2}), so log|R_{T_m}(z)|=(z−1)log m+O_z(1). The ratio is negative because only the initial factor in the denominator is negative. For each such z it has magnitude larger than one by a finite choice of m.

This proves the missing rooted-ratio existence lemma on the whole previously inaccessible interval (1,32/27], and indeed all of (1,2). It is the new ingredient beyond the ordinary construction. It uses a genuine even group; permuting only the u_i would not satisfy that condition for all transpositions. Formula (4) is exact over Q and not an analytic continuation of a heuristic orbit count.

## 4. Large ratios at all conjugates

We include the remaining argument to make the orbital transfer explicit. Its ordinary antecedent is Qin–Zhang, arXiv:2612.25865v1, §§3–5, especially Lemmas 11–13.

Let z be any conjugate of x. Unless we already obtained a witness using (2), we can find a connected rooted graph U_z with nonadjacent terminals and |R_{U_z}(z)|>1. For real 1<z<2 this is (5); z=2 is impossible by nonrationality. For real z>2, take J_b with b=ceil z−1, so its denominator z−b−1 lies in (−1,0) and numerator exceeds one.

For nonreal z we recall the ordinary construction. Choose a positive integer c such that y=z−c satisfies |1−y|>1. Write 1−y=ρ exp(iθ), ρ>1, exp(iθ)≠±1. For the path of length l,
\[
 R_l(y)-1=y\rho^{-l}e^{-il\theta}+O_y(\rho^{-2l}).
\]
The real parts of y exp(−ilθ) have Cesàro mean zero and Cesàro mean square |y|²/2, since exp(iθ) and exp(2iθ) differ from one. They are bounded, so their positive parts have positive lower mean (use |u|≥u²/|y| and the zero mean), and infinitely many real parts are bounded below by a positive constant. Thus |R_l(y)|>1 for some l≥2. Take U_z to be a join of a fixed clique K_c with n parallel copies of this path. Its ratio is C_c(z)R_l(y)^n, whose magnitude exceeds one for sufficiently large n.

Throughout, if a conditional count of any graph with nonadjacent terminals vanishes at one conjugate, (2) immediately supplies the desired witness. Otherwise each such A and B is nonzero at every conjugate and all ratios used below lie in K at x.

## 5. Generating the full real embedding space by positive contributions

Choose a set Z of embeddings of K by taking all real conjugates of x and one from each nonreal conjugate pair. Its real embedding space V=K⊗_Q R identifies with R^r×C^s, where r+2s=D, by evaluating at these conjugates. The isomorphism follows from the Vandermonde matrix in the distinct full set of conjugates, with omitted coordinates recovered by conjugation. Denote the contribution of a rooted graph H by e_H=R_H(x)−1∈K.

For each z∈Z construct
\[
 W_z=U_z^{\parallel 2M}\parallel J_b
\qquad \text{(6)}
\]
with the following properties: |R_{W_z}(z)|>1; the value R_{W_z}(w) is negative at every real w∈Z, nonreal at every nonreal w∈Z; and the moduli |R_{W_z}(w)| over w∈Z are pairwise distinct.

Here is the exact parameter choice. Take a list of distinct positive integers b, each b+1 larger than every real conjugate, whose length exceeds s+2 binom(|Z|,2). Choose M large enough that the first desired strict modulus inequality holds at z for each candidate b. This is possible since R_{U_z}(z) has modulus greater than one, C_b(z) is nonzero, and the candidate list is finite. For real w, the even power of its nonzero ratio is positive, while C_b(w) is strictly negative because w>1 and w−b−1<0. For any w, put c_w=R_{U_z}(w)^{2M}(w−1)≠0; the final ratio is c_w/(w−b−1). If w is nonreal, the imaginary part of the numerator after multiplying by the conjugate denominator is affine in b and cannot vanish identically (if its slope vanishes, c_w is real and its constant term is nonzero). At most one candidate b is excluded per nonreal w. For a pair w,w' of distinct representatives, equality of moduli requires the quadratic equation
\[
 |c_w|^2|w'-b-1|^2=|c_{w'}|^2|w-b-1|^2.
\]
This is not an identity in real b: comparison of coefficients would force |c_w|=|c_{w'}|, Re w=Re w', and |Im w|=|Im w'|, contrary to choosing only one representative per conjugate pair. Thus at most two excluded values per pair. Some candidate remains. This proves the required properties of (6) using only connected rooted compositions and trivial-clique joins.

Consider the infinite set
\[
 \mathcal D=\{R_{W_z}(x)^n-1:\ z\in Z,\ n\ge1\}\subset V.
\]
Every element is a contribution of a connected even rooted graph (a parallel power). We show a finite subset of this set positively spans V. Let Λ be a nonzero real linear functional on V, written as a sum of real-coordinate terms a_wσ_w and complex-coordinate terms Re(a_wσ_w). Choose z with a_z≠0. Among coordinates having nonzero coefficients, the ratios R_{W_z}(w) have a unique maximal modulus ρ>1 at some w_*. Divide Λ(R_{W_z}(x)^n−1) by ρ^n. All other terms tend to zero. If w_* is real its leading term is a_{w_*}(−1)^n, taking negative values bounded away from zero infinitely often. Otherwise it is Re(a_{w_*}e^{inθ}) with e^{iθ}≠±1, and its negative values are bounded away from zero infinitely often by the elementary mean and mean-square argument already used in §4. Hence Λ is strictly negative on at least one element of the set. Those strict-negativity half-spaces cover the unit sphere in V*, and compactness gives a finite set D_* of witness elements whose corresponding open sets already cover the sphere. Its convex hull contains zero in its interior by finite-dimensional separation; equivalently its cone of nonnegative real combinations equals all of V.

## 6. An integer list, positivity correction and final graph

We now use the signed-list and positivity correction of Qin–Zhang. Let y=x−2 and t=1/y∈K. The ordinary length-two path has R_{J_1}(x)=1+t. For 1≤n≤D the connected ordinary graph J_1^{\parallel n} contributes
\[
 s_n=(1+t)^n-1.
\]
The binomial difference identity t^j=∑_{n=1}^j(−1)^{j-n}binom(j,n)s_n holds for 1≤j≤D, by including the n=0 term in the usual binomial formula (its contribution s_0 is zero). Since y is a nonzero algebraic integer, its monic minimal polynomial Y^D+a_{D−1}Y^{D−1}+...+a_0 has integer coefficients. Dividing its equation at y by y^D and y^{D−1} expresses both 1 and y as integer combinations of t,t²,...,t^D; when D=1 the constant term formula also works, but here D≥2. Therefore −x=−y−2 is an integer combination of s_1,...,s_D. This supplies a signed finite list of actual ordinary rooted graphs.

For each negative multiplicity of s_n, the vector −s_n belongs to the cone of D_*. Choose a representation by finitely many members with positive coefficients and minimal support. The support is linearly independent over R: otherwise travel along a real dependence (negating it if necessary to have a positive coordinate) until some coefficient first becomes zero without making any negative. In the rational power basis of K, the contribution vectors and −s_n have rational coordinates; solving the independent system therefore yields positive rational coefficients. Clearing denominators gives an integer relation
\[
 L s_n+\sum_{v\in D_*}b_v v=0,\qquad L>0,\ b_v\ge0\text{ integers}.
\]
Adding sufficiently many copies of this zero relation to the signed list raises the negative coefficient to nonnegative values, without decreasing any other coefficient. Doing this for the finitely many initially negative coefficients gives a finite nonnegative integer list of rooted graphs whose total contribution is exactly −x. If identical contribution values arise from different graphs, retain separate labels in the list; nothing requires unique graph types. The list is not empty because x≠0.

Apply the clique-and-apex assembly (3) to that list. Every conditional count is defined and nonzero at x (or an earlier witness has already been found), and the final bracket in (3) is zero. The group is a finite product of the terminal-fixing even groups, hence even on the assembled vertex set; the graph is connected, simple and nonempty. Thus its orbital chromatic polynomial vanishes at x. This proves sufficiency and the theorem.

The proof is effective given a monic irreducible polynomial of degree D≥2: use its number field to test exact conditional counts, isolate and compare conjugates, enumerate the finite parameters satisfying the strict inequalities, and enumerate nonnegative integer multiplicity lists until the exact equality −x is found. The preceding existence argument guarantees each enumeration terminates. No complexity guarantee is claimed.

## 7. Scope, consequences and provenance

The result gives an exact extension of the recent ordinary classification: the threshold at 32/27 becomes precisely one for connected graphs with even automorphisms. The threshold one cannot be reduced by the strict sign obstruction in §1. For example, algebraic integers having all real conjugates above one but some at most 32/27 now occur; one explicit family is the larger and smaller roots of Y²−nY+(n−1)+1=0, i.e. Y²−nY+n=0, n≥9, whose smaller root 2/(1+√(1−4/n)) is strictly above one and tends to it. For n≥9 the smaller root is less than 32/27, and nonintegrality follows because no integer lies in (1,32/27). Both real conjugates exceed one. Qin–Zhang's ordinary theorem excludes such roots. (The displayed smaller root follows directly from rationalizing (n−√(n²−4n))/2.)

This paper concerns individual algebraic roots of connected graphs. In a separate companion, the Cameron–Kayibi 2007 density question for 2-connected even-group graphs is resolved using a different affine prime-action construction on planar complete bipartite graphs. The proof here includes pendant vertices and does not assert that all its individually characterized roots can be realized by 2-connected graphs. Conversely, density alone does not classify individual roots.

Primary antecedents:
* P. J. Cameron and K. K. Kayibi, *Orbital chromatic and flow roots*, Combinatorics, Probability and Computing 16 (2007), 401–407, DOI https://doi.org/10.1017/S0963548306008200; author problem H59 https://cameroncounts.github.io/web/QM/oldprob.html. Burnside formula and even-permutation orbital root interval context.
* Z. Qin and M. Zhang, *A complete characterization of chromatic roots*, arXiv:2612.25865v1, December 16, 2026, https://arxiv.org/html/2612.25865v1. Theorem 6 is the ordinary exact characterization with threshold 32/27, and §§2–5 give the ordinary ratio and cone method, particularly Lemmas 10–13. The present §2 and §§4–6 are explicit orbital adaptations of their identities and algebraic argument. We do not claim originality for those ordinary arguments. The new input is the paired symmetric action in §3, its exact rising-factorial conditional orbit counts and the connected-even orbital classification resulting from the transfer.
* The strict ordinary chromatic sign intervals used in necessity are classical; see e.g. F. M. Dong, K. M. Koh, and K. L. Teo, *Chromatic Polynomials and Chromaticity of Graphs*, World Scientific, 2005.

The ordinary chromatic-root characterization is also established in Oleg Khrulev, *Fourteen problems of Cameron and collaborators*, aiXiv:2612.08528v1 (22 December 2026; English monograph version 6), chapter 8, pp. 73–80, https://aixiv.online/pdf/2612.08528 (PDF SHA256 2b1811b536c2a5b2f0589888b9a5ec3f82ebec1ff51066094c5f2b6aef6364c0). Chapter 7 treats integer translates, and chapter 8 establishes the ordinary noninteger algebraic-integer characterization at threshold 32/27. We credit the ordinary classification to both Qin–Zhang and Khrulev. Neither chapter treats orbital chromatic polynomials with even permutation action; the connected even-group classification remains the distinct contribution here.

The actual Qin–Zhang December 16 primary theorem and §§2–5 were directly consulted. Current targeted algebraic orbital-classification searches returned that ordinary result and the distinct Cameron–Kayibi source, not an exact connected-even classification. Two independent internal cold reconstructions, including the coordinating reviewer, recovered the full proof without a mathematical objection. The fresh untruncated own-repository tree at f64dbdd342db08cc25c5f88dc3361aed1b589e21 (86,897 paths) contained the separate H59 density theorem and no matching connected classification. Fresh raw WRS 14,045-record and AIRR 5,241-record full-metadata searches for orbital chromatic/Cameron–Kayibi and broader author/subject aliases found no exact match. No priority claim is made beyond the checked scope.
