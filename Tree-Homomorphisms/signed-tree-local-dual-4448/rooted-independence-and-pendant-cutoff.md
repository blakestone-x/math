# Universal signed/PSD path-length obstruction from second-longest pendant arm

Dec22. Generalizes the high-eigenvalue obstruction of the spherical and mixed-family notes to every finite nonpath tree, including arbitrary nonuniform subdivisions and nonhomogeneous rooted branches. Primary question BCNS arXiv:2305.16542v2 §8 considers the universal cross-power density comparison on bounded symmetric signed kernels. We use genuine finite PSD operator kernels. Targeted searches found prior positive-tree/symmetry results (Camarena–Csóka–Hubai–Lippner–Lovász) and BCNS, not this pendant cutoff. Novelty provisional.

## Theorem

For a finite nonpath tree T with at least one branching vertex (degree at least 3), let L_1≥L_2≥... be the pendant-arm edge lengths, one for each leaf: distance from that leaf to its first branching vertex along its unique inward path. Then T cannot dominate P_m in the universal signed relation whenever m>2 L_2. This failure already occurs under bounded symmetric PSD operator kernels (entries may be negative). More strongly, there is a family of finite probability-space PSD operators A_R such that every rooted branch message for T oriented from a leaf of longest arm remains exactly fixed, t(T,A_R) is consequently fixed, and t(P_m,A_R)≥R^(m−2 L_2)→∞.

This subsumes the earlier exact high-spectral obstruction for trees with all pendant arms equal (irrespective of interior structure), and covers arbitrary nonuniform subdivisions when the second-longest pendant arm is short. It is a necessary condition only; no universal sufficiency is claimed. It does not assert a shortest-arm cutoff, which is false: the signed spider classification gives some mixed spiders dominating paths longer than twice their shortest arms.

## 1. Simultaneous independent realization of rooted message types

Root T at a leaf of a longest pendant arm. For each nonroot vertex v, define rooted tree J_v to be its descendant subtree rooted at v, and define J_v^+ by adjoining a new vertex root with one edge to v. For any symmetric host operator D, the functions h_J at the root of a rooted tree J are obtained by homomorphic density integrations over all other vertices. The pointwise recurrence is
h_(J_v)=product over children w of h_(J_w^+),
D h_(J_v)=h_(J_v^+).
The trivial one-vertex rooted tree has function e=1. Root T density is integral of product of its child messages. Take the finite list S of distinct rooted isomorphism types among e, all J_v, and all J_v^+.

Claim: there exists a fixed finite uniform probability space and positive definite self-adjoint operator D for which the vectors h_J (J in S) are linearly independent. Here positive definite means operator SPD on the finite L2 space, not entrywise positivity.

Proof of claim. For a sufficiently large n, list all rooted simple finite graphs on at most n vertices, including all types in S. The square rooted homomorphism count matrix H_{XY}=hom_root(X,Y) is invertible. Indeed factor through the rooted image graph Z of each homomorphism: H_{XY}=Σ_Z surj_root(X,Z) inj_root(Z,Y)/aut_root(Z), where surj is surjective on vertices and edges, inj injective on vertices (root respected). Quotient image is a simple graph since no source edge is collapsed to a loop by a homomorphism to a simple graph. Each actual factorization through a fixed rooted isomorphism representative counted exactly aut_root(Z) times. Order rooted graph types first by number of vertices, then edges, then arbitrary. Surj matrix lower triangular: equal vertex/edge counts forces isomorphism, diagonal aut_root positive. Inj matrix upper triangular by same argument, same positive diagonal. Thus both invertible. This standard homomorphism-matrix factorization proves distinct rooted tree count-functions independent on finite rooted targets.

Select enough rooted targets (Y_i,y_i) so the restricted row matrix of our listed rooted types has rank |S|. Take disjoint union of their underlying graphs and at least one additional isolated vertex so total atom count N>|S|. On N equally weighted atoms, use symmetric adjacency kernel of the disjoint union. Every J in S is connected, so h_J(y_i)=hom_root(J,Y_i)/N^(e(J)); row scaling does not change full rank. Therefore some |S| by |S| minor of the vector family h_J is nonzero. Such a minor is a real polynomial in entries of a general symmetric host operator, via the rooted recursion. Since it is not identically zero and the SPD cone is a nonempty open subset of symmetric matrices, some SPD operator D has the same minor nonzero. This proves claim. No graphon positivity assumption is needed for the perturbing SPD operator.

## 2. Pure-path and nonpath type distinction

