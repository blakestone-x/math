# HMN macroscopic killed-coalescing classes: sharp logarithmic scale, with an elementary active-density bound

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `14a17d758b0a12a44dec93f854bbe2fff353e4bc8f9f47b593e985938774909e`. No external peer review or settled priority.

26 December 2026. Separate extension of the audited original diameter theorem (20,534B SHA a10bb388f8836029fddbdadfd8b82b442dcd0416807047820b3dc3d186b0c2ef) and previous isolated-edge Efron–Stein strengthening (5,270B SHA 7e6f52acfaba769f299b4439a9ca0e80475de4d83848fb3b843688e0e853a530). Primary Holmes–Mohylevskyy–Newman, *The voter model chordal interface in two dimensions*, arXiv1409.0136, J. Stat. Phys.159 (2015) 937–957, §3 p12 open macroscopic class diameter. Same source group, no new named problem count. Classical planar density decay for unrestricted fully occupied coalescing walks is due to Bramson–Griffeath, *Asymptotics for interacting particle systems on Z^d*, Z. Wahrscheinlichkeitstheorie verw. Gebiete 53 (1980), DOI10.1007/BF01013315 (nearest-neighbor square lattice exact constant); our finite killed triangular-lattice upper bound below is self-contained and requires no extension of their constant or theorem. Uses only classical walk Fourier and martingale estimates, exact pair consistency, and disjoint pairing; no established external priority or acceptance.

## 1. Result

For any fixed c>0 let M_L(c) count killed coalescing classes in the source triangular-lattice rhombic domain with diameter≥cL, in original starting-site Euclidean coordinates. Then
\[
 E M_L(c)\le C_c\log L,\qquad M_L(c)=O_{\mathbb P}(\log L).
\]
For any fixed two separated positive-area open subboxes A,B strictly inside limiting domain, their number N_L of classes meeting both satisfies E N_L=Θ(log L), N_L/logL tight and bounded away from zero in probability, in the precise sense P(N_L≥c_{A,B}logL)→1 and sup_{L sufficiently large}P(N_L>KlogL)≤C_{A,B}/K. The lower is the preceding Efron–Stein result, reproduced briefly below. In particular the logarithmic scale for such class counts is sharp in this expectation/tightness sense; no deterministic limiting coefficient or upper fixed constant whp is claimed.

## 2. An elementary finite killed active-density estimate

Write N(t) for the number of distinct active (not yet killed) occupied sites in the coalescing process starting from every interior site; each active site represents exactly one current cluster. Then N(t) nonincreasing pathwise, and m(t)=EN(t). The domain is contained in a Euclidean square of diameter O(L) and initial number N(0)≤C_0 L². We show
\[
 m(t)\le C L²\frac{\log(2+t)}{1+t},\qquad 0\le t\le L².\tag{1}
\]
Constants depend only on fixed lattice and source box geometry.

First, for two independent unrestricted continuous-time rate-one symmetric triangular walks at initial distance O(R), R≥1, the probability of meeting by T_R=C_2 R² is ≥c/log(2+R). For sufficiently large R, difference-walk local CLT uniform compact scaled distances gives p_{2s}(x,y)≥c'/R² on s∈[R²,2R²] (constant may depend on fixed distance factor). Thus expected overlap occupation ∫_0^{2R²}1_{X_s=Y_s}ds≥c'. Strong Markov at first meeting bounds the future occupation by ∫_0^{2R²}p_{2s}(0)ds≤C log(2+R) via global Fourier kernel bound C/(1+s). This yields claim with C_2=2. For bounded R, finitely many lattice differences and strictly positive probability of a specified finite sequence of relative jumps hitting zero in bounded positive time yield same with weakened c. These are the same elementary local-time and Fourier bounds established in the original theorem, without killed boundary or interior margin.

For any two current active sites at distance O(R), start their future marginal coalescing paths (conditional on configuration and full past arrows). The probability that within T_R either they merge or at least one is killed is ≥c/log(2+R): couple independent unrestricted walks until first meeting/boundary hit; any unrestricted meeting within time T_R is either realized in killed system or an earlier killing has already occurred. Two-label consistency of Harris paths makes this statement valid in presence of all other active clusters, not conditioning on their absence.

