# Exact universal large-deviation envelope for emitted heat in coherent fermionic conductors

Mathematical manuscript, 26 December 2026. Two independent internal cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: 0896187e17046c13171538f17f521bba565dadaf5d35628a8f338fc007f22d4e.

## 1. Source and prior gate

K. Brandner and K. Saito, *Thermodynamic bound on current fluctuations in coherent conductors*, J. Phys. A 58 (2025) 435002, DOI 10.1088/1751-8121/ae0ede, arXiv:2507.01214v1, https://arxiv.org/pdf/2507.01214, §4 p15 explicitly leaves heat and energy-current analogues of its full particle-current large-deviation inequality as a future research problem. The present theorem resolves the **heat-emitting reservoir, symmetric transmission, full long-time rate-function** version. It does not resolve their separate broken-time-reversal particle-current conjecture, arbitrary sign heat-absorbing or energy-current case, superconducting or interacting models.

Mandatory close prior: M. Acciai and N. Sobrino, *Thermodynamic uncertainty relations for heat currents in coherent conductors*, arXiv:2612.07836v1, December 4, 2026, https://arxiv.org/pdf/2612.07836, proves the sharp typical-fluctuation inequality S_Q σ/(2 k_B Q²)≥c_*≈0.932 for heat-emitting reservoirs under symmetric transmission (Eq.28), with lower bound under broken time reversal (Eq.38), and gives tightness. Their exact Fermi threshold constant and typical TUR are NOT new here. Their manuscript has no full large-deviation theorem; it directly addresses mean and noise. The new result is a sharp global normalized rate-function envelope including all rare currents and every ratio of realized current to its mean. Also credit L. Tesser and J. Splettstoesser arXiv:2607.06190v1, higher-order arbitrary-current bounds involving event-resolved costs, and Palmqvist–Tesser–Splettstoesser QST 10 035059 (2025), combined thermokinetic bounds. The present envelope uses only mean heat current and total entropy rate, with no event-activity or bandwidth parameter. Timpanaro–Guarnieri–Landi arXiv:2106.10205v4 / PRB 111 014301 (2025) rigorously proves boxcar optimal transmissions for variance at fixed mean constraints; boxcar filtering itself is prior. Brandner–Saito Eq.19–31 provide the determinant reduction/compression bound used below. Direct source-ID search in current working repo had zero matches; conventional targeted and recent author searches found the explicit 2026 noise result above but no matching full heat large-deviation envelope. Specialty archive direct access not established. Priority provisional.

## 2. Main theorem

In the normal, elastic, noninteracting Landauer–Büttiker model with finitely many reservoirs/modes at positive temperatures, let the total entropy production rate be σ>0, and consider any reservoir α with emitted mean heat current Q>0. Assume the transmission coefficients are symmetric: T_{αβ}(E)=T_{βα}(E). This holds in two-terminal transport and in reciprocal multiterminal conductors. Assume finite Q, σ and absolute first heat moment; allow extended-valued scaled cumulant generating functions outside their finite domain. The rate function is the Legendre–Fenchel transform of the Levitov–Lesovik scaled cumulant generating function (the same long-time formalism as source Eq.18–19). In particular all finite bounded-energy boxcars below have differentiable finite counting functions and the ordinary convex rate function.

Write Σ=σ/k_B, with units inverse time. Define the universal scalar function on R
  g(z) = inf_{a>0} g_a(z),
  g_a(z) = [log cosh((z+1)a)+log cosh(za)−log cosh a]/[a tanh a].       (1)
For the fluctuating heat current j and its rate function I(j), the exact bound is
  I(j) ≤ Σ G(j/Q),      G(y)=sup_{z∈R}[y z−g(z)].                      (2)
**Sharpness:** for every prescribed positive pair Q,Σ and each real j, the right side is exactly the supremum of I(j) over all such conductors with those Q,Σ, when reservoirs, temperature biases, and finite mode count are unrestricted. Already two-terminal pure-thermal full-transmission narrow boxcar families approach the supremum, with common chemical potential, possibly through a sequence depending on j. No claim that one conductor attains the entire upper envelope. This is an operational mean-heat/entropy bound independent of conductor design. In particular:
  G(1)=0,    G(−y)=G(y)+y;
  G(y)<∞ iff |y|≤2;
  G(1+u)=u²/(4c_*)+o(u²) as u→0,
where
  c_* = min_{a>0} [a(1+sech² a)/(2 tanh a)]
is precisely the previously established Acciai–Sobrino constant, not a newly discovered typical TUR. The sharp envelope can be evaluated by only nested one-dimensional extrema; no numerical approximation needed for its exact mathematical definition.

## 3. Source counting function, arbitrary heat weights

