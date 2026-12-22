# Complete signed path-domination classification of spherically symmetric branching trees of arbitrary height

Dec22. Companion to the signed spider classification and preliminary height-three result the earlier height-three argument. Target BCNS arXiv:2305.16542v2 §8, their proposed universal comparison of cross-powers of homomorphism densities for **all bounded symmetric real kernels**. We give an exact if-and-only-if for all spherically symmetric trees with odd internal branching arities at least three, arbitrary height and arbitrary even root branching. The necessity proof is a general finite-dimensional interpolation with disjoint-support functions; it detects any inversion in the two-step arity order, not just the top/root inversion. It covers many genuinely non-spider trees. No classification of arbitrary nonspherical trees is claimed.

## Theorem

Let a rooted spherically symmetric tree have height h≥1, root branching w positive even, and internal arities d_1,…,d_(h−1) odd integers ≥3, indexed from bottom to top (d_1 at parents of leaves). Set p_j=d_j+1 for j<h and p_h=w. Let E be its edge count. For any integer m≥1, the inequality

t(T,U)^m ≥ t(P_m,U)^E

for every bounded symmetric real kernel U holds **if and only if**
1. m≤2; and
2. p_(i+2)≥d_i+1 for every i=1,…,h−2.

The arity condition is vacuous for h≤2. For h≥3 it says the internal arities along each parity of levels are nondecreasing toward the root, and at the top w≥d_(h−2)+1. For constant odd internal arity d≥3 and h≥3 this reduces to w≥d+1. Any violated arity condition admits counterexamples simultaneously for m=1,2 on finite-step symmetric real kernels (not necessarily PSD), with t(T,U)→0 and both path densities bounded below. The general leaf bound excludes every m≥3.

## 1. Elementary reduction and sufficient condition

Write U for a symmetric kernel and A for its self-adjoint integral operator, e=1. Put u_1=Ae and u_(j+1)=A(u_j^{d_j}) for 1≤j<h. Then t(T,U)=E_prob(u_h^w)=||u_h||_w^w, t(P_1,U)=⟨e,u_1⟩, t(P_2,U)=||u_1||_2². Write e_1=1 and e_(j+1)=1+d_j e_j, so E=w e_h. Leaf count L=w∏_{j<h}d_j and E/L=1+1/d_1+1/(d_1d_2)+⋯<3/2 (h finite). Under rank-one kernels g⊗g with g=±1 of mean c∈(0,1), all internal degrees are even (root w, others d_j+1), t(T)=c^L and t(P_m)=c². Necessarily Lm≤2E, hence m≤2.

Assume the arity condition. If u_1=0 all target moments for m=1,2 vanish. For h=1, t(T)=||u_1||_w^w≥||u_1||_2^E, proving both. Otherwise u_2 and every further u_j nonzero: E_prob u_2=E_prob u_1^{d_1+1}>0, and by self-adjointness
⟨u_(j+1),u_(j−1)^{d_(j−1)}⟩=E_prob u_j^{d_j+1}>0.
For L_j=log||u_j||_{p_j}, base L_2≥(d_1+1)L_1. For 2≤j≤h−1, apply Hölder to the identity:
||u_j||_{d_j+1}^{d_j+1}≤||u_(j+1)||_{p_(j+1)} ||u_(j−1)||_{d_(j−1)p_(j+1)/(p_(j+1)−1)}^{d_(j−1)}
≤||u_(j+1)||_{p_(j+1)} ||u_(j−1)||_{p_(j−1)}^{d_(j−1)}
because p_(j+1)≥d_(j−1)+1 exactly ensures the last exponent ≤d_(j−1)+1=p_(j−1). Taking logs yields L_(j+1)−d_j L_j≥L_j−d_(j−1)L_(j−1), with base L_2−d_1 L_1≥L_1. Inductively L_(j+1)≥d_j L_j+L_1, then L_j≥e_j L_1. Thus t(T)≥||u_1||_{p_1}^E≥||u_1||_2^E (for h≥2). Both path comparisons follow since E even and |⟨e,u_1⟩|≤||u_1||₂. This establishes sufficiency.

## 2. Exact interpolation templates

Suppose an inversion p_(i+2)<d_i+1 occurs for some fixed i∈{1,…,h−2}. We construct counterexamples on a finite probability space with parameter R→∞.

Choose pairwise disjoint measurable regions:
- a private region D_j of fixed small positive mass for every j=1,…,h;
- a shared region E_j for every j=1,…,h−2, with fixed small positive mass except E_i of mass δ=R^{-1};
- one unused extra region of positive mass filling total to one.
Use sufficiently small fixed masses (e.g. all 1/(4h)); for sufficiently large R the unused region remains positive. Each region is a finite set of atoms. Define real functions f_1,…,f_h supported only on their private region and the shared regions involving their index (E_j shares j,j+2). Thus supports of different functions intersect only when indices differ by exactly two.

On D_1,D_2, set f_j=1. On all remaining private D_j take value +1 on half, −1 on half. On D_j all other functions are zero. Consequently each f_j nonzero on a unique private support. For notational convenience set d_h=3 as a fictitious odd exponent solely used for reverse-moment constraints involving the final (output-only) f_h.

