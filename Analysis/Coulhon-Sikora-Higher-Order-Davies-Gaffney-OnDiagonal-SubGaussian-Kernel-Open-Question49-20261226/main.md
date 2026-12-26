# From higher-order Davies–Gaffney and on-diagonal bounds to real and complex sub-Gaussian heat kernels

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `ea9b8e0a8a6ef916d4993df82223edaf9571eb59fcabebba2b006620e9a8ae1b`. No external review or settled priority.
Internally audited mathematical theorem, 26 December 2026. Thierry Coulhon and Adam Sikora, *Gaussian heat kernel upper bounds via the Phragmén–Lindelöf theorem*, Proc. Lond. Math. Soc. 96 (2008) 507–544, DOI10.1112/plms/pdm050, arXiv:math/0609429, preprint §4.9 “Open question”, asks whether higher-order/sub-Gaussian L² Davies–Gaffney plus on-diagonal heat kernel bounds imply off-diagonal sub-Gaussian bounds for exponent β>2. We prove this for the volume-doubling setting of their §4, with continuous kernels as in source, and directly obtain complex-time estimates. The real implication is the primary claim. Related prior Carron–Coulhon–Ouhabaz (2002) Proposition4.1 obtains complex-time pointwise bounds assuming full real off-diagonal bound already. Blunck (2007) Theorem1.1 establishes the exact angular Lp norm exponent under full generalized Gaussian estimates; our last corollary rederives his prior endpoint from the weaker assumptions once we have proved the implication. No novelty claim on those established complex continuations or angular exponents. Specialist priority provisional.

## 1. Assumptions and exact theorem
Let (M,d,μ) be a metric space with full-support Borel measure, every ball having finite positive measure, and volume doubling in the quantitative form
V(x,R)=μ(B(x,R))≤C_D(R/r)^D V(x,r) for R≥r>0
uniformly x. Let L be a nonnegative self-adjoint operator on L²(M,μ), T_z=e^{−zL}, Re z>0, so ||T_z||₂→₂≤1. For each real t>0 assume an integral kernel p_t continuous on M×M (as in source heat kernel theorem), and the diagonal bound
p_t(x,x)≤C_0/V(x,t^{1/m}), m>2.                                                (DUE)
The same result holds if suitable measurable canonical kernels and almost-everywhere weighted smoothing bounds replace continuity; this manuscript proves the continuous-kernel setting explicitly, avoiding undefinable measurable diagonal values.
Assume real higher-order Davies–Gaffney for every pair of separated sets E,F,
||1_E T_t 1_F||₂→₂ ≤ C_1 exp[-c_1 (dist(E,F)^m/t)^{1/(m−1)}], t>0.             (DG_m)
It suffices to assume this for open sets as in the source; for balls/complements in this proof use slightly enlarged open neighborhoods maintaining arbitrarily close distance. The hypothesis may equivalently be read as the bilinear bound for supported functions. We do not assume positivity preservation, conservation, a local Dirichlet form, Markov process, cutoffs, Poincaré inequalities, or elliptic structure.

Define a=1/(m−1), θ=arg z∈(−π/2,π/2), t=Re z, and
h(θ)=sin(a(π/2−|θ|))/sin(aπ/2).
Thus h(0)=1 and h(θ) is comparable to cos θ by positive constants depending only on m, including θ→±π/2.

Then there exist c,C>0 depending only on m,D and the constants in the hypotheses, such that the canonical complex heat kernel satisfies
|p_z(x,y)|≤ C/[V(x,t^{1/m})V(y,t^{1/m})]^{1/2}
             · exp[-c (d(x,y)^m/|z|)^a h(θ)].                                (1)
In particular at real times, absorbing a volume-comparison power into the exponential gives precisely the source's requested form
|p_t(x,y)|≤ C'/V(x,t^{1/m}) exp[-c'(d(x,y)^m/t)^a].                            (2)
This is an affirmative answer to §4.9 in the doubling/continuous-kernel framework. It includes all real m>2, not merely even integer differential orders. We also give exact complex L² kernel-section tails and the prior-known angular norm consequence
||T_z||_{L^p→L^p}≤ C_p (cosθ)^{-D|1/p−1/2|}, 1≤p≤∞.                         (3)
No sharp universal constant in the sub-Gaussian exponent is claimed. Volume doubling is explicit and not silently removed; arbitrary nondoubling data are not answered.

