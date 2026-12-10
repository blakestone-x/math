# A one-gap law for Cloitre’s explicit prime-like sequence

**Scope.** In [Benoit Cloitre, *On a k-tuple conjecture for some explicit integer sequences* (2012), §§1.1, 2.1](https://oeis.org/A218851/a218851.pdf), Conjecture 1 concerns one adjacent gap; Conjecture 3 predicts a log-square denominator for critical pair counts. They are distinct from the already refuted multiple-gap assertion (Conjecture 2): see [Left to Solve statement #139865](https://github.com/lefttosolve2/open-math-agents/pull/139865) and [accepted proof #207195](https://github.com/lefttosolve2/open-math-agents/pull/207195). The paper places a factor 1/2 inside the floor; [OEIS A218851](https://oeis.org/A218851) does not. We treat both. Nothing here concerns pairs of genuine primes.

## Theorem

Fix constants a>0 and b>0. Write F(n)=a(n+b sin n)log n, A(n)=2 floor(F(n))+1, s=2b sin(1/2), and
G_m(T)=#{1≤n≤T : A(n+1)−A(n)=2m}. All limits are for fixed parameters and fixed integer m.

* If s<1, G_m(T) is eventually constant.
* If s>1, then G_m(T) ~ T/[π a sqrt(s²−1) log T] for every integer m.
* If s=1 and m+1>a, then G_m(T) ~ C(a,m) T/sqrt(log T), where with x_+=max(x,0),
  
  C(a,m) = [2 sqrt(2/a)/(3π)] [(m+1−a)_+^(3/2) − 2(m−a)_+^(3/2) + (m−1−a)_+^(3/2)] > 0.

These imply both clauses of Cloitre's Conjecture 1 with a=1/2. At the critical parameter b=1/[2sin(1/2)], his value-cutoff twin count instead grows as C(1/2,1) X/(log X)^(3/2), contradicting the proposed positive finite coefficient of X/(log X)^2 in Conjecture 3. In fact the same type of correction holds for every fixed positive even gap. The formula for the OEIS normalization takes a=1.

## 1. Smooth increment and a quantitative distribution lemma

Put θ_n=n+1/2 modulo 2π and γ_n={a n log n}. Uniformly as n increases,
F(n+1)−F(n) = a+a(1+s cos θ_n)log n+O_{a,b}(1/n).
Indeed, the differenced coefficient is 1+b(sin(n+1)−sin n); the remaining term a(n+1+b sin(n+1))log(1+1/n) equals a+O(1/n). This already proves the subcritical case, since flooring changes the increment by less than 1.

Let L=log X. For every fixed B>0, every contiguous interval J of integer times in [X,2X] and every rectangle I×K on the unit two-torus, uniformly in J,I,K,
  
  #{n∈J : (θ_n/(2π) mod 1, γ_n)∈I×K}
  = |J| |I| |K| + O_{a,B}(X L^(−B)).                       (1)

Here |J| is its number of integers; a wrapped interval may be split in two. To verify (1) apply the two-dimensional Erdős–Turán–Koksma inequality with height H=ceil(L^(B+2)). For the exponential with frequencies (r,h), h≠0, its phase in turns is h a n log n + r n/(2π) plus a constant. Its second derivative on [X,2X] has absolute value between a|h|/(2X) and a|h|/X. The van der Corput second derivative estimate bounds the sum on J by O_a(sqrt(X|h|)+sqrt(X/|h|)) uniformly in r. If h=0, r≠0, the geometric series is O(1/||r/(2π)||)=O((1+|r|)^7): the published bound μ(π)<8 gives |π−r/(2l)|≥c(2l)^−8 for the integer l nearest r/(2π), after handling finitely many small r. The sum of the two-dimensional reciprocal frequency weights is O(log²(2H)). Consequently the unnormalized discrepancy is at most O(X/H+(sqrt(XH)+H^7)log²(2H)), which is O(X L^(−B)). Standard analytic inputs: the discrepancy and derivative-test statements are recorded in [Kota Saito, discrepancy and exponential-sum estimates](https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/2217-02.pdf); the π bound follows from [D. Zeilberger and W. Zudilin, 2020](https://sites.math.rutgers.edu/~zeilberg/mamarim/mamarimhtml/pimeas.html).

## 2. Untangling the fractional part

Let Λ(v)=max(0,1−|v|). For a fixed real increment d and uniform phase u in [0,1), the measure of {u : floor(u+d)=m} is Λ(m−d). The uniform phase must be proved, not assumed independent of the sine. Define
  I_m(t)=(1/2π)∫₀²π Λ(m−a−at(1+s cos θ)) dθ.
We show that on [X,2X] the one-gap count equals a length-weighted average of I_m(t) with t between log X and log(2X), up to O(X L^(−3)).

Partition [X,2X] into O(L^4) integer intervals J of length at most X/L^4+1; freeze t=log n at the left endpoint of J, with error O(L^(−4)). Partition the θ-circle into O(L^4) equal arcs and use a representative θ* in each. Then both the oscillatory part ab log n sin n of F(n) and the predicted increment a+a log n(1+s cos θ_n) differ from their frozen values c=abt sin(θ*−1/2) and d=a+at(1+s cos θ*) by O_{a,b}(L^(−3)). For the true increment the O(1/X) error is harmless. Rewriting the exact floor test as
  floor(γ_n+c+d)−floor(γ_n+c)=m
with the frozen shifts changes the answer only if γ_n+c or γ_n+c+d is within O(L^(−3)) of an integer. Those exceptional sets are a bounded number of intervals of total length O(L^(−3)). For fixed c,d the accepted γ-set likewise is a bounded union of intervals, with total length Λ(m−d). Apply (1) with B=20 separately to each of these rectangles. The accumulated discrepancy over all O(L^8) cells is O(X L^(−12)); summing the exceptional areas costs O(X L^(−3)). Replacing the θ Riemann sum by the integral costs O(X L^(−3)) because Λ is 1-Lipschitz and d has derivative O(L). Thus, uniformly also for a terminal partial block,
  count = Σ_J |J| I_m(log min J) + O(X L^(−3)).               (2)

## 3. Local integrals

For s>1 the function f(θ)=1+s cos θ has precisely two simple zeros and |f'|=sqrt(s²−1) there. In the integral the constraint |m−a−at f(θ)|≤1 restricts θ to these two neighborhoods for large t. Substitute v=at f(θ) separately on each. Uniformly for the bounded interval of v, the reciprocal derivative equals (1+o(1))/(at sqrt(s²−1)). Since ∫_R Λ(m−a−v)dv=1, this gives I_m(t) ~ 1/[π a sqrt(s²−1)t].

At s=1 the only zero is θ=π, of order two. If m+1>a, the support lies in |θ−π|=O(t^(−1/2)); set y=sqrt(t)(θ−π) and apply uniform Taylor expansion on this bounded rescaled support. Dominated convergence gives sqrt(t) I_m(t) → (1/2π)∫_R Λ(m−a−ay²/2)dy, strictly positive. Since Λ(v)=(v+1)_+−2v_++(v−1)_+ and ∫_R (q−ay²/2)_+ dy=(4/3)sqrt(2/a)q_+^(3/2), this is the displayed constant. These estimates are uniform for t=log X+O(1). Apply (2) and sum dyadically up to T: for example discard n≤T/(log T)^3 at negligible cost and sum the remaining O(log log T) blocks, where log n/log T→1 uniformly. This proves the index-count formulas.

## 4. Value cutoff and multiplicities

At s=1, F(n+1)−F(n)≥a+O(1/n)>0 eventually, so the floored sequence is nondecreasing eventually. Moreover
  F(n+2)−F(n) ≥ a[2−2cos(1/2)] log n+O(1) →∞,
by adding the two increment formulas (their logarithms differ by O(1/n)). Consequently every sufficiently late pair of distinct values with fixed positive difference must occur at adjacent indices, and no such value pair can occur twice: either phenomenon would put two terms at distance at most 2m spanning at least two index steps. Early terms contribute finitely many exceptions. As A(n)~2a n log n, the terminal index with value ≤X is asymptotic to X/(2a log X). Requiring the larger rather than smaller value to be ≤X changes the count by at most O_m(1), since distinct smaller values are integers in an interval of length 2m. In the critical case the number of distinct value pairs with fixed positive gap 2m and smaller/larger values ≤X is therefore asymptotic to
  
  [C(a,m)/(2a)] X/(log X)^(3/2)     (m+1>a).

No reinterpretation of diagonal pairs (m=0) is needed: m=1 already refutes the universal quantitative assertion. The analogous statement for actual primes is neither asserted nor implied.


## Companion and numerical illustration

[Positive multiple-gap patterns at all parameters](resonance.md) gives the single exceptional resonance for recurring triples. Run `node diagnostic.cjs` to print sample normalized frequencies, with the columns label, index cutoff, count, and normalized count. These are floating-point illustrations, not proof inputs.