At each energy let f_β=(1+exp x_β)^{-1}, x_β=(E−μ_β)/(k_B T_β), w(E)=E−μ_α. Set p=f_α(1−f_β), q=f_β(1−f_α), Δ=p−q=f_α−f_β, A=log(p/q)=x_β−x_α. Here p,q>0 at finite energies and temperatures, and 1−p−q=f_α f_β+(1−f_α)(1−f_β)>0. The local emitted heat expectation for the αβ pair is wΔ, and the local dimensionless entropy production is AΔ≥0, strictly positive when Δ≠0. The total entropy and partial α entropy are
  Σ=(1/h_P)∫∑_{γ<β} T_{γβ}(f_γ−f_β)(x_β−x_γ)dE,
  Σ_α=(1/h_P)∫∑_{β≠α} T_{αβ} AΔ dE ≤ Σ,
as in source Eq.14–15 under coefficient symmetry; h_P is Planck's constant, not the convex minorant defined later. The mean emitted heat current is Q=(1/h_P)∫∑ T_{αβ} wΔ dE.

Use the full counting statistic of heat extracted from α. At each energy elastic scattering ensures that each extracted particle contributes the same w(E), so one simply substitutes s w(E) for the particle counting field in the energy-specific determinant of source Eq.19. The determinant reduction of Eq.20–26 is algebraic energy-by-energy and remains exact after this substitution. In their notation its logarithm is
  log det[I + ∑_{β≠α} M_{αβ} {p(e^{sw}−1)+q(e^{−sw}−1)}],
where M_{αβ}=S_{αβ}S_{αβ}† are positive semidefinite, ∑_β M_{αβ}=I in α's output mode space, and Tr M_{αβ}=T_{αβ}. Equivalently this is the compression of the block scalar positive matrix with β block
  K_{p,q}(sw)=1+p(e^{sw}−1)+q(e^{−sw}−1),
and α block 1, by the isometric adjoint of the α row-block of S. Logarithm is operator concave on positive operators; compression/Jensen gives the source Eq.30–31 trace inequality, here with each energy's weighted counting field:
  ψ(s) ≥ (1/h_P)∫∑_{β≠α} T_{αβ} log K_{p,q}(sw)dE.                (3)
The inequality includes the unit term inside log, as made explicit in source Eq.26 and 34. Since K>0 for all real finite arguments, no sign/domain issue. The center subtraction subtracts exactly sQ by the source mean Eq.11. The scalar centered integrands log K_{p,q}(sw)−swΔ are nonnegative by ordinary Jensen (K is mgf of a three-valued random variable). Thus the centered form of (3) can be integrated nonnegatively, and divergent mgf cases are interpreted as +∞. We do not differentiate an inequality twice except via its exact first-order matching and existence of derivatives.

## 4. Exact scalar lower bound for positive heat channels

For a local positive heat event mean wΔ>0, w and Δ have the same sign. If w>0 then x_α>0, f_α<1/2, f_β<f_α and both lie below 1/2. If w<0 then f_α>1/2 and f_β>f_α; exchange particle/hole roles and reverse counting sign so again the larger of the two relevant occupancies is at most 1/2. In both cases, after this change denote |Δ|=d>0, |A|=2a>0, e=2a d, q_+=|w|d>0. The actual local log mgf becomes
  log[1+d H_{a,z}],      z=s q_+/e=s |w|/(2a),
  H_{a,z} = [cosh((2z+1)a)−cosh a]/sinh a.
Indeed p/q=e^{2a}, so p=d/(1−e^{-2a}), q=d/(e^{2a}−1), and sw=2az after the sign change. The formula follows by elementary exponential algebra.

For fixed affinity 2a, the logistic gap between two occupancies both at most 1/2 is maximized when the larger is exactly 1/2: if x≥0 then f(x)−f(x+2a) is decreasing in x, since f'(x)=−1/[4 cosh²(x/2)] increases on x≥0. Thus d≤d_max=(1/2)tanh a. For arbitrary real H with 1+dH>0 the quotient log(1+dH)/d is nonincreasing in d because its derivative numerator dH/(1+dH)−log(1+dH)≤0, as follows by differentiating in dH on (−1,∞) or integrating. Here the same positivity holds up to d=d_max since it is the actual mgf at occupancies 1/2 and f(2a). Therefore
  log[1+d H_{a,z}]/(2ad) ≥ log[1+d_max H_{a,z}]/(2a d_max)
                          = g_a(z) ≥ g(z).                         (4)
The exact equality expression follows from cosh sum:
  1+d_max H = [cosh a+cosh((2z+1)a)]/(2cosh a)
             = cosh((z+1)a) cosh(za)/cosh a.
