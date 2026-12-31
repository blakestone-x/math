# Resonant-pair return laws: linear strong-coupling deficit and finite-time crossover in the Aubry--André relative-coordinate model

**Abstract.** Zou's relative-coordinate reduction for two particles with quasiperiodic interaction gives a momentum-dependent Aubry--André chain. A single-exponential localization-envelope approximation predicts a quadratic strong-coupling return deficit. We show that the explicit phase ensemble has a different leading law: rare resonant adjacent pairs produce an exactly linear deficit at any fixed finite chain size. More generally, for a finite diagonal Hamiltonian with smooth parameter-dependent levels and transverse pair crossings, we obtain exact phase-averaged return-deficit coefficients, a crossover at scaled dynamical time, and a moment transition at power one half. The results are finite-dimensional and allow simultaneous disjoint pair crossings. No infinite-volume localization theorem or unqualified fixed-phase spatial-ensemble equivalence is asserted.

## 1. General finite-dimensional setting

Let $D(\phi)=\operatorname{diag}(v_1(\phi),\ldots,v_R(\phi))$ for $R\ge2$, where each $v_i$ is a real $C^2$ function on the circle $\mathbb R/(2\pi\mathbb Z)$. Let $T$ be a fixed Hermitian $R\times R$ matrix and
$$H_\lambda(\phi)=D(\phi)+\lambda T,\qquad \lambda>0.$$
Assume the set $\mathcal S$ of phase values at which some two diagonal levels coincide is finite, and at every such value:
- each equal-level class has at most two members (several distinct pairs may coincide at the same phase at distinct energies);
- every pair crossing is transverse: if $v_i(\phi_*)=v_j(\phi_*)$ with $i\ne j$, then $a_{ij,\phi_*}=v_i'(\phi_*)-v_j'(\phi_*)\ne0$.

Let $\rho(\phi)$ be a continuous probability density on the phase circle, and let $w_1,\ldots,w_R\ge0$ sum to one. Define the instantaneous return probability and its long-time Cesàro value for a coordinate start $e_i$:
$$P_i(t;\lambda,\phi)=|\langle e_i,e^{-itH_\lambda(\phi)}e_i\rangle|^2,\qquad Q_i(\lambda,\phi)=\lim_{U\to\infty}\frac1U\int_0^U P_i(t;\lambda,\phi)dt.$$
The Cesàro limit exists for every finite Hermitian matrix, with $Q_i=\sum_\omega\langle e_i,\Pi_\omega e_i\rangle^2$ where $\Pi_\omega$ is projection onto the eigenspace of the distinct eigenvalue $\omega$; this includes possible degeneracies. It reduces to $\sum_a|\psi_a(i)|^4$ for a simple spectrum. Write $D_i=1-Q_i$ for the long-time defect. Expectations below mean the weighted average of $i$ and the phase integral against $\rho(\phi)d\phi$.

For a crossing $(i,j,\phi_*)$ with $i<j$, put $h_{ij}=|T_{ij}|$, $a=a_{ij,\phi_*}$, and define the nonnegative local profile
$$g_{ij,\phi_*}(u)=\frac{2h_{ij}^2}{a^2u^2+4h_{ij}^2},\qquad u\in\mathbb R.$$
When $h_{ij}=0$ set the profile identically zero (including at $u=0$).

