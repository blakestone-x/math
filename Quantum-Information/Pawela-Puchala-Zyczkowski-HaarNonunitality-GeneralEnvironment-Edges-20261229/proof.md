# Soft and hard spectral edge transfer for nonuniform Haar quantum-channel measures

Private candidate 29 December 2026, to be considered after the independent all-rank moment paper. Source Ł. Pawela, Z. Puchała, K. Życzkowski, *Non-unitality of random quantum channels: semicircle law and finite-size corrections*, arXiv:2612.38953v1 (23 Dec 2026), https://arxiv.org/html/2612.38953v1. §IV Thms3–5 and App A Lemma6 transfer Wishart soft edges in the uniform ensemble M=rd; Remark2 treats the hard edge only r=1, M=d. §VI explicitly asks the edge fluctuations for other channel measures. Main proof below extends their own conditional Bernstein and pinching methods, fully credited. Direct own ID zero, WRS exact source zero, conventional exact edge prior still pending. No new Wishart fluctuation theorem is asserted.

## Statement

Let d=d2→∞, r=d1≥1, M≥1, N=Md, p=Mr, q=r/N≤1, θ=d/p, and assume 0<q→0. Let V be Haar N×r isometry, A=Tr_M(VV*)/r, and X=√(rN)(A−I_d/d) as in source. Assume θ bounded for soft edges. In each of the two regimes

(i) r=o(d^{1/3}), or
(ii) q log d=o(d^{-4/3}),

the ordered eigenvalues of X and the centered complex Wishart Z=(GG*−pI_d)/√(dp), coupled via the source polar decomposition, differ uniformly by o_P(d^{-2/3}), with G a standard complex Ginibre d×p matrix. More generally the conclusion holds along arbitrary sequences partitioned into those two regimes.

Consequently, for all bounded θ and either (i)/(ii), the upper-edge law is exactly the usual complex Wishart:
 [λ_max(X)−(2+√θ)]/[d^{-2/3}(1+√θ)^{4/3}] ⇒ F_2.
If θ stays a positive distance from 1 and p≥d, the lower edge satisfies
 [(−2+√θ)−λ_min(X)]/[d^{-2/3}(1−√θ)^{4/3}] ⇒ F_2.
If p<d, θ stays bounded and a positive distance from 1, the analogous **smallest positive eigenvalue** of X+I/√θ (not its minimum, which is exactly 0) satisfies the same lower law after subtracting baseline, with denominator d^{-2/3}(√θ−1)^{4/3}. Any classical fixed number joint soft-edge distribution with the same uniform order-d^-2/3 scale transfers by Weyl and Slutsky; do not claim edge independence unless directly cited for the corresponding rectangular Wishart regime.

For hard edges, assume q→0 and |p−d|=a a fixed nonnegative integer (sign allowed to vary). No conditions (i)/(ii) are needed. Let T=√(dp)(X+I/√θ)=N Tr_M(VV*) and W=GG*. Both have rank min(d,p). Their ordered strictly positive eigenvalues satisfy
 max_j |λ_j^+(T)/λ_j^+(W)−1|=O_P(√q).
In particular the joint limiting Gaussian hard-edge distributions of any fixed smallest positive eigenvalues, scaled by min(d,p), transfer to T by relative error. This is the standard Bessel hard-edge law of Laguerre unitary ensemble parameter a, in the normalization inherited directly from W; for a=0, min(d,p) λ_min(T)⇒Exp(1). Equivalently for p=d, d²(λ_min(X)+1)⇒Exp(1) for arbitrary r=o(d) and M=d/r integer (source r=1 classical). No hard/soft transition law asserted beyond this multiplicative transfer. For q near1, standardized Y from the companion theorem has reflection symmetry, so the corresponding sparse complement rank statements transfer with the appropriate rescaling, not claimed as new dense rank edge law.

## 1. Common polar construction and small rank

Let W0 be N×r standard complex Gaussian, H=W0*W0 and V=W0 H^-1/2. Then H and V independent; V Haar. Let G_i blocks d×r of W0 and V_i corresponding blocks of V. Concatenate G=(G_1,...,G_M), which is d×p iid standard complex Gaussian. Write mathcal T(B)=Σ_i V_i B V_i*, A0=mathcal T(I_r). The maps and identities are exactly source Eq(8), Lemma1:
 GG*=mathcal T(H), X+I/√θ=(N/√(rN)) A0, and Z+I/√θ=GG*/√(rN), with dp=rN.

