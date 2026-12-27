# Degree-sensitive transfer from hypergraph Turán bounds to unbalanced incidence thresholds, with explicit complete-box bounds

Internally audited quantitative companion. No first solution of the original yes/no source question; no exact optimum claim. Two independent mathematical/source audits passed. External priority remains provisional.

## 1. Sources and scope

Ji Zeng asks Problem 9, *Open Problems in Discrete Geometry*, Oberwolfach Report 3/2024 (published p194), https://publications.mfo.de/bitstream/handle/mfo/4109/OWR_2024_03.pdf?sequence=4#page=58 : for a fixed integer t, let B_t have left vertices x_i,y_j,z_k (indices 1,...,t), right vertices w_ijk, and exactly the three incidences from w_ijk to x_i,y_j,z_k. Do there exist σ<3 and C>0 such that every sufficiently large bipartite graph with |B|>|A|^σ and more than C|B| edges contains B_t? We prove an explicit sufficient exponent and stronger degree-tail inequality for all fixed hypergraphs. The source does not demand the optimal σ, which remains open in this family.

The closely related later primary paper Lili Ködmön, Anqi Li and Ji Zeng, *Unbalanced Zarankiewicz problem for bipartite subdivisions with applications to incidence geometry*, arXiv2412.10204v3, https://arxiv.org/html/2412.10204v3 §1 defines the oriented linear threshold; Theorem1.1 already proves σ≤2−1/s for subdivided complete bipartite K_{s,t}; §6 Problem6.2 asks if the threshold for the incidence graph of a complete r-partite r-uniform hypergraph with s vertices per part is below r. **Remark6.3 expressly credits Oliver Janzer’s affirmative answer**, using heavy/light hyperedges and supersaturation. Thus neither the literal 2024 yes/no nor the general yes/no is a new result here. Direct source §1 also already credits Erdős–Füredi for the bound by maximum right degree; its Theorem1.1 proof uses a two-stage regularization and heavy/light counting, and its lower bound uses random bipartite incidence alteration deleting left vertices. We give the explicit power inherited from the ordinary hypergraph Turán bound, a stronger degree profile, and an elementary direct transfer covering Theorem1.1 as a corollary. We do not claim a generic identity between optimal exponents.

Substantial earlier prior: Balko, Gerbner, Kang, Kim, Palmer, *Hypergraph Based Berge Hypergraphs*, arXiv1908.00092v1 (31 July 2019), Graphs and Combinatorics 38 (2022) 11, DOI10.1007/s00373-021-02419-1, https://arxiv.org/pdf/1908.00092 . Theorem7 pp3–4 gives Σ|h|^r=O(m^r) for every Berge-F-free hypergraph whose hyperedges all have size≥|V(F)|, and Cor8 gives o(m^r) for slower-growing weights with a Ramsey-size lower cutoff. Lemma10 p4 gives a red-blue generalized Turán transfer for uniform Berge hypergraphs; when the host edge size is at least v(F), the generalized clique-copy term vanishes, yielding the constant-degree count bound by ordinary ex_r(m,F) for simple uniform hypergraphs. Our greedy distinct representative argument is a direct labeled-neighborhood version of this prior mechanism. The additional sampling step yields quantitative degree-tail bounds and improves the exponent of the weighted incidence estimate whenever ex_r(m,F) has a power saving.

For complete boxes, credit Erdős 1964 *On extremal problems of graphs and generalized graphs*, direct https://combinatorica.hu/~p_erdos/1964-13.pdf , Thm1 pp183–187, ex_r(m,K^{(r)}_{s,...,s})=O(m^{r−1/s^{r−1}}). For the lower bound credit the standard random alteration and the related KLZ source Theorem1.1. Also recent exact B_2 lower bound 18/7 reported by *Partial Results on Four Open Problems in Discrete Geometry, Learning Theory, and Graph Theory*, Zenodo https://zenodo.org/records/22136407 ; their B_2 claim is prior, independently rediscovered by the right-vertex alteration below, not a new result. We do not equate these upper/lower bounds or claim optimality. Live repo searches exact 2412.10204, Ji Zeng/Oberwolfach, Zeng/linear threshold, Berge/Zarankiewicz found no hits; direct recent title/author and specialist prior checks locate the above. Priority provisional.

## 2. General theorem and proof

Let F be any finite simple r-uniform hypergraph, r≥2, v=|V(F)|≥r, at least one edge. Its incidence graph I(F) is bipartite, with V(F) on the left and E(F) on the right. A copy in G=(A,B,E) is required to respect these sides; it need not be induced. Fix z>1 with ex_r(m,F)≤K m^z for all m≥1 (choose K by increasing the asymptotic bound over finitely many small m). Write m=|A|, n=|B|, d(b)=|N_G(b)|. Suppose G has no such copy. Then, for every integer D≥v,
 (i)  # {b:d(b)≥D} ≤ C_{F,z,K}(m/D)^z;
 (ii) Σ_{b:d(b)≥v} d(b)^p ≤ C_{F,z,K,p} m^z for every real 0<p<z;
 (iii) |E|≤(v−1)n+C_{F,z,K}m^z.
In particular the linear threshold is at most z. For p=z the same argument gives O(m^z log(2+m)), not a log-free assertion.

First justify the finite matching lemma:
 # {b:d(b)≥v}≤ex_r(m,F).
