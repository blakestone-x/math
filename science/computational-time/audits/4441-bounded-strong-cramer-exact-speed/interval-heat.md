# Quantitative interval killed heat for bounded strongly nonlattice p, even singular

Dec22 exploratory component. Bounded centered real p, variance σ²>0, strong nonlattice Cramér limsup|p̂(t)|<1, no AC convolution assumed. All heat statements are **interval measures**, not densities or TV. This note supplies prospective actual selected rare/local gates. Use microscopic Cramér frontier for V, overshoot. KMT Part II 1976 verified covers bounded iid.

## 1. Free smoothed density and uniform intervals

For small tilt q, φ_q(t) uniformly close to φ(t) on real frequencies (bounded steps), so uniform gap |φ_q|≤ρ<1 off any fixed sufficiently small neighborhood, choosing q0 correspondingly. Near0 characteristic modulus e^-ct², mean possibly μ(q)=O(q). Fix smooth compact probability mollifier φ supported [-1,1], and ε_n=e^-c0 n with c0 small relative −lnρ. The **smoothed** free law p_q^{*n}*φ_{ε_n} has density, Fourier φ_q^n \hat φ(ε_n t). Off near0 absolute integral ≤Cρ^n/ε_n exponentially small. Near0 uniform Gaussian expansion gives density sup C/√(n+1), centered density Gaussian variance σ²n + O(1/n) uniformly (φ ε negligible). Actual unsmoothed interval I bracket by smoothed mass on I expanded/shrunk by ε_n; hence for every interval I (open/closed/half-open) 
 P_q(S_n∈I)≤C (|I|+ε_n)/√(n+1),
 and centered
 |P(S_n∈I)−∫_I Gaussian_{σ² n}(y)dy|≤C |I|/n+C e^-c n.
Finite n small absorb constants and additive exp term; singleton atom bound included. Tilt q=c(y−x)/(n+1) gives exp(-c displacement²/(n+1)) on unit or smaller endpoint intervals near y. No assertion of singular law's density.

Adjacent-time free Kolmogorov bound: smooth p^n and p^{n+1} by same ε_n. Fourier difference φ^n(1−φ)\hat φ(ε_n t) near0 O(t²)e^-cnt² centered, off gap exp integral. Thus smoothed density difference sup C n^-3/2. Integrate over central width C√n ln n, Hoeffding tails exp, squeeze smoothing endpoints with ε_n using density sup. Kolmogorov discrepancy≤C ln n/n. This replaces TV in deterministic local fixedness: for n≈x≫1, restrict y=x−S_n to [x−C√n ln n,x+C√n ln n]; expected total variation of u=e^yH(y) over interval ≤C x√n ln n (variation ≤2∫u+endpoint values via monotone H and multiplier), mean m(y)=O(1+y_+). Integration by parts against free signed law discrepancy gives E|P^n u(x)−P^{n+1}u(x)|≤C x(ln n)^2/√n+tails=o(x); tails weighted by mean m≤C(1+x+nR), Hoeffding. Thus prior d=o(x) proof goes through even when adjacent convolution measures mutually singular. 

## 2. Killed interval heat upper via path translation, not density

Tilt halfline survival bound as before: ≤C min(1,(d+1)[(n+1)^-1/2+|μ|]) by quadratic exit h=min(√n,c/|μ|). For interval I length≤1 near y, split time thirds; ignore middle killing for upper bound. Condition first path surviving, endpoint x1, and final increment path of last block. Allowed middle endpoint z such that last path survives strip and ends in I is intersection of intervals (each path condition a<z+partial sum<H), so an interval J length≤|I|, possibly empty. Middle free interval upper ≤C(|J|+ε_m)/√m; if J empty probability0, additive harmless. Average |J| over final paths equals ∫_I P_z^reverse(last block survives) dz by Fubini and translation from starting z to terminal y (reverse increments −δ in reverse order). Thus upper
 C/√n [P_x(first survives)∫_I P_y^rev(last survives)dy + e^-cn].
