# HMN macroscopic coalescing classes: logarithmic high-probability count via bounded-influence collision graph

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `7e6f52acfaba769f299b4439a9ca0e80475de4d83848fb3b843688e0e853a530`. No external peer review or settled priority.

26 December 2026. Companion to exact 20,534B SHA a10bb388f8836029fddbdadfd8b82b442dcd0416807047820b3dc3d186b0c2ef independently cold-audited main theorem on Holmes–Mohylevskyy–Newman, arXiv1409.0136, §3 p12. Main proves maximal normalized killed-coalescing-class diameter→1 in probability and at least order log L/(loglog L)^2 distinct classes meeting two fixed separated interior subboxes with probability→1. Here we remove the loglog loss by an Efron–Stein variance argument. Same source problem and geometry; no upper bound on the number of such classes, no new named solve count, no settled novelty or external peer review.

## Statement

For fixed nonempty separated positive-area open subboxes A,B strictly inside the limiting rhombus, let N_L count distinct killed coalescing classes that meet both scaled lattice boxes. Then for some c_{A,B}>0,
\[
\mathbb P(N_L\ge c_{A,B}\log L)\longrightarrow1.
\]

## Proof

Use the main theorem's exact independent-path collision graph: sample k independent uniform starting labels in each box (with replacement), run all 2k independent killed paths, and place an edge whenever the corresponding original independent paths meet strictly before both boundary kills. Main estimates (5),(6),(10) are:
* each pair has edge probability ≤C/log L;
* each cross-box pair has edge probability ≥c/log L where c>0;
* every ordered distinct triple has two incident specified edges jointly with probability ≤C/log² L.
The diffuse-start and two-walk stopping estimates underlying these hold for any k; constants depend on boxes but not labels or L. No assertion of pairwise independence when sharing a path.

Let k=floor(ε log L) for a sufficiently small fixed ε>0. Let E be number of cross-box edges, W=Σ_i binom(d_i,2) all wedges in graph, and Y be number of isolated cross-box edge components, i.e. isolated edge with both endpoints of degree one and opposite box labels. Pathwise every nonisolated edge lies in at least one wedge, hence Y≥E−2W. Taking means using the estimates gives
\[
 E Y\ge c k²/\log L-C'k³/\log²L\ge c_1\log L
\]
for sufficiently small ε and then all sufficiently large L, with c_1>0 determined by c,C',ε. More explicitly k³/log²≤ε k²/log and choose C'ε≤c/2; k≥ε logL/2 eventually.

In the main proof, Markov on wedges required k=o(log L). Instead apply Efron–Stein directly to Y. Regard the entire random start and independent killed path of each label as an independent variable, and denote the version Y^(i) after independently replacing label i. Old and new collision graphs differ only in edges incident to i. Let d_i,d_i' be its degrees before and after. We claim deterministic
\[
 |Y-Y^{(i)}|\le 2(d_i+d_i').
\tag{1}
\]
Indeed count the symmetric difference of the sets of isolated cross edges. Any old isolated edge incident to i has count at most d_i; any new such edge incident to i has count at most d_i'. For an edge not incident to i, its existence is unchanged. If it was isolated and is no longer isolated, one endpoint must have gained edge to i, hence belong to new neighborhood of size d_i'. Each neighbor can account for at most one old isolated edge (degree one in old graph). Thus at most d_i' old isolated nonincident edges lose isolation. Similarly any new isolated nonincident edge that was not isolated before must touch a vertex that lost edge to i, and each such old neighbor counts at most one new isolated edge, ≤d_i. These cases exhaust changed counted edges; box labels unchanged. This proves (1), also when both degrees zero.

From pair and wedge estimates,
\[
 E d_i²=\sum_{j\ne i} EI_{ij}+2\sum_{j<l:\,j,l\ne i}EI_{ij}I_{il}
 \le C''(k/\log L+k²/\log²L)=O_{A,B,\epsilon}(1).
\]
Replacing a path independently leaves the marginal collision graph law unchanged, so E(d_i')² same bound. Hence E[(Y−Y^(i))²]≤8 E[d_i²+(d_i')²]=O(1), uniformly i. Classical Efron–Stein for independent inputs gives Var(Y)≤(1/2)Σ_{i=1}^{2k} E[(Y−Y^(i))²]=O(k)=O(log L). Chebyshev yields
\[
 \mathbb P(Y<c_1\log L/2)=O(1/\log L)\to0.
\]
All constants geometric-box dependent, fixed ε.

By exact priority coupling in main, an isolated independent-path edge component merges its two members in the actual sampled coalescent and never connects to any other sampled representative: neither original path meets a third original path while both live, and each active representative follows an original path all along. Distinct isolated edge components thus correspond to distinct coalescing classes. Harris consistency of restricting the full partition to sampled labels makes N_L≥Y in the coupled construction. Forget the independent sample starts to get full-partition probability bound. This proves statement, including O(1/logL) failure probability for fixed sufficiently large L and fixed boxes. No claim that number of all spanning classes has matching upper order.

No stronger source count. The probabilistic mechanism replaces wedge Markov with variance control of the isolated-edge statistic using only previously proved second-degree moment bound and standard Efron–Stein inequality. Independent cold check required.
