# All-length exact and approximate exponential-greedy uniformisation for paths, even cycles and pendant paths

Blake Stone, December 25, 2026. AI-assisted research manuscript; separate internal mathematical audits completed. No external peer review, formal certificate or established priority claim.

## 1. Source scope and theorem

John Fairfax-Ball, *Uniformising random greedy maximal independent sets on graphs with at most five vertices*, arXiv:2611.26675v1, introduces exponential greedy uniformisability (EGU) and establishes the complete n≤5 classification, with P5 the sole non-EGU graph there. The concluding section explicitly leaves structural characterizations beyond five vertices and quantitative obstructions open. The directly inspected public Inverse-Greedy repository (README and CLAIMS, S049 status) has prior exact/formal P5, P6 and C6 non-EGU, prior approximate P5 with unattained infimum, quantitative P6 and C6 separation, and disjoint-union/other closure results. We credit all those cases. We give a complete all-length classification for paths and even cycles and consequently for every finite bipartite graph of maximum degree two, simultaneously for exact and approximate uniformisation. The proof uses the classical bipartite RSA correlation mechanism of Penrose–Sudbury (2005, Theorem5), plus elementary exact uniform maximal-independent-set counting. It gives rate-independent total variation separation bounded away from zero uniformly over all longer paths and even cycles, and a broader pendant-path obstruction on general bipartite supergraphs. No arbitrary induced-P5 forbidden-subgraph or all-trees classification claim.

Definition. Independently give each vertex v of finite simple graph G an exponential arrival time of arbitrary positive finite rate λ_v. Inspect vertices in increasing time, accept if no earlier accepted neighbor. Let \(R_{G,\lambda}\) be the resulting law on inclusion-maximal independent sets (MIS, not maximum independent sets). Let \(U_G\) be uniform over all MISs. EGU means equality for some rate vector; approximate EGU (AEGU) means \(b_E(G)=\inf_{\lambda\in(0,\infty)^V}\|R_{G,\lambda}-U_G\|_{\rm TV}=0\). Here TV is supremum over measurable events, equivalently half the sum of absolute pointwise differences. Rate rescaling/common factors irrelevant.

**Theorem 1 (complete path and even-cycle classification).**
- For paths P_n, n≥1, EGU iff n≤4, AEGU iff n≤5. For every n≥6, all rates satisfy
\[
 \|R_{P_n,\lambda}-U_{P_n}\|_{\rm TV}\ \ge\
 \frac{M_{n-6}(M_{n-2}-M_{n-3})}{3M_n^2}\ \ge\ \frac1{384}, \tag{1}
\]
where \(M_j=|\mathcal M(P_j)|\), \(M_0=M_1=1,M_2=2,\ M_j=M_{j-2}+M_{j-3}\) for j≥3.
- For simple even cycles C_n, n≥4 even, EGU and AEGU iff n=4. For every even n≥6, all rates satisfy
\[
 \|R_{C_n,\lambda}-U_{C_n}\|_{\rm TV}\ \ge\
 \frac{2q_{n-3}^2-q_{n-2}^2}{3(2q_{n-2}+3q_{n-3})^2}
 \ \ge\ \frac1{2523}, \tag{2}
\]
where \(q_j\) counts ordered compositions of j into parts 2 and 3, \(q_0=1,q_1=0,q_2=1,\ q_j=q_{j-2}+q_{j-3}\) for j≥3.
The quantitative negative conclusions (1) for n≥6 and (2) for even n≥6 hold even when independent continuous arrival-time distributions with arbitrary laws replace the exponential family, since only independence is used there. The P5 exact obstruction is for strictly positive finite exponential rates, not arbitrary arrival distributions.

Consequently a bipartite graph of maximum degree ≤2 is EGU iff every connected component is a path of order at most four or C4, and is AEGU iff every component is a path of order at most five or C4. The empty graph is both. If any component fails AEGU, marginal TV separation in (1)–(2) transfers to the whole graph. This is a full exact/approximate classification of that infinite graph class, not just finite atlas expansion. Odd cycles beyond the stated bipartite scope are not classified.

