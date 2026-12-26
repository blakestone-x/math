# Polynomial binary-input oracle complexity for maximal Graver walks
Mathematical resolution of the second open question in Shmuel Onn, Circuit and Graver Walks and Linear and Integer Programming, Discrete Optimization 54 (2024), 100862, DOI10.1016/j.disopt.2024.100862, arXiv:2410.00656v1 §4. Independent internal mathematical audits passed; external review and priority remain provisional.

## 1. Source and main result
Onn Theorem1.2 gives an integer-programming oracle algorithm computing a maximal improving Graver walk in time polynomial in the bit-size of w,l,u and the numerical maximum subdeterminant Δ(A). Source §4 explicitly asks whether the dependence on Δ(A) given in unary can be replaced with polynomial dependence on binary input size, while retaining an integer programming oracle. We answer yes, with a single auxiliary IP per augmentation and no determinant dependence whatsoever. The use of an unrestricted IP oracle is fundamental and explicit; this is not a polynomial-time algorithm for arbitrary IP without an oracle, and does not solve Smale's strongly polynomial LP question or the source's other open questions.

**Theorem.** Let A∈Z^{m×n}, b∈Z^m, w,l,u∈Z^n (finite bounds l≤u), and let x^0∈Z^n be feasible for
 max{w·x: Ax=b, l≤x≤u}.
Given access to an ordinary exact bounded integer linear optimization oracle, one can compute a strictly improving maximal Graver walk from x^0 to some optimum using a number of oracle calls polynomial in the binary encoding length of all input data. More explicitly: one call finds an optimal point x*, then at most
 2n(ceil(log₂ G₀)+1)
 auxiliary calls suffice when initial gap G₀=w·(x*−x^0)>0. Each auxiliary IP has n integer variables, the original equality kernel Ay=0, coordinate bounds, nonzero inequality, and one added linear inequality with coefficients of polynomial bit length. Nonoracle arithmetic and full output size are polynomial in binary input length. If G₀=0 no augmentations are needed. No bound in terms of numerical entries, determinants or Graver basis size is invoked.

A Graver element of A is a nonzero integer kernel vector g with no nonzero distinct integer kernel vector f conformal to g, where conformal means same weak signs and |f_i|≤|g_i| coordinatewise. A maximal step in direction g from x moves to x+λg with largest feasible positive integer λ. This matches the source's notion of strictly improving feasible integer walk with maximal steps along Graver directions.

## 2. A single-oracle high-density Graver selection lemma
Let x be any feasible nonoptimal integer point, let x* be an optimal point already found by the first oracle call, and write
 h=x*−x, G=w·h∈Z_{>0}, J={i:h_i≠0}, q=|J|≥1.
Set σ_i=sign(h_i) for i∈J and D=∏_{i∈J}|h_i| (integer positive; product or least common multiple both work). For i∈J put d_i=D/|h_i|. Set σ_i=1,d_i=0 for indices outside J (their variables forced zero below). For any vector y conformal to h define the nonnegative normalized displacement
  R(y)=Σ_{i∈J}|y_i|/|h_i| = (1/D) Σ_{i∈J}d_i σ_i y_i.
It is linear on the fixed orthant and R(h)=q.

Solve the following auxiliary integer linear program by the unrestricted oracle:
 minimize Σ_i σ_i y_i
 subject to Ay=0, y∈Z^n,
   0≤σ_i y_i≤|h_i| for every i,
   Σ_i σ_i y_i≥1,
   q D (w·y) ≥ G Σ_{i∈J} d_i σ_i y_i.                           (P)
The target difference h is feasible: Ah=0, h nonzero, last inequality equality since Σ d_i σ_i h_i=qD. The finite integer box ensures minimum exists. Let g be any optimizer. Thus g is nonzero integer kernel and conformal to h, and
 w·g ≥ (G/q) R(g)>0.                                             (1)
We claim g is a Graver element, not merely an arbitrary good kernel direction. Suppose not; there is nonzero f∈ker_Z A strictly conformal to g. Then f'=g−f is also nonzero integer kernel, and both are conformal to g and h. Both satisfy the coordinate bounds and nonzero condition in (P). The last-inequality slack functional
 L(y)=qD w·y−G Σ d_i σ_i y_i
is linear, and L(f)+L(f')=L(g)≥0. At least one of L(f),L(f') must be nonnegative. That nonzero summand therefore satisfies every constraint of (P), while its objective Σσ_i f_i or Σσ_i f'_i is strictly smaller than Σσ_i g_i, because the two conformal nonzero summands have positive integer ℓ1 norms and their norms add. Contradiction to minimality. Thus g is Graver. The key new device is a single additive threshold on displacement-normalized objective density, preserved by at least one component of every conformal split. We do not compute a Graver basis or an entire conformal Graver decomposition.

## 3. Maximal step gives dimension-only progress
Define
 r=min_{i:g_i≠0} |h_i|/|g_i| ≥1,
 λ₀=floor(r)≥1.
The displacement λ₀ g is conformal to h, so x+λ₀ g lies coordinatewise between x and x*; since Ay=0, it is feasible. Let λ be the largest feasible positive integer α along g from current x in original box [l,u]. Compute explicitly
 λ=min( floor((u_i−x_i)/g_i) over g_i>0,
         floor((x_i−l_i)/(−g_i)) over g_i<0),
ignoring zero entries and empty groups. Since g nonzero this is finite; λ≥λ₀. Move x^+=x+λg. This is the required maximal improving Graver augmentation. The source sometimes defines maximality by no larger positive real multiplier giving an integer feasible point; these are equivalent, because a Graver element has gcd of entries 1 (otherwise divide by gcd to obtain smaller conformal integer kernel), so αg∈Z^n forces α∈Z by Bézout. Thus no hidden fractional extension of maximality.

