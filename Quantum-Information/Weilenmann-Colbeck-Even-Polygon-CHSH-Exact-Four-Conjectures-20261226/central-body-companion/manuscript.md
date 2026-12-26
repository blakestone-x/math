# All-state Tsirelson bound for arbitrary centrally symmetric self-dualized convex bodies

Companion to the exact even-regular-polygon theorem. In Weilenmann–Colbeck arXiv:2009.05069v4 §III.3.3 final paragraph, the authors ask whether similar CHSH bounds hold for other self-dual local state spaces; this establishes the all-state bound for every centrally symmetric **self-dualized (restricted)** convex body, in arbitrary finite local dimensions, even with different bodies on the two sides. It does not resolve genuinely arbitrary strongly self-dual/no-restriction theories, noncentral bodies, or distillation. The proof has passed independent internal mathematical checks; publication priority and external expert review remain unconfirmed.

## 1. Model and result

Let P⊂R^d and Q⊂R^e be compact convex bodies with nonempty interior, centrally symmetric about0, each contained in its Euclidean unit ball. Any centrally symmetric body can be put in this normalization by scaling its circumradius; the self-dualization restricts the positive effect cone to coincide with the state cone, after choosing this representation.

For R=P or Q define C_R=cone{(x,1):x∈R}, with unit effect u_R=(0,1). This cone is a subset of its usual dual C_R*: for x,y∈R, 1+x·y≥0 by unit-ball containment. Thus a valid restricted effect model is precisely state cone C_R and positive effect cone C_R, with binary effects e and u_R−e both in that cone. This is the same construction used for even regular polygons by Janotta–Lal arXiv1302.2632 §V.A Eq23, but works for every such symmetric body.

Use the generalized maximal bipartite state cone

    K_{P,Q} = (C_P⊗_min C_Q*)* ∩ (C_P*⊗_min C_Q)*,        (1)

as in Janotta–Lal §VII.2 and Weilenmann–Colbeck §III.3.3. Normalized bipartite state W is a (d+1)×(e+1) real matrix

    W = [ T   p ]
        [ q^t 1 ],

normalized by last entry1. A product effect a⊗b is evaluated as a^t W b. Actual two-body state set may be smaller than (1), but upper bounds hold equally.

**Theorem.**
(i) The possible T over all normalized W∈K_{P,Q} are exactly the real-linear maps T:R^e→R^d with T Q⊂P and T^t P⊂Q. Every such T is realizable with p=q=0. In particular ||T||_{2→2}≤1.
(ii) Any normalized W and any four permitted binary local measurements obey |CHSH|≤2sqrt(2); ordinary uniform-input CHSH winning probability at most 1/2+sqrt(2)/4. No no-restriction hypothesis or dimension-two condition is used.
(iii) Every finite matrix of correlators x_i^t T y_j from unbiased signed observables (x_i,0), (y_j,0), x_i∈P,y_j∈Q, is quantum-realizable with zero marginals. This gives quantum upper bounds for all unbiased XOR games, not just CHSH. If W has nonzero marginals, assertion concerns the correlator matrix, not all that W's probabilities; zero-marginal de-biased state with same T yields the quantum-realizable full binary probabilities.
(iv) If the two local bodies coincide P=Q, the exact Tsirelson value in generalized maximal product (1) is attainable iff P contains the eight unit-circle vertices of a regular octagon in some two-dimensional linear subspace. This is a simple geometric equality criterion across all centrally symmetric models, and immediately recovers the divisibility-by8 criterion for even regular polygons (but not their exact submaximal values, proved separately).

## 2. Exact matrix slice and Euclidean contraction

Central symmetry gives C_R* = cone{(f,1):f∈R°}, where R°={f:f·x≤1 for all x∈R} is polar. Indeed (f,s) positive against C_R iff s≥h_R(f); since R contains a ball about0, s>0 for nonzero positive vector. Both C_R and C_R* invariant under D_R=diag(−I,1). For W∈(1), its simultaneous inversion D_P W D_Q is also in (1) because the two corresponding cones are invariant. Their midpoint is diag(T,1) as rectangular block matrix and has same T and zero p,q.

