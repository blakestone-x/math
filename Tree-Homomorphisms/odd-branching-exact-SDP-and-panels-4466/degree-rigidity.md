# Branch-degree rigidity and exact outgoing order for trees with only odd branching degrees

Dec22, 11:58 checkpoint. Generalizes Tree worker's independently audited subcubic classification the prior subcubic argument from degree3 to arbitrary odd branching degrees, including mixed odd degrees, by exact normalized degree-order conditions and ordinary-degree dual coefficient parity. Primary BCNS arXiv:2305.16542v2 signed relation §8. Prior degree majorization Leontovich BCNS §6.2; exact signed rank-one order [rank-one order](../PSD-complete-fixed-order-cone-4454/rank-one-degree-order.md). Novelty provisional.

Throughout, a branching vertex has degree≥3, a unary vertex means degree2 in the unrooted tree. Assume H has no EVEN branching degree, i.e. its vertex degrees belong to {1,2,3,5,7,...}. Targets J initially arbitrary connected trees of positive edge count. Both host domains are unrestricted signed symmetric kernels and PSD-only signed symmetric kernels.

## Theorem A. Complete normalized branching-degree preservation

If H dominates J in either domain, J also has no even branching degree, and for every odd d≥3,
n_d(H)/E = n_d(J)/m,
where E=e(H), m=e(J), n_d count of degree-d vertices. In particular m is a positive integer multiple of E/gcd(E, all n_d(H), d odd≥3), with m≤E. If that gcd is1 then H is strict-minimal in both domains. Every H with no degree-2 vertex is therefore strict-minimal, regardless of how many different odd branching degrees or reflection symmetries it has.

Proof. The exact rank-one PSD tests (necessary in either full domain, absolute comparison via tensor squares for any parity) give stop-loss inequalities
Σ_d (n_d(H)/E)(d−k)_+ ≥ Σ_d(n_d(J)/m)(d−k)_+
for integer k≥1, and opposite normalized inequalities n_d(H)/E≤n_d(J)/m for every odd d. Let D=max degree H. Stop-loss at k=D excludes target degrees>D. Descend d from D to3. If all higher normalized degree counts have already been shown equal (including zeros), stop-loss at k=d−1 reduces to n_d(H)/E≥n_d(J)/m, since higher terms cancel and lower terms zero. If d even, left count0, forces both0; if d odd, combine opposite cap to get equality. This proves all assertions about branching degree counts. Simultaneous equality of integer ratios forces m multiple of E/g, g=gcd(E, all source branch counts). Size gate m≤E and complete same-size antichain in both domains then imply strict-minimality when g=1. Finally the tree degree identity E=1+n_2(H)+Σ_(d≥3)(d−1)n_d(H) gives g=gcd(n_2(H)+1, all branch counts). For n2=0 this is1. Empty branching set interpreted as gcd(E,0,...)=E; n2=0 then E=1. QED.

## Theorem B. Exact order for every odd-branching tree with exactly one degree-2 vertex

Let n_2(H)=1. If H is not symmetric about that unique degree-2 vertex with two isomorphic rooted halves, then H is strict-minimal in both domains. If symmetric, let A be the common rooted half after deleting that central vertex. Define J0 as A with a new parent leaf attached at its root. Then the entire outgoing domination class of H, in both domains and against all connected tree targets, is precisely H and J0.

### 1. Gates and sufficient comparison

The degree identity in Theorem A implies E even because n2=1 and every branching degree odd. For even E, positivity in either domain is equivalent to a paired-branch centroid by the audited full signed/PSD positivity theorem. A strictly positive paired center must have even positive degree, hence must be the unique degree2 vertex. If its halves not identical, strict-minimality follows.

Now halves identical. Let w=|V(A)|; E=2w, and all source branch counts twice the corresponding counts b_d in A. Every nonleaf rooted vertex of A has even children (original degree d odd), no unary; rooted count w=1+Σ(d−1)b_d, necessarily odd. gcd(w,all b_d)=1 since this identity represents 1 modulo any common divisor. Thus gcd(E, all n_d(H))=2. By Theorem A any strict target has m=w, all normalized branch counts preserved, n_d(J)=b_d, and n2(J)=m−1−Σ(d−1)b_d=0. Such J has no unary and all branching degrees odd. For J0, if f_A=A_operator p_A is the rooted edge-output of A, t(H)=E_prob f_A²≥|E_prob f_A|²=t(J0)^2, Jensen/Cauchy. This is the normalized comparison because E(H)=2w, e(J0)=w. Thus J0 always dominated on either domain.

### 2. Signed necessity via parity of ordinary polynomial degrees

Suppose H dominates strict target J as above. Root H at its center, J at a leaf. Their proper descendant type list consists entirely of rooted types whose root children counts are zero or positive even (since original nonroot vertices are leaf or odd-degree branching, no degree2). Thus every input monomial p_i has even ordinary degree, possibly0. Every q_ij or B_ij monomial has ODD ordinary degree (input plus one output variable), including possibly linear terms. The maximal rooted input type weight is w: common branch type A of H has w vertices, and opposite branch B of J at its chosen leaf has weight w. Their root monomials are z_A² and z_B respectively.

The +1 tangent certificate yields globally nonnegative polynomial
P=z_A²−2 z_B+1−lambda·q [−tr(M Bmat) in PSD case].
All correction terms have odd ordinary degree. All terms of degree≥3 must therefore vanish: if not, the highest such degree is odd and opposite rays yield opposite top signs, inconsistent with nonnegativity. Thus P=z_A²+linear(z)+1. Global nonnegativity forces every coefficient of variable other than z_A to vanish (hold z_A fixed and vary that variable freely).