**Theorem 2 (genuine supergraph obstruction).** Let G be finite bipartite and contain a pendant path
\(v_1-v_2-v_3-v_4-v_5\), where v1 has degree1, v2,v3,v4 each degree2 (only their displayed path neighbors), and v5 has at least one neighbor outside these five vertices. The remainder of G is arbitrary, including cycles, disconnected parts, additional pendant branches, and arbitrary attachments at v5 (no additional attachments at the first four). Then G is not even AEGU; moreover a concrete strictly positive rate-independent total variation bound is given in §5. This does not assert that an arbitrary induced P5 alone is an obstruction. It is a structural extension to potentially arbitrarily high-degree bipartite graphs, absent from the source finite certificates.

## 2. Bipartite monotone coupling and correlation obstruction

Penrose and Sudbury, *Exact and approximate results for deposition and annihilation processes on graphs*, Ann. Appl. Probab.15(1B), 2005, arXiv:math/0503519, DOI10.1214/105051604000000765, Theorem5 and its proof establish that for blocking RSA on a bipartite graph, occupancy indicators of vertices at even distance are positively correlated and at odd distance negatively correlated (with their stronger event formulation). The effect is classical and fully credited. Here we give the deterministic coupling proof in the exact independent heterogeneous-arrival model required for rate uniformisation. It is not a priority claim for the correlation mechanism itself.

Let L,R be bipartition. For two no-tie time configurations \(T,T'\), suppose \(T'_i\le T_i\) for i∈L and \(T'_j\ge T_j\) for j∈R. Write accepted sets \(I,I'\). Claim \(I\cap L\subseteq I'\cap L\) and \(I'\cap R\subseteq I\cap R\). If first inclusion fails, choose accepted-old/rejected-new left vertex i with smallest old time. In new ordering it is blocked by a right vertex j accepted in I' with \(T'_j<T'_i\le T_i\). Old time \(T_j\le T'_j<T_i\); j cannot have been accepted in I because i accepted there. Thus j was blocked in old ordering by some left w∈I with \(T_w<T_j\le T'_j\). But \(T'_w\le T_w<T'_j\), and j accepted in I', so w not accepted there. This contradicts minimal old time of i. Hence first inclusion. If j∈I'∩R not in I, old blocking left w∈I occurred at \(T_w<T_j\le T'_j\). Inclusion implies w accepted in I', with \(T'_w\le T_w<T'_j\), contradicting j accepted. Claim proved. Ties have probability zero for independent continuous arrival times; monotonicity extends to arbitrary fixed tie convention consistent order if needed, but no ties used.

For independent arrival times define favorable inputs \(Z_i=-T_i\) for L and \(Z_j=T_j\) for R. Product law (rates need not equal). Left accepted indicators and right **rejected** indicators are coordinatewise increasing functions of Z. By Harris association for independent variables, any pair of increasing functions of this transformed indicator vector has nonnegative covariance. A brief proof of the product association for finite real variables: for one variable, Cov(f(Z),g(Z))=\(\tfrac12 E[(f(Z)-f(Z'))(g(Z)-g(Z'))]\ge0\) for increasing f,g and iid copy Z'; induct on variables via law of total covariance, conditional increasing means in the final coordinate. Therefore for occupancy events \(X_v=1_{v\in I}\),
\[
 \operatorname{Cov}_{R_{G,\lambda}}(X_i,X_j)\ge0
       \quad\text{if same bipartition side},\qquad
 \operatorname{Cov}_{R_{G,\lambda}}(X_i,X_j)\le0
       \quad\text{if opposite sides}. \tag{3}
\]
No rate tuning can reverse these signs. The full flipped-vector increasing-event association also holds, not merely pairwise.

As a general quantitative obstruction, if the uniform MIS law has a pair with covariance sign opposite to (3), of magnitude δ>0, then every such greedy law has TV≥δ/3. Indeed each of the two marginal probabilities and their joint probability differs from the uniform value by at most TV; for two numbers in [0,1], product difference ≤sum of their absolute differences. Hence absolute covariance difference ≤3 TV. Thus these inequalities persist under limits of rates; a strict sign violation excludes even AEGU. The same test applies to general increasing event pairs of the flipped occupancy vector, if desired, with the identical TV bound. This is a necessary condition, not a sufficient EGU criterion.

## 3. Paths: exact uniform negative covariance on a fixed local pair

