# Open-cylinder MFT: exact transverse flatness at every longitudinal current

27 December 2026. Three independent internal mathematical/source audits passed. Companion to the same formal continuum model; no novelty guarantee or microscopic large-deviation claim.

## 1. Statement and model

Take d>=2, Omega=(0,1) x T^{d−1} with volume one, constant D>0, positive reservoir densities TL,TR and stationary profile r(x)=TL+(TR−TL)x. Let sigma:(0,infinity)->(0,infinity) be smooth and strictly positive. Use the normalized action E_T=(1/(2T)) integral |j+D grad rho|²/sigma(rho) and smooth positive histories with continuity, fixed reservoirs, periodic transverse directions, rho(0)=rho(T)=r, mean current Q=(q,J). No common density cap or positive floor across competitors. Define a_T(Q) as the infimum of E_T on this class.

The limits F(Q)=lim_{T->infinity} a_T(Q) exist for every Q and define a finite nonnegative convex function of Q. If sigma(u)/u->infinity as u->infinity, then
F(q,J)=F(q,0) for all q in R, J in R^{d−1}.
In particular the entire transverse current dependence of the unrestricted endpoint-constrained KMP action disappears, not just at the typical longitudinal current q0=−D r', where the value equals zero.

The same all-q conclusion holds for pure powers sigma=c u^p with p<0 if the formal class allows approaching arbitrarily small positive densities (a singular-mobility aside, not a physical claim). For 0<=p<=1, the separate mobility companion gives exact static additivity, including strict positivity whenever J!=0. We do not claim the longitudinal function F(q,0) is zero except at q0, or determine it here.

## 2. Normalizing smooth time endpoints without changing mean

For a fixed smooth admissible loop of duration L with mean Q, fix any vector B to serve as a common endpoint current. For epsilon>0 construct a smooth nondecreasing time map eta:[0,L+epsilon]->[0,L], flat near both endpoints, equal to a translation of the identity except on intervals of total length O(epsilon) near the endpoints, and with derivative uniformly bounded. Such a map can be constructed by smoothing the piecewise linear map which is zero on [0,epsilon/2], has slope one for length L, and is constant L for the remaining epsilon/2, taking convolution with a smooth nonnegative mollifier of radius epsilon/8 after extending by constants. Then its derivative is between 0 and 1, it is flat near endpoints, and it equals the original affine segment outside endpoint neighborhoods. For epsilon<L/2, the original path interior is thus traversed at unit speed except for O(epsilon) time.

Set rho_epsilon(t)=rho(eta(t)),
j_epsilon(t)=B+eta'(t)(j(eta(t))−B)+epsilon(Q−B) b_epsilon(t),
where b_epsilon is a scalar smooth nonnegative function supported strictly inside the new interval and integrating to 1, with uniformly bounded sup norm as epsilon->0. It may be chosen as a fixed bump supported near the midpoint of [0,L] for all sufficiently small epsilon. All B,Q are constant vectors in space. Therefore continuity holds exactly: div j_epsilon=eta' div j. The density remains strictly positive and fixed at reservoirs, and is flat at the time endpoints; j_epsilon=B constant near both endpoints.