## 2. Complexifying the L² distance bound
Fix unit L² vectors f,g supported in E,F at distance r>0. Define F_0(z)=⟨T_z f,g⟩ (inner product linear in first slot). It is bounded holomorphic on the right half-plane by spectral theorem, and boundary values on the imaginary axis exist by strong continuity of the unitary group. For real s>0 its modulus is at most C_1 exp(−b s^{-a}), b=c_1 r^{ma}. Assume C_1≥1 by harmless enlargement. On the upper quadrant consider
G(z)=F_0(z) exp[b e^{i(a−1)π/2} z^{-a}/sin(aπ/2)].
Real positive axis: exponent has real part b s^{-a}, cancels the DG exponential, so |G|≤C_1. Positive imaginary axis: exponent is pure imaginary because phase (a−1)π/2−aπ/2=−π/2, so |G|≤1. Apply the classical Phragmén–Lindelöf principle on the inverted quadrant ζ=1/z (lower quadrant). G(1/ζ) grows at most exp(C_b |ζ|^a), with a∈(0,1), strictly below the critical order2 for quadrant angle π/2. At ζ→0 it is bounded with limsup≤1 by ||T_z||≤1 and vanishing exponent; at boundaries the stated modulus bounds apply. This gives |G|≤C_1 throughout. For clarity, one can multiply on the inverted quadrant by exp(−ε e^{i pπ/4} ζ^p), a<p<2, whose real damping exponent is positive uniformly on the closed quadrant (cos(pπ/4)>0), use maximum modulus on annular wedges, then send outer radius∞, inner radius0, ε↓0. This proves the invoked PL step without a boundary-at-zero gap.
At z=|z|e^{iθ}, θ∈[0,π/2), the real part of the exponent equals b |z|^{-a} sin(a(π/2−θ))/sin(aπ/2). Lower quadrant uses conjugate phase with otherwise identical proof (F_0 itself need not be real). Taking suprema over f,g yields
||1_E T_z 1_F||₂→₂≤ C_1 exp[-c_1 (r^m/|z|)^a h(θ)].                        (4)
Comparability h(θ)∼cosθ follows sin(a u)/sin u bounded above/below on u∈(0,π/2], ratio→a at zero. For m=2 the same argument with a=1 is valid and gives usual complex DG exponent cosθ, but source open question m>2 is our focus.

## 3. Preliminary diagonal smoothing and canonical complex kernels
Self-adjointness and nonnegativity of T_s as a quadratic form (spectral sense, not pointwise positivity) imply continuous real kernel matrices are positive semidefinite: for finitely many x_i approximate each delta by normalized indicator f_{i,ε}=1_{B(x_i,ε)}/V(x_i,ε), and test positivity of T_s on Σc_i f_{i,ε}. Joint continuity of p_s ensures the averaged matrix entries converge to p_s(x_i,x_j). Thus
|p_s(x,y)|≤[p_s(x,x)p_s(y,y)]^{1/2}
≤C_0/[V(x,s^{1/m})V(y,s^{1/m})]^{1/2}.                                      (5)
This is diagonal Cauchy–Schwarz, without positivity preserving semigroup.

For z complex and f_ε=1_{B(x,ε)}/V(x,ε), the identity
||T_z f_ε||₂²=⟨T_{2Re z}f_ε,f_ε⟩
follows from spectral theorem T_z^*T_z=T_{2Re z}. The family T_z f_ε converges strongly L² as ε↓0: at real s=Re z, the norm² of a difference between T_s f_ε and T_s f_δ is a sum of kernel averages of p_{2s}, all tending to p_{2s}(x,x), and imaginary-time unitary preserves differences. Denote this limit u_z^x. Norm² equals p_{2Re z}(x,x). It is a canonical L² column; x↦u_z^x L²-continuous because
||u_z^x−u_z^y||₂²=p_{2Re z}(x,x)+p_{2Re z}(y,y)−2Re p_{2Re z}(x,y)
by the same averages. This and semigroup identity define the continuous complex integral kernel
p_z(x,y)=⟨u_{z/2}^y,u_{\bar z/2}^x⟩,
the limit of ⟨T_z f_{y,ε}, f_{x,δ}⟩. To justify this is the kernel of T_z rather than only a definition: for real s, limit averages T_s yields evaluation of its continuous-kernel integrals on bounded compactly supported inputs; alternatively by Fubini and the L² norm bounds, u_s^x are the existing kernel columns a.e. For complex z, T_z=T_{t/2}T_{i Im z}T_{t/2}; the two L² column evaluation representations give exactly this inner product. More explicitly, T_{z/2}u_{z/2}^y=u_z^y by convergence and bounded operators; evaluating T_{z/2} at x means pairing with u_{\bar z/2}^x, because f_{x,δ} approximation converges after adjoint propagation. This evaluation represents the L² function a.e. by Lebesgue differentiation in doubling metric measure spaces (or, for bounded compactly-supported input, follows directly from the real kernel formulas in the displayed factorization). Thus the row/column formula is consistent, continuous, and represents T_z on dense integrable square-integrable local inputs. In particular p_z(·,y)=u_z^y as L² functions, and p_z(x,y)=overline(p_{\bar z}(y,x)). Without requiring any pointwise semigroup identities of a chosen arbitrary measurable representative, all ensuing estimates apply to this canonical kernel.