On each shared E_j, with four equal-mass atoms, use values for the pair (f_j,f_(j+2)):
(t A_j,B_j), (A_j,−t^{1/d_(j+2)}B_j), (−t A_j,−B_j), (−A_j,t^{1/d_(j+2)}B_j),
where t=2 (any fixed t>1 works). Every other function zero there. The two latter atoms are simultaneous sign reflections of the first two. Each individual function has mean zero on E_j. The reverse mixed moment vanishes:
E_prob f_j f_(j+2)^{d_(j+2)}=0
because the first two products are t A_j B_j^{d_(j+2)} and −t A_j B_j^{d_(j+2)}, and their reflections repeat them. The forward moment is
γ_j=E_prob f_j^{d_j} f_(j+2)
= (mass(E_j)/2) A_j^{d_j} B_j (t^{d_j}−t^{1/d_(j+2)})>0.
All d_j odd and at least three (including fictitious d_h), so coefficient strictly positive.

Set A_j=B_j=1 for j≠i. At the inverted pair j=i set
A_i=R^{1/(d_i+1)}, B_i=R^{1/p_(i+2)}.
Then
γ_i = c_i R^β, β=d_i/(d_i+1)+1/p_(i+2)−1>0.
All other γ_j are fixed positive constants. Meanwhile all desired norm moments
η_j=E_prob |f_j|^{p_j}
are bounded above and below by positive constants independent of R. Indeed private support supplies a positive lower bound; on the rare overlap its mass R^{-1} exactly cancels the p_i power of A_i and p_(i+2) power of B_i, and all other regions fixed amplitudes. Only f1,f2 have nonzero means μ_1,μ_2, positive fixed by private region. Every other mean zero. In particular f1 mean fixed and its L² norm bounded below (and above from p_1≥2).

## 3. Scaling and construction of a symmetric operator

Set s_1=1, s_2=η_1/μ_2, and for j=1,…,h−2 recursively define positive scales
s_(j+2)= η_(j+1) s_(j+1)^{d_(j+1)+1}/(γ_j s_j^{d_j}).
Put u_j=s_j f_j. (Inversion requires h≥3, so these indices always valid.)

On the finite real Hilbert space of functions with the probability inner product, prescribe a linear operator on the span V of inputs
e=1, u_1^{d_1},…,u_(h−1)^{d_(h−1)}
by A e=u_1 and A(u_j^{d_j})=u_(j+1). Inputs independent because each nonconstant input has its own unique private support, and e is nonzero on the extra region where all others vanish.

We verify pairwise symmetry of this prescribed linear map L.

For e and u_j^{d_j}, the requirement is E_prob u_(j+1)=⟨u1,u_j^{d_j}⟩. At j=1 it holds by s2 μ2=η1 (s1=1). At j=2 supports of u1 and u2 disjoint, mean u3 zero. At j=3 (if present) reverse moment on E_1 is zero and mean u4 zero. At j≥4 supports disjoint, mean zero. Diagonal with e is automatic.

For two inputs u_i^{d_i},u_j^{d_j}, symmetry requires
⟨u_i^{d_i},u_(j+1)⟩=⟨u_(i+1),u_j^{d_j}⟩.
If j=i+1, the left is forward moment γ_i s_i^{d_i}s_(i+2), and right η_(i+1)s_(i+1)^{d_(i+1)+1}, equal by recurrence. If j=i−1 the same equality reversed. If j=i+3 or i=j+3, one inner product is a reverse moment on an overlap (zero), the other disjoint support (zero). In every other distinct-index case both supports disjoint. Equal-index identities tautological. Thus the compression B=P_V L is self-adjoint on V. With C=P_(V⊥)L, define A on V⊕V⊥ by block matrix [[B,C*],[C,0]], self-adjoint extending precisely the prescribed map. This construction does not require positivity/PSD.

Represent finite atoms of masses π_c>0 as Euclidean coordinates via functions g↦(√π_c g(c)), let A_mat be the symmetric matrix of A in these coordinates. Define step kernel U(c,d)=(A_mat)_(c,d)/(√π_c √π_d), and realize atoms as interval blocks. Every R gives a bounded symmetric real measurable kernel (finite entries), whose integral operator is exactly A. Thus the recursively prescribed u_j really are the rooted messages of the tree under that kernel.

## 4. Collapse at the inversion and propagation to the root

Before the inverted recurrence j=i, all scales s_1,…,s_(i+1) are bounded above and below independently of R: their recurrences use bounded positive η and fixed positive γ. At j=i,
s_(i+2)=R^{−β} times a factor bounded above and below, β>0. For all subsequent scales write log s_j=−a_j log R+O(1), with a_(i+1)=0, a_(i+2)=β. Recurrence gives
a_(j+1)−d_j a_j = a_j−d_(j−1) a_(j−1)
for j≥i+2, hence all these differences equal β. Thus a_j>0 for every j≥i+2 and in particular a_h>0. The root message norm collapses:
t(T,U)=||u_h||_w^w=s_h^w η_h→0.
But t(P_1,U)=E_prob u1=μ1>0 fixed and t(P_2,U)=||u1||2² bounded below by the positive mass of private D_1. Thus both m=1 and m=2 comparisons fail for large R. Combined with the m≥3 rank-one leaf obstruction and the sufficient direction, this proves the complete theorem.

## Scope and novelty

The construction has O(h) atoms and realizes all symmetry constraints exactly by pair-support placement. It extends the previous height-three interpolation (which had three inputs and a specially centered second message) to an arbitrary-height exact characterization via one local inversion and downstream scale collapse. Primary BCNS signed relation, positive-tree classification in arXiv:1205.6510 Corollary19, standard Lp Hölder and self-adjoint interpolation are credited. Targeted Dec22 searches found signed graphon order and unsigned spherically symmetric tree inequalities, not this symmetric real-kernel path classification. Novelty provisional. All internal arities ≥3 and odd, root even; subdivided/unary branching generalization and nonspherical trees remain open. Independent internal cold audit passed.