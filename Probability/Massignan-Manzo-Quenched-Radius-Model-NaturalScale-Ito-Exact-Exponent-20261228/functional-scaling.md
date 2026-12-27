# Quenched-radius natural-scale diffusion: complete functional scaling, exact critical logarithms and all-moment limits, including stable-regenerative interval speed density

Two independent internal mathematical audits passed; priority provisional. No external acceptance, hardware or biological validation claimed.

## Source, parent theorem and prior

P. Massignan, C. Manzo, J. A. Torreno-Pina, M. F. García-Parajo, M. Lewenstein, G. J. Lapeyre Jr., *Nonergodic Subdiffusion from Brownian Motion in an Inhomogeneous Medium*, PRL 112 (2014) 150603, DOI 10.1103/PhysRevLett.112.150603, arXiv:1401.6110v4 https://arxiv.org/pdf/1401.6110v4 (latest Sep22 2014). Table I PDF index1 gives unknown quenched 1D QRM exponent for region II and Outlook index3 explicitly asks both boundaries and region II. The source introduces spatial iid patch disorder and deterministic radius D^{(1−γ)/2}; does not explicitly fix a mathematical Itô/Stratonovich/Fick interface law, and simulations use gamma diffusivity. This theorem works in the bounded-D deterministic-radius natural-scale Itô model of the independently audited parent, exact 19154 bytes SHA256 94187f659c9ba343fb2d8256dac966295296f0e1aceeeaa8d44e242b975c2564, \`Massignan-Manzo-TorrenoPina-Lapeyre-QuenchedRadiusModel-NaturalScale-Ito-AllParameter-Exact-Logarithmic-EMSD-Exponent-HeavyInterval-SpeedMass-Review-20261228.md\`, not every possible source interface model.

Essential prior Fontes–Isopi–Newman (FIN), *Random walks with strongly inhomogeneous rates and singular diffusions: convergence, localization and aging in one dimension*, https://arxiv.org/pdf/math/0009098, Ann. Probab. 30 (2002) 579–604, speed-measure time-change and continuity theorem (§2), established stable atomic speed-measure trap limit. We credit that limit/mechanism explicitly; the new contribution is identification and exact normalization of the physical correlated-length model in every regime, critical logarithms, diffuse speed-density limit from stable regenerative intervals when mean physical length is infinite, and uniform exact-scale annealed moment convergence. Akimoto–Yamamoto arXiv:1605.01174 https://arxiv.org/pdf/1605.01174 §6 printed p11 (PDF index10) repeats a 1D trap exponent under source conventions and conjectures higher-dimensional correspondence; these conventions are distinct. Stable subordinator renewal/regenerative-set limits are classical (e.g. arXiv:1106.4452 studies heavy-tailed Markov renewal set convergence); marked Poisson extremes, Brownian local-time continuity are standard and not claimed new. Related Mott variable-range hopping arXiv:2010.01779 has a discontinuous stable scale function and a continuous speed measure, unlike our fixed natural scale and powered jump-interval speed density. Direct conventional searches exact QRM, renewal interval random speed measure, heavy-tail lengths and scaling, source ID and FIN yielded no matching full theorem. Live GitHub exact source 1401.6110 query returned zero before freeze; priority provisional, no exhaustive claim.

## 1. Model and complete scaling theorem

Let iid marks D_j∈(0,1], j∈Z, satisfy P(D≤u)~C u^σ as u↓0, C,σ>0. Fix γ∈R and put patch length L_j=D_j^{(1−γ)/2}, integrated speed mass W_j=L_j/D_j=D_j^{−(γ+1)/2}. Lay patches in a row on both sides of ordinary iid patch 0 centered at origin, not a size-biased spatial Palm initialization. All lengths positive and iid so local patch count finite almost surely. Let w=1/D on patch interiors and define X=B_{a(t)}, B Brownian generator ∂² (variance 2t), A_s=∫_0^s w(B_u)du, a inverse of A. On compact intervals w is bounded finite and ≥1, so continuous natural-scale diffusion well defined, equivalent to specified weak Itô dX=√(2D(X))dW. The ordinary patch 0 is retained in proofs, not replaced by a selected typical spatial patch.