## 4. Main dyadic L²-tail argument
Fix z, x, R>0. Let z_j=2^{-j}z, s=t^{1/m}=(Re z)^{1/m}. Take normalized f_ε supported in B(x,ε), 0<ε<min(R/4,s). By (5) and spectral identity,
||T_{z_j} f_ε||₂≤ C 2^{jD/(2m)} V(x,s)^−1/2.                               (6)
Indeed V(x,s)≤V(y,s+ε)≤C_D[(s+ε)/(2Re z_j)^{1/m}]^D V(y,(2Re z_j)^{1/m}) for y∈B(x,ε) when the radius ratio≥1; otherwise use monotonicity. This ratio≤2·2^{j/m}, so each diagonal volume reciprocal is at most C 2^{jD/m}/V(x,s), and integrate (5) twice against f_ε of L1 norm1. Constants uniform ε,j,z.

Choose fixed γ∈(2^{-1/m},1), R_j=(R/2)(1+γ^j) and note R_0=R, R_j↓R/2, gaps R_j−R_{j+1}=R(1−γ)γ^j/2. Put F_j=||1_{M\setminus B(x,R_j)} T_{z_j} f_ε||₂. Since z_j=2z_{j+1}, split the intermediate T_{z_{j+1}} f_ε inside/outside B(x,R_{j+1}). Complex DG (4) applied to inside and contractivity to outside yield
F_j ≤ C_1 exp[-c_2 A b_0^j] ||T_{z_{j+1}} f_ε||₂ + F_{j+1},
A=(R^m/|z|)^a h(θ), b_0=(2γ^m)^a>1, c_2=c_1 [2((1−γ)/2)^m]^a>0.
The distance between the two sets is at least R_j−R_{j+1}; no spatial smoothness or positivity used. Iterating through j=0,...,J−1, applying (6), and letting J→∞ is legitimate because for fixed ε, its original support has distance at least R/4 from complement of B(x,R_J). Applying (4) directly to f_ε gives F_J≤C_1 e^{−c_3 A 2^{Ja}}||f_ε||₂→0, even though the initial L² norm depends on ε. This order of limits is important: J→∞ BEFORE ε↓0. Thus
F_0 ≤ C V(x,s)^−1/2 Σ_{j≥0} 2^{(j+1)D/(2m)} exp(−c_2 A b_0^j).
For A≥1, factor e^{−c_2 A/2}; remaining terms summable uniformly A because 2^{jD/(2m)} e^{−(c_2/2)b_0^j} decays supergeometrically. For A<1 simply use (6) at j0 and enlarge C to get same estimate. Passing ε↓0 strongly L² gives the precise section tail
||1_{M\setminus B(x,R)}u_z^x||₂ ≤ C V(x,(Re z)^{1/m})^−1/2
           exp[-c (R^m/|z|)^a h(θ)].                                        (7)
This is the key implication from DG and diagonal alone.

## 5. Pointwise heat kernel estimates and converse
Use the kernel factorization in §3. For x≠y, let R=d(x,y)/2. The two open balls B(x,R),B(y,R) are disjoint by triangle inequality. Split the inner product defining p_z(x,y) by B(x,R) and its complement. On B(x,R) the u_{z/2}^y factor is outside B(y,R); on complement the u_{\bar z/2}^x factor is outside B(x,R). Apply Cauchy–Schwarz to each piece, one tail estimate (7) and one full L² norm bound from §3. Volumes at scale (Re z/2)^{1/m} comparable to scale (Re z)^{1/m} by doubling, and R^m/|z/2|=2^{1−m}d(x,y)^m/|z|. Thus (1), with adjusted c. For x=y directly both full norms. At z=t real, use
V(x,t^{1/m})/V(y,t^{1/m})≤C_D(1+d(x,y)/t^{1/m})^D
from ball inclusion and doubling. Absorb resulting polynomial into exponential with any smaller positive c to obtain (2). This answers exactly the real estimate displayed in source §4.9, which had one-sided volume factor.