Integration by substitution (including the flat ends, where eta'=0) gives total current
B(L+epsilon)+(Q−B)L+epsilon(Q−B)=Q(L+epsilon).
Thus mean is preserved exactly. The total action before division by duration converges to the original total action as epsilon->0: on the interior, shift the time coordinate and use uniform O(epsilon) current correction with densities bounded below and above, sigma bounded below on their compact range; on the O(epsilon) endpoint intervals all relevant quantities are uniformly bounded, including time-map derivative. No assumption about endpoint jets of the original loop is needed.

Call these endpoint-normalized smooth loops. We can normalize near-optimal finite-duration loops with arbitrarily small cost change and duration change.

## 3. Existence and convexity

Let F_*(Q)=inf_{L>0} a_L(Q). It is finite because the stationary density r with constant current Q is admissible at every duration and has finite bounded action per unit time. For arbitrary delta>0 choose a finite-duration loop with normalized action <=F_*(Q)+delta. Normalize its time endpoints with B=Q, paying at most another delta. For any T sufficiently large, repeat this fixed loop floor(T/L') times, where L' is its new duration, and fill the remaining interval of length <L' with stationary density r and current Q. Every join is smooth, the total mean is exactly Q, and the filler has bounded total action independent of T. Hence limsup a_T(Q)<=F_*(Q)+2delta, whereas every a_T>=F_*(Q). Let delta->0. Thus the actual limit exists and equals F_*.

For convexity, fix Q1,Q2 and 0<lambda<1, Q=lambda Q1+(1−lambda)Q2. Take two endpoint-normalized near-optimal loops of fixed durations L1,L2 with common B (say zero). For large T, let
n1=floor(lambda (T−2)/L1), n2=floor((1−lambda)(T−2)/L2).
Their total duration leaves filler length R=T−n1L1−n2L2 between 2 and 2+L1+L2. Their total integrated current differs from T Q by
H=TQ−n1L1 Q1−n2L2 Q2,
which is bounded uniformly in T since floor errors and the reserved two time units are bounded. On the filler use rho=r and j(t)=B+(H−RB)b(t/R)/R, where b is a fixed smooth nonnegative bump supported inside (0,1) with integral 1. Then integrated current is exactly H, current equals B near endpoints and remains uniformly bounded, continuity and smooth joining hold, and filler total action is O(1). Each normalized loop has exactly its own original mean. Divide by T, take T->infinity and then choose the two loops arbitrarily near their infima. This proves convexity. Endpoints lambda=0,1 are immediate.

This establishes convexification rigorously for the precise loop class; general MFT current-rate convexity/time sharing is well-known and credited. Finite dimensionality and positivity do not require any compactness or minimizer existence.

## 4. All-q transverse flatness from sublinear high-current static competitors

Fix q. The explicit high-density static profiles p_K=r+K psi² from the mobility companion (smooth symmetric psi compactly supported in (0,1), with a unit plateau) satisfy
I_K=integral sigma(p_K), I_K/K->infinity,
(1/K) integral |D(p_K'−r')|²/sigma(p_K)->0
by the argument there: sigma(u)>=C_*u on u>=min(TL,TR), and dominated convergence using derivative squared of psi. For fixed q, writing q+D p_K'=(q−q0)+D(p_K'−r'), the additional constant term contributes at most O(1) to the cost by the common positive lower bound on sigma(p_K). Consequently for any unit transverse direction e, the static cost of
j^K=(q, K e sigma(p_K)/I_K)
is o(K).

These static costs are actual upper bounds for F(q,K e), despite the required stationary time endpoints. Use density interpolation from r to p_K and back on duration-one ramps with j_x=q−theta'(H−Hbar), H primitive of p_K−r, and j_perp=(1−theta)K e+theta j^K_perp. This preserves continuity and the exact spatial mean (q,K e) at all times, with finite ramp costs at fixed K and smooth joins to the static field. Hold the static field for T−2, then send T->infinity. Thus F(q,K e)/K->0 uniformly in e (the cost estimate depends only on |e|=1).

For any J=s e, s>0, convexity gives, for K>s,
F(q,J)<=(1−s/K)F(q,0)+(s/K)F(q,K e).
Let K->infinity to get F(q,J)<=F(q,0).

For the reverse inequality, reflect all transverse coordinates y->−y and reflect the corresponding components of j. This preserves continuity, action, reservoir and loop endpoints, and changes (q,J) to (q,−J). Therefore F(q,J)=F(q,−J); convexity at the midpoint gives F(q,0)<=F(q,J). Equality follows, for every q and J including J=0.

For negative power p<0 the mobility companion uses a bounded profile p_K=(1−psi)r+psi K^{-2/|p|}, on a fixed low-density plateau. Then I_K>=C K² and sigma(p_K) has a common positive lower bound because p_K is bounded above. The entire longitudinal cost at any fixed q remains bounded by the uniformly bounded profile derivative. Thus the same static sublinear property holds and the above convexity proof applies unchanged.

## 5. Source and prior editorial correction

Exact motivating source Pérez-Espigares, Garrido and Hurtado, PRE93 040103 (2016), arXiv:1511.08373v2 https://arxiv.org/pdf/1511.08373, actual domain and empirical history action equations (2)–(5), KMP D=1/2 and sigma=rho² p.4. Our endpoint-constrained variational class is explicit. Fixed-density reservoir fluxes are allowed to vary, and no fixed total mass bound is imposed. No claim about actual microscopic rate functions or unrestricted endpoint classes is made for the all-q equality.

Standard MFT current-rate convexity and dynamical violation of additivity are prior: Bertini, De Sole, Gabrielli, Jona-Lasinio and Landim, Rev. Mod. Phys. 87, 593 (2015), arXiv:1404.6466, and their earlier current fluctuation work. **Citation correction for the previously frozen base note:** Pérez-Espigares et al. arXiv:1212.4640 concerns periodic weakly asymmetric exclusion, not periodic KMP. The relevant prior KMP ring traveling-wave article is L. Zarfaty and B. Meerson, J. Stat. Mech. 033304 (2016), DOI https://doi.org/10.1088/1742-5468/2016/03/033304. These ring results and the source's proven weak-vs-strong static comparison must be credited, not treated as displaced by this continuum open-cylinder observation. The added claim here is exact flat transverse dependence at all fixed longitudinal currents, under the explicit loop constraints and mobility growth condition. Independent internal audits passed; direct specialty archive coverage remains incomplete. No hardware claims.
