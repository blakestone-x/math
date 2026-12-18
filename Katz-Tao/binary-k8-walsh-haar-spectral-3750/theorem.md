# Binary K8: a finite Walsh entropy argument with two unconditional Haar-fiber regimes

Scope: independently internally audited, with classical Fourier and entropy inputs. This is not an unrestricted proof. For binary ambient group, it proves K8 for arbitrary anchor coupling whenever the data are uniform within every coset of a suitable 8-dimensional noise space, with unrestricted law on its 28-dimensional quotient. In another direction ANY codimension-at-most-4 noise space works, whether or not its row projections collide. No direct-product assumptions on the anchor.

Notation. Logs base 2. Write d(x)=1-h_2((1+x)/2), x in [-1,1], an even function with nonnegative power expansion d(x)=(ln 2)^(-1) sum_{k≥1} x^{2k}/[(2k)(2k−1)] including endpoints by monotone limits. Write χ_a(v)=(-1)^{a·v}. Let U be the 36-bit K8 data vector, X a bit, and row output R_a=X+a·U. The 149 distinct a have weights w_a in (0,1], whose sum is 145. K8 becomes
sum_a w_a d(E[(-1)^R_a]) ≤ 1−H(X|U)+4(36−H(U)).
All derivations below extend arbitrary distinct Walsh rows with weights in (0,1].

1. Uniform law on V, arbitrary anchor. Set f(v)=E[(-1)^X|V=v], a_r=E f(V)χ_r(V). Parseval and Jensen imply
sum_r a_r^{2k} ≤ (sum_r a_r²)^k = (E f²)^k ≤ E f^{2k}.
Summing the positive series gives sum_r d(a_r) ≤ E d(f)=1−H(X|V). Equality for the complete (unweighted) Walsh set holds exactly when f=0 or f is a constant multiple of one character: the k=2 instance requires both equality in sum of squares and constant f². A selected weighted set can only retain a nonzero equality mode if its single relevant weight is 1. This argument is independent of dimensions.

2. Injective restrictions to Haar noise. Let L≤F₂^36 and suppose U is uniform on each supported coset of L. Choose a linear complement, U=(T,V), V uniform and independent of T. Suppose all 149 row restrictions to L are distinct. For each t, the row bias conditional on T=t is a (potentially signed) Walsh coefficient of f_t(v)=E[(-1)^X|t,v]. Convexity of d in row bias, followed by step 1, shows
sum_a w_a d(E[(-1)^R_a]) ≤ E_t sum_a w_a d(E[(-1)^R_a|t]) ≤ E_t E_V d(f_t)=1−H(X|U).
More generally if the maximal total weight of a restriction class is λ≥1, the same reasoning gives λ(1−H(X|U)); this proves the target whenever (λ−1)(1−H(X|U))≤4(36−H(U)). This bound does not claim necessity.

Explicit dimension-8 L: define a linear map φ from dual row labels F₂^36 onto F₂^8 by assigning its eight vertex basis columns, in order, to integers with binary coordinate masks
[1,2,4,8,15,16,32,51],
and its 28 satellite columns, edges (0,1),(0,2),...,(6,7) in lexicographic order, to
[64,72,70,68,96,82,80,88,85,84,100,128,129,144,145,41,26,25,161,101,132,133,103,135,134,139,192,138].
Use L=im(φ transpose). Rank 8 follows from columns 1,2,4,8,16,32,64,128. A full exact check in Python:
v=[1,2,4,8,15,16,32,51]
s=[64,72,70,68,96,82,80,88,85,84,100,128,129,144,145,41,26,25,161,101,132,133,103,135,134,139,192,138]
edges=[(i,j) for i in range(8) for j in range(i+1,8)]
a=[0]+v+[v[i]^v[j] for i,j in edges]
for x,(i,j) in zip(s,edges): a += [x,x^v[i],x^v[j],x^v[i]^v[j]]
assert len(a)==len(set(a))==149
Dimension 8 is optimal for injectivity, not necessarily for K8. This is not the old fixed-vertex-data or Haar-anchor condition: the quotient on 28 data bits is arbitrary and the anchor law may vary with every individual data value.

3. Any codimension m Haar noise, bound (2^m−1)/m. Assume same setup U=(T,V) as in step 2 but arbitrary restrictions; dim(T)=m. For each t set b_r(t)=E_V f_t(V)χ_r(V), B(t)=(sum_r b_r(t)²)^(1/2)∈[0,1]. Set μ(t)=P(T=t). Fill out all row labels (s,r) before bounding the deficit. For each k, character orthogonality in the s-index gives
sum_{s,r} (sum_t μ(t)χ_s(t)b_r(t))^{2k}
= 2^m sum_{t_1+...+t_{2k}=0} prod_j μ(t_j) × sum_r prod_j b_r(t_j)
≤ 2^m sum_{t_1+...+t_{2k}=0} prod_j[μ(t_j) B(t_j)]
= sum_s (sum_t μ(t)χ_s(t)B(t))^{2k}.
The inequality is valid even if the inner sum has negative terms: take absolute values, then Hölder with exponent 2k, and use ||b(t)||_{2k}≤||b(t)||₂. Thus the total entropy deficit is bounded above by the complete Walsh deficit for an auxiliary bit A, with conditional expectation E[(-1)^A|T=t]=B(t).

