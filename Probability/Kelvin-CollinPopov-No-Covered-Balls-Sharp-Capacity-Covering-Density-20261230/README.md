# Sharp covering-density and capacity asymptotics for avoiding fully visited balls on discrete tori

**Status:** internally independently audited analytic proofs (two nonauthor reviews and an additional root review of the gap/high-time theorem). External priority and peer review remain provisional.

[Manuscript](manuscript.pdf) · [Editable source](manuscript.tex) · [Verification and priority](VERIFICATION.md)

For nearest-neighbor simple random walk on the square lattice torus of side length n, a radius-b disk is fully visited if the walk has visited every lattice site in it. We study the opposite event: **no radius-b disk is fully visited anywhere**.

The result identifies the sharp leading cost of this very late event. When b→∞ and b/n→0, the minimum principal killed gap of any set of unvisited sites meeting every radius-b disk is

$
\lambda_* \sim \frac{\pi}{3\sqrt3\,b^2\log b}.
$

The coefficient combines the optimal planar circle-covering density with the logarithmic capacity of a lattice point. It is optimal over **all** hitting sets, not merely a regular grid or a triangular arrangement.

For times t≫n²(log b)², this gives the sharp probability asymptotic

$
-\log\mathbb P(\text{no fully visited radius-b disk through }t)
\sim \frac{\pi t}{3\sqrt3\,b^2\log b}.
$

The same framework works in every fixed dimension d≥3, where the sharp gap is θ_d/(v_d g_d b^d), with θ_d the periodic Euclidean ball-covering density, v_d the unit-ball volume, and g_d the infinite-lattice Green constant. The corresponding sharp probability regime is t≫n^d log b.

At finite strictly supercritical multiples of these time scales we obtain explicit positive two-sided coefficient bounds. In the precise two-dimensional source scale b=n^β, t=(4/π)θ n²log²n, θ>β², they identify the additional log n factor in the saturated exponent n^{2−2β} and give constants depending on β and θ. We do not claim a matching constant there or a result at θ=β².

## Prior and scope

The source [Collin–Popov, arXiv:2612.46298v1](https://arxiv.org/abs/2612.46298), Proposition 2.7 and Corollary 2.8, already uses killed spectral survival estimates and gives the saturated power of n. Their [Part I](https://arxiv.org/abs/2610.26640) treats independent excursions. Kershner's classical [circle covering theorem](https://doi.org/10.2307/2371320) supplies the known geometric constant; [Paquin-Lefebvre, Iyaniwura and Ward](https://doi.org/10.1017/S0956792521000164) study related continuum periodic small-trap eigenvalue expansions. Révész's [Covering problems](https://doi.org/10.1137/1138034) addresses largest covered balls on an infinite lattice.

The new claim is the uniform discrete optimization, sharp high-time probability, and scoped finite-time coefficient bounds. No exact finite optimizer, higher-dimensional covering-constant computation, source maximum-local-time conjecture or external priority guarantee is claimed.
