# Generic eigenstructures of complex symmetric matrix polynomials of every even grade

Blake Stone — January 2, 2027.

## Abstract

The generic complete eigenstructures of complex symmetric matrix polynomials with bounded normal rank have been classified for odd grades, but the even-grade case has remained open because the standard structured linearization is available only at odd grade. We resolve the even-grade case in full. For size n, even grade d and rank bound r<n, there are exactly floor(rd/2)+1 generic complete-eigenstructure bundles: for each integer a from 0 to rd/2, the normal rank is r, the left and right minimal indices coincide and are balanced with sum a, and there are rd−2a distinct simple finite eigenvalues and no infinite elementary divisors. Each bundle is nonempty and relatively open in the rank-bounded symmetric coefficient space, and their closures cover it. The proof lifts the grade by one with zero highest coefficient, applies the established odd-grade local symmetric linearization reduction, and carefully perturbs its singular and regular canonical blocks while keeping exactly r simple elementary divisors at infinity. The upper coefficient is consequently still zero after the local pullback. A separate local rank-one Schur argument shows that simple rank-drop eigenvalues cannot disappear under symmetric rank-preserving perturbations, closing the bundle openness and nonredundancy argument. We credit the odd-grade symmetric theorem, the even-grade skew-symmetric zero-lift method, and the existing simple elementary-divisor realization results.

## 1. Exact theorem and scope

All coefficients and perturbations are over C. Symmetry means transpose symmetry P(λ)^T=P(λ), not Hermitian symmetry. Let

    POL^s_{d,n,r} = { P(λ)=∑_{i=0}^d λ^i A_i :
             A_i∈C^{n×n}, A_i^T=A_i, nrank P≤r }.

Here d is the grade, so a zero highest coefficient is allowed. Normal rank is the rank over the rational function field C(λ), equivalently the maximum rank over finite λ. The ambient space is finite-dimensional with Euclidean coefficient norm, for example the square root of the sum of coefficient Frobenius norms. The rank-bounded set is closed: each coefficient of every (r+1) by (r+1) minor is zero. We assume n≥2, d≥2 even and 1≤r<n. The case r=0 consists solely of the zero polynomial.

Complete eigenstructure comprises the finite elementary divisors (from the Smith form over C[λ]), the infinite elementary divisors (the elementary divisors at zero of rev_d P(λ)=λ^d P(1/λ)), and the degrees of polynomial minimal bases of the left and right rational nullspaces. Transpose symmetry makes the two lists of minimal indices equal. The standard index-sum theorem [IS, Theorem 6.5, cited explicitly in S, §4] says that for a square polynomial of rank r and grade d,

    degree sum of all finite and infinite elementary divisors
      + sum of left minimal indices + sum of right minimal indices = rd.     (1)

We will use the standard corresponding formula for rectangular pencils as well. All definitions and the index-sum theorem are as in De Terán–Dmytryshyn–Dopico [S, Section 3].

Put m=n−r. For each integer a with 0≤a≤rd/2, define

    a=m w+s,  0≤s<m,
    E_a = (w repeated m−s times, w+1 repeated s times).

Let B_a denote the set of polynomials in POL^s_{d,n,r} with:
* normal rank r;
* left and right minimal index lists both E_a;
* rd−2a distinct finite eigenvalues, each carrying exactly one elementary divisor of degree one;
* no infinite elementary divisors.

The actual distinct finite eigenvalues may vary arbitrarily within a bundle. In particular for a=rd/2 there are none. Every polynomial in B_a has degree exactly d, since otherwise some infinite divisors occur.

**Theorem 1 (complete even-grade classification).** All B_a are nonempty and relatively open in POL^s_{d,n,r}. Their Euclidean closures cover the rank-bounded set:

    POL^s_{d,n,r} = ⋃_{a=0}^{rd/2} closure(B_a).              (2)