Partition a containing square into a deterministic grid of squares side R with 1≤R≤L. Number of grid boxes meeting domain ≤C_3 L²/R² (adjust C_3 for containing square and boundary boxes). In each box pair current active labels in arbitrary deterministic disjoint pairs leaving at most one unmatched. Conditional on active configuration of N sites this gives ≥(N−C_3 L²/R²)/2 pairs (if negative the trivial inequality still holds). Call pair successful if by time t+T_R its clusters coalesced into one or at least one label has been killed. The number of successful disjoint pairs is at most N(t)−N(t+T_R) pathwise: partition old labels by surviving final clusters, with killed labels separate. Every successful pair involving killed labels can charge a killed old label, distinct by disjointness. Remaining successful pairs have both labels alive in the same final cluster. A surviving cluster containing s old labels accounts for at most floor(s/2) disjoint successful pairs, ≤s−1 for s≥1. Summing yields at most #killed old labels+Σ_surviving(s−1)=N(t)−N(t+T_R). No independence across successful pairs required. Conditional expectations then give
\[
 m(t)-m(t+T_R)\ge \frac{c_4}{\log(2+R)}[m(t)-C_3 L²/R²].
\tag{2}
\]

To invert, choose target m_*≥C_5 sufficiently large absolute constant, m_*≤N(0), and a geometric halving sequence m_j=N(0)2^-j ending at m_j between m_*/2 and m_* (trivial if m_*≥N(0)). Ensure all m_j≥C_5/2. At phase j, start with mean≤2m_j. Choose R_j²=C_6 L²/m_j with C_6≥max(2C_3,C_0), and C_5 large enough to ensure R_j≤L. Then R_j≥1, number boxes ≤m_j/2. While mean exceeds m_j, each block of length 2R_j² loses ≥(c_4/2)m_j/log(2+R_j) in expectation by (2). After at most ceil(2 log(2+R_j)/c_4)+1 blocks (increase absolute constant if necessary), mean must fall below m_j. Monotonicity permits using the whole deterministic phase duration. Thus mean≤m_* by time
\[
 \sum_j C_7 R_j²\log(2+R_j)
 \le C_8 (L²/m_*)\log(2+L²/m_*),
\]
since R_j² double at successive steps, and final R_j²≤2C_6L²/m_*. For t≥1 choose m_*=C_9 L² log(2+t)/(1+t), with C_9 large. If m_*≥N(0) use trivial upper. Otherwise m_*≥C_5 for 1≤t≤L², and time bound ≤t upon increasing C_9: L²/m_*=(1+t)/(C_9 log(2+t)), log(2+L²/m_*)≤log(3+t), ratio bounded, and (1+t)/t≤2. At t∈[0,1] trivial bound after increasing C. This proves (1) directly for the actual finite killed triangular model. No claim of precise Bramson–Griffeath constant.

## 3. Count large-diameter classes by dyadic trajectory excursions

Each class is a set of original labels whose paths eventually merge before killing; all those labels share a single trajectory once merged and a common final killing time, even if some pairs merge only later. Classes with killing time> L² number at most N(L²): if two distinct eventual classes had a common active site then their paths would have already merged and they would not be distinct. By (1), expectation of this part O(log L).

For a class of diameter≥cL killed by time L², choose two original labels x,y in it realizing separation≥cL (finite class). At their mutual meeting before common killing, one trajectory must have displacement at least cL/2 from its own start. So at least one original trajectory in the class makes such a large excursion by time L². Extend each trajectory constantly after its first boundary kill for the purpose of bounding displacement; no merging after kill is introduced.