For P_n with n≥2, each MIS contains exactly one of vertices1 and2: they are adjacent, and if neither accepted then vertex1 undominated. If 1 selected, 2 excluded, the remainder induces arbitrary MIS of P_{n−2} on vertices3,…,n; conversely all such sets yield MIS. If 2 selected, 1 and3 omitted, residual path P_{n−3} on vertices4,…,n, with same bijection. For n≥3 this gives recurrence M_n=M_{n−2}+M_{n−3}, initial M_0=M_1=1,M_2=2. For n≥6 consider vertices1 and5, same bipartition side. Number of MISs with 1 and5 jointly selected is exactly M_{n−6}: 2 and4 excluded, vertex3 must selected since both neighbors out, vertex6 excluded by5, and residual path7,…,n arbitrary MIS. Number of MISs with 2 and5 jointly selected is also M_{n−6}: 1,3 excluded by2, 4,6 excluded by5 and residual path7,…,n arbitrary. This includes n=6 with empty residual. Thus conditional uniform occupancy probability of5 given1 is \(M_{n−6}/M_{n−2}\), given2 is \(M_{n−6}/M_{n−3}\); and P_U(1)=M_{n−2}/M_n. Direct covariance:
\[
 \operatorname{Cov}_{U_{P_n}}(X_1,X_5)
 =\frac{M_{n-6}}{M_n}-\frac{M_{n-2}}{M_n}\frac{2M_{n-6}}{M_n}
 =-\frac{M_{n-6}(M_{n-2}-M_{n-3})}{M_n^2}. \tag{4}
\]
For n=6, difference M4−M3=1; for n≥7,
\(M_{n−2}-M_{n−3}=M_{n−4}-M_{n−6}=M_{n−7}>0\), by recurrence (n−4≥3). Hence strict covariance violation of (3) for every n≥6. Apply δ/3 obstruction, first inequality in (1).

Uniform lower bound: M_j nondecreasing. Check M0=M1=1,M2=M3=2,M4=3, then recurrence difference \(M_j-M_{j-1}=(M_{j-2}-M_{j-3})+(M_{j-3}-M_{j-4})=M_{j-2}-M_{j-4}\ge0\) for j≥4 inductively. Consequently M_j≤2M_{j−2} for j≥3, also M2=2M0, and M_j≤2M_{j−1} all j≥1. For n≥7, iterating first inequality three times gives M_n≤8M_{n−6}, and second gives M_{n−6}≤2M_{n−7}. Thus product ratio in (4) ≥1/128. At n=6 the covariance magnitude1/25 exceeds this. TV≥1/384 uniformly.

Positive and boundary cases already known: P1 always output unique MIS, P2 equal rates, P3 rates (1,2,1) give equal probability by first race. P4 symmetric rates (1,√3−1,√3−1,1) produce endpoint-pair probability \((1/(1+\sqrt3-1))^2=1/3\); the two other outcomes exchange by reflection, hence 1/3 each. For P5, source strict minor proves non-EGU with any strictly positive rates (Theorem1/Lemma1), prior proof covers it. AEGU via rates (1,1,t,1,1) as t↓0: with probability tending1, center3 comes after all four other clocks, so choices in independent edges 1−2 and 4−5 each fair. If endpoints1,5 both selected, 3 also eventually accepted; in other cases one of 2,4 blocks3. These four distinct outputs are all MISs and limiting probability 1/4 each. This is directly the prior Inverse-Greedy S012 P5 approximate result (exact TV expression in repository); we do not claim new.

Thus path classification complete. Source repo already certifies P6 non-EGU and stronger lower bound than our general bound for n=6; we credit it and only new uniform all n≥7 and general proof are candidate contributions.

## 4. Even cycles: positive distance-three covariance in uniform MIS

