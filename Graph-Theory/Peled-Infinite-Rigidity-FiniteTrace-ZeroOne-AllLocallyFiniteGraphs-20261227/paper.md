# Infinite generic rigidity: deterministic local trace dimensions and the all-graph zero–one law

Mathematical manuscript, December 27, 2026; two independent internal cold mathematical and source audits passed. No external acceptance or priority assertion.

## 1. Source and exact scope

Yuval Peled, *On the d-rigidity phase transition in random graphs*, arXiv:2605.25711v3 [math.CO], 24 Aug 2026, https://arxiv.org/pdf/2605.25711#page=31. Section7(5) asks whether the zero–one law for vanishing forward flexibility Q_o of a rooted tree in Lemma5.3 extends to **all locally finite graphs**. It further asks whether (even for trees) the probability can depend on the admissible placement distribution ν. We answer the first question affirmatively, with deterministic ranks of every finite-dimensional trace of square-summable infinitesimal motions, and make no general assertion for the second, law-dependence question.

Actual source definitions: §3.2 p12 defines admissible ν as supported in a bounded nonempty open U⊂R^d and absolutely continuous with respect to Lebesgue measure, with vertex placements independently sampled. Definition3.1 p10 calls a framework self-adjoint when its formal positive rigidity Laplacian on finitely supported vectors is essentially self-adjoint. Lemma3.2 p10 identifies its closed-kernel precisely with the square-summable edge-constrained motions; Lemma3.5 pp11–12 identifies the nullspace of P_{vv} of the kernel projection as the orthogonal complement of the allowed velocities at v. Definition4.1 p12 defines scalar flexibility φ(v)=tr P_{vv}. In trees the forward block Q_o is the corresponding root kernel projection block (for the full rooted tree, not the branch of a different graph); Lemma5.3 p18 proves zero–one for that event by a recursive argument. We use this exact spectral meaning in the self-adjoint case, not a finite generic-rank surrogate. For an arbitrary locally finite graph without essential self-adjointness, our theorem applies unconditionally to the intrinsic square-summable edge-constraint kernel, and also to the self-adjoint operator of its maximal energy form, not falsely to an arbitrary self-adjoint extension.

Related prior: J.C. Owen–S.C. Power, Infinite bar-joint frameworks, crystals and operator theory, NYJM17 (2011)445–490, direct primary https://nyjm.albany.edu/j/2011/17-20v.pdf, develops square-summable flexes and operator framework; D. Kitson–S.C. Power, The rigidity of infinite graphs, DCG60 (2018)531–557, DOI10.1007/s00454-018-9993-0, treats generic ordinary infinitesimal/sequential rigidity of countable frameworks, not this probabilistic ℓ² trace question. Peled Example3.4 pp11 shows that generic individual infinite placements can differ in ℓ² rigidity because global trivial motions may or may not be square-summable. Thus we do not claim a pointwise all-generic result or distribution-independence. The finite polynomial rank observation and Kolmogorov zero–one law are classical; novelty candidate is their finite-trace use to bypass infinite operator recursion and answer the named question, not their general invention.

Live repo exact arXiv2605.25711 search zero in this cycle (separate subcritical closure/edge-insertion manuscript already frozen, no overlap in claims). Direct conventional queries for Peled local flexibility zero-one arbitrary graphs, infinite random framework finite perturbation square-summable, exact source 2605.25711 and recent same-author papers found original and operator/generic prior above, no exact resolution of §7(5) located. Specialist archives not comprehensively accessible; priority provisional. No publication.

## 2. Statements

Let G=(V,E) be any deterministic countable locally finite undirected graph, d≥1, and assign independent random vectors p(v)∈R^d, each having a law absolutely continuous with respect to d-dimensional Lebesgue measure. These laws need not be identical, bounded or possess any moments. They can be taken identically distributed with any admissible ν as in the source. More generally each marginal may be any law that assigns probability zero to the zero set of every nonzero real polynomial (joint finite-product polynomial nullity follows by repeated Fubini).

Let H=ℓ²(V;R^d), and define intrinsic edge-flex space

    K(p)={q∈H : (p(u)−p(v))·(q(u)−q(v))=0 for every uv∈E}.

For every deterministic finite set T⊂V, let E_T:H→R^{d|T|} be coordinate restriction. **Theorem 1.** There is a deterministic integer r_T (depending on G,T,d and the placement laws, with no asserted law-independence) such that

    dim E_T K(p)=r_T                     almost surely.