Product positivity for this midpoint from (1) is exactly 1+x^t T f≥0 for all x∈P,f∈Q° and 1+g^t T y≥0 for all g∈P°,y∈Q. Each pair can be negated in one vector, so equivalently x^t T f≤1 and g^t T y≤1. Bipolar theorem says these are precisely T^t P⊂Q and T Q⊂P. Conversely those two inclusions ensure diag(T,1) is a normalized member of (1), by positive homogeneity and the product-ray definition. Thus the possible T slice is exact.

Now since both inclusions hold, S=T^t T sends Q into Q. It follows all iterates S^k send Q into Q. Let λ be the largest eigenvalue of S≥0 and v a unit eigenvector. Since Q contains some ball rB_e with r>0, rv∈Q; hence λ^k rv=S^k(rv)∈Q⊂B_e for every k. If λ>1 this contradicts boundedness. Thus λ≤1, which is exactly ||T||_{2→2}≤1. This argument does not require smoothness, strict convexity, polyhedral finiteness, equality of P,Q, or identical local dimensions. It proves contraction for all states, not only the identity/"maximally entangled" state.

## 3. All binary measurements and CHSH

For any body R as above, e=(x,s) with e,u−e∈C_R iff 0≤s≤1 and x∈min(s,1−s)R. Its signed observable therefore lies in conv({±u_R}∪{(a,0):a∈R}). By multilinearity all CHSH values are bounded by the largest value among choices of four generators, including potentially deterministic ones. When any generator deterministic, source-standard conditioning on the other local observable bounds |CHSH|≤2: e.g. A_0=u gives 2 p(A1=+1) E[B0|A1=+1]+2 p(A1=−1) E[B1|A1=−1]∈[−2,2], with p(A1) independent of B choice by bilinear normalization. Other positions and signs reduce by relabelings; zero marginal terms zero. Thus it suffices to consider four unbiased generators (x_i,0),(y_j,0). For these

    S=(x_0)^t T(y_0+y_1)+(x_1)^t T(y_0−y_1).

Cauchy–Schwarz, ||x_i||≤1, and ||T||≤1 give

    |S|≤||T(y_0+y_1)||+||T(y_0−y_1)||
       ≤||y_0+y_1||+||y_0−y_1||
       ≤sqrt(2(||y_0+y_1||²+||y_0−y_1||²))
       =2 sqrt(||y_0||²+||y_1||²)≤2sqrt(2).

No physical assumptions beyond the stated cones and valid local product measurements.

## 4. Equality criterion

First consider generator choices attaining S=+2sqrt(2); negative reduces by outcome sign relabeling, and any equality for mixed observables implies equality for at least one generator tuple (each signed observable is explicit convex combination of deterministic and one unbiased term; expansion finite). Deterministic impossible. Equality in the last bound forces ||y_0||=||y_1||=1. Equality of the two lengths in preceding Cauchy–Schwarz forces y_0·y_1=0. Thus y_0±y_1 nonzero of length sqrt(2). Equality in contraction means ||T(y_0±y_1)||=||y_0±y_1||; since I−T^t T positive semidefinite, these two vectors are in its kernel, hence T^t T=I on span{y_0,y_1}. Equality in the first Cauchy–Schwarz then forces x_0=T(y_0+y_1)/sqrt(2), x_1=T(y_0−y_1)/sqrt(2), both unit vectors in P. In particular T^t x_0=(y_0+y_1)/sqrt(2) and T^t x_1=(y_0−y_1)/sqrt(2) belong to Q via T^t P⊂Q. So Q contains ±y_0, ±y_1, ±(y_0±y_1)/sqrt(2), the eight regular-octagon vertices in its plane. Likewise P contains the same octagon transformed by T, since T y_i∈P and x_0,x_1∈P by assumption. Conversely whenever such unit orthogonal vectors y_i∈Q and feasible T isometric on their span with normalized sums/differences T(y_0±y_1)/sqrt(2)∈P, the corresponding signed observables attain S=2sqrt(2). This is an exact criterion also for distinct bodies, including the necessary individual octagon condition, but merely containing octagons separately need not suffice when P≠Q.

