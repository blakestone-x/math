# An explicit three-state strictly positive rational spacey walk whose occupation never converges

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `b4bb0d7160d2599d75bd47c8ffd0de8bb0c1efe55fd1bb44b1b80e8fc717bcef`. No external peer review or settled priority.
Independently internally audited companion, 26 December 2026, to universal polynomial mean-field realization and deterministic convergence undecidability (14588B SHAa5f904f47dd7f5afa5cc665d9ad9f78cd99919a2dae2ff81c982c0018d212db4). This is an actual stochastic theorem, not just associated-ODE instability.

Primary A. R. Benson, D. F. Gleich and L.-H. Lim, *The Spacey Random Walk: a Stochastic Process for Higher-order Data*, SIAM Review59(2017), DOI10.1137/16M1074023, arXiv:1602.02102, https://arxiv.org/pdf/1602.02102. In §4 preprint they prove 2-state associated dynamics always converge to an equilibrium; §5 many-state source gives asymptotic pseudotrajectory and concluding PDF index21 asks convergence of occupation, suspects undecidability. We give explicit positive rational 3-state counterexample to general convergence with unique stochastic Z-eigenvector and prove the full omega-limit circle and logarithmic phase for actual random occupation. This is not an undecidability proof for stochastic process. Nonlinear urns/limit cycles and Benaïm's/Pemantle's stochastic approximation theorems are important prior and credited; no claim first nonconvergent reinforced process generally. Exact source/author and spacey walk nonconvergence/limit-cycle search, plus internal source ID, no matching later concrete positive rational tensor found; priority provisional.

## 1. Explicit tensor definition
Three-state simplex Δ_3, center c=(1/3,1/3,1/3), y=x−c, R²=|y|². On tangent plane Σy_i=0 define skew map
 J y=(y_3−y_2, y_1−y_3, y_2−y_1).
It satisfies J^T=−J and J²=−3I on tangent plane. Define cubic field
 F_i(x)=(1/24−R²)y_i+(1/144)(J y)_i,
 q_i(x)=x_i+F_i(x)/200.                                 (1)
ΣF_i=0, so Σq_i=1. On the simplex R²=Σx_j²−1/3, hence
 28800 q_i(x)=28854 x_i−18−144 x_iΣ_j x_j²+48Σ_j x_j² + x_{i+2}−x_{i+1},
with cyclic indices i+1,i+2 modulo3. This exact expression will be converted to positive degree5 Bernoulli tensor coefficients.

Let k=(k_1,k_2,k_3) be nonnegative counts with Σ k_j=5, and define integer
 B_i(k)=(28854 k_i+k_{i+2}−k_{i+1})·12−1080
 −144[(k_i)_3+Σ_{j≠i} k_i(k_j)_2]
 +144Σ_j (k_j)_2,                                      (2)
falling factorial notation as before. There are 21 such count triples. Set
 b_i(k)=B_i(k)/1728000 (=B_i(k)/(28800·5·4·3)).
The degree-five normalized Bernstein formula (derive by multinomial factorial moments) gives
 q_i(x)=Σ_{|k|=5} b_i(k) binom(5,k)x^k.                (3)
Indeed constant term −18 multiplied by60 gives −1080, linear factors k_i/5 ×60=12 k_i, cubic factor x_i x_j² gives (k_i)_3/60 for j=i and k_i(k_j)_2/60 otherwise, quadratic factor (k_j)_2/(5·4) ×60=3(k_j)_2, times48=144. These are precisely (2).

All 63 numerator coefficients B_i(k) are strictly positive, with minimum60; and Σ_i B_i(k)=1728000 for each k. To check minimum without reliance on floating point:
* if k_i=0, then term −144 times cubic expression zero, and Σ (k_j)_2≥8 (other counts sum5 and are most balanced 2,3 yielding 2+6=8). Also k_{i+2}−k_{i+1}≥−5. Thus B_i(k)≥−60−1080+1152=12>0. Exact minimum60 occurs k_i=0 and (k_{i+1},k_{i+2})=(3,2), giving −12−1080+1152=60; remaining unequal pairs yield Σ(k_j)_2≥12 and larger. 
* if k_i≥1, the negative cubic total ((k_i)_3+Σ_{j≠i}k_i(k_j)_2) is at most (5)_3=60, since these count a subset of ordered distinct draws of 3 objects among 5. Hence B_i(k)≥12(28854−5)−1080−144·60>0, much larger than60.
Σ b_i=1 follows from Σq_i=1 and linear independence of normalized degree5 Bernstein basis on simplex; equivalently check (2) by summation. To provide a tiny independently executable exact checker (integer numbers all below safe precision), use:

```python
from itertools import product
D=5
fall2=lambda a:a*(a-1)
fall3=lambda a:a*(a-1)*(a-2)
mn=10**10
for a in range(D+1):
  for b in range(D-a+1):
    k=[a,b,D-a-b]
    vals=[]
    for i in range(3):
      B=12*(28854*k[i]+k[(i+2)%3]-k[(i+1)%3])-1080-144*(fall3(k[i])+sum(k[i]*fall2(k[j]) for j in range(3) if j!=i))+144*sum(fall2(v) for v in k)
      vals.append(B)
    assert min(vals)>0 and sum(vals)==1728000
    mn=min(mn,min(vals))
assert mn==60
```

Define order-seven spacey transition tensor
 P_{i,j,k_1,k_2,k_3,k_4,k_5}=b_i(counts(k_1,…,k_5)),
independent of current state j. At every remembered tuple its output probability vector is strictly positive strictly rational and sums1. In source definition order m=7 means m−2=5 remembered draws and one current state; index i output. Frozen transition matrix M(x) has all columns q(x), so its unique stationary vector is q(x). Property B holds globally with uniform positive entry lower bound p_*=60/1728000=1/28800. The associated mean field is q(x)−x=F(x)/200 exactly.

## 2. Deterministic dynamics and eigenvector
Let a=1/24, κ=1/200, ω=1/144. ODE x'=κ[(a−R²)y+ω J y]. On tangent plane J skew, so
 (R²)'=2κ(a−R²) R²,
while angular speed in oriented orthonormal plane coordinates is κω√3, constant positive (choose orientation accordingly). Thus every initial x≠c has R²(t)→a and moves around the center indefinitely. The circle C={|x−c|²=a, Σ x_i=1} lies strictly in simplex interior because minimal squared distance center to any face is 1/6>a; proof by minimizing other two centered coordinates with sum 1/3. Since q polynomial positive, associated ODE strictly inward, remains inside simplex. Unique equilibrium c, because if F(y)=0 taking inner product y gives R²=0 or R²=a, and on R²=a nonzero then J y≠0. At c, derivative on tangent plane κ[aI+ω J] has eigenvalues κ(a±iω√3), both positive real parts. Thus c an isolated hyperbolic repeller. The attracting circle is one periodic orbit, period 2π/(κω√3).

Stochastic Z-eigenvector condition of source is x=P x^{⊗6} (order m−1=6 contractions), and because current index is independent whose x weights sum1, right side exactly q(x). Hence c is the unique stochastic Z-eigenvector. Positivity and uniqueness do not guarantee stochastic occupation convergence.

## 3. Actual stochastic update and radial convergence
Source occupation convention is w(n)=(1+counts of visits to each state through time n)/(n+3) up to an indexing shift; equivalently start with any fixed positive pseudo-counts of finite total N_0, including the source ones, and add one to selected next state each step. Let x_n normalized pseudo-count vector. Given history ℱ_n, choose next state I_{n+1} with law q(x_n): in spacey process five remembered states iid sampled from empirical occupation, and tensor independent of current state, so summing all memory tuples gives precisely (3). This is an actual urn-like Markov transition for the occupation, not a deterministic simulation. Then for deterministic step γ_n=1/(N_0+n+1),
 x_{n+1}=x_n+γ_n[κ F(x_n)+ξ_{n+1}] is to be read with F in (1) *before* the factor κ; indeed q−x=κ F and ξ=e_{I_{n+1}}−q(x_n), E(ξ|history)=0. Noise lies in tangent plane, bounded norm≤2.

Define r_n²=|x_n−c|² and V(x)=(|x−c|²−a)^2≥0. Its directional derivative along κF is
 ∇V·κF=−4κ |x−c|²(|x−c|²−a)^2=−4κ r² V.
V smooth polynomial, derivatives bounded on compact simplex; Taylor expansion of one step and conditional mean-zero noise gives
 E[V(x_{n+1})|history]≤V(x_n)−4κ γ_n r_n² V(x_n)+C γ_n².
By Robbins–Siegmund almost-supermartingale theorem (or directly add tail of CΣγ² to get a nonnegative supermartingale and sum its drift), V(x_n) converges a.s. and Σ γ_n r_n²V(x_n)<∞ a.s. Since Σγ_n=∞, r_n² bounded and increments→0, this implies r_n²→a or r_n²→0 almost surely. Detailed: if lim V=0 then r²→a. If lim V=L>0, for large n r_n² lies near one/two nonnegative roots of (r²−a)^2=L. Since increments→0 it cannot switch infinitely between separated roots; eventually near one and converges to it. If limiting root positive then γ r² V has divergent sum, contradiction, hence root0. Thus no other possibility.