For any A,T (no constraints on dependence), pair the 2^m Walsh rows by presence or absence of the first coordinate. A pair with fixed s' has outputs J=A+s'·T' and J+T_1. Subadditivity and invertibility give H(J)+H(J+T_1)≥H(J,T_1)= H(T_1)+H(J|T_1). In deficit form combine the pair to one conditional row plus deficiency 1−H(T_1). Recurse conditionally on T_1 and so on. For any order π the complete Walsh sum is bounded by
1−H(A|T)+sum_{j=1}^m 2^{m-j}(1−H(T_{π(j)}|T_{π(1)},...,T_{π(j−1)})).
Average this bound over all permutations. If q_j is the mean of the j-th conditional deficiency, q_j is nondecreasing: couple a uniformly selected variable with nested initial segments of a random order of the other variables and use conditioning-reduces-entropy. Since 2^{m-j} are decreasing, the rearrangement inequality gives sum_j 2^{m-j} q_j ≤ ((2^m−1)/m) sum_j q_j = ((2^m−1)/m)(m−H(T)).
Finally 1−H(A|T)=E d(B(T))≤E d(f_T(V)) by Parseval then the same Jensen inequality on each even power. This proves the claimed bound for m≥1; m=0 is step 1. The constant is sharp for the general all-Walsh-row comparison: T deterministic and A constant make complete deficit 2^m with 1−H(A|T)=1. For K8, (2^m−1)/m≤15/4<4 for m≤4; the argument does not close general m≥5 and is not a sharp obstruction for the K8 row set.

Classical Parseval, Hölder, entropy chain rule and permutational averaging are used here; no priority claim. The weighted K8 rows are those of [3690](https://github.com/blakestone-x/math/blob/ce76c82ce39b4ca34fdd9854c8641cf19b7a06fa/Katz-Tao/sharp-cubical-entropy-k8-3690/theorem.md), and [Pohoata–Zakharov](https://arxiv.org/abs/2411.13395) provides primary arithmetic Kakeya context. Main next move: class-specific charging without filling all rows (or choose a parity flag adapted to the input law), also investigate extension to nonbinary groups. The two regimes above overlap, but neither contains the other: a suitable 8-dimensional L admits arbitrary 28-check bias, while arbitrary codimension ≤4 L need not have injective row restrictions.
## 4. Sharp spectral certificate for every binary data law

For arbitrary law μ of U, define T:L^p(μ) → ℓ^p(w) by Tf(a)=E_μ[χ_a(U)f(U)], with weighted counting measure w on the row index. The Gram matrix of the L² rows is K_{ab}=sqrt(w_aw_b)E_μχ_{a+b}(U). Set λ=||K||op. The L²→ℓ² norm is exactly sqrt(λ) because K is TT* after the isometric multiplication by sqrt(w); the L∞→ℓ∞ norm is ≤1 by |χ_a|=1. Riesz–Thorin interpolation at p=2k gives ||T||_{p→p}≤λ^(1/p). The positive even-power expansion then yields
Σ_a w_a d(Tf(a))≤λ E_μ d(f).
The constant is exact when optimized over all binary anchor couplings for fixed μ: take a real unit principal right singular vector g (possible for the real operator), use f=tg for sufficiently small t>0 to ensure |f|≤1, and use the quadratic term of d at zero. The ratio tends to λ, and every such f specifies a valid conditional Bernoulli anchor. This does not say that the K8 budget is sharp, because its extra +4(36−H(U)) does not shrink with t for fixed nonuniform μ.

With the same weights as above, row 0 has weight 1, so λ≥1. K8 follows whenever (λ−1)(1−H(X|U))≤4(36−H(U)). Uniform within cosets of a noise space forces K_{ab}=0 whenever a,b have distinct restrictions, and each same-restriction block has trace equal to its total weight; thus λ≤ maximum such weight even with an arbitrary coset law. More generally any exact orthogonal test design (pairwise zero correlations for the listed characters, not necessarily Haar) has λ=1. For approximate designs, if |E χ_{a+b}|≤δ for all a≠b, dominate the off-diagonal quadratic form by δ[(Σ sqrt(w_a)|z_a|)^2−Σw_a|z_a|²]; then λ≤1+144δ since all w≤1 and sum w=145. Looser but simple λ≤1+145δ also follows immediately; the sharper bound uses the diagonal term (1−δ)Σw_a z_a²≤(1−δ)||z||².