Let L=L_2, necessarily at least1. Every rooted endpoint-path type among the outputs J_v^+ has length at most L. To see this, such an output traces an unbranched downward chain ending at a leaf other than the chosen root. A chain of this kind stops orientationally at its first branching ancestor; its length is at most the original pendant-arm length of that leaf, even if the new parent endpoint is itself a branching vertex in T. No leaf other than chosen root has arm longer than L. Conversely one of second-longest leaves gives all pure-path output types of lengths 1,...,L along its pendant chain (the top branching ancestor is its new root endpoint). Therefore all these types are present. Any rooted input J_v that is an endpoint path has length j≤L−1, since its output J_v^+ is also endpoint path of length j+1. A nonpath rooted input (including an unrooted path rooted internally) gives nonpath rooted output. Distinguish only endpoint-rooted paths; all other rooted types are called nonpath here.

Write f_j=h_(endpoint-rooted P_j)=D^j e for 0≤j≤L, with f_0=e. For each J in S define target overlap a_J(R)=R^(j−L) if J is such endpoint-rooted path of length j, and 0 otherwise. Then for every input-output pair a_(J_v^+)=R a_(J_v), and every input overlap is O(1/R).

## 3. High eigenvector with all exact overlaps

By scaling D by a sufficiently large fixed K>0, each h_J scales by K^(e(J)) while independence persists. For every R large, choose a unit vector g_R solving <g_R,h_J>=a_J(R) for every J in S. Here existence and convergence are explicit: in the unscaled independent basis, prescribed overlaps are a_J(R)/K^(e(J)). As R→∞ all vanish except the length-L endpoint path, with value K^(-L). The minimal-norm solution depends linearly on these prescribed values via fixed invertible Gram matrix. Choose K large, then R large, so its norm <1/2. Add in a fixed unit vector orthogonal to all h_J, possible because N>|S|, with positive coefficient restoring norm1. This yields unit g_R converging to g∞. Crucially g∞ orthogonal to every input h_(J_v), because none is length-L endpoint path. Constant overlap <g_R,e>=R^-L.

Let P_R be orthogonal projection onto g_R^perp. Write D'=P_R D restricted to g_R^perp; minimum eigenvalue≥min eigenvalue of D>0. We need to correct D' by an operator Δ_R to map P_R h_(J_v) to P_R h_(J_v^+) exactly. The uncorrected relation is
D' P_R h_(J_v)=P_R h_(J_v^+)−a_(J_v) P_R D g_R.
Thus prescribe correction q_J=a_J P_R D g_R on projected input P_R h_J. Distinct input types form an independent subset of S, and their projected vectors have Gram matrices uniformly nonsingular for large R since they converge to original independent vectors (g∞ orthogonal to each). Therefore this mapping has norm O(1/R) on its input span.

The mapping is symmetric on the input span. For two input types J,K let J^+,K^+ denote the outputs. Compute
<q_J,P_R h_K>=a_J(<g_R,D h_K>−a_K<g_R,Dg_R>)
=a_J a_(K^+)−a_J a_K<g_R,Dg_R>
= a_J a_K (R−<g_R,Dg_R>),
which is symmetric. Extend this mapping to all g_R^perp with symmetric norm O(1/R) by the orthogonal block decomposition into input span and its perpendicular: existing map projected to span is symmetric, off-span block is supplied with adjoint, remaining lower-right block zero. Hence D'+Δ_R remains positive definite for sufficiently large R.

Define A_R by acting as eigenvalue R on g_R and as D'+Δ_R on g_R^perp. This is self-adjoint PSD on the original finite uniform probability space. For every input J,
A_R h_J=R a_J g_R+(D'+Δ_R)P_R h_J
=a_(J^+)g_R+P_R h_(J^+)=h_(J^+).
Now bottom-up induction of the rooted tree recursion proves that the actual rooted messages of A_R coincide exactly with the fixed D messages: at leaves input e, and at each parent input the product of already fixed child messages, precisely h_(J_v). Root density T consequently fixed. Each A_R corresponds to a bounded step kernel (finite matrix entries and strictly positive atom weights).

On the other hand PSD spectral moment along e contains the nonnegative eigencomponent R^m <g_R,e>²=R^(m−2L). Thus for m>2L the path density diverges and the cross-power relation fails for large R. This proves theorem.

## Scope and comparison

The method applies more generally to any finite rooted tree-message family, with L largest endpoint-rooted pure path output length; choosing a longest-arm leaf as root yields best bound among such orientations, namely second-largest pendant arm. It may also preserve any finite family whose added input/output type constraints respect this path-length bound. No claim of shortest-arm cutoff, nor all-path criterion below 2L. The major conceptual advance is replacing diagonal exponent models by generic rooted-type independence, so exact finite PSD high-eigen perturbations are no longer limited to homogeneous or distinct-size branch families.

Independent internal cold audit passed.