Apply path tilt q=c(y−x)/(n+1) and survival bounds. For unit I absorb exp add into polynomial prefactor, get same two-end heat upper
 C(d_x+1)(d_y+1)(n+1)^-3/2(1+|x−y|/√(n+1))² e^-c|x−y|²/(n+1).
One-ended version similarly, diffusive opposite-wall and separated bin uppers unchanged. For small near-wall interval I⊂fixed-width band and n~L², retain length factor:
 P_n^kill(x,I) ≤ C(d_x+1)(d_y+1)|I|/L³ + Ce^-cL².
This interval domination replaces density upper in late J-sensitive seam. n=0 atom separate. Killed Green per unit bin from positive-run gambler unaffected.

## 3. KMT bulk endpoint interval approximation

n~bL², strip width≈L, target bulk interval I distance≥δL from walls (δ inverse polylog), reserve m=L^1.6 free steps. Paths exiting wall during reserve then ending anywhere in bulk require displacement≥δL−R, probability≤exp(−cδ² L^.4) by Markov at first exit/Hoeffding. Ignore them at this absolute uniform error (even tiny I). Free last m interval law given midpoint Z approximates Gaussian integral over I with O(|I|/m+exp−cm) uniformly all Z. Gaussian integral as test midpoint has sup≤C|I|/√m, derivative≤C|I|/m. KMT midpoint coupling O(ln L) and survival mismatch O(ln L/L), original/Brownian strip sandwich as before, yields
 |K_n(x,I)−∫_I L^-1 p_b^BM(x/L,y/L)dy|
 ≤C |I| L^-1.6 ln L+C exp(−cδ² L^.4)
uniform all deterministic x,I. KMT exceptional probability can be assigned density-test error ≤L^-A sup≤|I| L^-A (choose strong A); no need exp KMT failure. Brownian reserve exit similarly exp. Same reverse and halfline, strips shifted O(l), time compact b.

## 4. Reverse near-wall entrance interval, tests of bounded variation

