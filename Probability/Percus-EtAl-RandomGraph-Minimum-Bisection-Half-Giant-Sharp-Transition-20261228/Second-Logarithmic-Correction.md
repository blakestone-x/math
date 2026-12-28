# Sharp logarithmic correction to the half-giant minimum-bisection transition
Internally audited companion, 28 December 2026, to the [first-order sharp transition theorem](README.md). Two independent cold mathematical audits, source/priority screening and director reconstruction passed. Same program, precise second logarithmic correction; no additional named solve. Sprinkling prior Do–Erde–Kang, Spencer–Tóth and Łuczak–McDiarmid credited in parent.

Even n, G(n,c_n/n), c_n→c0=2log2. B_n min bisection, Δ_n=|giant|−n/2, ρ_c branching survival, D_n=max(√n,n(ρ_c−1/2)_+), L_n=log(n/D_n)→∞; a_n=c_n−1−log c_n>0, a_n→a0. For every fixed 0<δ<M<∞, on event A_n={δD_n≤Δ_n≤MD_n},
  a_n Δ_n/B_n = L_n−(1/2)log L_n+O_P(1).                (1)
Meaning the left-minus-right signed error restricted to A_n (zero outside) is tight, without assuming A_n has positive limiting probability. In particular, when √n(c_n−c0)→+∞ and c_n→c0, Δ_n/D_n→1 and (1) holds with probability tending to one, unrestricted error tight. At critical window, applies away from atom at zero and arbitrarily tiny positive excess. The coefficient a_n must not be replaced by a0 in this sharper expansion unless a_n−a0=o(log L_n/L_n) (for O_P(1) replacement requires stronger O(1/L_n)). One may replace L_n by log(n/Δ_n) within a bounded deterministic error on A_n, which is intrinsic to realized surplus. No claim for ultra-small Δ_n or exact bounded correction, or all c fixed above threshold.

## 1. Upper cost, lower efficiency
Set r_n=(L_n−(1/2)log L_n)/a_n→∞, t_n=floor(r_n−K) integer for K fixed sufficiently large depending M. By exact Cayley pendant-tree count and variance proof of base §2, 
 t_n E X_{t_n} ∼ n/(2√(2π)) t_n^(-1/2) exp(−a_n t_n).
Taking t_n=r_n−K−θ_n, 0≤θ_n<1, and t_n∼L_n/a_n, the ratio to D_n is (1+o(1))√a_n/(2√(2π)) exp(a_n(K+θ_n)). Choose K so this ratio ≥2M eventually. E X→∞ (D_n/t_n→∞), hence t_n X_{t_n}≥M D_n whp exactly as base. So on A_n B_n≤ceil(Δ_n/t_n) by disjoint one-edge pendant cuts and isolated padding. Consequently
 Δ_n/B_n ≥ t_n/(1+t_n/Δ_n) ≥ t_n−t_n²/Δ_n ≥ r_n−(K+2)
for large n, since L_n=O(log n), D_n≥√n. This yields one-sided bounded error.

## 2. Restrict all optimal split sizes to O_P(D_n)
From the base upper bound B_n=O_P(D_n/L_n), and uniform sprinkling says the smaller of the two giant intersections, s_n, is o_P(n) for every minimum cut. Base forest-entropy lower: on s_n≥D_n, with high probability B_n≥(a0/2)s_n/log(n/s_n)≥(a0/2)s_n/L_n. Thus s_n=O_P(D_n) uniformly over minimizers. More formally for any ε>0 there is C'>0 such that the probability some minimum bisection smaller giant part exceeds C'D_n is ≤ε for all large n. We can therefore work with fixed cutoff C'D_n and increase C' at end. In what follows all sets are within graph G, not conditional on giant.

## 3. Quantitative excess bound for arbitrary connected cuts
Write r=r_n, a=a_n, L=L_n, D=D_n. For connected vertex set S of size s≥2 with b≥1 boundary edges, count expected number using Cayley's s^{s−2} spanning trees (no internal absence requirement), n^s/s! upper for subsets, p=c_n/n, and binomial boundary probability exactly b. By Stirling and exp(−p(s(n−s)−b)), for s≤C'D,
 E N_{s,b} ≤ C_1 n s^(−5/2) exp[−(a−ε_n)s] (C_2 s/b)^b,           (2)