For simple cycle C_n, n≥4 even, a MIS consists of selected vertices separated cyclically by gaps of length 2 or 3: at least2 from independence, at most3 because otherwise an unselected vertex has no selected neighbor. Conversely any such cyclic gaps yield MIS. Let \(q_j\) count ordered compositions of j with parts2,3, so q0=1 (empty),q1=0,q2=1, and recurrence j≥3. Let \(\mathcal M(C_n)\) cardinality be \(S_n\). Label cycle 0,…,n−1. A MIS containing vertex0 is uniquely a sequence of gap lengths around the cycle summing n, starting at 0 and proceeding in a fixed orientation, hence q_n choices. If 0 not selected, it lies strictly inside a unique gap of length2 (one possible offset) or3 (two offsets). For a given length l and offset, fix the preceding and succeeding selected endpoints of the gap; the remaining oriented arc length n−l between those endpoints is any composition with parts2,3. This establishes
\[
 S_n=q_n+q_{n-2}+2q_{n-3}=2q_{n-2}+3q_{n-3}. \tag{5}
\]
No overcount by rotation: reference vertex0 and orientation fixed; interior gap unique. Both endpoints 0 and3 selected iff arc length3 has one gap3 (no possible decomposition 2+...), remaining arc n−3 any composition; count q_{n−3}. Therefore, for n≥6 even, vertices0 and3 opposite bipartition sides, but
\[
 \operatorname{Cov}_{U_{C_n}}(X_0,X_3)
 =\frac{q_{n-3}}{S_n}-\left(\frac{q_n}{S_n}\right)^2
 =\frac{2q_{n-3}^2-q_{n-2}^2}{S_n^2}. \tag{6}
\]
We show this is positive and uniformly bounded below. For m=n−3 odd≥3, \(q_m>0\) and \(q_{m+1}/q_m\le7/5\). Check q3=1,q4=1,q5=2,q6=2, hence m3,5 ratios1. For every m≥7, base ratios q8/q7=4/3, q9/q8=5/4, q10/q9=7/5. If \(q_{m-1}\le(7/5)q_{m-2}\) and \(q_{m-2}\le(7/5)q_{m-3}\) then by recurrence \(q_{m+1}=q_{m-1}+q_{m-2}\le(7/5)(q_{m-2}+q_{m-3})=(7/5)q_m\). Induction m≥10 establishes bound for all later m. Thus with b=q_{n−3}>0, a=q_{n−2}≤7b/5,
\[
 2b^2-a^2\ge b^2/25,\qquad S_n=2a+3b\le29b/5 .
\]
Consequently (6)≥1/841. Greedy opposite-side occupancy covariances ≤0 by (3), so TV≥1/2523 via covariance difference. This proves both (2) inequalities. At n=12 the lower bound for uniform covariance is attained by a/b=7/5 (this is not a claim TV bound is sharp). At n=6 stronger prior separation from author repo is known, credited. C4 is complete bipartite K_{2,2}, only its two bipartition parts are MISs. Equal rates make first chosen vertex in either side equally likely, hence uniform. This proves even-cycle classification.

Graphs of maximum degree≤2 consist of path and cycle components (allow isolated P1); bipartite iff cycle components even. Both random greedy law (independent clocks) and uniform MIS law factor as componentwise product. TV of marginal ≤TV of full law (pull back events), so EGU or AEGU necessary in all components; conversely equality product when exact rates each, or TV of product ≤sum component distances (couple independently by maximal couplings or telescope) gives approximate. These union closure facts are source repo prior and simply applied. Thus complete stated graph classification and uniform separation when some component is non-AEGU. No odd-cycle assertion.

## 5. Broader pendant-path obstruction

Let G be bipartite with pendant sequence v1–v2–v3–v4–v5 having stated degrees, and subgraph R obtained by removing v1,…,v4. Write \(\mathcal A,\mathcal B\) for all MISs of G containing v1 or v2, respectively. Exactly one occurs because v1 leaf. Let counts A,B; both positive since any independent singleton extends to an MIS. Define \(C=|\{I\in\mathcal M(R):v5\in I\}|\) and \(D=|\{I\in\mathcal M(R):v5\notin I\}|\). C≥1 by extension of singleton v5. D≥1 because v5 has a neighbor in R and extend that singleton to MIS.

There is an injection \(\Phi:\mathcal B\to\mathcal A\) preserving all occupancy on R, including v5. For I∈B, v1,v3 not selected. If v4 selected then v5 not; replace v2 by v1 only. Vertex3 remains dominated by v4, vertex2 by v1, rest unaffected. If v4 not selected then v5 selected because its neighbor v3 absent and v4 must dominated. Replace v2 by v1 and add v3. Independence holds since v3's only neighbors2,4 absent, and v2 becomes dominated, all other domination unchanged. Images split by v4 selected or v3 selected with v5 selected, so inverse unique: swap v1 back to v2, and remove v3 if present. Every I∈A has exactly one of v3,v4 selected (if neither, v3 undominated; both impossible). If v4 selected, it lies in first image case; if v3 and v5 selected, lies in second. The missing cases have v3 selected and v4,v5 absent. These correspond bijectively to MISs of R excluding v5, by union with {v1,v3}: since v4 absent, v5 must be dominated inside R, and all R vertices have no selected path neighbors (only v5 touches v4). Conversely every MIS of R excluding v5 plus {v1,v3} is independent and dominates remaining vertices by path structure. Hence \(|\mathcal A|=|\mathcal B|+D>B\).