Use coefficient conservation by free-tree classes. Each monomial corresponds to rooted tree formed by joining a new root to the indicated multiset of branch types; forgetting roots gives a unique unrooted class. Every q polynomial has both monomial terms in the same free-tree class (joining two rooted inputs across an edge and rerooting at the other endpoint), so contributes zero class-total. In signed case the original target's coefficient −2 in class J must survive in P. But P has only nonconstant classes H (z_A²) and J0 (z_A). Since J strict differs H, necessarily J≅J0. This proves signed necessity.

### 3. PSD necessity via maximal active half weights

In PSD case, tr(M Bmat) changes class totals: for a diagonal i, correction contributes −M_ii to class K_i,i (join two copies rooted type i across edge); an unordered distinct pair i,j contributes −2M_ij to class K_i,j. Symmetry q still zero class-total. Suppose M≠0, let l=max vertex weight of input type i with M_ii>0. PSD forces every nonzero row/column to have positive diagonal, so all active pair weights ≤l. Choose such maximal i. K_i,i has 2l−1 edges and unique centroid edge splitting it into equal rooted halves i,i. Any active pair contributing to that free class has weights summing2l and both≤l, hence both equal l and must split at same unique centroid edge, yielding pair i,i. Thus its total trace correction is exactly −M_ii<0.

If 2l−1>w, then class K_i,i differs from H (even edge count2w) and from J or J0 (count w). It has zero class coefficient in P and original tangent, contradiction. Therefore all active M weights≤(w+1)/2.

Suppose J≠J0. Its class coefficient in P is zero; in original tangent −2. To balance, trace correction must contribute +2 to class J. Every active pair gluing J has weights sum w+1 and each≤(w+1)/2, so both exactly equal half. Thus J must have a centroid edge with rooted halves C,D, and only this unique pair contributes. If C=D, trace correction −M_CC≤0 impossible. If C≠D, positive correction −2M_CD requires M_CD<0, forcing both M_CC and M_DD positive by PSD. Their two symmetric edge-glued classes K_C,C and K_D,D are distinct (unique centroid split), both m=w, both differ J, and at least one differs from J0. This selected class has no coefficient in P or original tangent, but receives exactly strictly negative diagonal contribution with uniqueness as above, contradiction. If M=0 prior signed conservation applies directly. Thus only J0 possible in PSD too.

This repeats the exact subcubic trace argument with its crucial ordinary degree parity generalized from 0/2 children to arbitrary even children. QED.

## Theorem C. Complete order for every source with at most two branching vertices, all odd degree

Under standing no-even-branching hypothesis, the exact outgoing class is:
* Zero branching vertices: H path. Signed even E dominates exactly shorter/equal paths, odd E only identity. PSD every path dominates exactly shorter/equal paths, all E.
* One branching vertex (any odd degree d): H odd-arm spider, not positive in either domain, hence only identity.
* Two branching vertices of DISTINCT odd degrees: gcd condition Theorem A (one count equals1) gives strict-minimality in both domains.
* Two branching vertices of same odd degree d, E odd: gcd(E,2)=1, strict-minimality both domains.
* Two same-d odd branching vertices, E even but not paired positive center: strict-minimality.
* Remaining case: E even and positive, center a degree2 vertex, with mirrored identical rooted halves each containing one degree-d branching hub. Let a_1,...,a_(d−1)≥1 be the pendant arm lengths at each hub, and s≥1 path length from center to either hub. Then outgoing class exactly H and J0, the d-arm spider of lengths a_1,...,a_(d−1),s.

Proof. All bullets except last follow the preceding gates and exact path source classification. For last, E=2w with w=s+Σ a_j, and branch count2. Theorem A restricts strict target to m=w, n_d(J)=1 and no other branching degrees, so J d-arm spider with arm lengths c_1,...,c_d totaling w. Root target at its hub; all its nonroot inputs are endpoint-rooted paths, with ordinary monomial degree≤1. H's two branches identical; its proper input types have degree≤1 except exactly one distinct rooted hub type g with input monomial
p_g=product_{j=1}^{d−1} z_(a_j),
where z_(a_j) is output variable for endpoint path input of length a_j−1 (include multiplicities). Other vertices along the stem and pendant paths are unary or leaf. Root H product z_A²; target root product ∏_(k=1)^d z_(c_k). Tangent certificate P=z_A²−2∏ z_(c_k)+1−lambda·q [−tr(M Bmat) in PSD] has highest possible ordinary degree d odd≥3. Its entire degree-d homogeneous part must vanish. Every degree-d correction term arises from p_g z_i, hence divisible by ∏_{j=1}^{d−1} z_(a_j). Therefore target product must be divisible by that same monomial, containing all d−1 arm lengths a_j with multiplicities. Final length forced by total w to be s. Hence J≅J0, and Jensen again proves its domination. QED.

These are full exact outgoing comparisons among arbitrary tree targets for all stated families, not just necessary conditions. The general odd-branching source may have many unary vertices and branch hubs; normalized branching-degree preservation and divisor bound still hold, but no exhaustive classification beyond above families is claimed. Independent cold reconstruction passed normalized degree preservation, divisor gates, ordinary-degree parity, and PSD class correction. External review outstanding.