**Theorem 1 (static return laws).** With sums over all crossing pairs at all $\phi_*$, one has
$$\lim_{\lambda\downarrow0}\frac{1-\mathbb E Q_i}{\lambda}
=\sum_{(i,j,\phi_*)}(w_i+w_j)\rho(\phi_*)\frac{\pi h_{ij}}{|a_{ij,\phi_*}|}. \tag{1}$$
More generally for $p>1/2$,
$$\lim_{\lambda\downarrow0}\frac{\mathbb E D_i^p}{\lambda}
=\frac{2^{1-p}\sqrt\pi\,\Gamma(p-1/2)}{\Gamma(p)}
\sum_{(i,j,\phi_*)}(w_i+w_j)\rho(\phi_*)\frac{h_{ij}}{|a_{ij,\phi_*}|}. \tag{2}$$
For the borderline power,
$$\lim_{\lambda\downarrow0}\frac{\mathbb E\sqrt{D_i}}{\lambda\log(1/\lambda)}
=2\sqrt2\sum_{(i,j,\phi_*)}(w_i+w_j)\rho(\phi_*)\frac{h_{ij}}{|a_{ij,\phi_*}|}. \tag{3}$$
For $0<p<1/2$ the limit is instead
$$\lim_{\lambda\downarrow0}\frac{\mathbb E D_i^p}{\lambda^{2p}}
=\sum_iw_i\int_0^{2\pi}\rho(\phi)\left(2\sum_{j\ne i}\frac{|T_{ji}|^2}{(v_i(\phi)-v_j(\phi))^2}\right)^p d\phi. \tag{4}$$
The integral is interpreted away from the finitely many crossing phases; it is finite by transversality. These formulas give limits including the case of a zero coefficient. In addition for any fixed $z\in(0,1/2)$,
$$\lim_{\lambda\downarrow0}\frac{\mathbb P(D_i>z)}\lambda
=2\sqrt{2/z-4}\sum_{(i,j,\phi_*)}(w_i+w_j)\rho(\phi_*)\frac{h_{ij}}{|a_{ij,\phi_*}|}. \tag{5}$$
For thresholds $z>1/2$ the limit is zero. The rare resonant phases thus give a precise fixed-threshold tail in addition to the moment transition.

**Theorem 2 (scaled observation time).** Define the universal function
$$F(s)=\int_{\mathbb R}\frac{\sin^2(s\sqrt{1+x^2})}{1+x^2}\,dx,\quad s\ge0.$$
For every fixed $s\ge0$,
$$\lim_{\lambda\downarrow0}\frac{1-\mathbb E P_i(s/\lambda;\lambda,\phi)}\lambda
=\sum_{(i,j,\phi_*)}(w_i+w_j)\rho(\phi_*)\frac{2h_{ij}}{|a_{ij,\phi_*}|}F(sh_{ij}). \tag{6}$$
For the averaged finite observation window $(\lambda/s)\int_0^{s/\lambda}P_i(t)dt$ with $s>0$, replace $F(sh)$ on the right by $(1/s)\int_0^sF(uh)du$. The function satisfies
$$F(s)\sim\pi s\quad(s\downarrow0),\qquad F(s)\to\pi/2\quad(s\to\infty). \tag{7}$$
Thus the scaled-time result converges to the static coefficient (1) at large scaled observation time. There is no approximation of eigenvectors by exponential localization envelopes in these formulas.

## 2. Perturbative bounds away from crossings

Let $\gamma(\phi)=\min_{i\ne j}|v_i(\phi)-v_j(\phi)|$ at noncrossing phases. By compactness, the finite number of transverse crossing zeros and the mean-value theorem, there is a constant $c>0$ such that $\gamma(\phi)\ge c\operatorname{dist}(\phi,\mathcal S)$ in disjoint sufficiently small crossing neighborhoods, and a strictly positive lower bound outside those neighborhoods. When $\mathcal S$ is empty simply use a positive global gap.

For $\lambda\|T\|\le\gamma/4$, Weyl's eigenvalue bound identifies a unique perturbed eigenvalue $\omega_i$ within $\lambda\|T\|$ of $v_i$. Let $u_i$ be its unit eigenvector, phased so its $i$th coordinate is nonnegative. Projecting the eigenvalue equation off $e_i$ and using the complementary diagonal inverse gives
$$\|(I-e_ie_i^*)u_i\|\le C\lambda/\gamma.$$
For example $(D_{\perp}-\omega_i)^{-1}$ has norm at most $4/(3\gamma)$, and the right-hand side off-projected interaction has norm at most $\lambda\|T\|$. Therefore $|u_i(i)|^2\ge1-C(\lambda/\gamma)^2$. The return amplitude is a convex combination of the eigenvalue phases with weights $|u_a(i)|^2$, so its modulus is at least $2|u_i(i)|^2-1$ if this is positive. The same eigenweight gives a lower bound $Q_i\ge|u_i(i)|^4$ for the time average. Enlarging a finite constant to cover the region $\lambda\|T\|>\gamma/4$ where defects are trivially at most one, we obtain uniformly for every time $t$,
$$0\le1-P_i(t;\lambda,\phi),\ D_i(\lambda,\phi)\le
\min\{1,C\lambda^2/\gamma(\phi)^2\}. \tag{8}$$

