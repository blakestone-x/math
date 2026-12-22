# Nonlattice harmonic finite part and exact motion/Jensen reference (continuum)

Dec22. Bounded-density physical tilt-exponent-one model from [microscopic-renewal.md](microscopic-renewal.md) and [strong-terminal-packet.md](strong-terminal-packet.md). K=σ²π²/2, derivative log constant γ, upper renewal V(d)=d+c+O(e^-ηd), terminal D_*, tip μ, c_*=D_*K/2, D_* EH=1. This proves exact unselected harmonic continuum constants; actual selected transfer remains separate.

## 1. Prior-high occupation charge, real intervals

For real h≥1,H=h+R0 and middle seam m=h+R0/2, let τ_H first full crossing ≥H. Show
 e^h Σ_n P(M_n≥h,τ_H≤n) ≤ C(1+R0)^C e^-R0/6.
As in general integer proof, if a successful terminal path crossed m, first-m crossing expected count ≤e^-m (stopped tilted weighted count1). Descendant summed terminal success at threshold h−m−o≤0, o∈[0,R], bounded C(1+R0)e^{2(m+R−h)/3}, hence charge ≤C poly(R0)e^-R0/6. Otherwise choose successful path below m and prior-high path, MRCA x<m (distinct child branches). Integrated parent visits per unit bin at x bounded C(m−x+1)e^-x by killed Green. One child reaches H ever with probability≤Ce^{x-H}; other summed terminal success ≤Ce^{x-h} for x≤h−R or ≤C(1+(x−h)_+)e^{2(x−h)_+/3} for higher x. Conditional independence, bounded pair counts, geometric unit-bin sum yields ≤C poly(R0)e^{-2R0/3}. Applies also to killed tip packet at ≥h with full prior contact (subset of event). No exact-height atom needed.

## 2. True renewal harmonic log telescope and continuous limit

For real upper H kill ≥H, D_n^H=sum e^X V(H−X). For nonempty killed tip m<H, depth k=H−m, define B_k(P)=Σ e^-g V(k+g), fresh harmonic B̃_k=Σ_child e^{-g+δ}V(k+g−δ), V=0 at nonpositive so exact overshoot killing. Conditional EB̃=B. Define J_k^V(P,x)=ln(x+B_k)−E ln(x+B̃_k)≥0. For scalar B=e^{H-r}, real r>0 fixed before H→∞, exact log telescope
 B ln(1+V(H)/B)−B E ln(1+D^H/B)
 = B Σ_n E J_{H-m}(P_tip,B e^{-m}).
Left initial H+c+o_H(1); full derivative log reward H−r+γ+o_H(1). Difference killed/full supported on τ_H<∞, probability≤e^-H, tail 𝒟≤C/y. Thus log difference after multiplying B≤B∫_0∞ min(e^-H,C/[B(e^t−1)])dt≤C(1+r)e^-r. Left tends r+c−γ+O((1+r)e^-r).

For k≥k_safe=R+2, harmonic child-to-parent coefficients e^δ V(k+g−δ)/V(k+g) lie in compact positive interval, parent harmonic variance≤C k²A by exponential weighting and bounded jumps. Hence 0≤J_k^V≤C and ≤C k²A/(x+kA)^2. For 0<k<k_safe merely J≤ln(1+C(kA+A1+1)/x), where A1=Σg e^-g≥0 for tip packet. On killed tips in real unit height bin [h,h+1), scaled weighted occupation bounded by C U_h; marked raw/log tail from threshold law at h transfers to killed subset by monotone dominance of norm (recenter shift by O≤1), regardless prior contacts. For x≥2k, split A≤√(x/k) to obtain x E_scaledocc J≤Ck[(x/k)^-1/2+(1+ln(x/k))(x/k)^-1/6], uniform positive h; for x<2k use Cx, bounded k use Cx(1+|ln x|). Same estimates for limiting μ and affine j. Variation of x,k across unit bin bounded factors, all constants fixed. Negative heights h≤0 have scaled occupation C(1+|h|)e^{h/3}; far h<−B0 ln H contribution o_H via xJ≤Ck and geometric sum. For remaining negative bins k≈H, x=B e^-h exponential; direct short-time Markov plus Mallein tail gives raw norm tail ≤C(1+|h|+ln y)y^-1/3 for y≥e^-h, choose y=√(x/k) large enough. Summed contribution negligible. Tip at root n=0 among h=0 handled same.