Because V is countable, the conclusion holds simultaneously for all finite T outside one null set. In particular for each vertex o its allowed-velocity subspace has deterministic dimension, and the event that all ℓ² infinitesimal motions vanish at o has probability zero or one. The subspace's actual orientation, and the numerical scalar local flexibility, can of course remain random. For source a.s. self-adjoint placements, r_{ {o} }=rank P_{oo}, so φ(o)=0 (equivalently Q_o=0 in the source's rooted-tree notation) has probability zero or one. No law-independence claimed.

Also dim K(p) as Hilbert-space dimension, taking values in {0,1,2,...,∞}, is a deterministic constant a.s. In particular strict ℓ² rigidity is a zero–one event. In the finite graph case deterministic trace ranks and this conclusion reduce to classical generic linear algebra; no nontrivial strict rigidity assertion for finite graphs.

**Theorem 2 (unconditional operator realization).** Define the maximal rigidity map R_max(p) from H to ℓ²(E;R) by the displayed edge contractions, with domain consisting of all q∈H whose edge-value array is square-summable. It is closed, densely defined, and R_max^* R_max is a canonical positive self-adjoint realization extending the formal rigidity Laplacian on finitely supported vectors. Its kernel is exactly K(p), so the same deterministic local block ranks and zero–one statement hold without an essential-self-adjointness assumption for this realization. If the formal Laplacian is essentially self-adjoint, this equals its closure and hence source exact operator. We do not claim this maximal-form operator coincides with the Friedrichs/minimal energy closure in the nonessentially-self-adjoint case.

## 3. The kernel and trace rank are measurable

For each fixed p, the edge constraint is a continuous real linear functional on H (depends only on two finite vertex coordinate evaluations), so K(p) is a closed linear subspace, even if the infinite rigidity matrix would otherwise be unbounded.

Fix any enumeration e_1,e_2,... of E (finite case truncate). Let K_m(p) be the intersection of the kernels of the first m constraints and P_m(p) its orthogonal projection. Their decreasing intersection is K(p). Each P_m is measurable in the strong operator topology: the constraints assemble to a finite-row operator A_m(p):H→R^m, supported on the finitely many endpoint coordinates. On that finite-dimensional coordinate space its rows depend continuously on the finitely many positions, and

    P_m = I − lim_{ε↓0} A_m^* (A_m A_m^* + ε I_m)^−1 A_m

with limit in norm (finite-dimensional block, extended by identity on its orthogonal complement). The matrix limit is projection onto row span by singular-value decomposition, including rank-deficient cases. Therefore for any fixed x,y∈H their P_m matrix elements are Borel; no selected random basis is needed.

For completeness, projections onto a decreasing sequence of closed subspaces converge strongly to the projection onto their intersection. If n≥m then P_n P_m=P_n and P_m P_n=P_n, giving ||P_m x−P_n x||²=||P_m x||²−||P_n x||²; the norms decrease to a limit, so P_m x is Cauchy. Its limit belongs to each K_j by closedness and nestedness and has x−limit orthogonal to K, so equals P_K x. Thus P(p):=P_{K(p)} is strongly measurable.

For fixed finite T the positive semidefinite matrix E_T P E_T^* is measurable entrywise. The rank of this matrix is exactly dim E_T K: let B be E_T restricted to K, then BB^*=E_T P E_T^*; its nullspace is ker B^*, orthogonal to ran B. The latter is finite-dimensional and therefore closed. Matrix rank is measurable through finitely many minors. Consequently r(p,T):=dim E_T K(p) is a measurable integer-valued function of the whole countable family of placement vectors. The event r(p,T)≤a is measurable for every integer a.

## 4. Finite-coordinate conditioning: the core polynomial trace argument

Choose any deterministic finite vertex set S⊂V; freeze all positions outside S at arbitrary values a=(p(v):v∉S). Delete **constraints**, not vertices, on all edges touching S. Since G is locally finite, the set E_S of these removed edges is finite. Define closed subspace H_0(a)⊂H by requiring every remaining edge contraction zero. This subspace depends only on the frozen positions. In particular it has no dependence on the free block x=(p(v):v∈S)∈R^{d|S|}.

Let U=T∪S∪N_G(S), a finite vertex set, containing T and endpoints of all removed edges. Consider the image

    W = E_U H_0(a) ⊂ R^{d|U|}.