Choose i achieving r. Then
 λ R(g) ≥ λ₀ |g_i|/|h_i| = floor(r)/r ≥1/2
for all r≥1. Combining (1),
 w·(x^+−x)=λ w·g ≥ G/(2q) ≥ G/(2n)>0.
Since x* optimal, new gap G^+=w·(x*−x^+)≥0, so
 G^+≤(1−1/(2n))G.                                            (2)
It is irrelevant if maximal feasible step overshoots x* on some coordinates; x^+ remains feasible and improves enough, and next h is recomputed. Thus no assumption that the whole walk remains sign-compatible with original target.

## 4. Complexity and precise termination
Get x* by one original IP oracle call. If gap zero stop (even if x≠x*, current is already optimal). Otherwise repeat (P) and maximal step. After s=2n(ceil(log₂ G₀)+1) iterations, (2) gives G_s≤G₀ exp(−s/(2n))<1, hence gap integer nonnegative is 0 before or at s. Strong monotonicity by positive gain. Equivalent bound O(n log(1+G₀)). Every step actual maximal integer multiple of Graver element.

All current x and x* have each coordinate in given finite input bounds. Thus |h_i|≤u_i−l_i, |G|≤Σ_i|w_i|(u_i−l_i). Their logarithmic sizes polynomial in original binary input. D product of nonzero integer differences has log₂ D≤Σ_{i∈J}log₂ max(1,u_i−l_i), polynomial in input length (including h=±1 case D=1). Coefficients d_i integer, and scalar products qDw_i, G d_i σ_i of polynomial bit size. Convert (P) last inequality to usual single integer linear inequality with coefficients qD w_i−G d_i σ_i. Absolute values in bounds/objective already linear on the fixed orthant. Each oracle call is standard finite-box IP with two extra inequalities and original A; if oracle requires equalities, add two nonnegative slack variables bounded by maximum absolute possible slack, of polynomial binary bit length, to convert exactly. Since every variable bounded, sign convention harmless for zero h_i. The number of original and auxiliary rows and columns remains polynomial. Oracle output g itself bounded by |h|, λ bounded by finite coordinates, x^+ remains inside original bounds, so ordinary arithmetic and full walk recording polynomial. Explicit dependence neither on Δ(A), its magnitude nor its representation is necessary.

This is a polynomial-bit oracle algorithm, not a strongly polynomial operation count independent of bit lengths—iteration count still uses log G₀. It does not implement unrestricted IP oracle in polynomial time and hence does not contradict source Proposition3.3 NP-hardness without oracle. Under special IP tractability classes, added arbitrary inequality may disrupt matrix parameters, so no broad extension to bounded determinants without treedepth or preserve-matrix oracle is claimed. Source's open question specifically permits general integer programming oracle and asks binary input-time dependence; this exactly supplies it.

## 5. Attribution and independent sanity test
Direct primary arXiv:2410.00656v1 https://arxiv.org/html/2410.00656v1, Section4 paragraph2 (displayed lines242), explicitly asks for replacement of unary Δ dependence with polynomial input bit size while retaining IP oracle. The source's Theorem1.2 proof uses a conformal circuit decomposition plus remainder of numerical norm O(n²Δ) and repeatedly extracts Graver elements, resulting in O(n²Δ log gap) calls. Source Lemma3.4 uses minimizing ℓ1 of a nonzero conformal kernel vector to locate Graver element; we credit it. Known augmentation methods use gap shrink and steepest cost per ℓ1 (e.g. De Loera–Hemmecke–Lee 2015 SIAM J Optim 25:2494–2511), credited. The new candidate ingredient is normalization by current target-difference coordinates plus an additive linear gain-density constraint, making one ℓ1-minimizing oracle sufficient and giving determinant-independent geometric reduction. No claim of originality for conformal decompositions, IP oracle, or geometric shrink template.

Conventional source title/author/oracle/binary determinant and Graver steepest ratio searches on 26 Dec 2026 found source and general augmentation literature, no direct matching polynomial binary-input Graver-walk algorithm. Internal repo exact source-ID 2410.00656, title, and author+oracle queries returned zero. Specialist archives not asserted checked, priority provisional; no external acceptance nor Lean formal proof.

Author-side exact bounded-integer enumeration sanity test: 400 seeded random instances n=2..5, m=1..2, A entries −3..3, coordinate intervals length1..5, integer weights −5..5. Seed 924713, LCG seed=(1664525 seed+1013904223) mod 2^32; choose uniform integer from ranges. Independently enumerate feasible points to obtain optimum, then enumerate each conformal target box and select minimal ℓ1 vector satisfying (P). For every chosen g enumerate every conformal kernel vector and check Graver minimality, compute actual maximal λ, check original feasibility and gain inequality 2q λ w·g≥G. Results: 400 trials, 280 nontrivial steps total, maximum4 per instance, zero failures. This is only sanity evidence; proof §§2–4 rigorous for arbitrary dimension and bit sizes.

References:
Shmuel Onn, Circuit and Graver Walks and Linear and Integer Programming, Discrete Optimization 54 (2024) 100862, doi:10.1016/j.disopt.2024.100862, arXiv:2410.00656v1, Theorem1.2, Lemma3.4, §4 open question2.
J.A. De Loera, R. Hemmecke, J. Lee, On augmentation algorithms for linear and integer-linear programming: from Edmonds–Karp to Bland and beyond, SIAM J Optim 25 (2015) 2494–2511.
S. Onn, Nonlinear Discrete Optimization, EMS (2010), conformal/Graver framework.
