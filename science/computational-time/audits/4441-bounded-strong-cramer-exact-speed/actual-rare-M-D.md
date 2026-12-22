# Actual strong rare marked interval transfer and M/D for bounded Cramér laws (no density)

Dec22 exploratory component. Strong nonlattice bounded centered tilted p with Cramér uniform modulus gap off0; may be non-spread-out. Use microscopic smoothing/strong packet proof [microscopic.md](microscopic.md) and interval heat toolkit [interval-heat.md](interval-heat.md). Incoming actual stationary macro/profile and positive projector rates (separate). Extends mixture actual transfer with explicit interval-mark integration in place of TV; no full selected theorem yet.

## 1. Conditional rare scale and interval seam flux

Same actual good-state reduction as mixture: old top0, W, real k, S=W e^-k/L², T≈bL²; necessary-root Mallein upper ≤CS all starts, bad mass via EP2/strong tail, nonbulk charge weighted entropy and profile. Bulk roots j/L∈[δ,1−δ], narrow/wide lower walls as before, seam u=k−r. Tilted first exit overshoot measure H_{T-n}(j,do). Raw crossing expected e^{-j-u-o}, terminal success e^{-(r-o)}g_{r-o,n}; product e^{-j-k} exact. For short n≤M, interval heat §5 gives every interval I⊂[0,R]
 |L² H_{T-n}(j,I)−A_b(j)∫_Iλ(o)do|
 ≤[C_p l^-p+C n/L²]|I|+L² E_L,
 A_b(j)=BM inward derivative at j/L, E_L exp-small.
Uniform deterministic bulk root, A_b bounded polylog (indeed fixed b smooth), λ bounded as integral bounded V against p. All-time total seam mass ≤Cδ^-2/L²; long delay sum sup_o g≤C(1+r+ln M)/√M via Mallein, negligible. Short r=M choices as prior large seam r=4l, M=√L and small seam r=C_r ln l, M=l^B. Short marks cannot reach lower.

## 2. Interval approximation integrates arbitrary strong packet test, despite singular overshoot

For bounded strong-Lipschitz test f on threshold packet, define 
 G_n^f(h)=e^h E[1_{M_n≥h} f(P_{h,n})],
h∈[r−R,r], where P_{h,n} threshold relative gaps h−X. Norms ||f||∞,Lip f may be polynomial l (take arbitrary stronger rates). Need compare ∑_n∫ H_{T-n}(j,do) G_n^f(r−o) to BM λ integral with arbitrary inverse-polylog **without TV**.

Partition [0,R] into disjoint half-open bins I_b width≤η=l^-B0 (last possibly shorter; endpoints handled by interval kernel; singleton endpoint at R can be extra bin of length0). Fix lower threshold h_b=r−sup I_b for all o∈I_b (so common success event at higher h⊂success at h_b). For h_b≤h≤h_b+η, difference of scaled mark expectations at h and h_b bounded uniformly per n by C_test times
 η e^{h_b}P(M_n≥h_b)
 + e^{h_b} P(M_n∈[h_b,h_b+η]) 
 + η R_norm e^{h_b}P(M_n≥h_b)
 + e^{h_b} P(M_n≥h_b,weighted threshold norm>R_norm).
Reason: scaling e^{h−h_b}=1+O(η); missing threshold success within interval; common threshold packet shifts every gap by h−h_b, self matching cost≤Cη norm, truncate at R_norm and bound bad by 2||f||. No continuity of terminal distribution or conditional packet as h changes required. Sum across all n. First/third sum U_{h_b} bounded, interval including endpoints scaled mass ≤C(η+poly(r)e^-c(r−R)) via exponential U and high tip atom bound, bad norm via uniform occupation power/log tail ≤C R_norm^-c. Thus
 Σ_n sup_{o∈I_b}|G_n^f(r−o)−G_n^f(h_b)|
 ≤C_test[η(1+R_norm)+poly(r)e^-c(r−R)+C R_norm^-c polylog].
Uniform bins b. Choose R_norm=l^A sufficiently large, η=l^-B0 with B0≫A and desired p, r small seam exponent C_r≫p; bracket as small as any requested inverse-polylog.

For actual H short n≤M, interval mass H(I_b)≤C L^-2 |I_b|+E_L (error coefficient absorbed; BM derivative bounded); normalized accumulated bin replacement error ≤C_test bracket ×Σ_b (|I_b|+L²E_L)=O(bracket) since O(l^B0) bins. Main λ measure same with bounded density, replacement error O(bracket). For constant-in-bin G_n^f(h_b), interval discrepancy times |G_n| summed bins and n costs ≤C_test (C_p l^-p+M/L²+L² E_L/η) Σ_n sup_{h∈[r−R,r]}g_{h,n}; latter≤C(1+r) by Mallein. Choose p stronger, λ integral and actual overshoot mark expectations differ arbitrarily inverse-polylog after L² normalization. Long n>M use total seam mass bound×sup g tail. Main sum over n now exactly U_{r-o} E_{P_{r-o}}f, exponential convergence microscopic ⇒ D_* E_{P^th} f uniformly o. Integrate λ, aggregate σ²/2. This proves strong marked count expectation in threshold packet metric, no regularity in o assumed and no TV error.