If γ>−1 let α=2σ/(γ+1), so P(W>v)~C v^{-α}. Otherwise W≤1. If γ>1 let a_len=2σ/(γ−1), p=2/(γ−1)>0, so P(L>v)~C v^{-a_len} and W=L^{p+1}. For γ≤1 L≤1. Write m_L=EL whenever finite and m_W=EW whenever finite; the mean length finite iff γ−1<2σ, with infinite mean at tail index a_len=1.

For real spatial scale R→∞ define b_R and the limiting locally finite random speed measure μ on R by the following exhaustive cases:

(i) m_L,m_W<∞: b_R=R, μ=(m_W/m_L) dx.

(ii) m_L<∞, α=1: b_R=R log R, μ=(C/m_L) dx.

(iii) m_L<∞, 0<α<1: b_R=R^{1/α}, μ=Σ_i v_i δ_{x_i}; the points (x_i,v_i) form a Poisson process with intensity (C/m_L) α dx v^{-1−α}dv on R×(0,∞).

(iv) a_len=1 (necessarily γ>1): b_R=(R/log R)^{p+1}, μ=Σ_i v_i δ_{x_i}, Poisson intensity α dx v^{-1−α}dv with α=1/(p+1). Note no C in this normalization: the length-renewal logarithmic correction cancels the original tail constant.

(v) 0<a_len<1: b_R=R^{p+1}. Construct independently on two half-lines rate-a_len stable subordinators S^+,S^- with jump PPP intensity du a_len ℓ^{-1−a_len}dℓ (u>0 operational renewal index, ℓ>0 spatial interval length). On the positive half-line each jump ℓ=S^+(u)−S^+(u−) defines open interval (S^+(u−),S^+(u)), assign speed density ℓ^p on it. Do the reflected construction on the negative half-line independently, assign zero on remaining range/null boundary sets. Then μ is the absolutely continuous measure given by this random density. This is a diffuse stable-regenerative *interval* environment, not the atomic FIN measure. Tail constant C again cancels, leaving a_len and p.

Let T_R=R b_R and let Y=B_{a_μ(t)} with independent variance2 Brownian B, Brownian occupation local time ℓ_s^x normalized by ∫_0^s f(B_u)du=∫ f(x)ℓ_s^x dx, limiting clock A_μ(s)=∫ℓ_s^x μ(dx) and inverse a_μ. (The local time convention is occupation in ds, half the semimartingale local time for variance2 Brownian.)

Then for every fixed finite T,

   (X_{T_R t}/R : 0≤t≤T) ⇒ (Y_t : 0≤t≤T)
   in C([0,T]) under the annealed environment/Brownian law.               (1)

Furthermore for every finite q>0 the laws of sup_{0≤t≤T}|X_{T_R t}|/R have uniformly integrable q-th powers as R→∞, and the same for fixed-time absolute moments. More strongly for any continuous path functional F with |F(f)|≤C_F(1+||f||_∞^q), its expectations converge in (1). All limit moments are finite.

For deterministic μ in (i),(ii), Y is Brownian generator m_L/m_W ∂² or m_L/C ∂², respectively. For the atomic cases (iii),(iv) Y is the FIN-type random-speed diffusion (with exact intensity convention above). For case (v) it is a distinct diffusion in a continuum random interval-speed environment. In (iii),(iv) the atomic stable index is α (defined as above); annealed self-similarity exponent is α/(1+α). In (v) it is 1/(p+2).

In particular if M(t)=E X_t², and κ=E Y_1², then κ∈(0,∞) and

   M(T_R) ~ κ R².                                                       (2)

This gives the exact equivalent of M for physical t by inversion of T_R, including the following critical logarithms:
- (i) M(t)~(2m_L/m_W)t.
- (ii) M(t)~(4m_L/C) t/log t, with the stated Brownian local-time/variance convention.
- (iii) M(t)~κ t^{2α/(1+α)}, κ the explicit random-speed-limit second moment determined by its intensity C/m_L.
- (iv) M(t)~κ (p+2)^{−2(p+1)/(p+2)} t^{2/(p+2)}(log t)^{2(p+1)/(p+2)}, where κ comes from the unit-tail FIN measure in (iv).
- (v) M(t)~κ t^{2/(p+2)}, κ from the diffuse stable-regenerative interval environment.

For any fixed positive moment power q the corresponding equivalent with R(t)^q and E|Y_1|^q holds. No explicit closed scalar formula for κ in random cases is claimed. This theorem strengthens the parent logarithmic exponent to full functional law and exact logarithmic scales; still no assertion for other transmission laws, unbounded D, higher-dimensional patch geometry, or time-averaged ergodic fluctuation statistics.