From lower wall depth d∈(0,R'] fixed bounded (V(d)>0 uniformly), stop inward m0=L^.6 before wall. Exact harmonic gives inward prob V(d)/(m0+O(1)); exit time≤C(d+1)m0, late τ>L^1.6 as usual. Early apply §3 and BM Taylor, multiply inward prob. For any unit bulk interval I,
 |K_n(lower+d,I)−∫_I L^-2 V(d)∂in p_b^BM(0,y/L)dy|≤ C L^-2−η poly(l)
(and uniform over subintervals, not TV). Late charge via one-ended separated bin bound (m0+1)/(δL)^2 gives normalized L² error O(L^-.4 polylog). Nonbulk all-target bin upper C(d+1)/L². Thus reverse entrance comparison integrates any f bounded variation per unit bin, error ≤C L^-2−η poly(l) Σ_bins(sup|f|+Var_I f), by Stieltjes integration by parts against signed interval cumulative discrepancy. In particular empirical u0=e^x H0 monotone H0, on each unit bin sup+Var≤C∫ preceding bin u0 (variation of product controlled by jump-tail total and derivative positive factor), sum≤C L²; local actual heat matching unaffected. For smooth compact BM tests, global bounded variation even easier. Central band lower arbitrary d>0 follows inward forced step + §3 integrated band and bounded overshoot, exactly prior. 

## 5. Forward near-upper interval law from deterministic root

Need exact rare seam from fixed root x, cannot transpose densities. Split n halves, restrict intermediate z bulk at margin δ'L. For any near-upper target interval Y⊂(H−R',H), condition second-half increments. Allowed starting z in bulk surviving final strip and ending Y is single interval J; error first-half §3 integrated over that J bounded C |J| L^-1.6 ln L+exp−c(δ')²L^.4. Average |J|=∫_Y P_y^rev(second survives with endpoint restriction)dy≤C|Y|/L since near-upper y gap≤R'. Thus first-half approximation error≤C |Y|L^-2.6 ln L+exp-small. Main first-half BM density integrated over allowed z: by exact Lebesgue duality
 ∫_Y dy∫_{z bulk} [L^-1 p_{b1}^BM(x/L,z/L)] K_{n2}^{rev}(y,dz).
Reverse entrance §4 tested against smooth BM density (sup/variation per bin O(1), L−1 factor), yields main ∫_Y L^-2 V_dual(H−y) ∂in p_b^BM(x/L,upper)dy plus O(|Y| L^-2−η polylog). Extending intermediate BM integral beyond bulk strips costs O((δ')²|Y|/L²). Actual nonbulk intermediate contribution: per unit bin first-half mass≤C/L; second half near-upper interval Y bound from §2 ≤C(d_z+1)|Y|/L³+exp. Sum O(δ'L) bins gives C[(δ')²+L^-2]|Y|/L²+exp. Hence for every interval Y within near-upper fixed band,
 |K_n(x,Y)− ∫_Y V_dual(H−y) ∂in p_b^BM(x/L,upper) dy /L²|
 ≤C_p |Y| L^-2 l^-p+E_L,
 E_L≤C_p exp(−c_p L^.4 poly(l)^-1)
for any fixed p by δ' inverse polylog. Uniform deterministic bulk x; no actual density. If BM intermediate derivative test approximation includes subinterval endpoint jump at chosen bulk cutoff, its variation bounded as handled. Fixed target gap band [1,2] lower c/L² follows.

Push last arbitrary p step to overshoot interval I⊂[0,R]: preimage parent y for each δ is interval Y∩(H+I−δ), length≤|I|. Integrate above inequality over p(dδ). Main overshoot density λ(o)=∫_{δ≥o}V_dual(δ−o)p(dδ), aggregate σ²/2 by harmonic ramp flux; get interval discrepancy
 |H_t(x,I)−L^-2 ∂in p_b^BM(x/L,upper)∫_I λ(o)do|
 ≤ C_p |I| L^-2 l^-p+E_L
uniform fixed b compact, time shift n residual add O(|I| n/L^4). All-time seam total mass from separated bulk near-upper band ≤Cδ^-2/L² by unit-bin bound. Late seam near-upper interval domination from §2 pushes p similarly:
 H_t(x,I)≤C(d_source+1)|I|/L³+Ce^-cL² for t~L².
This yields J-sensitive terminal upper via nonnegative BV mark functions g_{r-o,n}; if measure μ(I)≤A|I|+ε for every interval, then for g≥0 BV, ∫g dμ≤A∫g+ε(O(Var g+||g||∞)) by level-set interval components/coarea, or specifically g=e^{r-o}P(M_n≥r-o) layer cake of nested tail intervals. Var g≤C sup_o g on fixed o∈[0,R]. Sum n main ∫U≤C, residual exp×Σ sup g=O(l exp), no l loss.

## 6. Short-block and near-wall return lower

Exactly mixture heat method uses only band probabilities: horizon L²/(B ln L) split ≍lnL blocks scale ℓ=L/lnL, compact interior band moves ≤Cℓ per block, §3 integrated band lower constant, first inward buffer c/ℓ, last near-wall band c/ℓ² by §5 scaled ℓ. Product ≥L^-C. Near-wall return t≥C lnL up to 2L²/(B lnL), thirds scale √t, first inward band≥c/√t, middle≥c, final fixed near-wall band c/t via §5; product c t^-3/2. Reciprocal and all-start central bounds follow; all suffix variance upper from unit-bin heat. No density or spread-out premise.

Status: interval heat toolkit and local free adjacent-time comparison proved under strong nonlattice Cramér, independent internal cold audit passed. Actual mark integration requires interval partition (not TV), addressed next. This is one component; see [assembly](theorem.md).