The same partition works test jointly depending Lipschitz on o by adding η×sup mark mass term, or bounded fresh marks coupled via matching; not needed for initial threshold packet f. Norm high event relative polynomial probabilities under actual mark law similarly via bounded Lipschitz cutoff or direct occupation tail partition.

## 3. True selected threshold union, recenter and adaptive B density

Large seam r=4l: same-root pair excess below seam from integrated unit-bin Green, bounded child pairs and stopped raw count, terminal success ≤Ce^-r, normalized O(L²e^-r); distinct old-root overlaps O(S²). Narrow cap genuine retention and wide selected lower ancestry charges unchanged. Compare actual threshold hit to large-seam count expectation, coefficient D_* K e^-Kb/2 from ordinary sine weighted BM derivative. Small seam r=C_r ln l, M=l^B: strong threshold packet mark count approximation above compared to large-seam true union; count surplus nonnegative, hence normalized multiplicity/exception l^-p. Omitted same-root sibling subtrees charge by point-time **unit-bin** upper C(z+1)/(δL)² near seam, success delay weighted √n via Mallein, independent omitted sibling raw-gap expectation; geometric bins yield normalized E omitted norm≤Cδ^-2 e^-r[(1+r)ln L+(ln L)²], choose r large. Thus actual winning-root full threshold packet law approximates P^th in strong matching metric up to arbitrary inverse-polylog normalized errors. Recenter tip and overshoot with norm/overshoot cutoffs; limiting Exp(1) independent μ, actual finite atoms via interval smoothing (boundary mass controlled by exp limiting density and BL error). No TV or exact tip atom.

Other-root background root-deleted necessary-hit independence, continuous KMT expectation and unit-bin variance exactly previous mixture proof. Actual angle old/fresh winner at scale **a=l/L**, short mark polylog gap depth, matched independent fresh families (bounded displacement, arbitrary singular), omitted test norm, deterministic deep count >2L. B_old∈[d,ed): choose k=ln(W/(ed)), overshoot Jacobian B_old=ed e^-O with limiting density e^-O dO, so current background B=e^-Kb B_old density c_* L^-2 dB μ exactly, c_*=D_*K/2. No Haar mod1 or finite-time actual density needed.

## 4. Late seam J-sensitive upper without extra l

Same real static upper as mixture: low ancestry charge, roots above seam direct terminal, early seam total stopped raw mass × late delay bound Cl/L³. Late exits t~L², source nearest margin d_x. Interval heat §5 gives overshoot measure H_t(x,I)≤A_x |I|+ε, A_x=C(d_x+1)/L³, ε=Ce^-cL², every interval. For each n, g_{r-o,n}=e^{r-o}P(M_n≥r-o). Condition terminal M_n=m; function e^{r-o}1_{o≥r-m} on [0,R] nonnegative with upper level sets intervals. Layer cake applies interval domination: integrate ≤A_x ∫ function do +ε sup function. Average terminal m error ≤ε e^r P(M_n≥r-R) ≤Cε sup_o g_{r-o,n}. Sum n main ∫U_{r-o} do≤C (uniform terminal occupation), error exp×Σ sup g=O(l exp). This avoids spurious l factor from crude overshoot total-mass×sup delay estimate. After raw seam cancellation e^{X-z}, initial clipped strip principal margin average ≤C(J_++a), yields exact P(F_T≥z|cloud)≤C W e^-z L^-2(J_++a). No density assumption.

## 5. Actual M/D absolute complements and references

Central lower all starts from interval heat band, tiny seed cap exponential, small root recovery survival/variance unit-bin estimates as earlier. Weighted stopping anchor, inverse tails and conditional signed bounds use only upper heat and stationarity, no density. J-sensitive estimate §4 retains exact power needed weighted complement; real thresholds and reset scope same. Thus actual complements remove too-small/large B_old, large w, weak bulk weighted states as in branching-nonlattice-actual-M-D-1052.md §§1–2. Adaptive strong interval kernel §3 gives same joint marked/background/angle law for each polylog bin. Normalize M linear by (a+d)/θ and centered D by (a+d)^2/a², conditional Hessian and independent fresh background variance exact, cutoff error arbitrary inverse-polylog; strong real matching applies fresh singular displacements identically. No mean gap assumption. Continuum harmonic finite part and entropy supplied by microscopic Cramér note (all-time marked weighted density limit, not actual generation density), same reference. Therefore absolute M,D limits unchanged:
 L³ EM=2K[l−ln l−ln(4(α−2))]−2c_*ℋ+o(1),
 L³ ED=2K[(α−2)l−ln l−ln(α−2)−γ+ln C_*]−2c_*ℋ+o(1).
Here C_* from actual continuous local slope, own γ,D_*,ℋ; no phase. Conditional on incoming actual stationary/local/positive-projection and audited microscopic+heat. Final Q trim constant separate.

Research status: substantive interval mark transfer for strongly nonlattice bounded laws, no density and no TV overshoot required. Independent internal cold audit passed. Full local/trim and all component audits passed; see [assembly](theorem.md).