Also exactly C members of B have v5 selected, by bijection with MISs of R including v5 (add v2; exclude v1,v3,v4), and same C members of A, by preserving v5 under Φ and missing cases all exclude v5. Here induced R could be disconnected, no issue. Thus uniform covariance of same-bipartition vertices v1,v5 is
\[
 \operatorname{Cov}_{U_G}(X_{v1},X_{v5})
 =\frac C{A+B}-\frac A{A+B}\frac{2C}{A+B}
 =-\frac{CD}{(A+B)^2}<0. \tag{7}
\]
Equation (3) and TV test give all-rate \(\|R_{G,\lambda}-U_G\|_{\rm TV}\ge CD/[3(A+B)^2]>0\). Counts finite exact; rate independent. This proves Theorem2. For a tree this covers any pendant length-four chain whose endpoint connects farther to rest while internal degrees2; for paths n≥6 it recovers the sign obstruction. It does not require G connected or acyclic, but uses bipartite sign condition and exact pendant attachment assumptions. No claims arbitrary induced P5 sufficient.

## 6. Prior and checks

Direct source arXiv:2611.26675v1 §6 future directions explicitly include classification beyond five vertices and quantitative distance. Direct public repository jfairfaxball-348/Inverse-Greedy README and CLAIMS S049 statuses checked Dec25; S041 graph theorems P5/C6/P6/cone(P5) non-EGU, P5 unattained AEGU, C6 TV≥4/45 and P6 TV≥\(2\sqrt{2/5}-6/5\) already established/Lean; S012 P5 rates (1,1,t,1,1), union closure prior. No all-length path/even-cycle classification located there. False-twin and star-corona prior not claimed. Classical Penrose–Sudbury 2005, arXiv:math/0503519, Theorem5 gives positive correlations at even distances and negative at odd for blocking RSA/annihilation on bipartite graphs; it uses monotonicity of arrivals. We rederive it with arbitrary independent rate distributions, credit full mechanism, and apply to new **uniform MIS inverse problem**. Higuita-Diaz–López–Roldán-Correa, arXiv:2611.14718, proves equal-rate RSA cardinality stochastic dominance over uniform MIS on paths/cycles; distinct from arbitrary rate uniformization and pairwise sign. Fairfax-Ball arXiv:2610.02276 equal-rate tree uniformity classification and near-uniform trees are distinct. We do not claim equal-rate result or improve their near-uniform tree upper bounds.

Direct indexed searches Dec25 2026 on Fairfax-Ball inverse greedy path/even cycle arbitrary rates, all-length P7/P8, bipartite RSA Harris and uniform MIS correlation uncovered source finite programs and the classical correlation result; no matching all-length exact/approx classification. Internal GitHub search source ID/name zero. Direct WRS fulltext index 12,635 versions same date terms "fairfax ball greedy uniformisability path", "exponential greedy uniformisability paths", "greedy uniformity even cycles", "harris greedy uniform maximal independent sets" zero pages; "inverse greedy all paths" 7 pages in five unrelated papers (ascent permutations, holeyness, Lüders coherence, QRCP, hyperbolic samples). Direct source-ID term `2611 26675` returned WRS-P009926-v1, *Uniform sampling of maximal independent sets by exponential clocks on connected six-vertex graphs*; its full text directly checked, exhausts the 45 previously unresolved connected six-vertex graphs and uses strict probability minors, no all-length path/even-cycle or pendant theorem identified. This is additional prior for order six, not a novel finite census claim here. Priority provisional; no external acceptance nor Lean. The significant distinct contribution is using uniform-MIS opposite-sign correlation to get exact all-length and approximate exclusion, quantitatively uniformly, plus pendant subgraph extension. It is not claiming a new FKG theorem or the known P5/P6/C6 cases.

Finite support diagnostic: exact MIS enumeration confirms displayed negative sign for all paths n=6,...,25 and even cycles n=6,...,26; proofs (4),(6) are general and do not rely on enumeration. Supporting exact checker will be separately archived with receipt. No assertion about odd cycles, all trees, or general existence/sufficiency of correlation conditions.
