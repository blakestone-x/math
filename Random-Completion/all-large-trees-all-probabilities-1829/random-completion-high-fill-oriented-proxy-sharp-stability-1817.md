# Arbitrary-source high-fill sharp stability via sparse high-risk orientation
Dec22. **Candidate lemma:** For arbitrary trees near-counterexample Ψ≥Λ_m−o(q), q→0, q>1/(2m), remaining qΔ>1/100 (else 1757 exact), there exists a source orientation proxy P_s^or retaining all degree exponents except one decrement at designated children of a poly(log1/q) set of high-risk hubs, such that
 P1^or/q→1, t1/q→1, (1−t_q)/q−λ*→0,
 aggregate retained Hellinger Σ_{i:c_i≥2}H_i^or(1)→0,
 and stronger scalar Jensen slack Σ_i J_i^*/q→0, defined below.
No source degree or core restriction. Lost unit-exponent children c_i=1 and relative q-scale original discrepancy remain to complete exact theorem. This is a coarse **lower** orientation proxy argument, not symmetric P1 concentration. Independent audit requested.

## 1. Universal inputs and high-risk partition
ℓ=log1/q≤log(2m). From 1755, 1756 and 1808, δ≤C qℓ (since qΔ>1/100), δk≤Cℓ, Σ_i−log Z_i(1)=Oℓ, P1≥c q and any two distinct core i,j satisfy Z_i(1)Z_j(1)≥c q; t_q−P_q=o(q) for symmetric proxy. In particular each Z_i≥c q if k≥2 (k=1 already exact).
Let γ_i=1−Z_i(1), choose ε=ℓ^{−3}. High-risk set H={γ_i>ε}, h≤Cℓ^4. If H empty use low-only telescope below; otherwise choose h−1 core edges whose deletion separates all high-risk vertices into distinct connected components, one per component (minimal subtree joining H, iterative cuts). Replace each cut edge by rank-one D⊗D/e at s=1 (and analogous Q_s generally), i.e. artificial pendant factor D at each endpoint and denominator e; source degrees remain original. Let C components. After cuts, in one-high component with high h orient every surviving core edge incident h as directed h→child j, removing it to obtain disjoint low-only branches rooted at j. All other core edges ordinary. Root exponent c_i=b_i−1 at oriented child j, c_i=b_i otherwise. Let o=#oriented edges; scalar proxy
 P_s^or=e_s^{−(k−1−o)}∏ E D_s^{c_i},   Σ c_i=m+k−1−o,
where denominator counts all ordinary plus separating cut rank-one edges. Each c_i≥1; high hub c_h=b_h≥2. c_i=1 only original degree-two oriented child.

## 2. Low-only relative rank-one telescope at s=1
Within any low-only branch all own original moment deficits γ_v≤ε; degrees may huge. Any hybrid assigning actual X or Q to its remaining core edges, with all original/artificial leaves integrated, has normalized rooted f_v≤1+Cγ_v by local induction (same as 1808 at q): each actual factor X_s f_child≤1, if f_child≤2 then ≥(1−2s u)_+, rank-one after scalar removal D_s≥that. For depth d, 1−(1−2s u)_+^d≤2[1−D_s^d] by concavity/truncation. Thus normalized product mean≥1−2(1−E D_s^d)≥1−2γ_v and f_v≤1/(1−2γ_v). Mean1 gives L1(f_v−1)≤Cγ_v. Applies to reduced degree at oriented child and parent-side exclusions; all exponents ≤original b_v. Positivity of rank factors follows f≤2 and δ→0.
A single ordinary core edge replacement changes log density by ≤C s γ_vγ_w (s=1 here), since both normalized side integrals ≥1/2 (X_s pair missing≤4δ), rowzero R_s sup≤Cs. Sum over forest edges ≤C ε Σγ by rooting each tree and parent γ≤ε, child each counted once. Since εℓ→0, total log error over all low-only branches o(1). Their actual unnormalized densities μ_j therefore have product asymptotic to their rank-one proxies. Important: normalized rooted child f_j at its boundary to high h has f_j≤1+Cγ_j in actual branch as well.