This is a finite-dimensional linear subspace; no compactness, closed range theorem on an infinite-dimensional image, or uniform extension-bound is required. By definition every w∈W has at least one square-summable extension q in H_0. We freeze outside coordinates a and may choose any deterministic basis of this particular W; no measurable selection of that basis as a varies is needed because the quantity whose sections we study was already proved measurable.

Reinstate the removed constraints: A(x):W→R^{|E_S|} has row for uv equal to (p(u)−p(v))·(w(u)−w(v)), with p(v)=a(v) outside S and x(v) inside S. In the chosen finite basis, entries of A(x) are affine polynomials in x, with coefficients fixed by a and the chosen basis. Let B:W→R^{d|T|} be the fixed coordinate restriction to T.

The full intrinsic kernel satisfies the exact identity

    E_U K(x,a) = ker A(x) ⊂ W.

Necessity: an actual full flex lies in H_0 and satisfies removed edge equations, which depend only on its U coordinates. Sufficiency: for any w∈W annihilated by A, choose one q∈H_0 with E_U q=w (exists by W definition). Every remaining constraint holds because q∈H_0, all removed constraints hold because they're determined by w and A(x) w=0, so q∈K. This is literal vector-space image, not merely closure or approximation, and makes the infinite Hilbert topology irrelevant in the subsequent finite rank computation.

Thus allowable traces on T are B(ker A(x)), and

    r(x,a;T)=dim B(ker A(x))
            = rank [A(x); B] − rank A(x).               (1)

Indeed rank difference = dim ker A−dim(ker A∩ker B), which is exactly dimension of the B image. Both ranks on right are finite matrix ranks with polynomial entries in x. Their maximal possible rank over all real x is attained at some x (finite set of rank values); for each matrix with nonzero maximal rank choose one maximal nonzero polynomial minor. The rank equals this maximum outside the zero set of that single nonzero polynomial; rank zero is identically zero if appropriate. Therefore for every fixed outside configuration a, the function r(x,a;T) is constant outside a Lebesgue null set in the finite x-space, by simultaneously excluding the at most two polynomial zero sets. There is no claim that this constant is independent of a or of law on the infinite tail. Crucially it is the **difference of two generically maximal ranks**, each individually constant off its algebraic exceptional set. The actual finite trace basis may depend on all frozen outside coordinates, but the argument is valid pointwise in a for every fixed outside configuration.

Since placements independent and each inside marginal AC, conditional inside finite law is a product AC law for almost all outside configurations, hence absolutely continuous with respect to Lebesgue measure on R^{d|S|}. (For polynomial-null marginals instead, take nonzero polynomial P(x_1,...,x_m) and regard as polynomial in x_m with polynomial coefficients on prior blocks; at least one coefficient nonzero, so those prior blocks avoid its zero by induction, and final marginal nullity gives result.) Thus each conditional finite section of r is almost surely constant. We do not need choose W basis measurably: r measurable from §3; conditional expectation integrates its measurable sections. For each a, since section equals one integer a.e. in x, conditional expectation equals that integer, measurably in a by Fubini. Hence for every finite S,

    r(p,T)=E[r(p,T) | σ(p(v):v∉S)] a.s.

This proves finite-edit invariance in the probabilistic generic sense (not invariance for all arbitrarily chosen exceptional placements).

## 5. Zero–one law and deterministic dimensions

For every possible value k of the finite bounded integer r(p,T), write A_k={r=k}. By §4 for each finite S this event agrees a.s. with an event measurable in the outside coordinates. Since outside placements independent of inside S, A_k is independent of σ(p(v):v∈S). As V countable, the cylinder events depending on finitely many coordinate blocks form a π-system generating the entire placement sigma-field. The family of events B satisfying P(A_k∩B)=P(A_k)P(B) is a λ-system, so π–λ theorem implies A_k independent of the full sigma-field, in particular of itself. Therefore P(A_k)=P(A_k)^2, giving zero or one. This avoids subtle exchange of completions and countable tail sigma-fields; ordinary completed measurability also follows since A_k was originally Borel. Exactly one k has probability one. This proves Theorem1 for each finite T, then simultaneously for all of them by countability.

Strict rigidity K=0 iff every singleton coordinate trace is zero. Countably many deterministic r_{ {v} } imply zero–one directly. More strongly, enumerate vertices and T_n initial n vertices. For any closed subspace K of ℓ²(V;R^d),

    dim K = sup_n dim E_{T_n} K,