Central k∈[r−B1 ln r,r+B1 ln r], x=e^{k-r}, choose large fixed B1. Smaller k contributes o_r by Cx and bounded k log; larger by preceding summable large-x bound. Uniform H≫r. Compare killed occupation to unrestricted weighted tip occupation on central k intervals: any difference occurs after prior upper contact, charge ≤C x poly(k)e^-k/6 on each unit bin from §1 and bounded j, sum o_r. For fixed r central compact k-range, H→∞, marked weighted tip occupation theorem gives weak convergence to D_* dm μ for Lipschitz tests; J_k^V test continuous jointly k>k_safe and packet. V bounded continuous on such depths, V(d)=d+O(1) and renewal density bounded on compact/large d gives Lipschitz there (V(d)=m E renewal count; derivative m u(d), uniformly bounded away from0 via renewal density on compact); weight-normalized sums continuous under matching, and fresh marks coupled. Denominator ≥x and test bounded on central range, approximate by Lipschitz if needed via norm cutoffs. Thus integral limit obtained. In central range, V(k+g)=k+g+c+O(e^-ηk) uniformly g≥0; fresh bounded offsets still exponential. Old/fresh total affine approximation relative ≤C e^-ηk/k, since harmonic ratios bounded positive, so J_k^V−j_{k+c}=O(e^-ηk/k) even arbitrary packet norms. Outside central omitted fixed small k, avoid negative affine fresh child by lower integration k_safe. Here
 j_ℓ(P,x)=ln(x+ℓ A+A1)−E ln(x+ℓ t+t1−Z)
 with fresh raw t, first gap t1 measured using old relative g, signed Z=Σ δ e^{-g+δ}. Et=A, Et1=A1,EZ=0.
Change variables dm=−dk, dx=x dk. Conclude
 D_* ∫_{e^{k_safe-r}}^∞ Eμ j_{r+ln x+c}(P,x) dx = r+c−γ+o(1).
This is continuous identity, no averaging phase, no floor or sawtooth.

## 3. Affine reference comparison and renewal cancellation

For s→∞ set r=s−ln s exactly real, k_ref=s+ln(C0 A) with fixed C0>0. For k≫R, conditional estimates j_k≤C k²A/(x+kA)^2, |∂_k j_k|≤C k A/(x+kA)^2 via centered covariance and bounded parent variance (t1−Z variance≤CA, means A1 possibly large). Pointwise for fixed packet and x=sv, k/s→1 yields s∂_k j_k(P,sv)→−v j'(P,v), where j(P,v)=ln(v+A)−E ln(v+t). Parameter difference exactly k_ref−[r+ln(sv)+c]=ln(C0 A/v)−c. On A≤e^{s/8}, v∈[e^{-s/4},e^{s/4}], both k∈[s/2,2s] eventually. Integrated derivative times logarithmic difference ≤C A(1+|ln A|+|ln v|)/(A+v)^2, integrable jointly via v=Ay and E ln A<∞. For huge A, conditional integral bound C(s+ln A) and power/log packet tails remove. Very small v and far v tails via j bounds (including omitted finite k range exponential) as previous lattice continuum proof; no angular gap expectation needed. Dominated convergence yields comparison
 ∫ E j_{k_ref}−∫ E j_{r+ln x+c}
 = (ln C0−c) EH + ∫ E[ln(A/v)(−v j'(P,v))]dv+o(1).
Given packet, z=t/A compact positive, Ez=1, letting v=Ay,
 −v j' =1/(1+y)−E[z/(z+y)].
Integral −ln y of this difference (times A) equals −(A/2)E z(ln z)^2, using finite cutoffs and cancellation of log-square divergent terms by Ez=1. This calculation as lattice proof, integrability from Var(z)≤C/A and denominator (1+y)^2. Write ℋ=E[t(ln(t/A))²]<∞. Since EH=1/D_*, harmonic integral gives (r+c−γ)EH; comparison adds (ln C0−c)EH−ℋ/2. Thus c cancels exactly:
 4c_* ∫_0∞ E j_{s+ln(C0A)}(P,x) dx
 =2K[s−ln s−γ+ln C0]−2c_*ℋ+o(1).

## 4. Motion reference and candidate actual constants

Conditional motion reciprocal integral (same algebra as lattice at β=e):
 4c_* ∫ E[t ln((B+t)/(B+A))/(B+δ0 t)] dB
 =2K[l−ln l−ln(4(α−2))]−2c_*ℋ+o(1),
 l=ln L, δ0=4(α−2)l/L, s=(α−2)l.
This follows from previously audited compact-z orientation integral with conditional Hessian domination; no lattice assumptions. With C0 intended continuous local C_*=κ0/C, actual M/D transfers would yield exactly these reference values, log-square and ln l cancel, and eigenvalue term −K/L²+2Kαl/L³ gives 6K l/L³ final. Continuous trim predicted g_*=−c+μ3/(3σ²); resulting speed −K/L²+6K l/L³+2K[γ−ln(4C_*)−g_*]/L³+o. This last speed remains conditional on actual selected gates, not claimed established here.

Research status: rigorous continuum harmonic and exact reference integrals independently internally cold audited; see the full [theorem](theorem.md).