Process these b in arbitrary order, maintaining distinct representatives R_b∈binom(N(b),r). Suppose the procedure first fails at b_0. Then every r-subset of N(b_0) is already assigned to a distinct earlier b. Since d(b_0)≥v, choose v distinct vertices there, and label them by the vertices of F. For each edge e of F, the corresponding r-set is already assigned to a different earlier b and contained in that b's neighborhood. These vertices are an incidence copy, contradiction. Therefore the greedy assignment always succeeds. The simple r-graph with edges R_b is F-free: any F copy yields I(F) using distinct associated b. This proves the bound, valid even when different b have identical neighborhoods, and without any assumptions on degrees on A.

Next fix D≥v with D≤m (otherwise count zero). Retain each vertex of A independently with probability q=v/D≤1, calling sampled set A'. The induced bipartite graph on A' and B is still I(F)-free. For each b of original degree≥D, use D chosen neighbors, partition them into v nonempty disjoint blocks each of size at least floor(D/v)≥D/(2v). Every block is hit with probability ≥1−exp(−q D/(2v))=1−e^−1/2; independently across blocks. Thus b has at least v sampled neighbors with probability ≥c_v=(1−e^−1/2)^v, uniformly all D. By the finite lemma even after sampling,
 c_v # {b:d(b)≥D} ≤ E ex_r(|A'|,F) ≤ K E|A'|^z.
Here |A'| is Bin(m,q), with mean μ=mq≥v. For k=ceil(z), the factorial-moment formula gives E|A'|^k=Σ_{i=1}^k S(k,i)(m)_i q^i ≤C_k μ^k for μ≥1. Lyapunov's inequality gives E|A'|^z≤C_z μ^z. This proves (i).

For (ii) and (iii), use the dyadic bins 2^j v≤d(b)<2^{j+1}v, j≥0. Their p-weight is at most
 (2^{j+1}v)^p C(m/(2^j v))^z = C' m^z 2^{−j(z−p)}.
Sum the convergent geometric series for p<z; p=z requires at most O(log m) nonempty bins. Low-degree b contribute at most (v−1)n incidences, yielding (iii). This is uniform over arbitrary m,n, arbitrary isolated vertices, not merely comparable or regular parts. For e.g. any ε>0 and n≥ε m^z, take C>v−1+C'/ε to force an incidence copy. No unproved asymptotic statement required.

## 3. Complete multipartite boxes, all r,s

Apply the classical Erdős box estimate with F=K^{(r)}_{s,...,s}, r≥2,s≥2 (v=rs,e=s^r), so z=r−s^{1−r}>1. Then for every oriented incidence-free G,
 |E(G)| ≤ (rs−1)n+C_{r,s} m^{r−s^{1−r}},
 and # {b:d(b)≥D}≤C_{r,s}(m/D)^{r−s^{1−r}} for every D≥rs.
Every fixed p<r−s^{1−r} has corresponding weighted moment saving. In particular linear threshold σ≤r−s^{1−r}; for Zeng's B_t, σ≤3−1/t² (and σ≤11/4 at t=2). The original fixed t=1 is just K_{3,1}, forced when average right degree>2 regardless of n/m. The KLZ graph case K_{s,t} (r=2) follows by using the usual Kővári–Sós–Turán ex exponent 2−1/min(s,t) for s,t≥2.

## 4. General probabilistic lower threshold

Let F have e≥2 edges. Suppose a positive real β satisfies β<(re−v)/(e−1) and re>v. Take arbitrary large integer m, n=floor(m^β) and independent bipartite graph G(m,n,p_m) with p_m=m^−1+δ where δ∈(0,1) sufficiently small that v+(β−r+rδ)e<β. The expected number X of oriented embedded incidence copies is at most m^v n^e p_m^{re}=o(n). Markov implies X=o(n) with probability→1 (choose an intermediate deterministic o(n) bound). Every b degree has mean m^δ; Chernoff/union bound over n=O(m^β) implies all degrees between (1/2)m^δ and 2m^δ with probability→1. Therefore choose a realization satisfying both statements. Delete one right vertex from every occurrence of I(F) in that realized graph (allow repeated deletions); at most X=o(n) vertices are deleted, so remaining n'∼n, and each retained b has unchanged degree≥(1/2)m^δ. This graph contains no side-respecting I(F) and has |E|/n'→∞. For any σ<(re−v)/(e−1) choose β strictly between max(σ,0) and that upper endpoint to ensure n'>m^σ. Thus the linear threshold is at least (re−v)/(e−1) whenever the latter is positive. If the original problem allows copies with sides swapped, for complete boxes r,s≥2, I(F) is connected, any swapped copy has expected count ≤m^e n^v p_m^{re}. Since e may exceed v (e.g. B_t with t≥2), β>1 ensures m^e n^v≤m^v n^e. Then count both orientations and delete one right vertex per occurrence; this proves the same lower bound in the unordered bipartite problem for all complete boxes r,s≥2, because s^r≥rs and r−r(s−1)/(s^r−1)>1; β can always be chosen above 1. All primary upper bounds respect sides and are therefore also valid without orientation requirement.

For F=K^{(r)}_{s,...,s}, r,s≥2, the interval is
 r−r(s−1)/(s^r−1) ≤ σ ≤ r−1/s^{r−1}.
Zeng's B_t case t≥2 gives
 3−3/(t²+t+1) ≤ σ(B_t) ≤ 3−1/t².
At t=2 this is 18/7≤σ≤11/4, exact lower endpoint already reported in Zenodo22136407 and explicitly credited. The exact optimal exponents are not settled by this manuscript. The source yes/no is prior and no new named count requested. The main additional result is the elementary degree-resolved incidence/Turán transfer with all subcritical weighted moments; the lower bound is a simple standard alteration, not a new independent breakthrough.
