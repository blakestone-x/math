# Extinction time under iterated rounding: the exact gamma constant

**Theorem.** Fix any real p>0. Start with x_1=n and repeatedly round down to the nearest multiple of i^p, so x_i=i^p floor(x_(i−1)/i^p). Let a_p(n) be the first i with x_i=0, including i=1 when n=0. Then
```
a_p(n) ~ (p Γ(p/(p+1))^(p+1) n)^(1/(p+1)).
```
This proves Benoît Cloitre's all-real-power leading-term conjecture in [OEIS A082528](https://oeis.org/A082528). In particular its cubic constant is 3Γ(3/4)^4 = 6.764822981… (see the numeric replay for the digits). The quadratic specialization gives 2Γ(2/3)^3 in the same normalization. For p=1, the leading term √(π n) is classical via the inverse Tchoukaillon threshold. See [Erdős and Jabotinsky, 1958, §2](https://users.renyi.hu/~p_erdos/1958-08.pdf), [Broline and Loeb, 1995](https://arxiv.org/abs/math/9502225) and the historical discussion in [Shisheng Li](https://arxiv.org/abs/2608.17517). No novelty for p=1, or new bounded-error claim at that specialization, is asserted. Erdős and Jabotinsky already use backward rounding in successive increment phases in §§1–2; see also [Thomas Lehéricy’s phase analysis](https://math.stackexchange.com/questions/4698076/how-to-prove-this-recurrence-relation-for-generalized-rounding-up-to-pi) for a different parameter that changes the rounding rule on linear grids. Neither is being counted as a new result here.

The proof also applies beyond powers. Let w_1=1 and w_i>0 be such that
```
w_i/w_(i−1) = 1 + p/i + o(1/i),  p>0.
```
For rounding to these successive weights, let B_k be the smallest integer input that survives step k. We prove
```
B_k / (k w_k) → 1 / (p Γ(p/(p+1))^(p+1)).
```

## Exact inverse recurrence

To survive step k one needs at least one unit w_k at that step. If survival demands at least y_i units at step i, then the smallest valid multiple of w_(i−1) at the preceding step is exactly w_(i−1) times ceil((w_i/w_(i−1))y_i). This follows from floor(s)≥y_i iff s≥y_i, including equality. Hence the complete necessary and sufficient backward threshold is
```
y_k=1,   y_(i−1)=ceil((w_i/w_(i−1)) y_i),   B_k=y_1.
```
Forward rounding is monotone in the input and never increases the current value. The ratio hypothesis implies the weights tend to infinity. Thus the first-extinction time is finite, and for integer n one has a(n)>k exactly when n≥B_k.

## The backward scaling limit

Let z_k be piecewise linear through the points (i/k,y_i/k), for 1≤i≤k. Fix ε>0 and work on t∈[ε,1]. Summing logarithms of the assumed ratios shows, uniformly for t in this interval,
```
w_floor(kt)/w_k → t^p.
```
Indeed the main sum is p times the harmonic sum from floor(kt)+1 through k and the remainder is bounded by a quantity tending to zero times the same bounded harmonic sum. The weights are eventually increasing. The rounding error in original units obeys
```
0 ≤ w_(i−1)y_(i−1)−w_i y_i < w_(i−1).
```
Consequently w_i y_i ≤ w_k + Σ_(r=i)^(k−1) w_r ≤ (k+1)w_k on each fixed ε-window for all sufficiently large k. The ratio limit gives bounded z_k there. Its slopes on intervals ((i−1)/k,i/k) are −ceil((w_i/w_(i−1)−1)y_i), bounded uniformly there by the local ratio hypothesis and the bound on z_k. They are at most −1 on such a window for large k, since y_i>0. Thus subsequences have continuous uniform limits z on each interval bounded away from zero, with z(1)=0 and z(t)≥1−t. A diagonal subsequence covers all 0<t≤1.

On these intervals the arguments inside the ceiling converge uniformly to p z(t)/t. The ceiling may be discontinuous at integers, but p z(t)/t is strictly decreasing as t increases on (0,1): z is decreasing with slope in the integral sense bounded above by −1. Therefore integer ties occur at at most finitely many t on any fixed window. Dominated convergence in the integral of the piecewise slopes gives
```
z(t) = ∫_t^1 ceil(p z(s)/s) ds,   0<t≤1.
```
The convergence argument does not assume uniformly convergent slopes at ties.

## Solving the successive plateaus

Put t_0=1 and let t_j be the decreasing phase boundary where p z(t_j)/t_j=j. On the jth phase the slope is −j. With p z(t_(j−1))/t_(j−1)=j−1, the unique linear continuation until the next crossing is
```
z(t)=(j−1)t_(j−1)/p + j(t_(j−1)−t).
```
This determines the first phase too, because sufficiently close to 1 the ratio is strictly between 0 and 1. Solving at the next crossing yields
```
t_j = t_(j−1) (1−1/((p+1)j)).
```
The crossings are strict from either side, so these formulas uniquely determine the integral equation for all positive t: the product tends to zero. In particular every subsequence limit is the same, so the whole family converges uniformly on compact intervals bounded away from zero.

Put α=1/(p+1). By the gamma product and the standard gamma-ratio asymptotic,
```
t_j = Γ(j+1−α)/(Γ(1−α) Γ(j+1)) ~ j^(−α)/Γ(1−α).
```
At t_j the value in original scaled units is t_j^p z(t_j)=j t_j^(p+1)/p, tending to D=1/(p Γ(1−α)^(p+1)).

## Recovering the true initial threshold

For i=floor(t k), the original-unit rounding bound telescopes to
```
0 ≤ B_k−w_i y_i < Σ_(r=1)^(i−1) w_r.
```
Divide by k w_k. For each fixed t, the scaled middle-stage value w_i y_i/(k w_k) tends to t^p z(t). Eventual monotonicity gives an upper bound t^(p+1) for the limsup of the scaled tail error (finitely many early weights contribute o(1)). First set t=t_j and take k→∞; then let j→∞. The tail bound vanishes and the middle-stage limit tends to D. This proves the threshold result without interchanging a nonuniform small-t limit with k→∞.

For exact powers w_k=k^p we get B_k∼D k^(p+1). Monotone inversion of a(n)>k iff n≥B_k, or sandwiching with k near (1±ε)(n/D)^(1/(p+1)), proves the stated extinction-time asymptotic. Literal equality of threshold values at different k would not affect this inversion.

## Checks and scope

Run `python3 verify.py`. It reproduces the 105 listed A082528 terms and exactly checks both sides of 480 threshold boundaries for six exponents, including fractional powers by integer power comparisons (no floating-point decision of an inverse or forward rounding). It prints finite scaling checks for 24 pure-power thresholds and three perturbed grids. An independent replay also tested 2,786 boundary inequalities for integer exponents and 1,188 for fractional exponents. These checks are not inputs to the asymptotic proof.
