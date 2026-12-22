# Exact high-fill ZWW for polylogarithmically growing nonleaf core, arbitrary pendant sizes
Dec22. **Candidate theorem.** Fix C. Along any m→∞, q→0, q>1/(2m), nonleaf count k≤(log1/q)^C, every graphon obeys exact gain and equality classification for all sufficiently large indices. Together with q≤1/(2m) and q≥q0 this extends prior all-p fixed-core theorem to slowly growing cores on high-fill scale. No restriction on source max degree or individual pendant counts. Uses aggregate sharp stability 1804 and new Hellinger normalized rooted relative edge telescope; independent audit requested. Primary ZWW arXiv:2612.25514v1 Conj6.1.

## 1. Setup and base Hellinger quantities
Assume contrary sequence Ψ≥Λ with irregular or nonoptimal regular W. Put ℓ=log1/q, d=1−u, δ=Eu, D_s=1−su, X_s=1−sU, Q_s=D_s⊗D_s/e_s, e_s=E D_s, R_s=X_s−Q_s rowzero, sup≤Cs, HS≤Cs√δ. From 1804, δ≤e^{-ℓ}poly(ℓ), t1∼P1∼q, where P_s=e_s^{−(k−1)}∏ Z_i(s), Z_i=E D_s^{b_i} (b_i source degree≥2). Aggregate Hellinger S(s)=Σ_i H_i(s)→0 uniformly s∈[q,1], H_i(s)=E(√(D_s^{b_i}/Z_i(s))−1)^2, monotone H_i(s)≤H_i(1); moments with any smaller exponent also no larger Hellinger. In particular k√δ→0. All exponent moments positive by e_s>0.

For any core-tree hybrid (edges either X_s or Q_s; pendant original edges integrated), take a directed side rooted at v with l_v pendant leaves and d_v child core edges. a_v=l_v+d_v=b_v−1 (for full root b_v). Denote normalized rooted conditional message f_v mean1; define pure power y_v=D_s^{a_v}/E D_s^{a_v}, H_v^0=H(y_v)≤H_v(s) original full-degree Hellinger. For actual child factor ∫X_s f_i∈[0,1]; for rank-one factor divide scalar E[D_s f_i]/e_s (positive later) leaving D_s. Thus f_v=G_v/EG_v where
 G_v=D_s^{l_v} ∏_{child core edges} hat X_i,
 hat X_i=X_s f_i for actual child or D_s for rank-one.
Base G0=D_s^{a_v}. Let Z=E G0 and w=D_s^{l_v}/Z. Because D_s^{d_v}≥1−d_v s u, and pure leaf tilt mean of u≤δ, Z≥(1−kδ) E D_s^{l_v}. Hence Ew≤2, E u w≤2δ. Weight w nonnegative decreasing in u. No individual degree moment lower bound required.

## 2. Weighted square-root product contraction
For any mean-one nonnegative f with H(f)=E(√f−1)^2, on D_s≥1/2,
 (√(X_s f)−√D_s)^2≤2 s² [U(f−1)]².
Split f−1 into bounded piece f≤4 with L² norm≤C√H(f), and tail f>4 with L1 norm≤C H(f) (because (√f−1)^2≥f/4 there). For bounded g, pointwise (Ug)^2≤u U(g²)≤u E g²; integrating against w gives ≤Cδ H(f). Tail sup |Ug|≤C H(f), so weighted square ≤C H(f)^2. On D_s<1/2 (there u≥1/2), reverse L² triangle under measure X_s(x,y)dy gives
 |√(X_s f)−√D_s|²≤∫X_s(x,y)(√f(y)−1)^2dy≤H(f).
Since weighted mass of this set≤4δ, again ≤Cδ H(f). Thus uniformly every child
 ||√(X_s f)−√D_s||_{L²(w)} ≤C[√δ sqrt(H(f))+H(f)].
All square-root factors in [0,1], so product telescoping and triangle yield
 E(√(G_v/Z)−√y_v)^2 ≤ C[δ d_v Σ_child H(f_i) + (Σ_child H(f_i))²].    (1)
Rank-one children error zero. No variance assumptions and no bounded f assumptions.

