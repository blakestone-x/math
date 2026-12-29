# Exact augmentation and Jacobson-radical powers of all finite-poset hyper incidence algebras (frozen 2026-12-29)

Primary: Mykola Khrypchenko and Elkin Oveimar Quintero Vanegas, *Hyper incidence algebras*, arXiv:2612.44810v1, 28 December 2026, https://arxiv.org/html/2612.44810v1 , §2.1 Eq.(3) natural basis product; §§3–4 units/idempotents, §§5–6 derivations and automorphisms (explicit order 3). Original E. O. Quintero Vanegas, *The associative algebra of hypermatrices*, arXiv:2612.30672v1, 18 December 2026, §3 standard basis formula and §6 associative incidence subalgebra. Source order-3 weight-zero modules and original coordinate-difference proper ideals are credited. This is an independently derived all-order structural theorem for both filtrations, not a claim of first associative definition, first units/radical criterion, first proper ideals, or a literally numbered open conjecture. Separate full-hypermatrix matrix decomposition candidate exact12358B at /agent_notes/QuinteroVanegas-HypermatrixAlgebras-AllOrders-MatrixMonomialNormalForm-ExactRadicalFiltration-20261229.md.

Own exact source ID search zero for both original ID and companion ID. Fresh direct WRS research index 13,749 records exact IDs and author/topic zero, indexed recent and historical search no exact filtrations. Direct source-linked supplemental/registry final gate requested. Not externally priority-certified. Both proof and computation are exact over the stated finite scope; no infinite-poset ideal-power assertion.

## 1. Definitions and results

Let P be a finite nonempty poset and R a nonzero commutative ring with identity. Fix d≥2 and n=d−2. The hyper incidence algebra A has basis E_{x_1,...,x_d} indexed by all weakly increasing d-tuples from P. For convenience write E(x,a,y) with endpoint coordinates x≤y and interior slots a=(a_1,...,a_n). Its multiplication on basis elements is zero if the right endpoint of the first differs from the left endpoint of the second, and otherwise

E(x,a,y)E(y,b,z)
= ∑_{t=0}^n E(x,a_1,...,a_t,b_{t+1},...,b_n,z)
− ∑_{t=1}^n E(x,a_1,...,a_{t−1},y,b_{t+1},...,b_n,z).    (1)

This is source Eq.(3), with r=t+1 in the first sum and r=t in the second. All output tuples are weakly increasing, since retained left coordinates ≤y≤retained right coordinates. Unit is ∑_x E(x,x,...,x,x), and associativity is source; both also follow over arbitrary commutative R because integer structure constants satisfy identities over Q. Let B_{xy} be the free block on tuples with endpoints x,y.

Define the augmentation map ε:A→I(P,R), ordinary incidence algebra, by mapping E(x,a,y) to ordinary basis E_{xy}; write K=ker ε. For q≥0 define c(P,q)=∑_{x≤y} #{strict chains x=v_0<v_1<...<v_q≤y}, including c(P,0)=#{comparable pairs}. We prove ε is a split surjective algebra homomorphism, there is an explicit free basis adapted simultaneously to all K^q, and

rank_R(K^q/K^{q+1})=binom(n,q)c(P,q) for 0≤q≤n.    (2)

The convention K^0=A; K^{n+1}=0. In particular if H is the largest strict-step length of a chain in P, the least positive r for which K^r=0 is min(n,H)+1.

Independently let N be the ideal of all off-diagonal endpoint blocks (x<y), so A/N≅R^P. For comparable x≤y write h(x,y) for longest strict-step length in interval [x,y], h(x,x)=0. For natural tuple a=(x_1≤...≤x_d) put

L(a)=∑_{i=1}^{d−1}h(x_i,x_{i+1}).

Then for every q≥0,
N^q = span_R{E_a : L(a)≥q}.    (3)

Thus N^q/N^{q+1} is free with basis natural tuples having L=q, and nilpotence index N is H+1. Over a field N=Jac(A) because nilpotent and quotient product of fields; this gives complete exact Loewy series, not just units or radical set. The Gabriel quiver of this finite-dimensional basic algebra, using the incidence convention e_x J e_y, has d−1 arrows for each cover x<y and no other arrows (orientation reversed under the alternate J e_x convention). Indeed L=1 precisely endpoints cover, and a tuple with these endpoints has one jump in any of d−1 gaps. Over arbitrary R no claim N equals Jacobson radical is made.

## 2. Augmentation and compatible cubes

The augmentation ε is an algebra homomorphism: for composable endpoint blocks every output basis term in (1) has those same endpoints, and the sum of coefficients is (n+1)−n=1. Noncomposable products vanish in both algebras. Ordinary basis E_{xy} maps back into A by E(x,y,...,y,y); these multiply as ordinary incidence basis because each positive cut t≥1 cancels the negative cut t, leaving t=0. This gives a unital algebra section. In particular K is a two-sided ideal, is zero on diagonal blocks, and on each off-diagonal block consists of coefficient-sum-zero combinations.