where ε_n=C_3 D/n=O(e^(−L)); constants depend C' and fixed compact c range; exp(p b) absorbed in C_2^b. This is valid for b up to graph capacity and positive b, no b≤s assumption required. Explicit power s^-5/2 is essential (contrast coarse forest count used for first-order bound). Case s=1 never contributes when r>1. Let
 U_n=Σ_{S connected, |S|≤C'D, |∂S|≥1} (|S|−r |∂S|)_+,
each vertex subset counted once. We show E U_n=O(D/L); in fact contribution of b≥2=o(D/L). For s≥rb, set u=s−rb≥0 (integer lattice translate). The exponent in (2) has factor
 exp[−(a−ε_n)s](C_2 s/b)^b
 = [C_2 r exp(−(a−ε_n)r)]^b exp[−(a−ε_n)u] (1+u/(rb))^b
 ≤ Q_n^b exp(−a0 u/3)
for all large n, because b log(1+u/(rb))≤u/r, a→a0, ε_n→0. Q_n=C_2 r exp(−(a−ε_n)r)=O(L^(3/2)e^(-L)), since ε_n r→0 and ar=L−.5log L. Also s^-5/2≤(rb)^-5/2. Sum u e^(-a0u/3) over unit lattice translates u≥0 uniformly finite (fractional r b irrelevant). Drop finite s cutoff in this upper sum. For b=1 we obtain
 E U_{n,1}≤C n r^-5/2 Q_n=O(n L^-1 e^-L)=O(D/L).
For b≥2, because Q_n→0,
 E U_{n,≥2}≤C n r^-5/2 Σ_{b≥2} b^-5/2 Q_n^b
 =O(n L^(1/2)e^(-2L))=o(D/L).
Hence U_n=O_P(D/L) by Markov, uniformly for each fixed C'. No independence needed, no presumed tree-only optimal cuts.

## 4. Lower cost, upper efficiency
On A_n consider optimal bisection smaller giant side S, with s_n≤C'D (hold with arbitrarily high probability by §2). Its connected components S_j have size s_j and boundary b_j≥1 (giant connected and complement giant nonempty). They are disjoint and have no edges between them by definition, no edges outside giant. Thus Σ b_j is exactly number of crossing edges within giant ≤B_n, and s_n=Σ s_j≤r Σ b_j+Σ(s_j−r b_j)_+≤r B_n+U_n. The union-sum upper is valid despite possible overcount of S in global U_n. Since s_n≥Δ_n>0, 
 Δ_n/B_n≤r+U_n/B_n.
Base first-order lower on A_n gives B_n≥c_δ D_n/L_n whp. Therefore U_n/B_n=O_P(1) on A_n: for any ε choose C' to control s_n cutoff then Markov on fixed C', yielding tightness. Multiply by a_n bounded, combine §1 for (1). This proves exact second coefficient −1/2, a refinement of the sharp leading constant. The possibility of an arithmetic bounded oscillation remains; upper uses equal-sized trees and does not assert unique optimal partition or exact cost. Direct specialty priority checks completed 28 December 2026; no identical refined result located. External novelty provisional.

## 5. Geometry of all optimal bisections in the simultaneous regime
Energy reviewer independently suggested this exact corollary of the first-order proof (credit explicitly). Uniform in all minimum cuts and all c_n→c0, orient each cut by calling the half containing more of the giant its positive half. By base §3, with probability tending to one its smaller giant intersection has size s=o_P(n) uniformly, and |Γ|=n/2+o_P(n). Thus the positive half differs from Γ by exactly s missing giant vertices and s−Δ added non-giant vertices, total symmetric difference 2s−Δ=o_P(n) uniformly (s−Δ≥0 by bisection). Therefore the maximum normalized Hamming distance among all optimal cuts after this orientation is o_P(1), using triangle inequality via Γ. This is a simultaneous near-threshold conclusion only, does not imply that the optimal cuts form a single connected cluster or replica symmetry at any fixed c>c0.
In addition, with probability tending to one **no optimum cuts an edge outside the giant**. Uniformly each positive half contains exactly s−Δ=o_P(n) vertices from outside the giant and the graph has Θ_P(n) isolated vertices. Holding its assignments on Γ fixed, remove all its outside-giant vertices, then add s−Δ isolated vertices (choose from the entire outside-giant isolation pool). Put all other vertices in negative half. This is feasible and cuts no outside-giant edge, preserving all giant crossing edges; any original crossing edge outside giant would strictly increase the original cost, contradiction to optimality. No assertion that optimum avoids the 2-core or every giant cut lies within mantle.

[Full bounded periodic/lattice correction](Bounded-Periodic-Correction.md), which gives the explicit oscillatory term and the asymptotic error of greedy maximal branch cutting in the stated positive-surplus regime.