## 2. Convergence of physical speed measures

Let

   μ_R(H)=b_R^{-1} ∫_{R H} w(x)dx

for Borel H⊂R. We prove μ_R⇒μ in the locally finite vague topology. Patch 0 has finite L₀,W₀ almost surely, so contributes vanishing scaled spatial length L₀/R and speed mass W₀/b_R in every case. Positive and negative fresh renewal arrays independent; it suffices to prove positive side and reflect.

For finite m_L, let N_R=R, so cumulative jth physical length/R approximates m_L j/R uniformly for 0≤j≤H R by the ordinary SLLN (fixed H), and max_{j≤HR} L_j/R→0 in probability (indeed R P(L>εR)→0 when EL finite). The first HR patches cover any fixed rescaled compact if H large fixed.

For a_len=1 use N_R=R/(C log R). Then

   S_{floor(N_R u)}/R → u uniformly on fixed u-compact intervals in probability.    (3)

For fixed u truncate each L at R, probability any omitted L>R among O(N_R) samples is O(1/log R). Mean truncated L ~ C log R; second moment ≤C'R by integrating the tail. Thus sum variance/R² = O(N_R/R)=O(1/log R); Chebyshev gives fixed-u weak limit and monotonicity upgrades to uniform on compacts via finite grids. Also max_{j≤HN_R} L_j/R→0 in probability by same union bound at εR. This proof does not assume a finite mean at the equality case.

### 2.1 Deterministic limiting measures

In (i), sum W up to floor(Ru) divided by R converges uniformly on fixed u-compacts in probability or almost surely to m_W u, by SLLN. In (ii), truncate W at b_R=R log R. Since P(W>x)~C/x, probability max among O(R) exceeds b_R is O(1/log R); truncated mean ~C log b_R~C log R and second moment ≤C' b_R. Sum variance/b_R² is O(R/b_R)=O(1/log R); uniformly by monotonicity, cumulative W/b_R tends to C u in probability. In either case maximum mass/b_R among these patches tends to zero (finite mean tail in (i), direct union bound in (ii)). Combine location S_j/R≈m_L j/R with uniform cumulative mass convergence: the spatial measure putting the scaled mass W_j/b_R at patch left endpoint converges vaguely to (m_W/m_L) dx or (C/m_L) dx respectively. Correlation W_j,L_j does not matter, since both approximations to deterministic limits hold jointly. For a compact continuous test f, replacing mass at its endpoint by actual uniform-on-patch mass changes integral by at most modulus of continuity of f at max L_j/R times total scaled mass up to covering index, which is tight. Hence replacement error tends to zero. This proves (i),(ii).

### 2.2 Atomic stable limiting measures

In (iii) N_R=R and b_R=R^{1/α}, so N_R P(W>b_R v)→C v^{-α}. In (iv), α=1/(p+1), L tail index 1 with constant C, W=L^{p+1}, b_R=(R/log R)^{p+1}, N_R=R/(C log R). Thus N_R P(W>b_R v)→v^{-α}. Classical iid extremes yield Poisson convergence of points (j/N_R,W_j/b_R) over bounded operational-index intervals and marks bounded away from 0, with intensity du (C or 1) α v^{-1−α}dv. One may verify this directly by multiplying Laplace transform factors of independent marks: for nonnegative continuous compactly supported f(u,v) on marks bounded away from 0, each E[1−exp(−f)] is O(1/N_R), sums converge by regular variation and Riemann approximations, and squared terms vanish. Marks above arbitrarily large threshold have probability controlled by H·O(threshold^{-α}) on bounded operational horizon. Small mass error is uniformly negligible:

   E Σ_{j≤H N_R} (W_j/b_R) 1_{W_j≤η b_R}
        ≤ O_H(η^{1−α}) + o(1),                                         (4)

from the tail integral and α<1. Hence scaled atom sums on bounded horizons converge as Radon measures and their total masses are tight.

Spatial endpoint locations can be replaced by deterministic m_L j/R in (iii), or j/N_R in (iv) via (3), uniformly in probability on fixed horizons. This remains valid jointly with the PPP convergence despite correlation because the location approximation limit is deterministic. Move atoms in compact continuous tests using uniform coordinate error times tight total mass. The resulting spatial PPP intensity is (C/m_L) α dx v^{-1−α}dv in (iii) or α dx v^{-1−α}dv in (iv). As in §2.1, the difference between point endpoint mass and actual uniformly distributed mass over each patch ≤modulus(max L/R) times tight total mass and vanishes. This proves atomic measure convergence including critical a_len=1.