No approximation of Fermi statistics, and no restriction on the sign of counting field z.

Subtract s q_+=e z to obtain the centered local bound e[g(z)−z]. For zero/negative local emitted heat, simply retain the always nonnegative centered mgf. This sign distinction is essential; no corresponding theorem for a net heat-absorbing lead is asserted.

## 5. Global entropy-weighted convexification, overcoming heterogeneous event energies

Put b(z)=g(z)−z. Jensen gives g_a(z)≥z for every a (exact first derivative expectation at zero is one in normalized units), hence b≥0, b(0)=0. Let H=b^{**} be its lower semicontinuous convex envelope. Because the zero function is a convex minorant, 0≤H≤b, H(0)=0 and H is finite. This convexification is needed: do not assume the pointwise infimum g of convex functions is itself convex.

Use the positive-heat-channel measure dν=(1/h_P) T_{αβ}dE (summing over β), with e=AΔ>0 there. Let E_+=∫positive e dν and Q_+=∫positive q_+ dν. Then 0<E_+≤Σ_α≤Σ, Q_+≥Q>0, both finite by assumptions. Applying (4), (3) and Jensen to the probability measure e dν/E_+ gives
  ψ(s)−sQ ≥ ∫positive e H(s q_+/e) dν
           ≥ E_+ H(s Q_+/E_+)
           ≥ Σ H(s Q/Σ).                                          (5)
The last inequality is exact for both signs of s. First convexity and minimum at zero make H nondecreasing along each ray away from zero, so reduce Q_+ to Q. Then for any real c and 0<E_+≤Σ, convexity and H(0)=0 give Σ H(c/Σ)≤E_+ H(c/E_+). No need for individual affinities bounded away from zero. Jensen valid because ∫ e|s q_+/e| finite and H finite; infinite expectation only strengthens the lower bound.

Take Legendre dual; with z=sQ/Σ, (5) yields
  I(j)≤Σ sup_z[(j/Q−1)z−H(z)]
      =Σ b^*(j/Q−1)
      =Σ g^*(j/Q).
The middle identity holds exactly because H=b^{**}, hence H^*=b^* for proper b. This proves (2). A conductor-specific stronger version replaces Σ by Σ_α throughout and keeps the same G; the universal sharpness example has only two terminals and Σ_α=Σ. The result depends only on mean and entropy, rather than imposing a spectral bandwidth for the heat observable. The full LDF inequality is new candidate; using source compression and known typical positivity is credited.

## 6. Exact sharpness at each realized current, with fixed means

For each z and each finite a>0 construct actual two-terminal pure-thermal boxcars as follows. Let common μ=0, set inverse thermal energies β_c−β_h=Σ/Q exactly, choose β_h↓0 positive, and E_*=2a/(β_c−β_h)>0. At E_* the hot occupancy tends to 1/2 and cold to f(2a). Choose N ideal transmission modes, with scattering pairwise swap (symmetric unitary) inside a narrow interval around E_* and reflection outside. Boxcars with arbitrary measurable energy dependence are admissible within the source's scattering model; this is not an assertion of fabrication or exact finite-device analytic transmission. Each fixed model has bounded transmitted energies and finite mode number, so its exact CGF is N/h_P times the scalar log mgf integral. Total entropy rate equals (β_c−β_h) times mean heat by energy conservation and equal chemical potentials. For each large N choose the interval width continuously so the dimensionless entropy integral is exactly Σ: its integrand is positive and continuous at E_*, so a width O(1/N) exists by intermediate value, can be taken entirely at E>0, and tends to zero. Then Q is exactly prescribed as well.

For real s=z Σ/Q (so that sQ/Σ=z), the normalized exact boxcar CGF ψ(s)/Σ tends to g_a(z) as N→∞ and β_h→0, by continuity of the local log mgf and mean entropy density and the exact entropy normalization. This requires only finite a,z at each approximation. For any z approximate the infimum over a by finite a values; no attainment assumption. Hence for every j,
  sup_{admissible conductors with Q,Σ fixed} I(j)
   = sup_C sup_s [sj−ψ_C(s)]
   ≥ Σ sup_z [(j/Q) z−g(z)]
   = Σ G(j/Q).
Here suprema commute and the inequality follows from the explicitly constructed sequence for each z,a. Combined with (2) gives equality of the sharp suprema, also when infinite. It does not require taking Legendre transforms through a sequence by continuity, or that individual optimizing conductors work simultaneously for all fluctuations.

## 7. Envelope structure and exact typical-limit prior

For any finite z, g_a(z) has continuous extensions as a→0 and a→∞:
  g_0(z)=z(z+1),
  g_∞(z)=|z+1|+|z|−1.