For q=r/N→0, classical Gaussian singular value bounds yield
 ||H/N−I_r||_op=O_P(√q).
Indeed smax/min(W0) between √N±O_P(√r) (uniformly for r≥1 and N≥r); squaring and q→0 gives claim. Then almost surely H invertible and Loewner
 (N/λ_max(H)) GG* ≼ N A0 ≼ (N/λ_min(H)) GG*.
Hence all ordered eigenvalues (including zeros) compare multiplicatively with random factors 1+O_P(√q). Rank equal follows because H positive definite, T and GG* have identical nullspace: x* T x=Σ||V_i*x||², x* GG*x=Σ||H^{1/2}V_i*x||². Gaussian G rank min(d,p) a.s.

Under θ bounded, λ_max(GG*)=O_P((√p+√d)²). Thus maximum absolute discrepancy of centered X,Z ≤O_P(√q (1+√θ)²/√θ) = O_P(r/d) (identity √(q/θ)=r/d). Under (i) this is o_P(d^-2/3). Multiplicative comparison of N A0=T and GG* holds without θ bounded and proves hard-edge transfer directly when p−d bounded: fixed finite-dimensional hard-edge vector for W scaled by min(d,p) tight and convergent, and relative error tends zero uniformly; Slutsky. Standard LUE a=0 exact Exp min(d,p) normalization as also source Remark2. Hard-edge parameter fixed a general result is classical (Tracy–Widom Bessel kernel, Forrester; verify source exact before release). No independence of H and G assumed for eigenvalue comparisons.

## 2. Uniform generalized conditional variance

Regime (ii), with θ≤Θ, q→0. Define R=Z−X=(mathcal T(H)−N A0)/√(rN). Given V, H law equals Σ_{a=1}^N g_a g_a*, iid standard complex r-variate g_a independent of V. Thus conditional R law is sum of independent centered matrices Y_a/√(rN), Y_a=mathcal T(g_a g_a*)−A0.

As in source Appendix A, Wick gives E[Y_a²|V]=Q=Σ_{ij}Ξ_{ij} V_i V_j*, where Ξ_{ij}=Tr(V_i*V_j) is PSD. Derive: E gg* B gg*=B+(Tr B)I; summing produces A0²+Q in second raw moment, subtract A0². With B(V)=(V_1,...,V_M), Q=B(V)(Ξ⊗I_r)B(V)*≼||Ξ|| A0. Therefore conditional variance parameter of normalized sum ≤||Ξ|| ||A0||/r.

Good V-measurable event probability→1:
 ||A0||≤C_Θ r/d,    ||Ξ||≤C (1/d+r/M).
First bound via pinching A0≼GG*/λ_min(H), λ_min(H)≥N/2 w.h.p by q→0, λ_max(GG*)≤C(p+d) w.h.p, and p+d≤(1+Θ)p. For second, as source, Ξ=Γ K Γ* with Γ M×dr Ginibre entries conjugates of G blocks, K=I_d⊗(H^-1)^T PSD (consistent indexing), hence Ξ norm≤||Γ||²/λ_min(H)≤C(M+dr)/N w.h.p. No independence between Γ,H required. All Gaussian norm bounds hold with constants via standard singular-value tail or elementary net for operator upper bounds. The two inequalities jointly define event E depending only on V, since A0,Ξ do. Thus conditional variance v≤C_Θ(d^-2 + r/(Md))=C_Θ(d^-2+q) on E.

## 3. Truncation valid for arbitrarily huge environments

Unlike source uniform-M case, cannot assume r/log N→∞. For a deterministic large constant K≥10, let F_a be event
 ||mathcal T(g_a g_a*)|| ≤ C_K (r+log N)(d+M+log N)/N.
Unconditionally, write g=√s u, s gamma(r) independent of uniform unit u. V u is uniform unit vector in C^N and independent of s, so mathcal T(gg*) has same law as s G'G'^*/Tr(G'G'^*) for standard complex d×M Ginibre G' independent s. Gamma Chernoff gives s≤C_K(r+log N) except probability O(N^-K). Operator Gaussian bound gives ||G'||²≤C_K(d+M+log N) except O(N^-K), and total trace gamma(N)≥N/2 except exp(−cN). Hence P(F_a^c)≤C_K N^-K. Union over N summands succeeds with probability→1, independent of relation of log N to r,d.