Let J=floor(log_2(L²)) and times t_j=L² 2^-j, j=0,...,J, so t_J∈[1,2). Blocks are [t_{j+1},t_j] for 0≤j<J and [0,t_J]. Put a_j=δ_c L 2^-j/4 (meaning δ_c L·2^{−j/4}), choosing δ_c>0 so Σ_{j≥0}δ_c 2^{−j/4}<c/2. If on every block this trajectory's maximum displacement from block start is less than corresponding a_j (use a_J for initial block), then by triangle inequality over successive complete blocks and final partial block its displacement from original start is less than cL/2 at every time through L². Thus the chosen large-excursion trajectory has a block where this bound fails. It must be active at block start, since a killed path is constant thereafter. At each deterministic block start, each active site carries a single future trajectory; call it bad if its maximal displacement before block end, with stopping at kill, is at least a_j. Different final classes cannot charge the same bad active trajectory occurrence. Therefore the total count M_L(c) satisfies pathwise
\[
 M_L(c)\le N(L²)+\sum_{j=0}^{J-1}B_j+B_J,
\]
where B_j counts bad active sites at t_{j+1} and B_J counts bad original initial sites on [0,t_J]. Counting repeated bad occurrences of one class can only increase the bound.

Uniform continuous-time random-walk maximal tail: for any u>0, time t>0, P(sup_{s≤t}||X_s−X_0||≥u)≤C exp[−c min(u²/t,u)]. To see this, each scalar Euclidean coordinate is centered bounded-jump rate-one compound Poisson with cumulant E e^{θZ}−1≤C_0θ² for |θ|≤1. Standard exponential martingale maximal inequality gives exp(−θu/√2+C_0θ²t) for each positive/negative coordinate crossing u/√2. Take θ=min(1,u/(2√2 C_0t)), and union four signs. The same bound holds for stopped path by comparison to unrestricted. Given all arrows up to deterministic block start, the future marginal from each current site follows a fresh simple random walk until killed independently of past; other trajectories do not affect this graphical path. Thus conditional bad probability per active site bounded by this tail; no intersite independent counts assumption.

For j<J, block length t_j/2 and a_j²/(t_j/2)=2δ_c²2^{j/2}. Also a_j≥δ_c √L for j≤J. From (1),
\[
 E B_j\le C\,2^j\log(2+L)\exp[-c'(\min(2^{j/2},\sqrt L))].
\]
Split j at floor(log_2 L). Before split sum ≤C log L Σ_{j≥0}2^j e^(−c'2^{j/2})=O(log L). After split sum ≤ C L² log L e^(−c'√L)=o(1) (if threshold differs by rounding, adjust c'). For initial block t_J∈[1,2), N(0)≤C L² and a_J≥δ_c√L imply E B_J≤C L² e^(−c'√L)=o(1). Thus E M_L(c)≤C_c logL and Markov gives claimed tightness. This avoids the erroneous union over all L² original labels at macroscopic times.

## 4. Matching lower count, source scope

For separated boxes A,B choose c>0 less than their minimum rescaled separation (eventually positive cL on lattice). Then N_L≤M_L(c). For lower bound, sample k=εlogL independent diffuse labels in each box, collision graph on original independent killed paths. Main pair upper/lower and wedge estimates give E N_cross≥c k²/logL and E W≤C k³/log²L. Isolated cross edges Y≥N_cross−2W, E Y≥c'logL for small fixed ε. Replacing one path/start changes Y by at most 2(old degree+new degree), since only incident edges or isolation status of edges incident to old/new neighbor change, each neighbor can account for at most one isolated edge. E degree²=O(k/logL+k²/log²L)=O(1); Efron–Stein gives Var Y=O(k)=O(logL). Then Y≥c''logL whp. Exact priority coalescing transfer and Harris restriction from main give N_L≥Y in coupling; this proves matching lower and expectation order. Further all classes with diameter≥cL for c strictly less than source normalized domain diameter admit two such subboxes near opposite diameter endpoints, so the same lower holds for M_L(c) in the nontrivial range.

No statement of spatial connectedness of original classes, class volume fraction, maximum cardinality, exact limiting coefficient, deterministic fixed upper constant with probability→1, or independent straight-interface/SLE conjecture. The main result is sharp Θ(log L) expected count and probability scale for macroscopically spanning killed classes. Proof is self-contained for the required active mean bound instead of depending on a triangular extension of classical density asymptotics. Same research group and source problem, independent cold audit pending.