## 3. Lower bound high hub component relative its oriented proxy
A component with one high h has true density (∏ μ_j) E G_h where
 G_h(x)=D(x)^{l_h'}∏_{j neighbors} X_1 f_j(x),
l_h' includes artificial cut leaves and b_h=l_h'+#children. As f_j≤1+Cγ_j, X f_j=1−Uf_j≥D−Cγ_j u. On u≤1/2, factors relative to D satisfy ≥1−2Cγ_j u≥0. Thus product ratio ≥1−2C u Σchild γ_j. On u>1/2 drop nonnegative. Pure degree tilt Y_h=d^{b_h}/Z_h has E_{Y_h} u≤δ (decreasing weight), so
 E G_h≥ Z_h[1−Cδ(1+Σchild γ_j)].
The same lower bound holds for high rooted *side* message with one parent core edge omitted, exponent b_h−1 and moment Z_h^-≥Z_h. All high vertices have b_hδ≥γ_h>ε (Bernoulli), and b_h→∞, so side exponent b_h−1 asymptotically ≥b_h/2.
Product of high hub lower errors over h≤polyℓ costs o(1) since δh +δΣγ=o1. Combine low-only branch proxies: modified forest with rank-one separating cuts has density ≥(1−o(1))P1^or. No upper comparison at s=1 yet.

## 4. Restoring separating cut edges costs only 1−o(1)
Need marginals under independent actual component embedding distributions including artificial cut leaves. High hub (or high-side message with one edge omitted) normalized f_h=G_h/E G_h, all child factors ≤1. Low child f_j L1 difference≤Cγ_j implies U f_j≥u−Cγ_j, so X f_j≤exp(−u+Cγ_j). Therefore G_h≤exp(−a_h u+CΣγ_j) with a_h=b_h or b_h−1. Lower mean from §3≥(1−o1)Z_h≥c q. Hence f_h≤C/Z_h in sup norm (G_h≤1), and f_h(x)≤exp(−a_h u+C'ℓ). Splitting u≥(C'+4)ℓ/a_h yields weighted mean E[u f_h]≤C ℓ/a_h+q³≤C δℓ/ε+q³ (by b_hδ>ε). Thus high messages have small missing mean polynomially times δ or q³.
Low vertex marginal in a one-high component: root path toward h. At first low vertex adjacent to high branch, other child messages low-only ≤2. Their product has expectation ≥1−2γ_v by lower pointwise (1−2u)_+^d; multiplying high branch factor costs at most E[u f_high] in expectation (all other factors≤1), so normalized low message ≤[1−2γ_v−E u f_high]^{−1}≤2. Then missing mean≤2δ, and subsequent low vertices along path similarly ≤2. This works for full-root marginal at any low vertex and side messages. No-high component marginal ≤2 directly.
Original t1 relative to rank-one modified density equals expectation under independent component embedding measures of ∏_{cut edges} e W(x,y)/(d(x)d(y)); identity holds a.e. because d=0 endpoints contribute zero original edge. Ratio≥e^r(1−Σ_cut E U), using d≤1 and union. For low-low pair expected U≤4δ, high-low ≤2 high missing mean, high-high choose larger moment endpoint Z≥c√q by pair budget 1808, sup density≤C/√q, other missing mean≤δ polyℓ+q³; expectation≤C√q polyℓ. r=h−1≤polyℓ, so Σ=o1, e^r→1. Thus universal lower
 t1≥(1−o(1)) P1^or.      (L)
This is a coarse factor lower, not relative Hellinger error.

## 5. Completed proxy comparison and strong Jensen gap budget
Oriented completed proxy differs from symmetric P_q by product of factors e_q E D_q^{b_v−1}/Z_v(q) at oriented children. Each such factor≤1 (decreasing degree tilt mean missing≤δ). Its log distance to0 ≤C q(δ−E_{D_q^{b_v−1}}u)≤C q γ_v(q), because normalized lower-power tilt L1 distance from uniform ≤C(1−Z_v(q))=Cγ_v(q), Z_v(q)≥1−O(qℓ). Total O(q²ℓ)=o(q). So t_q=P_q^or+o(q), using 1808.

Let Z_i^o=E d^{c_i}, d_i=(Z_i^o)^{1/c_i}≥e, G(x)=p+q x, θ_i=q d_i/G(d_i)≈q. Define exact individual Jensen gap J_i^*=1−E[(1−θ_i)+θ_i d/d_i]^{c_i}≥0; since E(d/d_i)^{c_i}=1, ordinary Jensen. For c_i=1 gap zero; c_i≥2, 1719 gives J_i^*≥θ_i(1−θ_i) H_i^or(1). Exact
 P_q^or=B_q^or ∏(1−J_i^*), 
 B_q^or=G(e)^{−r_o}∏G(d_i)^{c_i}, r_o=k−1−o.
Let D=(P1^or)^{1/m}∈[e,1]; latter because Σ c_i−r_o=m and r_o≥0, product moments ≤e^k, though e^k/e^{r_o}≤1. Weighted tangent log argument 1756 gives log B_q^or−m log G(D) ≤Cq Σ c_i(log dmax−log d_i)^2≤Cq δ Σ−log Z_i^o=o(q), as δℓ→0 and Σ−log Z_i^o≤Σ−log Z_i=Oℓ. No relative H control needed for coarse stability. Since P_q^or→1 and G≤1, Σ J_i^*=O(qℓ). Also −log P1^or=Oℓ (sum moments Oℓ). Uniform scalar expansion G(D)^m =1−q(−log P1^or)+o(q) follows m≥e^ℓ/2, qℓ²→0. Consequently
 (1−t_q)/q ≥ −log P1^or + Σ J_i^*/q −o(1).

Combine (L), put r=P1^or/q: near-opt total loss/q≤ℓ+1+o1 yields
 (1−o1) r − log r + Σ J_i^*/q ≤1+o(1).
Scalar convexity gives r→1, Σ J_i^*/q→0, and then t1/q→1 by same upper/lower loss. Completed loss/q=ℓ+o1=λ*+o1. Since J_i^*≥c q H_i for c_i≥2, aggregate retained Hellinger →0. For c_i=1, Jensen gap identically0 so no Hellinger control; these are oriented degree-two unit children (one pendant leaf after deleting giant edge). Main next issue strict positive covariance correction for lost unit variance and then relative original gain margin. This lemma is substantial universal q-loss-scale stability except lost units, not full exact q→0 yet.