These are compact-uniform in z, by Taylor near a=0 and the uniform bound |log cosh x−|x||≤log 2 near a→∞. Thus g itself is continuous as the minimum over compactified a, and obeys g(−1−z)=g(z). The latter immediately yields G(−y)=G(y)+y by substitution. Jensen g≥z and g(0)=0 yield G(1)=0.

The nontrivial range is |y|≤2. First, g(z)≤2z for z≥0 by a→∞, and symmetry handles z≤−1. This makes G(y)=∞ for |y|>2. Conversely for z→+∞ we show g(z)=2z+o(1). For any a>0,
  g_a(z) ≥ (2za−2 log 2)/(a tanh a),
using log cosh x≥|x|−log2 and log cosh a≤a. For a≥A≥1 this gives g_a(z)≥2z−2log2/(A tanh A) for all sufficiently large z. For δ≤a≤A it gives g_a(z)/z≥(2−2log2/(zδ))/tanh A>2 eventually. For 0<a<δ with δ chosen strictly below 1, split za≥M and za<M. In the first, choose M sufficiently large so (2−2log2/M)/tanh δ>2, and the same bound suffices. In the second, log cosh((z+1)a)−log cosh a≥0 and log cosh(za)≥c_M z²a², while a tanh a≤a². Hence g_a(z)≥c_M z²>2z eventually. These estimates show liminf[g(z)−2z]≥−2log2/(A tanh A), let A→∞; upper already ≤0. Symmetry gives g(z)=−2z−2+o(1) as z→−∞. Thus for |y|≤2, the expression yz−g(z) is bounded above at both tails, and continuity gives finite supremum. The endpoints are included; this is not a claim of finite rate for every individual model outside its own accessible current support.

Next prove the near-mean constant, while fully crediting current prior Acciai–Sobrino Eq.15 and 28. For a>0,
  g_a(z)−z =
  [log cosh((1+z)a)−log cosh a−za tanh a+log cosh(za)]/[a tanh a].
The first three numerator terms form a nonnegative Bregman difference. The final term is strictly positive for z≠0. As z→0, a minimizing sequence cannot tend to infinity if the ratio (g_a(z)−z)/z² remains bounded: when |z|a≤1, log cosh(za)≥c z²a² gives ratio ≥c a; when |z|a>1, log cosh(za)≥c |z|a gives ratio ≥c/|z|. Both diverge if a→∞ and z→0. Thus it suffices to Taylor-expand uniformly in a in bounded intervals including a=0. The first derivative is one, half the second derivative at zero is
  c(a)=a(1+sech² a)/(2 tanh a).
Taylor remainder is O_M(|z|³) uniformly for 0<a≤M: third derivatives of numerator are O(a³), divided by a tanh a≥c_M a². At a=0 the extension gives exactly c(0)=1. Since c(a)=1−a²/6+O(a⁴) near zero and c(a)→∞ with a, its infimum is attained at finite positive a and is the same c_*≈0.932 in Acciai–Sobrino. Hence g(z)=z+c_* z²+o(z²).

For completeness b(z)>0 for every z≠0: it is strictly positive for all finite a via the last log cosh term and nonnegative Bregman piece, and the endpoint values are b_0(z)=z²>0 and b_∞(z)=|z+1|+|z|−1−z>0 for z≠0. Compactified minimization therefore gives strict positivity. The tail asymptotics show b(z) grows linearly at both ends. For y=1+u near one, the maximizers of uz−b(z) must tend to zero, since away from zero b is uniformly positive on compacts and has linear growth in tails. More precisely compare to the local test z=u/(2c_*), and bound b(z) between (c_*±η)z² on a sufficiently small neighborhood; thus sup equals u²/(4c_*)+o(u²). This proves the written near-mean expansion. If the physical SCGF is twice differentiable at zero, (5) or equivalently the rate bound yields S_Q σ/(2 k_B Q²)≥c_*, the known prior, not a newly counted result.

## 8. What is and is not resolved

The exact sharp global convex rate envelope (2) covers every reciprocal normal fermionic conductor whose selected reservoir emits heat, including joint chemical and thermal biases, not just pure thermal conductors. The upper bound is genuinely full-distribution in the long-time rate-function sense and no longer introduces an arbitrary unit of heat per particle; its natural dimensionless variable is j/Q and inverse-time scale σ/k_B. Typical TUR is entirely credited to the December 2026 Acciai–Sobrino result. The source's broken-time-reversal particle conjecture, negative emitted mean, generic energy rather than heat currents, finite observation times, inelastic many-body physics, and actual device realizability are excluded. Two independent cold mathematical/source audits passed; no external priority or engineering claim.
