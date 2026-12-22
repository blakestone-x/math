# Universal q-scale completed proxy approximation and original moment budget
Dec22. In arbitrary-source high-fill near-counterexample Ψ≥Λ_m−o(q), q→0, q>1/(2m), ℓ=log1/q, set symmetric degree-product P_s=e_s^{−(k−1)}∏Z_i(s), Z_i=E D_s^{b_i}. Then
 |t(T,X_q)−P_q|=O(q³ℓ²)=o(q),    −log P1≤ℓ+1+o(1),    P1≥(e^{−1}−o(1))q.
Furthermore pair root moments satisfy Z_i(1)Z_j(1)≥(e^{−1}−o(1))q for any TWO distinct core vertices (not only neighbors); hence max(Z_i,Z_j)≥c√q. Restrict remaining shape-adaptive endpoint qΔ>1/100 (1757 otherwise), then universal δ≤C qℓ and δ/√q→0. These bounds are useful for high-risk hub cuts and normalized tilt coupling. Independent audit requested.

## 1. Completed hybrid relative telescope using local moment deficits, no max-degree assumption
From 1756 §1, Σ_i−log Z_i(q)=O(qℓ), so γ_i=1−Z_i(q) satisfies Σ γ_i=O(qℓ) and max γ_i→0. Consider any hybrid with each core edge X_q or Q_q, pendant factors integrated (or full tree, edges to leaves irrelevant). Any normalized side rooted message f_v=F_v/μ_v can be bounded by 1+Cγ_v uniformly, via induction independent of source max degree: actual child factor X_q f_i≤1, and if child f_i≤2 then X_q f_i≥1−2q u. Rank-one factor after constant removal exactly D_q≥1−2q u. Thus local product G_v≥(1−2q u)^d with d=deg(v)−1 (including pendant leaves which give D_q), while G_v≤1. For q≤1/2, concavity of z↦1−(1−z)^d gives 1−(1−2q u)^d ≤2[1−D_q^d]. Hence E G_v≥1−2(1−E D_q^d)≥1−2γ_v≥1/2, proving f_v≤1/(1−2γ_v)≤1+Cγ_v≤2. Original leaves f=1; all scalar rank factors positive. Mean1 implies ||f_v−1||1≤Cγ_v.

Replacing a single core edge by Q_q, side means cancel from ratio; normalized pair integrals a=∫X_q f_vf_w, b=∫Q_q f_v f_w≥1/2 by f≤2 and δ small. Rowzero R_q with sup≤Cq gives
 |log ratio|≤Cq ||f_v−1||1 ||f_w−1||1≤Cq γ_vγ_w.
Telescope all core edges, sum ≤Cq(Σγ)^2=O(q³ℓ²). Hence |log(t_q/P_q)|=O(q³ℓ²), and absolute discrepancy same or smaller (both ≤1). This is source-universal *sharp loss-scale* completed proxy approximation; no original normalized concentration needed.

## 2. Near-opt moment budget sharpens through completed proxy
Scalar trial loss ≤q(ℓ+1+o1), t_q≥1−q(ℓ+1+o1), so by §1 P_q≥1−q(ℓ+1+o1). Therefore −log P_q≤q(ℓ+1+o1) (qℓ²→0).
Let d_i=Z_i(1)^{1/b_i}≥e, e=1−δ. Minkowski Z_i(q)≤(1−q(1-d_i))^{b_i}≤exp[−q b_i(1-d_i)]. Since P_q=e_q^{−(k−1)}∏ Z_i(q), we obtain
 Σ b_i(1-d_i)+(k−1) log e_q/q ≤ −log P_q/q≤ℓ+1+o1.
As δk≤Cℓ, log e_q/q=−δ+O(qδ²), total error o1. Thus effective missing rates Σ b_i(1-d_i)−(k−1)δ≤ℓ+1+o1. From universal δℓ→0 (1755) and Σ b_i(1-d_i)=Oℓ, log expansions give
 −log P1= Σ b_i(−log d_i)+(k−1)log e
 =Σ b_i(1-d_i)−(k−1)δ+o1≤ℓ+1+o1.
Now every Z_i(1)≤e, so B_i=−log Z_i≥−log e. For distinct core i,j, subtract remaining k−2 minimum terms:
 B_i+B_j≤−log P1−(k−1)log e+(k−2)log e≤ℓ+1+o1.
Thus Z_i Z_j≥c q and max Z≥c√q. More generally Σ_i(B_i+log e)=−log P1−log e≤ℓ+1+o1, each nonnegative; hence #i with Z_i≤1−ε is O(ℓ/ε) for ε≫δ.

## 3. Source-adaptive endpoint removes large δ/√q issue
If qΔ≤1/100 exact already 1757. Otherwise dropping a Δ-star: completed loss≥δ(1−(1−q)^Δ)≥cδ, so δ≤C qℓ. Thus δ/√q≤C√q ℓ→0 and δ times any polynomial ℓ decays. Under pure tilted core weights D_s^{a_i}/E D_s^{a_i} with exponents a_i≤b_i, mean of u ≤δ by monotonicity; at least one of any pair has normalized density ≤1/(c√q) since Z_s≥Z1 and larger endpoint moment≥c√q. Its edge missing expectation against any other pure degree tilt ≤C δ/√q. For a finite/poly(ℓ) number of cuts between high-risk vertices (moments ≤1−ε), total pair coupling o(1/ℓ) under *pure* tilt measure. Actual normalized rooted messages may be unbounded and require separate relative control. This is next barrier; no full original-density proxy approximation claim.

Additional consequence using 1756 moment Jensen overhead: P_q≤G(P1^{1/m})^m exp(−c q S(1)), and −log P1≤ℓ+1 implies 1−P_q divided q ≥−log P1+c' S(1)+o(1). Thus any sharp original-density lower bound t1≥P1 exp[−o(S(1))−o(1)] would immediately force S(1)→0, P1∼q, t1∼q by scalar loss optimization. This identifies exact target.