Conversely (2) and doubling imply DG_m up to constants: for separated E,F, integrate |p_t(x,y)| over y∈F for x∈E, using dyadic annuli outside distance r and doubling. Splitting the exponential into two equal parts, one gives exp[−c/2 (r^m/t)^a], remaining integral normalized by V(x,t^{1/m}) uniformly bounded by summable annular volume growth. Integrating over x for fixed y gives same bound by self-adjoint symmetry, and Schur test yields (DG_m). Thus within our explicit framework DG_m+DUE exactly characterize real sub-Gaussian upper estimates (DUE necessary follows x=y). No claim for lower estimates or gradient regularity.

## 6. Prior-known endpoint angular norm as immediate consequence
Use (7) at radius R_eff=|z|^{1/m} h(θ)^{−1/(ma)}=|z|^{1/m} h(θ)^{−(m−1)/m}. Then R_eff≥(Re z)^{1/m}=s. On B(x,R_eff) use full section L² and Cauchy–Schwarz; on annuli B(x,2^{j+1}R_eff)\B(x,2^j R_eff), j≥0, use (7) at 2^jR_eff. This gives
||u_z^x||_1 ≤ C [V(x,R_eff)/V(x,s)]^{1/2}
           ·[1+Σ_{j≥0}2^{(j+1)D/2} e^{−c 2^{jma}}]
≤ C (R_eff/s)^{D/2}.
By h∼cosθ, R_eff/s= (cosθ)^{−1/m} h^{−(m−1)/m}≤C(cosθ)^−1. Hence uniform section L1 ≤ C(cosθ)^−D/2. Adjoint symmetry gives same for rows; Schur yields endpoint L1→L1,L∞→L∞. Interpolate with contractive L² norm for (3). This is an elementary alternate proof of Blunck 2007 endpoint and is not a new epsilon-removal claim: he explicitly improved Carron–Coulhon–Ouhabaz 2002 Theorem4.3, which had +ε, under full GGE. Here the primary contribution is deriving full GGE from DG_m and DUE alone. Euclidean Laplacian m=2 standard heat kernel illustrates optimal angular exponent in that class, but we make no claim of sharpness for each m>2/operator.

## 7. Source and prior scope
Primary source exact §4.9 directly checked: asks DG exponential with β>2 plus p_t(x,x)≤C/V(x,t^{1/β}) implies p_t(x,y)≤C'/V(x,t^{1/β}) exp[-c'(d^β/t)^{1/(β−1)}]. Our m=β real result exact in the doubling framework and continuous kernels used in their §4. Standard PL arguments, doubling, Schur, and diagonal self-adjoint Cauchy–Schwarz are not novel; new elementary step is the iterative DG-only tail derivation without initial pointwise off-diagonal or probabilistic tail assumption. Related Grigor'yan–Hu, “Comparison inequalities for heat semigroups and heat kernels on metric measure spaces,” JFA2010, derives sub-Gaussian from on-diagonal plus probabilistic tail estimates, not DG_m alone in general non-Markov self-adjoint setting; Boutayeb–Coulhon–Sikora arXiv1311.0367 concluding sub-Gaussian remark refers to Faber–Krahn and exit-time estimates. Prior Andres–Barlow regular local Dirichlet results and related Grigor'yan-Hu-Lau theory have other assumptions. Direct searches for exact §4.9 general abstract implication, DG_m + diagonal without extra Markov positivity, and mth-order offdiagonal upgrade did not identify exact prior theorem. Exact repository source ID math/0609429 empty. Specialist priority provisional; no accepted external solution or first-priority declaration. 
Carron–Coulhon–Ouhabaz, J Evol Eq 2 (2002) 299–317, Proposition4.1 complex bounds already under full real pointwise assumption (2.3); direct https://www.math.sciences.univ-nantes.fr/~carron/Riesz_means.pdf. Sönke Blunck, J Aust Math Soc 82 (2007)149–162, DOI10.1017/S1446788700016001, Theorem1.1 and Remark1.2(d) explicitly prove angular endpoint improvement under full GGE; direct https://archive.austms.org.au/Publ/JAustMS/V82P2/pdf/q150.pdf. Their conclusions are credited, not separate solve claims. The present proof gives a direct bridge from the antecedents of the later 2008 question and preserves order m and angular decay. No physical heat-device validation or empirical claim.
