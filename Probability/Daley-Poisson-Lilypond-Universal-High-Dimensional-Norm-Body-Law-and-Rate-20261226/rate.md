# Quantitative universal Poisson lilypond convergence: near inverse-dimension Wasserstein and moment rate

**Verification update, 26 December 2026:** two separate independent internal mathematical audits of this exact proof passed. Original frozen source SHA256 `4376e904f433c98a0397149f7fb5c0a91517b78513645d1c7e68e00d372008ef`; editorial status/credit update only, theorem/proof unchanged. External acceptance and priority provisional.

**Source and prior update:** Daley, 2003 Oberwolfach Report 03/52, printed p.5 ([report](https://publications.mfo.de/bitstream/handle/mfo/2799/Report_03_52.pdf?isAllowed=y&sequence=1#page=5)) explicitly asks whether the standardized grain-volume limit exists as dimension grows and asks about aligned cubes. The theorem addresses that high-dimensional question, not fixed-d cube formulas. Last–Ebert arXiv:1303.2092 proves general convex-grain existence/uniqueness; Cotar–Volkov (2004), DOI10.1239/aap/1086957574 studies lilypond on a regular tree, distinct from the weighted PWIT limit. Classical BLL and growth existence credited.

December 26, 2026. Separate companion to the independently audited universal high-dimensional lilypond theorem for all centrally symmetric convex bodies, answering the large-d standardized-grain question of Daley's Oberwolfach Report 52/2003 pp.5. Same theorem scope and prior; no additional named count. This companion quantifies the convergence, using classical BLL rearrangement plus an elementary uniform small-ball estimate, the parent's capped stabilization/coupling, and the exact weighted scalar collision recursion. Not an externally verified publication. It does not assert a coefficient of the next-order expansion or rate for arbitrary asymmetric/random marks.

## Theorem

For every real r>0 and ε>0, there is finite C_{r,ε}, independent of body and dimension, so that for all d≥2 and any centrally symmetric compact convex body K⊂R^d with nonempty interior centered at zero, if U_{d,K}=|K|(2R_{d,K})^d is the actual Palm normalized volume of simultaneous-growth lilypond at unit Poisson intensity and U is the same universal scalar ODE limit as in the parent, then
  W_1(Law(U_{d,K}^r),Law(U^r)) ≤ C_{r,ε} d^{-1+ε}.
In particular
  |E U_{d,K}^r−E U^r| ≤ C_{r,ε} d^{-1+ε},
and for the covered fraction θ_{d,K},
  |2^d θ_{d,K}−C|≤C_{1,ε}d^{-1+ε}.
The mean-standardized typical grain law also satisfies
  W_1(Law(V_{d,K}/E V_{d,K}),Law(U/C))=O_ε(d^{-1+ε})
uniformly in K. Here W_1 denotes the usual infimum over couplings of expected absolute difference on the real line. No claim of a sharp O(1/d) bound (or exact next coefficient) is made.

## 1. Uniform exponential small-ball bound for all path lengths

Let B_d be unit Euclidean ball. For iid uniform X,Y in B_d, on the event both norms exceed .9 and directional inner product ≥−.1, one has
  |X+Y|²=|X|²+|Y|²+2⟨X,Y⟩≥2(.9)^2−.2>1.
The bad radial events have probability ≤2(.9)^d. The directional inner product has same law as first coordinate of a uniform sphere direction, whose density for d≥3 is proportional to (1−s²)^{(d−3)/2} on [−1,1]. Its normalizing integral is ≥2d^{-1/2}(1−1/d)^{(d−3)/2}≥c d^{-1/2}; hence probability of |s|≥.1 is bounded by C√d(.99)^{(d−3)/2}, which is ≤C'e^{-c'd}. Adjust absolute constants to cover d=2. Thus
  P(X+Y∈B_d)≤C_0 e^{-c_0 d}.                                  (1)
Moreover the density of X+Y is radially symmetric decreasing: it is |B_d∩(z+B_d)|/|B_d|², and the overlap of equal Euclidean balls decreases with intercenter distance. For example slice perpendicular to the center line and use interval overlap at each transverse coordinate. This density's integral over any translate of B_d is at most its integral over centered B_d, by layer cake (each superlevel ball's overlap is maximized at center). Conditioning on any additional independent summands, for every integer ℓ≥2,
  P(X_1+⋯+X_ℓ∈B_d)≤P(X_1+X_2∈B_d)≤C_0 e^{-c_0d}.
This uses an absolute bound independent of ℓ, not merely fixed-path concentration.

By classical BLL rearrangement (as in the parent, the ℓ+1 indicators at individual increments and their sum) and scaling of ball volume, for every symmetric convex A of positive finite volume in R^d, independent uniform W_i in A, every ℓ≥2, and any sign choices,
  P(±W_1±⋯±W_ℓ∈A)≤C_0 e^{-c_0d}.                           (2)
Signs use symmetry, and constants uniform in the size and shape of A, dimension and ℓ.

## 2. Growing horizon and finite-depth coupled process

Fix r>0, ε>0. Choose δ>0 with δ≤1/8 and δ(r+3)≤ε/2, decreasing δ if needed. For large d put
  u=d^δ, j=ceil(8u+2B log d),
where B is a fixed large positive constant to be chosen below. The factorial descending-path probability for the true spatial capped root and the PWIT capped root is ≤u^j/j!≤(eu/j)^j≤(e/8)^j; in particular it is O(d^{-B}) for large d, uniformly in K, since j≥2B log d and 2 log(8/e)>1. The threshold tree at cap u has independent Pois(u) offspring. Let Z be its depth-j total vertex count,
  E Z=∑_{i=0}^j u^i≤(j+1)u^j
