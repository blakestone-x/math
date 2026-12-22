# Sharp q-loss-scale stability for slowly growing core k≤(log 1/q)^C
Dec22. Let q→0, q>1/(2m), ℓ=log1/q≤log(2m), k=#nonleaf≤ℓ^C for any fixed C. Hypothetical Ψ≥Λ_m−o(q) implies t1/q→1, (1−t_q)/q−λ*→0, and **aggregate normalized degree-power Hellinger stability** Σ_i H_i(1)→0, where H_i for exponent b_i=deg_T(i), λ*=ℓ/(1−q). This generalizes fixed-core 1716; does NOT require pointwise concentration m u−λ* (largest leaf proportion may tend0). Main next lemma relative Hellinger tree telescope 1806.

Scalar trial d=1−ℓ/m gives 1−Ψ≤q(ℓ+1+o1), hence individual losses ≤same. Largest pendant count l≥m/(2k) for large m. Dropping all but this star gives δ≤C ℓ(q+1/l)≤Cℓ(q+k/m)=e^{−ℓ}poly(ℓ), using m≥e^ℓ/2. Thus δ times any fixed polynomial in ℓ tends0.

Let l_i pendant counts, Λ=Σ l_i u(x_i) independent uniform core labels, X=m u, α_i=l_i/m. t_q≤E e^{-qΛ} implies E[1−e^{-qΛ}]≤q(ℓ+1+o1). Set τ=q^{1/4}, A={qX≤τ}, a=|A|. From largest α_i≥1/(2k), bad probability 1−a≤C qℓ k/τ (threshold 1−e^{−τ/(2k)}≥cτ/k). Thus k(1−a)ℓ→0 and τℓ→0. On all k labels in A, qΛ≤τ, so 1−e^{-qΛ}≥(1−τ/2)qΛ. Integrating gives
 m E[u|A] ≤ (ℓ+1+o1) m/[ (m−k+1) a^k(1−τ/2)] =ℓ+1+o1.
Let A_i=E(1−u)^{l_i}. Jensen on A yields A_i≥a(1−E[u|A])^{l_i}≥exp[−α_i(ℓ+1+o1)−o(1)] uniformly i, log expansion O(ℓ²/m) negligible. In particular A_i≥c q, and for each core edge choose endpoint with α≤1/2, A_i≥c√q.

After integrating leaves,
 t1=(∏ A_i) E_{independent tilts d^{l_i}/A_i} ∏_{core edges} W.
Each core-edge missing probability ≤δ/A_j≤C δ/√q by choosing endpoint j with smaller α and using decreasing tilt mean E[u d^{l_i}]/A_i≤δ on other endpoint. Union bound over k−1 edges gives ratio t1/(∏ A_i)=1−O(kδ/√q)=1−o(1/ℓ). Thus ∏ A_i=O(qℓ).

Let B_i=E e^{-l_i u}≥A_i. If l_i≤L0=ℓ^{C+6}, then B_i−A_i≤l_i δ, A_i≥1−l_iδ, so summed relative error over k ≤C k L0 δ=o(1/ℓ). For l_i>L0, split l_i u≤4ℓ and complement. On low part log gap between e^{-l_i u} and (1−u)^{l_i} ≤C ℓ²/l_i≤C ℓ^{-C−4}; on tail B_i mass≤q^4 and A_i≥c q, relative≤C q³. Sum k gives o(1/ℓ). Consequently E e^{-Λ}=∏ B_i=(1+o(1/ℓ))∏ A_i=t1+o(q).

Completed density: dropping core factors changes t_q by at most q kδ=o(q). Independent pendant factors ∏(1−q u_i)^{l_i}≤e^{-qΛ}; exponent log gap bounded 2q²Λ, so difference ≤2q²Λ e^{-qΛ}≤2q(1−e^{-qΛ}). Average≤2q²(ℓ+1+o1)=o(q). Thus t_q=E e^{-qΛ}+o(q).

Normalize total loss:
 (1−Ψ)/q=E F_q(Λ)+o(1), F_q(λ)=(1−e^{-qλ}+e^{-λ})/q.
Unique minimum at λ*=ℓ/(1−q), value=(1−L(q))/q, with L(q)=p q^{q/p}≤Λ_m. Thus E[F_q(Λ)−F_q(λ*)]→0. Writing z=Λ−λ*, gap=e^{-qλ*}[(1−e^{-qz})/q+e^{-z}−1]. Uniform positive minimum outside any fixed |z|<ε (monotonic away from minimizer, pointwise limit z+e^{-z}−1), so Λ−λ*→0 in probability. Negative-z tail gap ≥c e^{-z} for large −z uniformly q≤1/2 (as in 1716), hence E e^{-(Λ−λ*)}→1; positive tail bounded. Then E e^{-(Λ−λ*)/2}→1 via L2 boundedness and convergence in probability. This proves t1/q→1 and completed loss/q−λ*→0 as in 1716.

For each independent exponential tilt Y_i^B=e^{-l_i u}/B_i, H_i^B=E(√Y_i^B−1)^2. Product identity
 ∏(1−H_i^B/2)=E e^{-Λ/2}/sqrt(E e^{-Λ})→1,
using both centered moments above. Every factor in [0,1], so Σ H_i^B→0. Binomial normalized tilt Y_i^A=d^{l_i}/A_i has L1 distance to Y_i^B ≤2(B_i−A_i)/A_i, sum o(1/ℓ); squared Hellinger between them ≤L1. Triangle in square roots yields Σ H_i^A→0. Degree exponent b_i=l_i+d_C(i) increases leaf count by total2(k−1); Z_i=E d^{b_i}≥A_i(1−d_C(i)δ) by decreasing tilt and D power Bernoulli. Hence L1 norm of normalized degree tilt minus normalized leaf tilt ≤2 d_C(i)δ/(1−d_C(i)δ), total O(kδ)→0. Therefore Σ_i H_i(1)→0 (ordinary normalized degree tilt). Also P1=e^{-(k−1)}∏Z_i∼∏A_i∼q. H_i(s)≤H_i(1) for translated degree powers by 1719 monotonicity; smaller exponents a≤b also H_a(s)≤H_b(s), from convex log moment: derivative in exponent of [log E D^{a/2}−(1/2)log E D^a] is nonpositive (or finite differences, including zero D via limit). Thus aggregate H stability uniformly all s and reduced exponents.

No exact finite conjecture claim in this stability note alone; see relative Hellinger telescope next.