### 2.3 Diffuse regenerative interval limit

Now a=a_len∈(0,1), p>0, N_R=R^a/C and b_R=R^{p+1}. The point process (j/N_R,L_j/R) converges to a PPP with intensity du a ℓ^{-1−a}dℓ, by the same elementary independent-mark argument just given. On a fixed operational horizon H, small length jumps satisfy

   E Σ_{j≤HN_R}(L_j/R) 1_{L_j≤ηR} ≤ O_H(η^{1−a})+o(1),

and small speed masses likewise

   E Σ_{j≤HN_R}(L_j/R)^{p+1}1_{L_j≤ηR}
       ≤ O_H(η^{p+1−a})+o(1).                                          (5)

These follow by integrating length tail at moments 1 and p+1 >a. Upper-tail jumps >M on bounded H have probability O_H(M^{-a}). In the limiting PPP, analogous expectations follow by integrating the intensity. Therefore S_{floor(N_R u)}/R converges in distribution as the cumulative pure-jump subordinator S(u)=Σ_{s≤u} ΔS(s), jointly with the large marked jumps and their spatial endpoints. To see endpoint convergence explicitly, for any η cutoff, the finitely many jumps ≥η over [0,H] converge jointly in size and chronological order (no tie in PPP times a.s.). Their cumulative *large-jump-only* sums converge. The supremum error in restoring small jumps is bounded by their total length, which tends to zero in probability uniformly as η↓0 by (5); the limiting small jumps satisfy the same bound. This proves joint convergence of left and right endpoints of any finite collection of jumps >η₀>0 after sending lower cutoff η→0, as well as finite-time cumulative length convergence. There is no assumption of independent cumulative locations and jump sizes.

For one patch of scaled length l=L_j/R on interval [u_j,u_j+l], the actual μ_R density equals l^p there, since w=L_j^p and R/b_R=R^{-p}. Its contribution against a compact continuous f is exactly l^p ∫_{u_j}^{u_j+l} f(x)dx. For the finitely many jumps >η, this converges jointly to the corresponding interval integrals by endpoint convergence. Small-jump error is bounded by ||f||∞ times the total scaled speed mass of small jumps, negligible by (5); same for limit. To cover a compact spatial window [0,H₀], choose operational horizon H large: stable subordinator S(H)→∞ almost surely as H↑∞, so probability S(H)≤H₀ is arbitrarily small, and finite-time cumulative length convergence ensures the same limsup bound for the renewal array. The original patch0 length/R disappears. This proves convergence of tests on the whole half-line, then joint vague convergence across any finite family of compact tests and hence Radon measures. For the measure-level tightness, on a high-probability finite covering horizon the total scaled mass Σ l^{p+1} is tight by truncation (5) and tight maximum jump; this controls every compact. The two half-line measures are independent in the limit (ordinary initial contribution disappears), giving (v).

The limiting measure is locally finite: S reaches above every spatial compact in finite index time almost surely, over a finite index horizon the jump lengths sum finite, maximum finite, and Σ ℓ^{p+1}<∞ (p>0). It has positive density almost everywhere: the union of its open jump intervals up to index U consists of disjoint intervals of lengths totaling S(U), because stable S is pure jump without drift. Thus the complement in [0,S(U)] has zero Lebesgue measure. Let U→∞. In particular every nonempty open spatial interval has positive μ-mass, with no atoms. Atomic FIN-type μ likewise locally finite as α<1 and full support by infinite PPP mark intensity in any open interval. The deterministic cases are plainly locally finite and full support.

## 3. Brownian inverse-clock convergence and self-similarity

Brownian spatial and time scaling gives (jointly in law with μ_R)

   X_{R b_R t}/R = B_{a_{μ_R}(t)},

where on the right a fresh variance2 Brownian B is independent of μ_R. Indeed B_{R²s}/R is Brownian of that variance and its occupational local time scales so A_{R²s}/(R b_R)=∫ℓ_s^x dμ_R(x). The original clock inverse and scaling agree exactly in law.