Exclude convergence to c by standard nonconvergence at an unstable equilibrium for stochastic approximation, e.g. Benaïm, *Dynamics of stochastic approximation algorithms*, Séminaire de Probabilités XXXIII (1999)1–68, Theorem9.1 and associated conditions, https://www.numdam.org/item/SPS_1999__33__1_0.pdf (PDF index49), building on R. Pemantle, *Nonconvergence to unstable points in urn models and stochastic approximations*, Ann. Probab.18 (1990)698–712. Check hypotheses explicitly: work in orthonormal coordinates on the affine tangent plane; F polynomial smooth (C∞), bounded on compact simplex, local stable manifold of hyperbolic repeller is singleton (smooth); positive-real-part derivative eigenvalues as above. Step γ_n∼1/n satisfies Robbins–Monro conditions and Theorem9.1 regularity rate (α=1 suffices: γ_n^2 / tail sum of γ_i²→0). Noise bounded. Crucially for every unit tangent v, conditional variance
 E[(v·ξ)^2|history]=Σ_i q_i (v_i−v·q)^2 ≥p_* Σ_i(v_i−v·q)^2 ≥p_*,
since Σ v_i=0 and Σv_i²=1. Mean zero and |v·ξ|≤2 give
 E[(v·ξ)^+|history]=1/2 E|v·ξ| ≥p_*/4>0
uniformly, the exact omnidirectional excitation condition of Theorem9.1 near equilibrium (indeed globally). Thus P(x_n→c)=0. Consequently r_n²→a a.s.

## 4. Full limit circle and exact logarithmic rotating phase
This can be stronger than invoking invariant limit set. Choose orthonormal tangent-plane coordinates oriented so that J is √3 times positive rotation, and angular coordinate modulo2π. Almost surely eventually r_n≥√a/2, and increments of x_n bounded O(γ_n) permit selecting unique real angular increments ∆Θ_n∈(−π,π) between nearby nonzero y_n and y_{n+1} once n large. Define real lifted Θ_n by accumulating these. Local Taylor of the angle around y_n gives for all such n
 ∆Θ_n=γ_n Darg(y_n)[κ F(x_n)+ξ_{n+1}]+O(γ_n²)
      =γ_n κω√3 + γ_n Darg(y_n) ξ_{n+1}+O(γ_n²).
Radial part F derivative of angle zero; rotation part derivative exactly ω√3. Smooth local angle derivative has norm≤2/√a and Hessian uniformly bounded on annulus segment (increments small). The real branch choice does not alter derivative. To make stochastic sum rigorous despite random eventual time, insert predictable indicator of radius≥√a/2 and sufficiently large deterministic n in derivative term, define it as zero otherwise. Coefficients bounded, martingale differences square-integrable and Σγ_n² finite imply almost sure convergence of that full martingale series; beyond the random eventual annulus entrance, all terms coincide with actual increments. Taylor errors also absolutely summable. Hence there is a finite random lifted phase constant Θ_∞ such that
 Θ_n−κω√3 log n→Θ_∞   almost surely,                     (4)
since Σ_{j≤n}γ_j−log n has finite limit. The phase constant depends on branch/start but modulo2π well-defined. In particular angle keeps rotating, winding at logarithmic speed. For any target phase θ_0, choose real sequence n_k nearest to exp[(θ_0−Θ_∞+2π k)/(κω√3)] for large k; log rounding error→0. Equation(4) and radius convergence then give subsequence x_{n_k} approaching that point on C. No other limit points because radius→√a. Thus the almost-sure omega-limit set is precisely the entire circle, and probability of convergence to any point is zero. This holds from every allowed initial history for the strictly positive tensor, independent of whether deterministic initial mean field sits exactly at the unstable center.

## 5. Scope
Explicit order-seven, three states, strictly positive rational probabilities, unique stochastic Z-eigenvector, actual empirical occupation almost surely nonconvergent with exact limiting circle and logarithmic phase. No claim that order seven is minimal, or that all three-state tensors fail convergence. Source two-state result concerns deterministic associated ODE; we do not overstate it as all stochastic 2-state behavior beyond source. General reinforced-process/urn counterexamples and instability/approximation theorems are prior; the concrete tensor realization is our contribution. The separate deterministic undecidability theorem is not transferred to stochastic convergence. No historical priority or accepted external mathematical review.