No B_a meets the closure of a distinct B_{a'}. In particular this cover is nonredundant, with exactly rd/2+1 bundles. Their union is dense and relatively open in the rank-bounded set; these are precisely its generic complete eigenstructures in the same sense as the established odd-grade theorem. We do not assert that each individual closure is an irreducible algebraic component without a separate argument; the exact generic bundles and their relative openness and nonredundancy are what is established here.

This is the even-grade counterpart of [S, Theorems 6.3 and 7.1]. It resolves the symmetric-even entry in [K, Table 1 and Section 6], and the exact editorial problem SP-35 [NLA]. It does not assert any analogous result for Hermitian, palindromic or alternating structured coefficients.

## 2. Established linearization and minimal-basis inputs

We recall precisely the two established odd-grade symmetric linearization facts on which the proof depends. For a symmetric polynomial Q(λ)=∑_{i=0}^D λ^i B_i of odd grade D≥3, [S, Eq. (5.1)] gives a symmetric strong linearization F_Q(λ) of size nD. It is a D by D block tridiagonal pencil with n by n blocks: on the i-th diagonal block, for i odd, place λ B_{D−i+1}+B_{D−i}; for even i place zero. The (i,i+1) and transposed (i+1,i) blocks are I for i odd and λI for i even. All other blocks vanish. This template is valid also when the highest coefficient is zero or Q is singular.

By strong linearization and [S, Theorem 5.1],
* F_Q has the same finite and infinite elementary divisors as Q;
* nrank F_Q = n(D−1)+nrank Q;
* every right or left minimal index increases by exactly (D−1)/2.

Most importantly, [S, Theorem 5.2] states a local reduction property: if symmetric pencils F_Q+E approach F_Q in coefficient norm, they are congruent by nonsingular constant matrices to strong linearizations F_{Q+S} of symmetric polynomials of the same odd grade with S→0 in coefficient norm. The theorem allows *arbitrary small symmetric perturbations* E; they need not have the template sparsity in advance. The proof of this local reduction in the cited paper imports the prior structure-preserving block elimination argument. We use it as an established input, not as an assertion that an even-grade structured linearization exists.

We will also use the classical symmetric pencil canonical form under constant congruence [S, Theorem 2.1]. In this form, after a constant congruence a pencil is a block direct sum of:
* paired singular blocks of size 2η+1 corresponding to a common left and right minimal index η≥0, written after rearrangement as [[0,L_η],[L_η^T,0]], where L_η is the η by (η+1) right Kronecker block with minimal index η;
* symmetric regular elementary-divisor blocks, one per finite or infinite Jordan elementary divisor, of size its degree.
Each finite regular block has invertible leading coefficient. Each infinite regular block, after reversing its pencil, has invertible leading coefficient and sole eigenvalue zero. These are properties of the explicit canonical blocks in [S, Theorem 2.1].

Finally the dual minimal-basis existence theorem [S, Theorem 3.5, explicitly crediting its own prior [12, Theorem 6.1]] says: any two nonnegative integer degree lists of lengths r and n−r with equal sums are the row-degree lists of two dual minimal bases of complementary rational subspaces of C(λ)^n. Each minimal-basis row matrix is full row rank at every finite λ and admits a unimodular square completion (and its leading-row coefficient matrix has full row rank). Their row degrees are the minimal indices of the corresponding dual nullspaces [S, Proposition 3.4]. We use these standard facts with a direct even-grade realization below. The more general inverse realization theorem for distinct linear elementary divisors already appears in [S, Section 4]. No priority for that inverse problem is claimed.

## 3. Nonemptiness for every parameter a

Fix any a in the designated range, write the balanced list E_a of length m=n−r, and choose a balanced list (u_1,...,u_r) of length r with sum a. Since d is even and a≤rd/2, every u_i≤d/2: if a/r<d/2 the ceiling is at most d/2, and equality has no remainder.

By the dual minimal-basis theorem take an r by n matrix N(λ) with row degrees u_i, and an m by n matrix M(λ) with row degrees E_a, dual to one another. Put U=N^T. Then U has full column rank, U^T has rational nullspace with right minimal indices E_a, and U can be completed by columns to a square unimodular polynomial matrix.

Take arbitrary rd−2a distinct complex numbers. Partition them into r lists of sizes d−2u_i (nonnegative integers whose sum is rd−2a). Let s_i(λ) be the monic polynomial whose roots are the numbers in list i, with s_i=1 when the list is empty, and let S_0(λ)=diag(s_1,...,s_r). Define the symmetric polynomial

    P(λ)=U(λ) S_0(λ) U(λ)^T.                                 (3)

Every summand has degree at most 2u_i+(d−2u_i)=d, and nrank P=r because the outside factors have full column and row rank and S_0 is invertible over C(λ). The rational right nullspace of P equals that of U^T, so it has E_a as its minimal-index list; symmetry gives the left list. Using a unimodular square completion V of U, the polynomial P is unimodularly congruent to diag(S_0,0), since P=V diag(S_0,0)V^T. Therefore its finite elementary divisors are exactly the rd−2a distinct simple linear factors of the diagonal list. The index-sum identity (1) for grade d leaves zero total degree for infinite elementary divisors, since (rd−2a)+2a=rd. Thus P has no infinite divisors, in particular exact degree d, and lies in B_a. This also realizes any prescribed distinct finite eigenvalue locations.

This is a direct special case of the already established inverse eigenstructure construction of [S, Section 4], where (3) is likewise used. It is included to fix precisely the nonempty classes, not counted as a new inverse theorem by itself.

## 4. A symmetric pencil perturbation preserving the number of infinity blocks

The main perturbation step is the following elementary canonical-block lemma.

**Lemma 2.** Let L(λ) be a complex symmetric square pencil of size N, normal rank R and nullity m=N−R>0. Let its common left/right minimal indices have sum A, and suppose its regular part has exactly ℓ infinite elementary divisors, counted as the number of divisors, not their total degree. Then L can be approximated arbitrarily closely by symmetric pencils of the same normal rank R with:
* balanced right/left minimal indices of total sum A and length m;
* precisely ℓ simple infinite elementary divisors;
* R−2A−ℓ distinct simple finite elementary divisors.

In particular finite eigenvalues in the approximating pencil are all distinct even if the limiting pencil had multiple elementary divisors at a repeated location. This follows by independent symmetric perturbation of regular canonical blocks and balancing of the singular part. We prove every assertion.

### 4.1. Generic balancing for the rectangular singular pencil

After a fixed congruence put L in symmetric canonical form. Group all m paired singular blocks together and permute their coordinates so their direct sum is

    [[0,L_0(λ)],[L_0(λ)^T,0]],

where L_0 is a rectangular A by (A+m) pencil, the block direct sum of the original right Kronecker blocks with row sizes equal to the minimal indices. If A=0 the singular part is simply a zero matrix of order m and already balanced; keep it unchanged.

Otherwise put A=m w+t, 0≤t<m. We show that arbitrarily small perturbations to the rectangular coefficients produce full row normal rank A, no elementary divisors, and exactly m−t right minimal indices w and t indices w+1. No left indices occur. For any full row normal rank rectangular pencil X let ε_i, i=1,...,m, be its right minimal indices. The degree-L polynomial nullspace dimension, counted as a complex vector space, is

    dim {v(λ): degree v≤L, X(λ)v(λ)=0}
         = ∑_{i=1}^m max(0,L−ε_i+1).                     (4)

This is the standard predictable-degree property of a minimal polynomial basis: its polynomial combinations span the polynomial nullspace, and row reduction implies the degree of a combination is the maximum of the degrees of the coefficient times the respective basis vector. For L<0 interpret the dimension as zero. Formula (4) applies to general polynomial matrices and will be used again below.

For a fixed L the kernel dimension on the left is upper semicontinuous in the coefficients, since it is the nullity of their finite linear convolution matrix (a block Sylvester matrix). The set where that matrix has maximal possible rank is open dense over C, because a nonzero maximal minor is a polynomial. Similarly full row normal rank A is an open dense condition on the rectangular pencils, already achieved by L_0.

Consider the explicit balanced example X_bal=⊕ L_w ⊕ L_{w+1}, with m−t and t copies. It has no regular part, full row normal rank A and the stated right minimal indices. At L=w−1 and L=w its kernel dimensions are respectively 0 and m−t. Among full row rank pencils the index-sum theorem gives ∑ε_i≤A, so at L=w the dimension is at least

    ∑(w+1−ε_i)=m(w+1)−∑ε_i≥m−t.

Thus both dimensions achieved by X_bal are minimal possible. It follows from the polynomial rank-open conditions that there are full row rank pencils arbitrarily close to L_0 with these two exact kernel dimensions simultaneously: intersect the nonempty Zariski-open conditions witnessed by X_bal with the full-coefficient space; each is dense and their finite intersection is dense. In the case w=0 the first condition is vacuous.

For such a pencil X, the vanishing at w−1 forces all ε_i≥w. The dimension at w then counts exactly the indices equal to w and is m−t. The remaining t indices are ≥w+1, so the sum is ≥mw+t=A. The index-sum upper bound forces equality and all t remaining indices are exactly w+1. There is then no total degree left for finite or infinite elementary divisors. This proves the desired dense rectangular balancing claim. Symmetrizing X in the two off-diagonal blocks preserves symmetry and produces exactly m paired singular blocks with those balanced minimal indices (permute columns to separate the X and X^T rectangular summands under strict equivalence, or inspect their direct nullspaces). Normal rank is 2A and there is no regular part. As X→L_0 the symmetric singular part approaches its original value.

### 4.2. Splitting finite regular blocks

The canonical finite regular part has invertible leading coefficient B, and can be considered together, written λB−C with B,C symmetric, B invertible. Within this coefficient class there are arbitrarily small symmetric perturbations of C for which every eigenvalue is simple, keeping B fixed. To see this, since B is a nonsingular complex symmetric matrix, choose an invertible constant congruence sending B to I (ordinary complex bilinear-form diagonalization). In this coordinate basis, the discriminant of det(λI−C) is a polynomial in the independent upper-triangular entries of symmetric C, and is not identically zero because a diagonal matrix of distinct entries has simple eigenvalues. Its nonvanishing set is dense. Transform back by the fixed congruence. This gives simple finite eigenvalues approaching the original clusters, and the leading coefficient stays invertible, so no infinity eigenvalues are introduced. Omit this step if there are no finite regular blocks.

### 4.3. Splitting each infinite regular block with one fixed infinity

Consider one original infinite elementary-divisor block of size h≥1. Its reversal is a symmetric regular pencil λB−C, B symmetric invertible, whose sole eigenvalue is zero, of algebraic multiplicity h. We may again perturb C symmetrically while keeping B, to make its h eigenvalues all simple, using the same discriminant argument. Denote them μ_1,...,μ_h; they all tend to zero as the perturbation tends to zero, by continuity of the roots of the monic characteristic polynomial det(λI−B^{-1}C) (or elementary continuity of finite matrix eigenvalues).

Subtract μ_1 B from the perturbed C, keeping its symmetry. This changes every eigenvalue in the reversed pencil by −μ_1, while keeping them all simple, now exactly one zero and h−1 distinct nonzero eigenvalues. The change tends to zero along with the perturbation. For the original unreversed pencil this means precisely one *simple* eigenvalue at infinity and h−1 distinct simple finite eigenvalues, reciprocals of those nonzero reversed eigenvalues. All regular pencils stay regular. When h=1, the procedure simply keeps the original simple infinity; no nonzero eigenvalues are required.

Perform this independently for every infinite block. To avoid coinciding finite eigenvalues between different blocks or with those from §4.2, after completing the splitting of any one reversed infinite block, multiply its shifted C by a nonzero complex factor arbitrarily close to one. Its unique zero eigenvalue stays zero, and every nonzero reversed eigenvalue is multiplied by that factor; thus the corresponding finite eigenvalues of the unreversed pencil divide by that factor. There are only finitely many prohibited scaling factors to avoid equality with previously fixed finite eigenvalues; choose the factor as close to one as desired, maintaining all distinct within the current block. Repeating this block by block gives global distinctness. The approximants converge coefficientwise to the original canonical regular part, and exactly ℓ simple infinity divisors remain.

The unchanged sizes and regular ranks, together with §4.1, give total normal rank R and balanced minimal sum A. The total size of all regular blocks is R−2A, since the singular part has rank 2A. After preserving ℓ simple infinity divisors all other regular eigenvalues are distinct simple finite, in number R−2A−ℓ. Finally undo the fixed congruence; it preserves closeness, structure and all complete eigenstructure. This proves Lemma 2.

Notice that Lemma 2 is a bundle approximation lemma with freely moving finite eigenvalues, not a theorem about orbit closures at completely fixed eigenvalue locations. The perturbations near infinity intentionally allow large finite eigenvalues approaching infinity.

## 5. Pullback to fixed even grade and full closure cover

Let P∈POL^s_{d,n,r} first have normal rank exactly r, and let a be the sum of its right minimal indices. By symmetry and (1), 0≤a≤rd/2. Set D=d+1, an odd grade, and regard exactly the same coefficient polynomial as having grade D with zero upper coefficient. Call it P^+(λ)=0 λ^D+P(λ).

The finite elementary divisors and rational nullspaces are unchanged. Its reversal satisfies rev_D P^+(λ)=λ rev_d P(λ). If the local Smith exponents at zero of rev_d P are e_1,...,e_r≥0 (including zeros for unit factors), then multiplication by λ adds exactly one to each finite nonzero invariant exponent. Consequently P^+ has exactly r infinite elementary divisors, with orders e_i+1≥1. This is the crucial use of the *number* of infinity divisors, not their total degree. This grade-raising device is exactly the zero-top-coefficient construction in [K, Section 3 and the proof of Theorem 4.3] for even-grade skew-symmetric polynomials; that antecedent is explicitly credited.

Now take the established odd-grade strong symmetric linearization F_{P^+} with D blocks. Its size is N=n(d+1), normal rank R=nd+r, and nullity N−R=m=n−r. Its common minimal index list is obtained by adding d/2 to every original minimal index, so total A=a+md/2. It has exactly r infinite elementary divisors, as strong linearization preserves them.

Apply Lemma 2 with ℓ=r. The resulting arbitrarily close symmetric pencils have normal rank R, balanced common minimal index list of length m with sum A, exactly r simple infinite divisors, and number of distinct simple finite divisors

    R−2A−r = nd+r−2a−md−r = rd−2a.                          (5)

The established local odd-grade reduction [S, Theorem 5.2] sends every such arbitrarily small symmetric pencil perturbation, by a constant congruence, to the strong linearization F_{Q^+} of a symmetric grade-D polynomial Q^+ arbitrarily close to P^+. Consequently Q^+ has true normal rank r, the same finite/infinite elementary divisors as the approximating pencil, and minimal indices obtained by subtracting d/2. Because the balanced list with sum A is the balanced list with sum a plus d/2 in every position, its minimal indices are precisely E_a, all nonnegative.

We now verify that the perturbation is in the original even-grade coefficient space, not merely a nearby odd-grade polynomial. Write Q^+(λ)=∑_{i=0}^{D} λ^i B_i. Its reversal at zero equals B_D. The local Smith form at zero has exactly r nonzero diagonal invariant factors (normal rank r); each of them is divisible by λ because there are exactly r infinite elementary divisors. Evaluating at zero therefore gives rank rev_D Q^+(0)=0. Thus B_D=0 exactly, not approximately. We can read Q^+ as a grade-d polynomial Q. In passing back down from grade D to d, each of its r infinity exponents decreases by one, by the same reversal identity. Since the r exponents at odd grade were all exactly one, at even grade there are no infinite elementary divisors. Its finite eigenvalues and minimal indices are unchanged, so by (5) Q belongs to B_a. Its grade-d coefficients converge to those of P.

This establishes the stronger inclusion

    rank-r P with summed right indices a belongs to closure(B_a).   (6)

For lower-rank P, say normal rank r_0<r, it remains only to approximate by rank-r symmetric polynomials at grade≤d. Choose a finite λ_0 with rank P(λ_0)=r_0. Over C, any symmetric matrix of rank r_0 is congruent to diag(I_{r_0},0); choose the corresponding fixed change of basis. In that basis add a symmetric constant diagonal matrix E supported on r−r_0 coordinates of the zero block and equal to identity there. Put the addition back by inverse congruence, and form P_t=P+tE for t→0 through nonzero complex numbers. At λ_0 its rank is exactly r, whereas for all λ its rank is at most rank P(λ)+rank E≤r_0+(r−r_0)=r. It preserves both symmetry and the grade bound. Therefore these P_t have normal rank r and approach P. This elementary constant-rank augmentation is the symmetric analogue of the explicit [K, Lemma 4.1] argument for lower-rank skew pencils.

Each P_t belongs to some closure(B_a) by (6), and their union is finite, hence closed. Thus P itself belongs to that union. Conversely each closure is contained in the closed rank-bounded symmetric coefficient space. This proves the exact equality (2).

## 6. Simple symmetric rank-drop roots persist locally

It remains to show that the bundles are genuinely distinct generic open strata rather than just a redundant list of sets with closures covering the rank-bounded space. The key is a local parity fact concerning rank-one symmetric Schur complements. It also directly explains why simple eigenvalues in the symmetric problem behave differently from arbitrary eigenvalues of unstructured singular pencils.

**Lemma 3 (persistence of a simple rank drop).** Let P be a complex symmetric matrix polynomial of normal rank r, and λ_0 a finite eigenvalue with exactly one elementary divisor λ−λ_0 of degree one, all other local nonzero Smith factors units. Then for every sufficiently close symmetric coefficient polynomial Q of normal rank r, there is precisely one simple rank-drop eigenvalue in a sufficiently small disk about λ_0. In particular at least one finite simple elementary divisor persists there. The same statement holds for analytic matrix families when Q is uniformly close on a compact disk and normal rank is fixed.

**Proof.** At λ_0 rank P=r−1. There is an invertible principal submatrix of order r−1. For a complex symmetric matrix of rank t, one can factor it as V V^T with V full column rank t by complex bilinear-form congruence; selecting t independent rows of V gives a principal minor det(V_S)^2≠0. This proves the principal-minor assertion including the complex setting. For r=1 take the empty leading block. Permute coordinates, and write the partition P(λ)=[[A(λ),B(λ)],[B(λ)^T,C(λ)]] with A an (r−1) by (r−1) principal block invertible at λ_0, and hence on some closed disk centered there. Its Schur complement

    S(λ)=C(λ)−B(λ)^T A(λ)^{-1} B(λ)

is analytic, symmetric, and rank at most one identically, because nrank P=r and the block elimination is invertible on that disk. All S entries vanish at λ_0 since rank P(λ_0)=r−1. The local Smith exponents of this Schur block comprise a single nonzero factor of order exactly one at λ_0, because the original invertible leading block contributes only unit factors. Equivalently at least one entry of S has a simple zero (the minimum order of its entries is the order of its first nonzero invariant factor). If such an entry is off diagonal, the rank-one symmetry identity S_{ij}²=S_{ii}S_{jj} implies both indicated diagonal entries vanish with order one: their orders are each at least one and sum to two. Thus some diagonal entry, after relabeling S_{11}, has a simple zero at λ_0.

Shrink the disk so that S_{11} has exactly that one zero in its interior and none on its boundary, and A remains invertible throughout the disk. For every sufficiently close Q the corresponding principal block remains invertible on the disk, and the Schur complement S_Q is analytic, symmetric, of rank at most one, and uniformly close to S. This follows from coefficient convergence and uniform inverse bounds on the fixed compact disk. Rouché's theorem applied to the single diagonal S_{Q,11} gives exactly one zero λ_Q in the disk, counted with multiplicity, hence simple.

At λ_Q all the entries of S_Q vanish. Indeed the identity S_{Q,1i}²=S_{Q,11}S_{Q,ii}, valid identically from symmetry and rank≤1, first implies S_{Q,1i}(λ_Q)=0. The square on the left vanishes to order at least two, whereas S_{Q,11} has order one, forcing S_{Q,ii} to vanish at λ_Q. If S_{Q,1i} vanishes identically then the same conclusion follows identically for S_{Q,ii}, since S_{Q,11} is not identically zero. All off-diagonal entries then vanish by the identities S_{Q,ij}²=S_{Q,ii}S_{Q,jj} at λ_Q. Thus the Schur complement has rank zero at λ_Q; moreover its entry S_{Q,11} has order exactly one, so it has exactly one simple nonzero Smith factor there (normal rank one). Every other point of the disk has S_{Q,11}≠0, hence Schur rank one and no rank-drop eigenvalue. The leading block is still invertible throughout. This proves the complete local assertion. ∎

The symmetry identity is essential: for an arbitrary rank-one analytic rectangular or nonsymmetric block a simple entry zero need not cause all entries to vanish. No such persistence assumption is made for multiple elementary divisors.

## 7. Relative openness, nonredundancy and exact genericity

Fix P∈B_a. In a sufficiently small neighborhood inside POL^s_{d,n,r}, every Q has normal rank exactly r: some r by r minor of P is nonzero at a fixed finite evaluation, remaining so near P. All nearby Q consequently have exactly m right minimal indices, hence also m left minimal indices by symmetry. Write a_Q for their common sum.

The polynomial-kernel dimension formula (4) applies now to degree-d matrices Q. By (1) every individual right minimal index is at most rd/2. Choose an integer L≥rd, so all indices of every rank-r Q are ≤L. Its polynomial nullspace dimension at degree L is then exactly m(L+1)−a_Q. Upper semicontinuity of this dimension at P, again by the finite coefficient convolution matrix, gives for sufficiently nearby Q

    m(L+1)−a_Q ≤ m(L+1)−a,
    hence a_Q≥a.                                               (7)

There are precisely rd−2a distinct finite eigenvalues of P and every one is a single simple rank drop. Choose pairwise disjoint disks as in Lemma 3 around them. There are finitely many, so the asserted neighborhoods and principal blocks can be enforced simultaneously for all nearby Q. Each disk then contains one simple finite eigenvalue of Q. Thus its total sum of elementary divisor degrees is at least rd−2a. Using (1) for Q with grade d gives

    rd−2a_Q ≥ rd−2a,
    hence a_Q≤a.                                               (8)

If P has no finite eigenvalues (a=rd/2), this same inequality follows directly from the nonnegative total degree in (1). Equations (7)–(8) force a_Q=a. They also force the complete regular part of Q: all rd−2a available degrees are accounted for by the distinct simple divisors inside those disjoint disks, no additional finite elementary divisors and no infinite ones.

It remains to verify the individual minimal indices near P, not merely their sum. Write a=mw+s as before. For P, polynomial nullspace dimension at degree w−1 is zero, so by semicontinuity the same is true nearby, forcing every right index ≥w (when w=0 this is automatic). At degree w its dimension is m−s; upper semicontinuity gives at most m−s for Q. With every right index ≥w, that dimension counts exactly how many indices equal w. Conversely since their total is a=mw+s, there can be at most s indices strictly above w (each contributes at least one to the excess). Thus at least m−s indices equal w. Equality follows, and every one of the remaining s indices equals w+1. This proves the exact list E_a; the left list follows by symmetry. All conditions for B_a hold in a relative neighborhood of P. Hence B_a is relatively open in POL^s_{d,n,r}.

For any a'≠a the bundles B_a and B_{a'} are disjoint, since the sum of minimal indices is different. Relative openness just proved implies B_a∩closure(B_{a'})=∅: a neighborhood entirely contained in B_a contains no B_{a'} polynomials. Thus none of the closures in (2) can be omitted. Their union of interiors B_a is dense by (2) (for a finite union the closure of the union is exactly the union of closures) and relatively open. Any complete-eigenstructure bundle other than the stated ones is contained in the complement of this dense open set and cannot itself have any nonempty relative open subset of the rank-bounded space, which is the precise generic classification. This completes the proof of Theorem 1.

For illustration at n=3,d=2,r=2, m=1, the three bundles have right and left minimal index respectively 0,1,2 and finite simple eigenvalue counts respectively 4,2,0, with no infinity. At n=5,d=4,r=3, m=2, there are seven bundles a=0,...,6, with balanced lists (0,0),(0,1),(1,1),(1,2),(2,2),(2,3),(3,3) and respective simple finite eigenvalue counts 12,10,8,6,4,2,0.

## 8. References and priority scope

[S] Fernando De Terán, Andrii Dmytryshyn and Froilán M. Dopico, *Generic symmetric matrix polynomials with bounded rank and fixed odd grade*, SIAM Journal on Matrix Analysis and Applications (2020), DOI 10.1137/19M1294964; arXiv:1911.01408, directly read https://arxiv.org/pdf/1911.01408 . Actual Theorem 5.1 gives the odd-grade symmetric strong-linearization minimal-index shift; Theorem 5.2 gives local arbitrary symmetric-pencil perturbation reduction. Its Theorem 2.1 provides canonical pencil blocks; its Section 3 recalls index sum and dual minimal bases; Section 4 provides simple elementary-divisor existence for any grade. Its full generic classification and openness theorems concern odd grade only, explicitly credited. The earlier symmetric pencil generic theorem is De Terán, Dmytryshyn and Dopico, *Generic symmetric matrix pencils with bounded rank*, arXiv:1808.03118, https://arxiv.org/abs/1808.03118.

[IS] Fernando De Terán, Froilán M. Dopico and D. Steven Mackey, *Spectral equivalence of matrix polynomials and the Index Sum Theorem*, Linear Algebra and its Applications 459 (2014), 264–333. Theorem 6.5 is cited explicitly as the standard index-sum identity in [S, Theorem 4.1].

[K] Fernando De Terán, Andrii Dmytryshyn and Froilán M. Dopico, *Even grade generic skew-symmetric matrix polynomials with bounded rank*, Linear Algebra and its Applications 702 (2024), 218–239, DOI 10.1016/j.laa.2024.07.024; actual primary PDF https://gauss.uc3m.es/fdopico/papers/laa2023-2.pdf . Their Table 1 and Section 6 distinguish the even-grade symmetric problem. Their Section 3 and Theorem 4.3 explicitly use grade raising by a zero highest coefficient, tracking the added infinite divisors, and odd-grade structured linearization; we credit this exact technique rather than claiming it as new. Their proof is for skew symmetry and its single generic bundle. We resolve the symmetric case by explicit infinity-preserving regular pencil splitting, grouped singular balancing and the local odd reduction, then prove distinct-bundle openness by the simple symmetric rank-one Schur persistence argument.

[NLA] Alex Townsend, *Open Problems in Numerical Linear Algebra*, SP-35 — Generic eigenstructure of singular symmetric polynomials, actual canonical statement https://raw.githubusercontent.com/ajt60gaibb/OpenProblemsInNLA/main/eigenvalues-and-inverse-problems/SP-35/README.md . Its last literature check is December 30, 2026; it explicitly asks for all generic eigenstructures at fixed even grade and rank bound. The theorem proves the requested full eigenstructure bundle list with closure cover, nonemptiness, relative openness and nonredundancy.

Standard matrix polynomial Smith and index-sum theory, Kronecker and symmetric congruence canonical forms, dual minimal bases, discriminant density, root continuity and Rouché's theorem are credited as known. We do not claim a new general symmetric orbit closure classification or irreducible-component statement, nor the first odd-grade or skew-even theorem. Final prior screen: direct current primary literature and full public registry WRS 14,045 / AIRR 5,356 at 06:48 UTC return no matching even-grade complex symmetric bounded-rank generic classification; prior odd-grade symmetric and even-grade skew-symmetric work is explicitly credited. Own complete recursive repository tree at 3c793f00056cf9c65339603d5c81a5de93174453, independently refreshed by director at 4b3a09d, has no matching earlier result. Independent comb, prior and director cold audits all HARD: exact rectangular singular balancing, finite and reversed infinity perturbation, zero-top pullback via rank and simple infinity, rank augmentation, analytic symmetric rank-one root persistence, relative openness and distinct bundle nonredundancy. Audits apply to the frozen 34,035-byte mathematical proof; no mathematical content changed in adding this receipt.