Use Skorokhod representation of the convergence in law of Radon measures (locally finite nonnegative measures with vague topology form a Polish space) and add the *same* independent Brownian path in the coupling. For a fixed operational time horizon H, s→ℓ_s^⋅ is a continuous family in sup norm with common compact spatial support (Brownian range up to H), by joint local-time continuity. Vague convergence means integrals converge for each compact continuous test; masses on a slightly enlarged compact are uniformly bounded by testing a continuous cutoff. A finite sup-norm approximation of the local-time family therefore gives convergence A_{μ_R}(s)→A_μ(s) uniformly on 0≤s≤H almost surely in the coupling.

A_μ is continuous and strictly increasing: for any s<t the nonnegative continuous function ℓ_t^x−ℓ_s^x has integral (t−s)>0 against Lebesgue measure, hence positive on some nonempty open interval; full support μ ensures positive clock increment. It tends to infinity almost surely because one-dimensional Brownian local time grows to infinity at every fixed spatial point almost surely. Conditional on μ, apply Fubini on any compact of positive μ-mass to get divergence for μ-a.e. x, then monotone convergence. The original A_{μ_R} has the same properties (strictly positive density and unbounded physical clock). Elementary uniform convergence of inverses of continuous strictly increasing unbounded functions gives uniform a_{μ_R}→a_μ on every bounded physical time window. (Choose an operational horizon with A_μ(H)>T and apply uniform convergence there.) Uniform continuity of B on this horizon yields (1) in C[0,T]. This directly proves the needed full-support version of classical speed-measure convergence rather than relying on a more general theorem with gaps in support.

For atomic cases μ(c H) has law c^{1/α} μ(H) as a measure in H, by PPP scaling. For (v), stable S has the spatial rescaling c^{-1} S(c^a u) equal in law to S(u) (change variables in PPP intensity). The rescaled jump intervals have lengths divided by c. Therefore μ(cH) has law c^{p+1} μ(H), directly from the density power ℓ^p times interval length. Brownian scaling in the clock now yields annealed self-similarity exponents 1/(1+1/α)=α/(1+α) or 1/(p+2), respectively; deterministic limits Brownian. The speed-density limit in (v) is diffuse with full support, in contrast to atomic FIN. No claim of independent time change or Gaussian random-regime limit.

## 4. Uniform exact-scale upper tail: actual crossing clocks

We establish for each fixed T<∞, constants c,C,u₀,R₀>0 (depending on parameters, T and distribution) such that

   P(sup_{s≤T T_R}|X_s|>R u) ≤ C exp(−c u^{1/4})
       for all u≥u₀ and R≥R₀.                                         (6)

This is stronger than the earlier logarithmic-scale tail and justifies every finite moment equivalent. It avoids asserting finite moments of patch lengths or using unscaled Brownian fourth moments to get exact-scale UI.

Use fresh groups of q_R=ceil(A N_R) patches on either side of ordinary home patch; N_R=R in finite mean regimes, N_R=R/(C log R) for a_len=1, N_R=R^a/C for a<1. A>0 fixed suitably large when needed. We first show a positive uniform chance that each group, in a condition depending only on its own patches and a Brownian segment traversing its endpoints, requires physical duration >T T_R.

Recall variance2 Brownian killed on first hitting b has occupation kernel G_b(x,y)=b−max(x,y) for x,y<b. For a nonnegative weighted occupation J=∫_0^{ρ_b} f(B_s)ds supported on an interval I lying strictly to left of b, expectation is ∫_I G_b(x,y) f(y)dy and second moment 2∫_I G_b(x,y)f(y)∫_I G_b(y,z)f(z) dzdy (Tonelli and Markov). Consequently if I has length ≤C R, b is further right by a distance between cR and CR, and x lies in I or is its left endpoint, then

   E J≥c R M_I,    E J²≤C R² M_I²,

where M_I=∫_I f and constants fixed. Paley–Zygmund gives probability at least c'>0 of J≥c'' R M_I. Brownian may recross outside I; ignoring other nonnegative physical clock only improves a lower bound on actual traversal time. Starting from group left, strong Markov at x shows this occupation segment is completed before group right endpoint if the entire group is crossed.

### Group delay in (i),(ii)

