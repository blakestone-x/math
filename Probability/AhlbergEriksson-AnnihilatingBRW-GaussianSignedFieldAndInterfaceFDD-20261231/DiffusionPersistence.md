# Connection to diffusion persistence

The Gaussian interface law established in [our parent proof, Eq. (2)](https://github.com/blakestone-x/math/blob/2a4445b1a4ce0c87d075ef7c10eb7df7f178c0b0/Probability/AhlbergEriksson-AnnihilatingBRW-GaussianSignedFieldAndInterfaceFDD-20261231/paper.md) belongs exactly to the one-dimensional heat-equation persistence family of A. Dembo and S. Mukherjee, [No zero-crossings for random polynomials and the heat equation](https://arxiv.org/abs/1208.2382), Lemma 1.1 and Theorem 1.5. The heat persistence exponent is classical; the following are consequences of the interface finite-dimensional limit.

Let J(t) denote the centered Gaussian limiting interface. Its correlation at two positive times is

    Corr(J(s),J(t)) = (2√(st)/(s+t))^(1/2).

After standardization and logarithmic time, X(u)=J(e^u)/sd(J(e^u)) is stationary with unit variance and correlation

    Corr(X(u),X(v)) = sech((u−v)/2)^(1/2).

This is the α=−1/2 case of Dembo–Mukherjee's process. For any fixed r>0, the asymptotic probability that the interface is on opposite sides of the drift line at times n and rn is therefore

    (1/π) arccos[(2√r/(1+r))^(1/2)].

This follows from the bivariate Gaussian sign identity and the parent finite-dimensional convergence; zero has no limit mass. For an equal-log-time grid of spacing h dividing a window of length L, the expected number of sampled sign changes in the n→∞ limit is (L/h) arccos(sech(h/2)^(1/2))/π. Since sech(h/2)^(1/2)=1−h²/16+O(h⁴), its limit as h↓0 is L/(2√2π).

A precise sequential persistence consequence also follows. Fix T>1, let t_k=n exp(k log T/2^m), k=0,…,2^m, and let P(n,m,T) be the probability that the chosen interface is strictly to the right of its drift at all these times. Under the parent local-interface conditions (or the extra global-ordering condition for its global midpoint),

    lim_(m→∞) lim_(n→∞) P(n,m,T) = Pr(X(u)>0 for every 0≤u≤log T)
                                  = T^(−b_(−1/2)+o(1)) as T→∞,

where b_(−1/2) is Dembo–Mukherjee's established persistence exponent. To justify the first equality, for fixed m use finite-dimensional convergence and no atom at zero. The nested dyadic events decrease to nonnegativity everywhere by continuity. There is no discrepancy between nonnegativity and strict positivity up to a null event: on the compact interval x=tanh(u/2), represent X(u) as the positive factor (1−x²)^(1/4) times the real Gaussian series

    F(x) = Σ_(j≥0) √[(1/2)_j/j!] ξ_j x^j,

where ξ_j are independent standard normals. Its covariance is (1−xy)^(-1/2), so the normalized series has the displayed X covariance. The series converges almost surely uniformly on every compact subinterval of (−1,1) by summing expected absolute term bounds. Its minimum on the compact interval is ξ_0 plus a variable independent of ξ_0, hence has no atom at zero. The second equality is the classical persistence law by sign symmetry.

These limits are sequential: fixed-grid branching limit, then dense-grid limit, then large-window Gaussian persistence. They do not establish a matching lower bound for all-time persistence of the original branching interface, any growing-window limit at finite n, or process-level tightness/convergence. Strict all-time persistence of the original process, where defined, is contained in each fixed-grid persistence event and thus has the corresponding limsup upper bound for a fixed T.
