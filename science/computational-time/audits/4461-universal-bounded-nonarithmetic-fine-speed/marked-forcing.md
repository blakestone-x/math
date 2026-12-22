# Rate-free marked occupation forcing, seam averaging, and harmonic constant for bounded nonarithmetic laws

Dec22. Physical tilt exponent1, bounded nonempty iid families, bounded real jumps, normalized centered nondegenerate p. Assume nonarithmetic in additive sense (no support in dℤ), NO characteristic gap or rate. Incoming qualitative Blackwell overshoot/Poisson boundary lemma gives V(d)=d+c+o(1), b(d)=C+o(1), derivative constant γ, U_h=e^hΣ P(M_n≥h)→D_*>0, no rate. Killed-bin Green, Mallein, bounded-family derivative tail as in earlier notes. This is a genuine unselected qualitative-to-fast-averaged microscopic gate. Does not solve arbitrary actual selected heat transfer.

## 1. Uniform packet power tails without any convergence rate

Threshold occupation P_h normalized by e^-h U_h on M_n≥h, gaps h−X. Real weighted matching d=min(1,d1), norm Σe^-g(1+|g|). Unrestricted one-root Z_n=Σe^X(1+|X|) fractional moments q∈(0,1) uniformly bounded by killed derivative+upper contact tail C(1+ln y)/y. For direct threshold norm tail >B, truncate times n≤B^ε0 (e.g. ε0=1/4), scaled expected norm per n≤1+h+C√n, Markov; late Mallein gives ≤C(1+h+ln B) B^-c0 for fixed c0>0.

For h>r+R+2, expose first seam u=h−r. At any successful generation n at least one successful seam mark (descendant subtree reaching h) exists. Choose any such mark. Full threshold packet norm equals marked subtree norm plus omitted other branches. If full norm>B, then either chosen mark norm>B/2 or omitted norm>B/2. Bound indicator by **sum over successful marks** of these two indicators, not by coupling unique mark; excess mark count need not be small. Expected marked occupation e^-h∫π_u U_{r-o}, so first term normalized ≤C sup_{o∈[0,R]} P_{r-o}(norm>B/2), using U bounded above and lower uniformly at large thresholds. 

For second term, count omitted siblings by MRCA below seam x=u−z. Important counting distinction: we now charge every successful mark, not merely one successful-child event. For child at x', expected first seam marked-success count summed over terminal times equals
 ∫ e^{x'-u-o}π(do) e^{-(r-o)}U_{r-o} ≤C e^{x'-h},
exact stopped-weight cancellation and U bounded. For independent distinct sibling branch, relative threshold norm^q at the same remaining terminal time ≤C e^{q(x''−h)}(1+|h−x''|)^q uniformly n by unrestricted fractional bound. Conditional family dependence irrelevant (bounded child count and shifts, descendant subtrees independent). Subadditive q-power of union omitted branches, integrate parent unit-bin expected visits C(z+1)e^-x in seam-killed tree, geometric z sum gives
 e^h Σ_n E[Σ_successful marks (omitted norm)^q]≤C(1+r)^q e^-qr.
Thus normalized second term ≤C B^-q(1+r)^q e^-qr. This is an upper bound even when multiple successful marks have nonnegligible probability.

Take r=B^ε, ε<c0/2. If h≤2r direct tail ≤C B^-c; else above first term uses residual h'∈[r−R,r] direct tail≤C B^-c, second tiny. Hence uniform power norm tails for all large h, NO U convergence rate or overshoot comparison needed. Same argument for first-gap deep norm beyond G: use r=G^ε, ε<1/2; direct at r−o early n≤G scaled expected deep norm ≤C polynomial(G)e^-cG by tilted Hoeffding (threshold h'≪G, bounded n-step jumps, factor1+|g|≤C G initially), late normalized ≤C(1+r+lnG)/√G power. Mark omission threshold G^-p bound by exp seam. If h≤2r direct; otherwise union over marks. Gives uniform P_h(Σ_{g>G}(1+g)e^-g>G^-p)≤C G^-p' for some p,p'>0. Recenter +overshoot (factor e^-O(1+O)≤1), O≤G/4 except exp-small, so μ same. This produces all log norm moments needed by continuum reference despite arbitrarily slow renewal.

## 2. Qualitative strong threshold and tip independence