A cube difference of marked-slot set S⊆[n] means the multilinear alternating sum of E(x,a,y) over two specified alternative coordinate values at every marked slot, with all other coordinates fixed; each of the 2^{|S|} tuples must be weakly increasing. Equal alternatives are allowed but give zero. Let D_S denote the span of such cubes over all endpoint blocks. Empty S means ordinary natural basis. Every one-slot cube is in K. Conversely each basis tuple minus E(x,x,...,x,y) telescopes by replacing interior positions by x in left-to-right order; every intermediate tuple remains nondecreasing, and each step changes only one slot. These differences span the kernel of coefficient sum in each block. Hence K=∑_{j=1}^n D_{\{j\}}.

For marked S,T and composable endpoints, in the positive cut t of (1), an omitted marked coordinate causes cancellation (its two alternatives contribute opposite coefficients to an identical term). Thus survival requires max S≤t<min T. In a negative cut the insertion at t uses the fixed middle endpoint, not either tensor's coordinate, so survival requires max S<t<min T. Set max(empty)=0, min(empty)=n+1. If max S≥min T all terms cancel. Otherwise every surviving term is itself a cube of mark set S∪T, because the two marked sets are retained in order, disjoint, and all output tuples are weakly increasing (retained left, inserted middle if any, retained right). Consequently

D_S D_T=0 if max S≥min T, and D_S D_T⊆D_{S∪T} otherwise.    (4)

This proves K^q is spanned by cubes with at least q marked slots, one inclusion sufficient so far.

## 3. Canonical compatible-cube basis

For each endpoint pair x≤y choose a marked-slot set S={s_1<...<s_k}⊆[n] and a strict chain x=v_0<v_1<...<v_k≤y. Define b_{S,v} in B_{xy} as follows. At slot s_i the tensor factor is the difference of coordinate v_i and coordinate v_{i−1}; at every unmarked slot use the most recent nominal v_i (before first mark use x). In particular previous nominal value is independent of the choices actually made at earlier marked slots. All alternatives produce sorted tuples: the prior slot is at most v_{i−1}, and the following slot is at least v_i or equals v_i if next mark chooses its previous nominal value. Thus this is a genuine compatible cube. For empty S it is E(x,x,...,x,y).

Its leading basis term chooses every v_i at its marked slot and has nondecreasing tuple with exactly k strict ascents in the interior, counted from x. Every other term replaces one or more marked values by a strictly lower coordinate; hence is strictly smaller in the componentwise order on tuples. The leading tuples are bijective to all natural weakly increasing tuples with these endpoints: mark precisely the slots at which the value strictly increases from preceding interior coordinate or from x at the first slot. Therefore the canonical cubes form an integral unitriangular change of basis (take any finite linear extension of componentwise partial order); no division needed.

We need a precise expansion identity. For any sorted interior a=(a_1,...,a_n), and each S⊆[n], make a nominal step tuple from values a_s at its selected slots s∈S, holding latest selected value elsewhere and x before first selection. Define b_S(a_S) by same cube rule (previous selected nominal value). If any consecutive selected nominal values coincide, including first with x, the cube is zero. Otherwise this is a canonical basis cube. Then

E(x,a,y)=∑_{S⊆[n]} b_S(a_S).    (5)

To prove (5), suppress endpoints and view the free module on sorted interior tuples as a submodule of the free module on all interior tuples; equality can be checked in that larger tensor module. Induct on n. For a fixed subset S of the first n−1 positions, pair its contribution omitting final slot with the contribution selecting final slot. The former appends e_v where v is last selected nominal value or x if none; the latter appends e_{a_n}−e_v to the same prefix cube. Their sum appends e_{a_n}; summing all S gives the induction hypothesis for first n−1 coordinates tensored with e_{a_n}. Base n=0 trivial. Each term is sorted by construction; repeated selected values vanish exactly, so (5) holds within the sorted submodule.

Apply (5) to an arbitrary compatible cube on R⊆[n]. Each contribution indexed by S not containing some marked coordinate r∈R cancels when summing the two alternatives at r, because b_S(a_S) depends only on values at selected positions. The remaining contributions have S⊇R and are either zero or canonical cubes of degree |S|≥|R|. Combined with (4), K^q⊆span of canonical cubes of degree at least q.

## 4. Converse factorization and exact augmentation powers

Every canonical cube b_{S,v} of degree k≥1 is a product of k one-slot cubes. Let its chain x=v_0<...<v_k≤y and marks s_1<...<s_k. For j=1,...,k construct a factor with left endpoint v_{j−1}, right endpoint v_j if j<k and y if j=k, interior fixed at v_{j−1} before slot s_j and at v_j after it; at slot s_j take the difference v_j minus v_{j−1}. Both basis tuples valid, each factor in K. For k=1 the factor is already the canonical cube. For induction suppose first j−1 factors produced exactly the corresponding prefix canonical cube, endpoint v_{j−1}. In multiplication by j-th factor, positive cuts survive precisely s_{j−1}≤t<s_j and negative s_{j−1}<t<s_j. Between the marks all nominal left and right retained coordinates equal the shared endpoint v_{j−1}; the inserted coordinate in any negative cut equals the same. Therefore each surviving term produces precisely the complete canonical cube on first j marks, with new endpoint v_j (or y if last). Number of positive cuts exceeds number of negative cuts by one. Product equals this cube. Induction proves the k-factor identity.