If right side E_v small, reverse L² triangle implies |√(E G_v/Z)−1|≤√E_v; normalizing changes squared Hellinger distance to pure y_v by ≤4 E_v (standard triangle: norm change from unnormalized to normalized equals |norm−1|). Therefore H(f_v)≤2 H_v^0+C E_v. By induction disjoint child subtrees, since S(s)=o(1), kδ=o1, take universal C0=4 and η=C(kδ+C0 S(1))→0: assuming each child H(f_i)≤C0 sum original H in its subtree, Σchild H≤C0 S(s), so E_v small and
 H(f_v)≤2 H_v(s)+η Σchild H(f_i).
For η≤1/2 induction gives H(f_v)≤C0 sum H over v-side. Also EG_v≥Z/2, G_v≤D^{l_v}, so f_v≤2w and E u f_v≤4δ. Rank-one scalar positivity E[D_s f_v]≥1−4δ>0 ensured inductively. At terminal no core children exact pure moment. Unroll sharper recurrence on unique core paths:
 H(f_{v→w}) ≤2 Σ_{x on v-side} η^{dist_C(v,x)} H_x(s).
Constants and η uniform s and hybrid. In particular all messages H≤C S(s), weighted tilted missing mean ≤Cδ.

## 3. Relative edge discrepancy with bounded and tail pieces
For replacing a core edge vw by Q_s, normalized side messages f_A,f_B as above. Before/after densities have common multiplier μ_A μ_B and integrals a=∫X_s f_A f_B, b=∫Q_s f_A f_B. Both ≥1/2 eventually: b=(E D_s f_A)(E D_s f_B)/e_s≥1−Cδ; a≥1−s[δ+||f_A f_B−1||1]≥1−δ−C√S(s), because ||f−1||1≤2√H(f) and independent label product. Relative log difference ≤C|∫R_s (f_A−1)(f_B−1)|.

For either f, center bounded and tail pieces separately: g_b=(f−1)1_{f≤4}−mean, g_t=(f−1)1_{f>4}−mean. L² g_b≤C√H, L1 g_t≤C H. Also ∫u|g_t|≤Cδ from E u f≤Cδ and centering. Thus ||U g_t||∞≤C H, ||U g_t||1≤Cδ, implying L²≤C√(δ H). For centered g_t rank correction gives R_s g_t=−s U g_t+(s/e_s)D_s E[u g_t], where last coefficient ≤Cs min(δ,H)≤Cs√(δ H). Consequently ||R_s g_t||2≤C s√(δ H). Bounded pieces use HS≤Cs√δ. Tail-tail pair directly by sup R and L1. Combining four terms yields
 |log edge ratio|≤C s[√δ √(H(f_A)H(f_B))+H(f_A)H(f_B)].

Telescope all core edges to rank-one Q_s, leaves already true D_s. First term summed over ≤k edges ≤C s k√δ S(s)=s o(S(s)). Second term using unrolled message bound: for vertices x,y at core distance L≥1, their side weights η^{dist(v,x)+dist(w,y)}=η^{L−1} contribute for exactly L cut edges along path (orientation harmless). Thus Σ_edges H_A H_B ≤C Σ_{x,y distinct} L η^{L−1} H_x H_y ≤C S(s)^2 (sup_L Lη^{L−1} bounded since η→0). Hence
 |log[t(T,X_s)/P_s]|≤s o(S(s)), uniformly s∈[q,1].
Fully rank-one gives P_s as usual by pendant cancellation. This relative Hellinger telescope avoids 2^k residual expansion and works even unbounded normalized moments.

## 4. Strict gain comparison
At s=1, P1∼q from 1804, log ratio o(S(1)) implies |t1−P1|≤q o(S(1)). At s=q, P_q,t_q≤1 so |t_q−P_q|≤q o(S(q))≤q o(S(1)). Use global symmetric scalar Hellinger margin 1756 (already cold PASS):
 P_q−P1≤Λ_m−c q S(1).
Therefore Ψ≤Λ_m−(c−o(1))q S(1), strictly for irregular degree, contradiction. Regular nonoptimal scalar strict. This proves exact growing poly(ℓ)-core high-fill theorem conditional on fresh audit of 1804 and present Hellinger telescope.

The contraction mechanism in §2–3 may apply to much larger cores whenever aggregate Hellinger S→0 and k√δ→0, with first term refined via ordinary-tree spectral or localized weights. Main arbitrary-source barrier remains proving loss-scale aggregate Hellinger stability, and handling cores k√δ not small. No all-tree q→0 claim or numeric threshold.