with ∞ interpreted as unbounded finite ranks. ≤ direction: each finite image rank≤dim K. For converse, let any finite q_1,...,q_m∈K be linearly independent. Gram matrices of their restrictions to T_n converge entrywise to the full Gram matrix by square-summability. The latter is positive definite; for sufficiently large n the finite Gram matrix has nonzero determinant, so restricted vectors independent, showing image rank≥m. This holds for every m≤dim K. The right side is supremum of deterministic integers a.s., as required.

Likewise for any fixed deterministic finite-rank bounded linear observation D:H→R^k (not necessarily supported on finitely many vertices), the same proof yields dim D K deterministic. Replace W in §4 by the finite-dimensional image of H_0 under q↦(E_{S∪N(S)}q,Dq), and B projection to last coordinates. Measurability follows by rank(D P D^*). This optional statement clarifies that the result is an abstract finite-trace principle not reliant on graph geometry beyond finitely many constraints per edited coordinate. We do not assert simultaneous statement over all uncountably many observations, or that actual image subspaces/eigenvalues are deterministic.

## 6. Unconditional maximal-energy self-adjoint realization, exact source correspondence

Work over complex Hilbert spaces if desired by complexifying all real maps. For any p and countable locally finite G, define R_max q to be the edge array above on domain {q∈H: Rq∈ℓ²(E)}. Domain contains finitely supported vectors since any finite support touches only finitely many edges; hence dense. If q_n→q in H and R_max q_n→z in ℓ²(E), each coordinate of q_n and each edge contraction converge to q and its contraction by continuity of that finite-coordinate functional, and each coordinate of the edge array converges to z. Thus z=Rq ∈ℓ²(E) and R_max is closed.

The standard theorem for a closed densely defined operator gives a positive self-adjoint R_max^* R_max on its canonical domain. It extends source formal L on finitely supported q: R_max q is finitely supported on edges, and for every h in domain R_max the pairing ⟨R_max q,R_max h⟩ is a finite sum depending only on finitely many vertex coordinates of h. Expanding by incidence gives ⟨L q,h⟩, where (Lq)(u)=Σ_{v∼u}(p(u)−p(v))(p(u)−p(v))^T(q(u)−q(v)) has finite support by local finiteness. This is precisely source block formula (3.1) (including diagonal =sum incident weight matrices). Thus R_max q∈dom R_max^* and R_max^*R_max q=Lq. No assertion that finitely supported vectors form a core for R_max or this realization in arbitrary unbounded degree.

Its kernel equals ker R_max: if R_max^*R_max q=0 then ⟨q,R_max^*R_max q⟩=||R_max q||²=0. Conversely, if q∈ker R_max then R_max q=0 in adjoint domain, so q lies in composition domain and composition zero. And ker R_max exactly K(p), since every zero edge array is square-summable. If formal L is essentially self-adjoint on finite support, there is unique self-adjoint extension, so R_max^*R_max=̅L. This also independently gives source Lemma3.2 kernel identification.

For any positive self-adjoint extension just constructed, let P=1_{0}(R_max^*R_max)=P_K, and P_{oo}=E_o P E_o^* the d×d PSD block. By §3 rank P_{oo}=dim E_o K=r_{ {o} }. Thus P_{oo}=0 iff r_{ {o} }=0 iff every allowed square-summable motion has q(o)=0; equivalently scalar tr block zero. In source a.s. essential-SA model this equals precisely source local spectral flexibility. For a rooted tree the forward block at o is the whole-tree root block, so source's Q_o=0 question answered. If G is random with deterministic conditional graph and independent admissible placements given G, conclusion holds conditional on graph (for each fixed G); no unconditional 0–1 for arbitrary random underlying graphs with mixed types.

## 7. Scope

Theorem fully resolves Peled §7(5) first part, deterministic locally finite graph, actual square-summable rigidity framework, and gives stronger deterministic trace dimensions and kernel dimension. General placement laws may be unbounded or non-identical; source bounded AC i.i.d. included. Finite-coordinate polynomial maximality is local to conditioning; it does not force the resulting deterministic ranks to agree under different infinite product measures, which can be mutually singular. No such law-independence claim. The source's separate tree ν-dependence question, other norm classes, regular-graph/supercritical problems, and exact local flexibility magnitudes remain open here.