Take I the entire first floor(q_R/2) patches interval, f=w on I. With probability tending to one its total speed mass M_I≥c A b_R, its length ≤C A R, and last half has length ≥c A R (finite mean length SLLN and ordinary or index-one truncated weak LLN for W as §2.1). Choose b to the right of I by c A R/2 within last half, and x left endpoint of I. Green/Kac above with R replaced by A R yields probability≥c' of clock≥c'' A² R b_R. Choose A large for this >T T_R. Constants uniform in R; group good event depends only on its own marks.

### Group delay in (iii)

Take q_R=ceil(A R). Among first half patches there is W∈[B b_R,2B b_R] with probability bounded below for any fixed B>0 by the tail asymptotic and q_R∼A R. Choose earliest such patch I. Its length ≤1 if γ≤1; if γ>1 then L=W^{(γ−1)/(γ+1)}=O(R^{(γ−1)/(2σ)})=o(R) because mean length finite. Independently last half summed length≥c A R with probability→1. Choose b a distance c A R/2 to right of I (still within group) and x midpoint of I. Then weighted occupation with f=w 1_I gives M_I=W≥B b_R and Green/Kac yields clock≥c A B R b_R with positive uniform probability. Fixed A,B large enough for >T T_R. No need finite mean W or bound length of the prefix before I.

### Group delay in (iv)

Take q_R=ceil(A R/(C log R)). A first-half patch with W∈[B b_R,2B b_R] occurs with probability bounded below from q_R P(W>B b_R)→A B^{-α}, α=1/(p+1). Its length =W^{1/(p+1)}=O(R/log R)=o(R). By (3) independently last half has total length≥c A R with probability→1. Same occupied trap argument (x midpoint, b distance c A R/2 beyond I) gives delay≥c A B T_R with uniformly positive probability, choose constants. This is the critical case where using q_R=R would lose the logarithmic factor.

### Group delay in (v)

Recall the single-interval crossing bound from parent, also derived here. For Brownian starting 0 and stopped on first hitting h, occupation J of (0,h) has Laplace transform sech(h√λ), by solving u''=λ 1_(0,h)u with u(h)=1 constant left of0 and C¹ at0, and applying bounded stopped exponential Itô/Feynman–Kac. Chernoff yields P(J≤s)≤2 exp(−h²/(4s)). For γ>1 and a patch L≥h, D=L^{-p}, so conditional probability of traversing its first h distance in physical time t is ≤2 exp(−h^{p+2}/(4t)), regardless excursions. This holds after first-entry stopping time and also for crossing a half of initial patch of length≥h starting from center.

For q_R=ceil(A R^a/C), existence of L≥B R among q_R patches has probability bounded below by length tail. To cross group requires traversing that patch's first B R portion. Since T_R=R^{p+2}, probability of doing so within T T_R is ≤2 exp(−B^{p+2}/(4T)). Choose B large enough for bound <1/2. Thus group delay property holds.

### Many-group crossing estimate

In every regime there are constants η₀,η₁>0 with group good-event probability≥η₀ and conditional probability given good environment ≥η₁ of taking longer than T T_R to cross. For fixed full environment, Brownian segments between first hitting successive group endpoints are independent by strong Markov; even when they recross earlier groups, each sufficient occupation clock portion lies in its own segment. Hence conditional probability of traversing K groups within T T_R is at most ∏_{i≤K}(1−η₁ 1_{good_i}). Good events involve disjoint iid patch groups, thus annealed probability ≤(1−η₀η₁)^K. Start from first fresh endpoint, dropping home patch time; this only enlarges event. Both directions obey same bound. We never assert unconditional independence of actual crossing times.

## 5. Uniform spatial truncation and all moments

Set K=ceil(u^{1/4}), J=K q_R, h=R u^{1/4}. The preceding estimate shows probability of reaching end of K groups on either side by T T_R at most 2e^{-cK}. If γ≤1, every patch L≤1 and N_R=R, so before reaching these endpoints spatial range≤J+1≤C R u^{1/4}<R u for sufficiently large u, uniformly R≥R₀. This already proves (6) for these γ (including γ≤−1 and all normal cases). No p defined or assumed here.

Now γ>1, p>0 and a=a_len>0. In all regimes T_R≤C R^{p+2} for R≥R₀: (i),(ii) use p>0 to absorb log, (iii) exponent 1+(p+1)/a<p+2 when a>1, (iv) T_R=R^{p+2}/(log R)^{p+1}, (v) equality. Also q_R R^{-a}≤C for all such regimes by the exact N_R definitions.