We also need a more precise off-crossing expansion. In the same regime, the off-coordinate eigenvector equation, replacement of $\omega_i$ by $v_i$, and $u_i=e_i+O(\lambda/\gamma)$ give
$$(I-e_ie_i^*)u_i=-\lambda(D_\perp-v_i)^{-1}(I-e_ie_i^*)Te_i+O((\lambda/\gamma)^2).$$
Here the constants depend only on the fixed matrix $T$: the diagonal resolvent identity contributes $O(\lambda/\gamma^2)$ multiplied by $\lambda$, and the deviation of $u_i$ from $e_i$ contributes $O(\lambda/\gamma)$ multiplied by $\lambda/\gamma$. Squaring gives
$$1-|u_i(i)|^2=\lambda^2\sum_{j\ne i}\frac{|T_{ji}|^2}{(v_i-v_j)^2}+O((\lambda/\gamma)^3),$$
since the leading vector has norm $O(\lambda/\gamma)$. The other spectral weights sum to $1-|u_i(i)|^2$, so their squared sum is at most its square. This proves
$$D_i=2\lambda^2\sum_{j\ne i}\frac{|T_{ji}|^2}{(v_i-v_j)^2}+O((\lambda/\gamma)^3), \tag{9}$$
uniformly on $\lambda\|T\|\le\gamma/4$ after adjusting constants. This justifies the ordinary fixed-phase quadratic perturbation, but its coefficient need not be phase integrable.

## 3. Crossing scale and local profiles