For equal bodies P=Q containing any regular unit octagon, choose T=I feasible by part(i), y_0,y_1 the orthogonal axes of that octagon, x_0=(y_0+y_1)/sqrt(2), x_1=(y_0−y_1)/sqrt(2). This gives equality. Conversely both must contain octagon by preceding argument. If no such octagon, the maximal product has strict inequality: generator sets and map slice compact (the latter closed by inclusions and bounded via contraction), and CHSH continuous. For n even regular polygons, the only unit-length points in P are its vertices (strict convexity of ambient disk), so an inscribed unit octagon occurs iff n divisible by8.

## 5. Quantum realization of unbiased correlators

Every matrix E_{ij}=x_i^t T y_j is a Euclidean inner-product matrix of vectors x_i, T y_j in the d-dimensional unit ball. One can invoke the standard Tsirelson vector representation for unbiased correlators, or the following explicit construction.

Choose d traceless pairwise anticommuting Hermitian matrices Γ_1,...,Γ_d with Γ_l²=I_D. For instance with m=ceil(d/2), on m qubits take Γ_{2r−1}=Z^{⊗(r−1)}⊗X⊗I^{⊗(m−r)}, Γ_{2r}=Z^{⊗(r−1)}⊗Y⊗I^{⊗(m−r)}, r=1,...,m, keeping first d. Their anticommutation follows from the first differing Pauli factor; trace zero, square I. They obey Tr(Γ_lΓ_m)/D=δ_lm. Define A(x)=Σ_l x_lΓ_l and B(z)=Σ_l z_l Γ_l^t. Since ||x||,||z||≤1, A²=||x||²I, B²=||z||²I; both are Hermitian contractions (transpose preserves Hermitian), giving binary POVMs (I±A)/2, (I±B)/2. On maximally entangled |Φ>=D^−1/2 Σ_r |r,r>, expectation <Φ|A(x)⊗B(z)|Φ>=Tr(A(x)B(z)^t)/D=x·z and both marginal expectations zero by trace. Use z=T y_j. Thus the sought correlators and their zero-marginal binary probabilities are exactly quantum realizable in finite dimension. This is a consequence for unbiased XOR correlations only; stronger assertions about biased probability distributions or multi-system wirings are not made.

## 6. Scope and prior

Janotta–Gogolin–Barrett–Brunner, NJP 13,063024 (2011), *Limits on nonlocal correlations from the structure of the local state space*, and Janotta's 2014 thesis Ch.4, already relate Tsirelson's bound to strongly self-dual models for maximally entangled / inner-product states. Janotta–Lal 2013 define self-dualization and the generalized maximal tensor, and explicitly discuss Tsirelson for the maximally entangled state. Theorem 4 and Corollary 9 of Janotta–Gogolin–Barrett–Brunner (2011) also provide the earlier local-positive-map representation of bipartite states. Neither that representation, the self-dualization construction, nor the standard quantum vector realization is claimed new. The specific result here is the simultaneous two-sided map-to-body characterization for the restricted mixed cones, its all-state Euclidean contraction consequence for arbitrary centrally symmetric bodies and dimensions, and the exact octagon equality criterion. This is a restricted-cone result, not a first proof of the Tsirelson quantum vector representation. Weilenmann–Colbeck 2024 §III.3.3 specifically leaves extensions to other self-dual local state spaces open; the present theorem answers the centrally symmetric self-dualized subclass only. Conventional searches December26, 2026 (self-dualized centrally symmetric bound, all-state generalized maximum, operator-contraction/CHSH) found the above exact primary sources, earlier inner-product/maximally entangled results and related generalized Tsirelson literature, but not the all-state claim/equality criterion. Priority remains provisional, no external archive-wide guarantee. No quantum experiment, no resolution of adaptive game optimum or distillation, no separate named-problem claim beyond the companion even-polygon theorem.