Thus degree k cubes lie in K^k⊆K^q for k≥q. Together with upper inclusion, K^q exactly span of canonical degree≥q. Number of degree q cubes per endpoint x≤y is binom(n,q) times the number of strict chains x=v_0<...<v_q≤y. Basis independence gives free layers and dimension (2). Degrees >min(n,H) absent; a chain of maximal length H provides degree min(n,H) cube by choosing that many strict values and marked slots. Thus exact nilpotence index min(n,H)+1 even for antichains and d=2 where it is 1 and K=0. If R char2, signs coincide but basis terms are distinct and coefficient ±1 remains nonzero, so all statements still hold.

## 5. Full off-diagonal powers

Products preserve outer endpoints when composable, and every off-diagonal basis element strictly increases its endpoints. Hence N all off-diagonal blocks is an ideal, A/N≅R^P, and N^{H+1}=0 (a product of H+1 strict endpoint steps cannot be composable). For a natural tuple a=(x_1,...,x_d), L(a) is exactly largest strict-step length of a chain containing all distinct tuple coordinates, with endpoints x_1,x_d: any such chain restricts to chains in each interval, giving upper bound by sum of interval heights; conversely concatenate longest interval chains, omitting repeated boundary points. This also works when consecutive coordinates coincide.

For necessity in (3), take a product of q basis elements in N. If any adjacent endpoint mismatch the product zero; otherwise their endpoints form a strict chain of q steps, and concatenating all their input coordinates (omitting repeated values) gives one sorted chain containing those endpoints. Every term produced by repeated multiplication (1) retains only coordinates from that chain, because any inserted middle endpoint is itself a coordinate of the input tuples. Every nonzero output term therefore belongs to a chain of length at least q, with same outer endpoints; its L≥q. By linearity N^q⊆the stated span.

For converse we prove a single splitting identity. Let target E(x,a,y) and intermediate z with x<z<y comparable to every coordinate and thus inserted into its sorted order. Choose any r∈{0,...,n} with the first r internal coordinates ≤z and remaining ≥z (equal coordinates may be assigned to either side). Define

A=E(x,a_1,...,a_r,z,...,z,z),
B=E(z,z,...,z,a_{r+1},...,a_n,y),

where each interior has n slots (pad left after r with z; pad right before/at r with z). Both are valid strict endpoint terms in N. In product (1), for each positive cut t>r, its fixed left slot t equals z, so this term cancels the negative cut t exactly. For each positive cut t<r, the right slot t+1 equals z, so it cancels the negative cut t+1 exactly. Negative cuts 1..r and r+1..n are exhausted by these cancellations. The sole unmatched positive cut t=r gives target E(x,a,y). Therefore AB=E(x,a,y), over arbitrary R.

If L(a)≥q≥1, choose a chain containing all distinct tuple values and of length at least q, then pick q+1 of its elements as strict endpoint breakpoints including x,y (they need not include every tuple value). Split at first interior breakpoint as above; the right factor remains a valid tuple whose coordinates and remaining breakpoints are contained in the rest of the refining chain (retained original suffix plus inserted pad z). Repeat until q factors, all with strict endpoints. Associativity and splitting identity yield target exactly as a product of q N-elements. For q=1 this is trivial; q=0 all basis tuples. Hence (3) holds as equality over R.

Free natural basis then gives exact layers. N^H nonzero when H≥1 by choosing endpoints of a maximal chain with all interior coordinates equal to first endpoint, and for H=0 N=0. Thus nilpotence index H+1. Over a field nilpotent ideal N with semisimple quotient R^P implies N=Jac(A). The primitive orthogonal idempotents e_x=E(x,x,...,x,x) have e_x A e_x=R, suffice for basic finite-dimensional algebra. Orthogonal endpoint blocks identified by e_x A e_y. Standard Gabriel-arrow count dim_R(e_x Jac(A)e_y/e_x Jac(A)^2e_y) gives d−1 per cover as stated: L(a)=1 requires exactly one strict gap and height(x,y)=1. No claim of full quiver relations beyond these arrows.

## 6. Exact checker and scope

Independent exact integer corroboration file /workspace/scratch/01fd41cb57a8/hyperincidence-1338/verify.py implements original cut multiplication, all naturally labelled posets up to four points (transitively closed subsets of increasing pairs; any finite poset of that order admits such a labelling), and d=2,3,4,5. Across 200 poset/order cases, verifies 2,169 canonical expansions (5), 941 explicit canonical cube factorizations, 4,294 compatible canonical basis products' degree lower bounds, and 1,865 natural basis factorization tests for every q≤L(a). It also checks every composable natural basis product term has L(output)≥L(left)+L(right). All exact integers, independent of theoretical field characteristic. Source definition and multiplication credited, computation not needed for all-order proof.

No claim that the augmentation kernel equals Jacobson radical (in general it is proper inside N), no infinite-poset ideals, no analytic claims. All publication priority provisional, pending dual independent HARD mathematical audits and direct final prior gate. AI assistance disclosure required in standalone.