Fix one crossing phase $\phi_*$. On the scale $\phi=\phi_*+\lambda u$ for fixed $u\in\mathbb R$,
$$H_\lambda(\phi)=D(\phi_*)+\lambda[uD'(\phi_*)+T]+o(\lambda).$$
The distinct equal-level classes of $D(\phi_*)$ are separated from each other by fixed positive gaps. In a two-dimensional class $(i,j)$ the first-order effective matrix in the coordinate basis is
$$K_{ij}(u)=
\begin{pmatrix}
uv_i'(\phi_*)+T_{ii}&T_{ij}\\
T_{ji}&uv_j'(\phi_*)+T_{jj}
\end{pmatrix}. \tag{10}$$
Here is a brief direct justification of this degenerate perturbation reduction. Eigenvalues near the class are within $O(\lambda)$ of the common unperturbed energy by Weyl. Projecting their eigenvector equations off the class and using the fixed complementary gap gives a complementary norm $O(\lambda)$. Project the equation back to the class, subtract the common energy and divide by $\lambda$; the resulting eigenvalue/eigenvector subsequential limits solve the finite-dimensional eigenproblem for (10). If (10) has simple eigenvalues, uniqueness of the two orthogonal eigenspaces identifies the limits of the perturbed one-dimensional projections and first-order shifts. This argument also works for singleton classes. In a pair the first-order eigenvalues are simple unless $h_{ij}=0$ and $au+T_{ii}-T_{jj}=0$, at most one value of $u$. There are only finitely many pairs, so exceptions form a null set in $u$.

For a pair write $b=T_{ii}-T_{jj}$ and $h=h_{ij}$. The standard $2\times2$ formula (obtained by diagonalizing (10), or squaring its traceless part) gives in the crossing limit for either endpoint
$$D_i(\lambda,\phi_*+\lambda u)\longrightarrow
\frac{2h^2}{(au+b)^2+4h^2},\tag{11}$$
with zero when $h=0$ at nonexceptional $u$. For a singleton the defect limit is zero. Shifts of eigenvalues are equally controlled for the scaled time $t=s/\lambda$: the common unperturbed energy contributes an overall phase to the two-class return amplitude and cancels in its modulus; other classes have vanishing spectral weights at the initial coordinate. The first-order eigenvalue gaps and weights therefore give
$$1-P_i(s/\lambda;\lambda,\phi_*+\lambda u)\longrightarrow
\frac{4h^2}{(au+b)^2+4h^2}\sin^2\left(\frac s2\sqrt{(au+b)^2+4h^2}\right), \tag{12}$$
again zero when $h=0$ and for singleton starts. These limits hold for almost every fixed $u$ even if multiple disjoint pairs occur at the same $\phi_*$ but at different energies.

## 4. Integrating the resonant contribution

Take disjoint crossing neighborhoods, one around each $\phi_*$. Outside them the uniform defect bound (8) is $O(\lambda^2)$ for both static and instantaneous returns. Within a neighborhood set $\phi=\phi_*+\lambda u$ and extend the scaled integrands by zero outside that neighborhood. Bound (8) and transversality give the common dominating function $\min\{1,C/u^2\}$ independent of $\lambda$ and $t$. With a continuous phase density this is integrable, and for powers $p>1/2$ its $p$th power is integrable as well. Dominated convergence using (11) gives a separate pair contribution for each coordinate start participating in a crossing. The diagonal shift $b$ disappears on integrating in $u$ over the full real line. For $h>0$,
$$\int_{\mathbb R}\left(\frac{2h^2}{(au+b)^2+4h^2}\right)^pdu
=\frac{2^{1-p}h}{|a|}\int_{\mathbb R}(1+x^2)^{-p}dx
=\frac{2^{1-p}h}{|a|}\frac{\sqrt\pi\Gamma(p-1/2)}{\Gamma(p)}.$$
The contributions of the two endpoints sum with weights $w_i+w_j$. Outside the crossing neighborhoods, the contribution after division by $\lambda$ is $O(\lambda^{2p-1})\to0$. This proves (2), including (1) at $p=1$.

For (5), the indicator of defect exceeding a fixed $z>0$ is bounded by $\min(1,C/(zu^2))$ in the same scaled region and vanishes outside crossing neighborhoods for small $\lambda$. The level sets where (11) equals $z\in(0,1/2)$ have Lebesgue measure zero. For each coupled pair the length of the $u$-set on which (11) exceeds $z$ is $(2h/|a|)\sqrt{2/z-4}$, including its shift $b$ which does not change the length. For $z>1/2$ the set is empty. Dominated convergence gives (5).

For $0<p<1/2$, bound (8) gives $(D_i/\lambda^2)^p\le C \gamma(\phi)^{-2p}$, integrable by transversality. Apply the fixed-phase expansion (9) almost everywhere and dominated convergence to obtain (4).

For the borderline $p=1/2$ fix one crossing at $\phi_*$ and a coordinate start $i$. Write $q=\phi-\phi_*$. In that neighborhood and for $|q|\gg\lambda$, (9) implies
$$\frac{|q|^2D_i}{\lambda^2}
=2|q|^2\sum_{j\ne i}\frac{|T_{ji}|^2}{(v_i-v_j)^2}+O(\lambda/|q|),$$
using $\gamma\ge c|q|$. As $q\to0$ the displayed sum after multiplication by $|q|^2$ converges to $h^2/a^2$ if $i$ participates in a crossing pair with other endpoint $j$, and zero if $i$ is a singleton. A pair with $h=0$ likewise contributes zero. Hence on an intermediate annulus $K\lambda\le |q|\le\delta$ the quantity $|q|\sqrt{D_i}/\lambda$ approaches $\sqrt2 h/|a|$ uniformly in the iterated limit $K\to\infty$, $\delta\downarrow0$. Explicitly the error for its square is bounded by a function tending to zero with $\delta$ plus $C/K$, and the square root is uniformly continuous on the bounded range. Multiplying by the continuous phase density and integrating $\lambda,dq/|q|$ over the two sides of the annulus gives coefficient $2\sqrt2\rho(\phi_*)h/|a|$ after division by $\lambda\log(1/\lambda)$. The inner core $|q|<K\lambda$ contributes at most $O(K\lambda)$, negligible for fixed $K$; the outer part away from $|q|<\delta$ is $O_\delta(\lambda)$ by (8). Take $\lambda\downarrow0$, then $K\to\infty$ and $\delta\downarrow0$. Summing phases and sites proves (3).

Similarly (12) and the integrable domination prove (6), since substituting $x=(au+b)/(2h)$ produces the factor $2h/|a|$ and the integral $F(sh)$. This result includes zero contributions and $s=0$. For the finite time average the normalized phase-defect integral divided by $\lambda$ is uniformly bounded over all times by (8) and the preceding crossing decomposition, so one more dominated convergence integral over $u\in[0,s]$ yields its stated formula. Finally $F(s)\sim\pi s$ follows from $y=sx$:
$$\frac{F(s)}s=\int_{\mathbb R}\frac{\sin^2(\sqrt{s^2+y^2})}{s^2+y^2}dy\to\int_{\mathbb R}\frac{\sin^2 y}{y^2}dy=\pi.$$
Use domination by $\min(1,1/y^2)$ and the standard sinc integral (or Plancherel for an interval indicator). For large $s$, write $\sin^2=(1-\cos(2s\sqrt{1+x^2}))/2$; changing variable $v=\sqrt{1+x^2}$ in the cosine integral gives an integrable density proportional to $(v\sqrt{v^2-1})^{-1}$ on $[1,\infty)$. The Riemann--Lebesgue lemma yields $F(s)\to\pi/2$. This proves Theorem 2.

## 5. Aubry--André finite relative-coordinate chain

The source is Yun Zou, *Aubry--André critical value in the interparticle distance with quasiperiodic long-range interaction*, arXiv:2612.47736v1 (2026), actual Eq.(5)--(8), https://arxiv.org/html/2612.47736v1. At total momentum $\kappa\in[-\pi,\pi]$, the relative coordinate chain with $R$ sites has hopping $J_\kappa=2J\cos(\kappa/2)$ and diagonal $\Delta\cos(2\pi\beta i+\phi)$, $1\le i\le R$, where $J>0$, $\Delta>0$ and $\beta$ is irrational. Divide the Hamiltonian by $\Delta$ and write $\lambda=|J_\kappa|/\Delta$. The sign of the hopping does not affect these results (it can be gauged away on the open path). Take the explicit uniform phase ensemble $\rho=1/(2\pi)$, and uniform start-site average $w_i=1/R$ unless specified.

For irrational $\beta$, equal diagonal values at distinct sites occur only through the reflected-angle equality:
$$\phi_*=-\pi\beta(i+j)\pmod\pi.$$
The alternative same-angle equality would require $\beta(i-j)$ integer and is impossible. Thus at a crossing phase all coincident pairs have the same index sum (if distinct sums gave the same phase modulo $\pi$, irrationality would fail), which makes all equal-level classes disjoint pairs or singleton sites. No triple of distinct angles can have identical cosine. The magnitude of the slope difference is $2|\sin(\pi\beta(i-j))|>0$. Only adjacent pairs have nonzero $T_{ij}$ (absolute value one), with slope magnitude $a_*=2|\sin(\pi\beta)|$. There are $R-1$ adjacent pairs and each crosses at two distinct phases in a full circle. Distinct adjacent pair sums give distinct phases. All hypotheses of the general theorem hold.

Let $\bar Q_R(\lambda)$ denote the return averaged over the $R$ starting sites and the explicit uniform phase. Equation (1) becomes the exact strong-coupling law
$$1-\bar Q_R(\lambda)=\frac{R-1}{R|\sin(\pi\beta)|}\lambda+o(\lambda),\qquad \lambda\downarrow0, \tag{13}$$
for each fixed $R\ge2$ and fixed irrational $\beta$. A fixed initial site $i$ instead gives coefficient $\deg(i)/(2|\sin(\pi\beta)|)$, where $\deg(i)=1$ at the two endpoints and $2$ otherwise. This follows directly from its two phase crossings for each incident adjacency. In particular the coefficient depends on the irrational frequency through the neighboring detuning slope.

For an arbitrary fixed probability momentum preparation law $\pi(d\kappa)$ (for example $|F(\kappa)|^2d\kappa/(2\pi)$ in the source), averaging (13) yields
$$1-\int\bar Q_R(|J_\kappa|/\Delta)\pi(d\kappa)
=\frac{R-1}{R|\sin(\pi\beta)|}\frac{\int |J_\kappa|\pi(d\kappa)}\Delta+o(\Delta^{-1}). \tag{14}$$
Indeed the small-$\lambda$ ratio in (13) is uniformly close to its limit over $0<\lambda\le2J/\Delta$; the zero hopping case has $Q=1$ exactly. For uniform momentum, $\mathbb E|J_\kappa|=4J/\pi$, so the coefficient is $4J(R-1)/(\pi R|\sin(\pi\beta)|)$.

The source Eq.(8) replaces eigenstates by single exponential profiles with $q=(2J_\kappa/\Delta)^2$ and return $(1-q)(1+q^2)/(1+q)^3$. Its predicted return deficit is $4q+O(q^2)=O((J_\kappa/\Delta)^2)$. Equation (13) shows that this is not the leading asymptotic of the explicitly phase-averaged finite-chain return deficit: resonant adjacent pairs of phase width comparable to $|J_\kappa|/\Delta$ produce the larger linear coefficient. Both return probabilities tend to one; the distinction is the leading deficit. The source motivates a phase ensemble through site averaging, but a fixed finite open chain is not invariant under translation of its starting site. We therefore do not identify its fixed-phase finite site average with the explicit phase average used here. The statement also does not assert a uniform limit as $R\to\infty$ before the coupling limit.

For the finite physical observation time $t_{\rm phys}=t\ge0$, the evolution is generated by $\Delta H_\lambda$, so its time in the normalized model is $\Delta t=s/\lambda$ with $s=|J_\kappa|t$. The two phases per adjacent pair and the uniform site average in (6) give
$$\lim_{\Delta\to\infty}\Delta\left(1-\mathbb E_{i,\phi,\kappa} P_i(\Delta t;|J_\kappa|/\Delta,\phi)\right)
=\frac{2(R-1)}{\pi R|\sin(\pi\beta)|}
\int |J_\kappa| F(|J_\kappa|t)\pi(d\kappa). \tag{15}$$
Here $P_i$ uses normalized Hamiltonian time as in Section 1. The phase-averaged defect divided by $\lambda$ is bounded uniformly in all times for small $\lambda$, by (8) and the crossing decomposition, so dominated convergence permits the momentum integral even near $J_\kappa=0$. The large-$t$ limit of the right-hand side agrees with (14) times $\Delta$, and the small positive $t$ asymptotic equals $2(R-1)t\mathbb E|J_\kappa|^2/(R|\sin(\pi\beta)|)$ by (7). This is a strong-coupling-first crossover, not a Taylor expansion in time at fixed finite $\Delta$.

The moment laws (2)--(5) specialize with the same slopes and weights; in particular the phase-ensemble return defect has typical off-resonant quadratic scaling but its mean is dominated by rare order-one deficits, and the transition in its positive moment scaling occurs at power $1/2$.

## 6. Scope and antecedents

The exact separation into center-of-mass and relative coordinates and the momentum-dependent coupling are due to Zou, not new here. The local avoided-crossing $2\times2$ calculation is classical, as are ordinary nondegenerate perturbation theory and rare-resonance ideas in disordered localization. For an adjacent primary example in a distinct random-matrix setting, O. Yevtushenko and V. E. Kravtsov, *Virial expansion for almost diagonal random matrices*, J. Phys. A 36 (2003) 8265, arXiv:cond-mat/0301395, treats spectral form-factor virial coefficients from interacting levels of random matrices. Our result is a deterministic finite-dimensional phase-crossing integration theorem with exact coefficients, all static positive-defect moments, and the scaled return-time crossover. No generic first resonant-pair mechanism, infinite random-matrix virial expansion, or new almost-Mathieu localization threshold is claimed.

The primary application is Zou's finite relative-coordinate model with explicitly averaged phase, fixed irrational frequency and fixed finite relative-coordinate length. Claims about infinite-volume limits, critical coupling, experimental cavity interactions, or arbitrary near-degenerate frequency/length scalings are outside the proved scope.