Condition on V and truncate/recenter widetilde Y_a=Y_a 1_Fa−E[Y_a 1_Fa|V]. Independent centered Hermitian conditionally; E[widetilde Y_a²|V]≼E[Y_a²1_Fa|V]≼Q (subtract conditional mean square). On good event E, normalized individual norms ≤
 L=C_{K,Θ}(r+log N)(d+M+log N)/(N√(rN)),
since r/d term is covered. Source matrix Bernstein (Tropp standard independent selfadjoint bounded summands) implies with probability→1, on E,
 ||Σ widetilde Y_a/√(rN)||≤C(√((q+d^-2)log d)+ L log d).
This follows by taking t=C(√(v log d)+L log d) in 2d exp(−t²/(2(v+Lt/3))) and large absolute constant C.

Bias: On ∩F_a, difference between R and truncated centered sum equals −(N/√(rN))E[Y_1 1_F1^c|V]. T trace-preserving and positive gives ||Y_1||≤s+r. Cauchy–Schwarz and gamma moments yield E||E[Y_1 1_F1^c|V]||≤C r N^-K/2. Multiplying factor √(N/r) gives ≤C√(Nr) N^-K/2≤CN^{1−K/2}. For K≥10 this is o(d^-2/3); Markov shows bias o_P(d^-2/3) (even O_P(N^-4)). No conditioning on F_a in law of the good V event.

Under (ii) q log d=o(d^-4/3), first Bernstein term is o(d^-2/3), since d^-2 log d also. To verify L log d rigorously, θ≤Θ and qθ=1/M² imply M≥(Θ q)^-1/2≫ d^{2/3}√log d. Thus N=dM≥d^{5/3} eventually. Split L (constants suppressed) as
 [√q + (log N)/√(rN)] [1/M+1/d+(log N)/N].
For all N≥d^{5/3}, log N/N=O(log d d^-5/3), log N/√N=O(log d d^-5/6) by eventually monotone functions. Bracket second O(d^-2/3). First term √q=o(d^-2/3/√log d), so after multiplying log d product o(d^-4/3 √log d)=o(d^-2/3). Second term ≤log N/√N=O(log d d^-5/6) since r≥1, hence product times log d O(d^-3/2(log d)²)=o(d^-2/3). Therefore both terms vanish at required scale; R norm=o_P(d^-2/3). Weyl transfers all ordered eigenvalues. This proof actually yields explicit bound with L above for arbitrary q→0,θ bounded and any N, but only stated edge regime claimed.

## 4. Classical edge normalization

For Gaussian Wishart W=GG* with d,p→∞, normalized upper centering μ_+=(√p+√d)² and scale σ_+=(√p+√d)(p^-1/2+d^-1/2)^{1/3}; dividing by √(dp) gives center 2+√θ for Z and scale d^-2/3(1+√θ)^{4/3}. Classical complex Wishart upper F2 for p/d converging to positive finite ratio (e.g. El Karoui arXiv math/0409610, Johansson) or p/d→∞ (El Karoui math/0309355, explicit complex discussion as source Lemma5). For θ>1 transpose/conjugate G to handle largest nonzero spectrum. Subsequence principle since θ bounded.

For lower strictly positive Wishart eigenvalue when p/d ratio away1 (including p/d→∞), center μ_-=(√p−√d)², scale σ_-=|√p−√d| |p^-1/2−d^-1/2|^{1/3}. Dividing as above gives center −2+√θ for Z and scale d^-2/3|1−√θ|^{4/3}; lower edge F2 in direction center minus eigenvalue. Feldheim–Sodin arXiv0812.1961 Thm I.1.1 (source Thm5 uses exact theorem) applies for d≤p and ratio bounded from 1; when d>p apply to G*G. Rank equality from §1 means smallest positive eigenvalue index matches, so Weyl absolute comparison works despite exact atom. Away1 scales bounded below constant*d^-2/3; thus Slutsky. No new edge-reference claims independently; source and standard TW universality explicitly credited.

## Scope

Full source uniform M=rd edge theorem is prior: q=d^-2 hence regime(ii) automatically. This extension supplies general-rank/environment soft edges under explicit sufficient regimes (not asserted optimal) and all q→0 fixed-offset hard edges using same source pinching. Does NOT give dense q edges, general near-square hard-to-soft crossover, unrestricted θ→∞, or optimal error rates. Source-specific methodological credit required. Direct final prior and two cold reviews pending. No public edits.