for u≥1. Define deterministic M=ceil(d^B(j+1)u^j). Markov gives P(Z>M)≤d^{-B}. Further
  log M=O(j log(u+1)+B log d)=O_{B,δ}(d^δ log d)=o(d).
For the independent sphere/convex-body embedded tree, conditional on its branching shape, all edge increments in A=(u/|K|)^{1/d}K are iid uniform A and the normalized marks iid Uniform(0,u). Apply precisely the parent's sequential exploration coupling up to depth j and total size M. Every extra adjacency between a non-parent pair and every fresh proposal lying in an earlier searched ball is tested by a signed sum of at least two independent uniform increments conditional only on branching counts/genealogy. There are ≤M² pairs for either type. By (2), failure probability ≤2C_0 M²e^{-c_0d} conditional on any tree shape of size≤M. As log M=o(d), this is O(d^{-B}) (indeed exponentially small) uniformly in K. The shape truncation bound adds at most d^{-B}. Hence with failure probability O(d^{-B}), the actual capped spatial depth-j evaluation uses the same marked tree as the capped limiting PWIT depth-j evaluation; the two full capped root values agree with their own finite evaluations by the separate descending-path bounds. This construction couples finite-d spatial growth and the entire PWIT (sample unexamined descendants independently), so it is a genuine joint probability law for the full root values.

Let L=log M+(B+1)log d+1. Conditional on genealogy of size≤M, the probability any edge mark is below e^{-L} is at most M e^{-L}/u≤d^{-B-1}; this does not condition on coupling success. Combining failures, with probability at least 1−O(d^{-B}) both capped evaluations have precisely the common finite marked tree, depth j, and every mark lies in [e^{-L},u]. Every finite-tree capped value belongs to this same interval: leaf=u, candidate T_d(s,v)≥s and T(s,v)≥s, and min with cap preserves lower bound. We have
  L+log u=O_{B,δ}(d^δ log d),    j=O_{B,δ}(d^δ).
All estimates uniform over K.

## 3. Exact stability of the log collision recursion

Write a=log s, b=log v. In logarithm coordinates the candidate map is
  g_d(a,b)=a when b≥a, and a+d log(2−exp((b−a)/d)) when b<a,
  g(a,b)=max(a,2a−b).
For b<a, set z=(a−b)/d>0. Then
  0≤g(a,b)−g_d(a,b)=d[z−log(2−e^{-z})]≤d z²=(a−b)²/d,
because the bracket vanishes at z=0, and its derivative is
  1−e^{-z}/(2−e^{-z})=2(1−e^{-z})/(2−e^{-z})∈[0,2z].
For b≥a both functions agree. Also g_d as a function of b is globally 1-Lipschitz for fixed a: on b<a the derivative has absolute value e^{(b−a)/d}/(2−e^{(b−a)/d})≤1, and the other branch is constant with matching boundary values. The same 1-Lipschitz property holds for g. Taking min over candidate children and cap is 1-Lipschitz in the maximum candidate discrepancy, and the cap in log coordinates is log u. Thus on the good coupling event above, by induction from leaf value log u, the root log error between finite-d and limiting finite-tree evaluations is at most
  j(L+log u)^2/d.
Indeed at each parent the mark a is in [−L,log u], both child log values b in same interval, so the same-input map error ≤(L+log u)^2/d and the child discrepancy adds at most its magnitude. At depth j these bounds telescope. Transforming back to r-th power, on log interval [−L,log u] the derivative of e^{r b} is at most r u^r. Therefore the good event's capped power discrepancy is at most
  r u^r j(L+log u)^2/d
  =O_{r,B,δ}(d^{-1+δ(r+3)} (log d)^2).
On the bad event both capped powers lie in [0,u^r], costing at most u^r times failure probability O(d^{-B}). Hence
  E| min(u,U_{d,K})^r− min(u,U)^r |
   ≤ O_{r,B,δ}(d^{-1+δ(r+3)}(log d)^2+d^{rδ−B}).           (3)
The expectation is for the explicit coupling above, not a difference of marginal means.

## 4. Remove the cap and standardize

The parent's witness-forest lemma gives uniform bounds on E U_{d,K}^s for any finite s>0 and every d,K; the limit ODE has all moments as well. For any s>r,
  E[U_{d,K}^r−min(u,U_{d,K})^r]≤E[U_{d,K}^s] u^{r−s},
and same for U. Choose s>r+2/δ and B>rδ+2. Both tail costs and the bad event contribution in (3) are O(d^{-2}). Our choice δ(r+3)≤ε/2 gives d^{-1+δ(r+3)}(log d)^2=O_ε(d^{-1+ε}). Thus the actual coupling satisfies
  E|U_{d,K}^r−U^r|=O_{r,ε}(d^{-1+ε})
uniformly K, establishing the Wasserstein and moment conclusions. Constants for the finite set of smaller dimensions can be enlarged using the uniform moment bound. At r=1 use 2^d θ_{d,K}=E U_{d,K}; since E U=C>0 and E U_{d,K}→C uniformly, denominator bounded away from zero for large d. The same W1 coupling and elementary expectation bound
  E|U_{d,K}/E U_{d,K}−U/C|
   ≤ (E U_{d,K})^{-1} E|U_{d,K}−U|+
       E U·|(E U_{d,K})^{-1}−C^{-1}|
then gives standardized convergence rate. No separate numerical constant accuracy claim.