For any given one among first J fresh patches, probability that it has L≥h and its first h stretch is crossed by T T_R is at most

   P(L≥h)·2 exp(−h^{p+2}/(4T T_R))
     ≤ C h^{-a} exp(−c u^{(p+2)/4}).

This is conditional on full environment and strong Markov at first entry; time remaining never exceeds T T_R, and the uniform bound can be multiplied by the patch-length event before expectation. This multiplication is crucial: union bound without length tail could introduce diverging R factor. Summing over 2J and using J R^{-a}≤C K, plus the initial two half-patch crossing probabilities at most C exp(−c u^{(p+2)/4}), bounds total bad fast traversal probability by

   C(1+K u^{-a/4}) exp(−c u^{(p+2)/4}),

uniformly R≥R₀. On complement of the fast-traversal and many-group events, maximal distance in each direction is at most 2h+Σ_{j≤J} min(L_j,h). Indeed every completed patch must be shorter than h and the traversed portion of a final long patch ≤h; same for initial traveled half-length. No bound on untruncated E L² or initial-patch moments is used.

For iid Y_j=min(L_j,h), convexity e^{y/h}≤1+(e−1)y/h gives

   P(Σ_{j≤J} Y_j>v)≤exp(−v/h+(e−1)J E Y_j/h).

If a>1, E Y_j≤m_L and J=O(KR), so J E Y_j≤C R K. If a=1, E Y_j≤C'(1+log h), J=O(K R/log R) and therefore J E Y_j≤C''R K(1+log u) uniformly R≥e. If a<1, E Y_j≤C h^{1−a}, J=O(K R^a), hence J E Y_j≤C R K u^{(1−a)/4}. In all cases this is O(R u^{1/2}(1+log u))=o(Ru) uniformly as u→∞. Also h=o(Ru). Take v=Ru−2h; the bound is ≤exp(−c u^{3/4}) for large u. Combining all probabilities gives (6), since K~u^{1/4}, (p+2)/4>1/2, and polynomial prefactors absorbed into constants.

Uniform stretched exponential tail (6) implies uniform integrability of all finite powers of sup path norm for R≥R₀, by integrating t^{q−1} tail (indeed uniformly bounded moments of every finite order). Convergence (1) and continuous mapping plus UI give all stated moment and polynomial-growth functional convergence. No issue of annealed exits versus endpoint persists.

## 6. Positive limit constants and inversion of time scales

All limit moments finite by §5. They are positive for every q>0 at time 1: if Y_1=0 almost surely, self-similarity (proved in §3 or Brownian case) gives Y_t=0 almost surely for every t>0. Countably many rational times and continuity make Y the constant zero path, impossible since it is Brownian composed with a continuous strictly increasing unbounded inverse clock with a_μ(0)=0. Thus κ=E Y_1²∈(0,∞). For deterministic limit measures the stated variance coefficient follows directly.

Each T_R in §1 is increasing and tends to infinity for sufficiently large R. For arbitrary large physical time t, take inverse R=R(t) exactly. Equation (2) then gives the equivalent with this R(t). In case (ii), t=R² log R ⇒ R²~2t/log t. In case (iv), t=R^{p+2}/(log R)^{p+1} implies log R~log t/(p+2) and R²~(p+2)^{-2(p+1)/(p+2)} t^{2/(p+2)}(log t)^{2(p+1)/(p+2)}. Other inverses are pure powers as stated. These yield exact leading logarithms and finite positive coefficients, with κ defined by the identified limit law in random cases. For all q>0 use same inverse with limit moment E|Y_1|^q; unlike the parent logarithmic argument, this needs no convexity at q<1 due full weak convergence and UI.

## Scope recap

The classical FIN and renewal/Poisson/time-change tools are explicitly credited. The actual model's two heavy-length classes differ: at a_len=1 the macroscopic length gaps disappear after a logarithmic renewal count, leaving atoms; at a_len<1 stable jumps occupy macroscopic spatial intervals and the speed limit is diffuse with density equal to a power of each interval length. This is why the former logarithm and latter continuum regime are distinct. All statements concern the given 1D natural-scale Itô model with iid bounded diffusivity and deterministic radius, ordinary home patch, and annealed observables. We neither assert the source's numerical interface convention identical, nor claim unbounded-D, other joint D,L, high-dimensional geometry, explicit random κ values, quenched convergence for fixed environments, time-averaged transport fluctuations, or any device result.