For h,h'→∞ common r=min(h,h')/2, mark mixture error in normalized d-Wasserstein ≤sup_{t≥r−R}|U_t−D_*| + C poly(r)e^-cr=o(1) (nonnegative count surplus and omitted siblings), no rate. Tilted seam overshoots π_{h−r},π_{h'−r} each W1→equilibrium O by qualitative Blackwell CDF; couple close in probability. For residual thresholds q,q'≈r with |q−q'|≤ε, nested same-tree/time success masses differ relatively by ≤C(ε+sup_{t≥r−R}|U_t−D_*|), shared threshold packet shift ε; uniform norm tail allows cutoff then ε↓0. Mark weights U_{r-o}/normalizer→1 uniformly. Hence P_h Cauchy and limit P^th in complete matching metric, qualitative only. Overshoot O_tip≥0 has exact tail P_h(O≥x)=e^-x U_{h+x}/U_h→e^-x; recenter tip continuous on tight norm/overshoot cutoffs. Threshold shift h→h+x exactly conditions O≥x and subtracts x, leaves recentered tip unchanged, atomless limiting Exp(1) gives independent μ. Thus bounded continuous marked tests converge, no rate. Weighted local exact-tip interval measures →D_* dm μ; entropy all-time telescope with uniform power tails from §1 gives D_* EH=1.

## 3. Marked Poisson equation with exponential forcing

Let f(P_tip,O) bounded, Lipschitz in packet under bounded strong metric uniformly O; for qualitative constant assume continuous also in O (bounded Lipschitz enough). Define
 U_f(h)= e^h Σ_n E[1_{M_n≥h} f(P_tip,n, M_n−h)].
It is bounded on right by ||f||∞ U_h and U_f(h)→L_f=D_* E_{μ⊗Exp}f qualitatively by §2. For h>R root n=0 not successful. Claim exact (P−I)U_f(h)=e_f(h) with
 |e_f(h)|≤ C (||f||∞+Lip_packet f)(1+h)^q e^-q'h
for some q'>0 fixed, independent of mark oscillation in overshoot (only bounded).

Proof at each generation n≥1 condition first family and its independent child descendant forests. For child i displacement δ, success means M^{(i)}_{n−1}≥h−δ. If no successful child both full and sum child terms zero. If exactly one success i, global tip equals δ+child max, and overshoot global M−h equals child's M−(h−δ) exactly. Recentered full packet differs from child tip packet only by adding other sibling descendants. Their weighted norms relative global tip bounded by relative threshold h norms (factor e^{-(M−h)}(1+M−h)≤1), and sum fractional q-power expected ≤C(1+h)^q e^-qh conditional first family, uniformly n, using independent siblings and uniform Z_n fractional moments. Since d truncated1, test difference ≤Lip f × omitted norm^q. Multiply independent successful child probability and sum over n,i; after e^h scaling its total bounded by C U_{h−δ}≤C. If ≥2 successes, difference between full test and sum successful child tests bounded by (M+1)||f||; conditional pair probability bounded by first success probability ×Ce^-h (one other via additive bound); sum scaled over n gives O(e^-h). This applies even if actual maxima tied. Hence total discrepancy as stated. Scaled sum child terms equals ∫p(dδ) U_f(h−δ), same physical tilted law. No continuity/regularity in h tested here, overshoot variable exact matches.

Extend U_f arbitrarily bounded far left (e.g.0), identity unchanged for h≫1. Let R0 compact centered ramp (P−I)=∂²(R0*·), mass m0=σ²/2. F_f=R0*U_f bounded right, F_f''=e_f exponentially small, so F_f' tends0 and
 F_f(h)=m0 L_f+O(C_f poly(h)e^-q'h), C_f=||f||∞+Lip_packet f.
Constant from qualitative U_f limit and compact convolution. This smoothed convergence is exponential for ALL bounded nonarithmetic p, even Liouville; actual U_f may converge arbitrarily slowly.

## 4. Exact rate-free averaged marked occupation lemma

Take smooth nonnegative w_R(r)=R^-1 w(r/R) with fixed C¹ compact w supported [1,2], ∫w=1, ||w_R'||₁=C/R. For every bounded overshoot shift o∈[0,R_jump] (R_jump fixed max positive jump),
 |∫ w_R(r) U_f(r−o)dr−L_f| ≤ C C_f/R + C C_f poly(R)e^-cR.
Proof integrate F_f against w_R and compare:
 m0∫w_R(r)U_f(r−o)dr −∫w_R(r)F_f(r−o)dr
 =∫ R0(z) ∫[w_R(r)−w_R(r+z)] U_f(r−o)dr dz.
Bound by sup|U_f| ×||w_R'||₁ ∫|z|R0(z)dz. Exponential F_f error uniform bounded o. Thus choosing seam depth randomly/artificially with w_R, R=l^B fixed power huge, gives arbitrary inverse-polylog accuracy for tests whose norms are polynomial l, even for Liouville laws where every individual feasible seam has slow overshoot convergence. This averaging is of marked expectation, not physical process modification. The actual terminal event and full winning packet do not depend on seam placement; pair/omitted charges uniformly exponential in R for r∈[R,2R]. Main late seam integrated λ(o) coefficient independent of r up to macroscopic O(R/L) shifts. Therefore if one has suitable actual near-wall exit heat comparison against these averaged mark tests, marked coefficient and count surplus can be controlled without microscopic rates. Remaining obstacle arbitrary-p killed interval heat at diffusive scale with enough accuracy, particularly deterministic forward root to near-wall and finite-time angular/adaptive tests; do not assert full transfer yet.

The lemma also applies to f=1, removing need for accurate pointwise U at chosen seam. If f depends Lipschitzly on extra bounded parameter o, constants uniform and integration in o allowed; no need regularity of λ beyond bounded finite measure. For endpoint intervals in overshoot, approximate smooth ramps and use limiting bounded Exp density, choose width l^-P and R power accordingly.

## 5. Rate-free harmonic finitepart via summable variance-sensitive error

True killed harmonic log telescope at B=e^{H-r}, left r+c−γ+o as before by qualitative derivative reward (H→∞ fixed r), prior-high charge exponential. All-time weighted marked interval limit D_* dm μ qualitative enough for fixed central r window; entropy and reference integrals same. Need transition V(k+g)=k+g+c+o(1) with no rate. Let ε_r=sup_{d≥r−B1 ln r−R_jump}|V(d)−d−c|→0. On central k∼r, old affine B0, fresh Y and true error E0,E have exact centered means, |E|≤C ε_r A, Var E≤C ε_r² A, VarY≤C r² A. Interpolation reciprocal covariance gives
 |J_k^V−j_{k+c}|≤C ε_r r A/(x+rA)^2, x=e^{k-r},
exact same variance-sensitive argument as polynomial harmonic note. Naive uniform x factor gives ε_r ln r, not enough. Instead use **uniform raw power tail §1** to sum:
 x times bound≤C ε_r [r A x/(x+rA)^2].
For x≤r, A≥1 ⇒ ≤C ε_r x/r. For x≥r, split A≤√(x/r) gives ≤C ε_r √(r/x), larger A term≤C ε_r and weighted occupation probability ≤C(x/r)^-c. Weighted occupation on each unit k/height bin bounded uniformly in positive heights (threshold U), raw tail transfers to killed subset after recenter shift within bin. x changes bounded factors on bins. Summing geometric x bins on both sides of r yields O(ε_r) with constant independent r. Thus affine replacement o(1) at arbitrary slow renewal convergence, before H→∞; V jumps irrelevant. Negative heights and far tails bounded as prior with uniform power/log moments, central k=r±B1 ln r captures except o(1) for large B1. Marked interval weak limit and continuous affine tests give
 D_*∫_{e^{k_safe-r}}∞ E j_{r+ln x+c}(P,x)dx = r+c−γ+o(1).
Comparison with r=s−ln s, ref k=s+ln(C_*A), derivative dominated by integrable log norm, same continuum entropy integral yields
 4c_*∫ E j_ref dx=2K[s−ln s−γ+ln C_*]−2c_*ℋ+o(1),
c_*=D_*K/2, EH=1/D_*. Renewal c cancels EXACTLY despite no rate.
Motion reference unchanged algebra. This closes full unselected harmonic constant qualitatively for arbitrary bounded nonarithmetic laws. Arithmetic versions replace continuum mesh accordingly, but current claim nonarithmetic only.

Status: rigorous unselected marked forcing + seam-average rate + harmonic no-rate gate, conditional only classical qualitative renewal and bounded moment Green/Mallein. Significant progress toward arbitrary nonarithmetic fine speed, but killed heat/actual absolute transfer still unresolved. Liouville rate obstruction still stands for individual seam, now bypassed for these averaged marked expectations. Independent internal cold audit passed.