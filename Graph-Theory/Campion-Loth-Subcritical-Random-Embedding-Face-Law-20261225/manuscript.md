# Exact subcritical random-embedding face law and a uniform barely-subcritical correction
Mathematical research note, 25 December 2026. Two independent internal mathematical audits passed the exact frozen source SHA-256 083ac1b5480509e70cfd4a44c8f74992127733e41195fd2c1d7e8b046e95bcc6. Mathematical statements and proofs unchanged; no formal or external review. **Priority:** Shivam Patel publicly identified the fixed-subcritical bounded-expectation counterexample on MathDB on 22 August 2026; that prior is explicitly credited. This note does not claim first disproof. Its precise improvement is a uniform asymptotic formula with finite-n error, valid into the barely subcritical regime, and the fixed-density Poisson law in both G(n,p) and G(n,M). The proof uses conventional Euler characteristic and elementary cycle/bicycle counting; no new general random graph method is claimed.

## 1. Primary source and theorem
Jesse Campion Loth, Kevin Halasz, Tomáš Masařík, Bojan Mohar, and Robert Šámal, *Random Embeddings of Graphs: The Expected Number of Faces in Most Graphs is Logarithmic*, arXiv:2211.01032v3 (9 April 2025), Conjecture 1.13 p.6 proposes expected face number (1+o(1)) log(pn²) for G(n,p) with no specified lower density restriction. Section 9 Conjecture 9.2 p.50 likewise proposes (1+o(1)) log M for G(n,M). Their Section 7, p.34, defines the disconnected-embedding face convention as sum of connected component face counts minus number of components plus one; isolated vertices and trees add nothing to the single baseline face. We use exactly this convention. Their weaker logarithmic upper-bound Conjecture 9.1 is *not* disproved here, and no statement about the dense connected regime is made.

Patel's public MathDB solution, “Counterexample: every fixed subcritical edge density,” https://mathdb.com/p/p460f4e382c8/logarithmic-face-conjecture-for-erdos-renyi-random-graphs (posted 22 August 2026), already gives Euler/fundamental-cycle upper bound and bounded expectation for p=c/n (0<c<1), directly contradicting the unrestricted expectation conjecture. The site still labels the submission unverified; the elementary argument itself is correct. We reproduce its bound with credit as the upper half of a substantially more precise two-sided asymptotic.

Define L(c)=∑_{ℓ≥3} c^ℓ/(2ℓ)=−(1/2)log(1−c)−c/2−c²/4 for 0≤c<1.

**Theorem.** Let n≥2. In G(n,p) put c=np; in G(n,M) put c=nM/binom(n,2)=2M/(n−1). Assume 0≤c<1, and let F denote the face count of any orientable cellular embedding chosen by any rotation rule, including independent uniform random local rotations as in the source. Then there is an absolute C such that in both models
   0≤ 1+L(c)−E[F] ≤ C/[n(1−c)³].                     (1)
In particular, for any sequence with n(1−c_n)³→∞, E[F]=1+L(c_n)+o(1), with the displayed uniform error. If c_n→c∈[0,1), F−1 converges in total variation to a Poisson variable of mean L(c). This includes c=0 (degenerate zero), fixed subcritical c>0, and either sampling model. The distribution claim is for c_n with limit strictly below 1; no Poisson approximation in the barely-subcritical growing-mean regime is claimed.

For fixed c>0, E[F]→1−(1/2)log(1−c)−c/2−c²/4, replacing Patel's bounded-expectation conclusion by the exact constant. Choosing M=floor(cn/2) gives analogous counterexamples to Conjecture9.2. For c_n=1−n^{−a} with 0<a<1/3, (1) gives E[F]=(a/2)log n+1/4+o(1), whereas the source's unrestricted log(pn²) prediction gives coefficient 1. The formula is not valid as a small-error claim in or above the critical window. The +1 baseline is essential for the source's disconnected convention.

## 2. Deterministic comparison: Euler characteristic and complex cycles
For each connected component H_i (including isolated vertices as a sphere with one face), let h_i≥0 be its orientable genus in its cellular embedding and β_i=e_i−v_i+1 its cycle rank. Euler's formula gives F_i−1=β_i−2h_i, and F_i≥1. Thus
    0≤F−1=∑_i(F_i−1)≤∑_i β_i.
Every edge outside a chosen spanning forest creates a distinct fundamental simple cycle, so β_i≤Z_i where Z_i is the number of simple cycles in component H_i. Writing Z=∑Z_i, we recover Patel's bound 1≤F≤1+Z.

If β_i=0 the component is a tree, and F_i−1=Z_i=0. If β_i=1, it is unicyclic with exactly one simple cycle. Since F_i−1=1−2h_i≥0, necessarily h_i=0 and F_i−1=Z_i=1. Hence all discrepancy between F−1 and Z lies within components of cycle rank at least 2, called complex components. Denote the number of their simple cycles by Z_complex. Deterministically for every rotation choice,
    0≤Z−(F−1)≤Z_complex.                             (2)
This does not require any embedding randomization or independence.

## 3. Every complex-component cycle extends to a bicycle
A bicycle here is a simple subgraph of one of these types:
- theta: union of three internally vertex-disjoint paths with common two distinct endpoints, each length≥1, simple graph restrictions (at most one path of length1);
- figure-eight: two simple cycles sharing exactly one vertex, respective lengths≥3;
- barbell: two vertex-disjoint simple cycles of lengths≥3 joined by a path of length≥1, with interior disjoint from the cycles.
Each has e=v+1 and contains at most three simple cycles.

**Lemma.** Every simple cycle C in a complex component lies in some bicycle subgraph.

Proof. The component has cycle rank≥2, so a second distinct simple cycle C' exists: take fundamental cycles of a spanning tree; there are at least two, so at least one differs from C. If C and C' are vertex-disjoint, join them by a shortest path between their vertex sets; interior avoids both, giving a barbell containing C. If they intersect, C' must have an edge outside C (a proper subset of edges of one simple cycle cannot itself form a different cycle). Follow a maximal segment of C' which starts and ends on C and has all internal vertices outside C, including the possibility the segment is just a chord. Such a segment with an outside edge exists by traversing C' from a common vertex. If the endpoints are distinct, the two arcs of C and this segment give a theta. If they coincide, the segment completes a cycle meeting C only at that vertex, giving a figure-eight. Thus a bicycle exists in all cases.

Let B count distinct bicycle subgraphs of G (not necessarily induced and not necessarily components). The lemma and each bicycle's at most three contained simple cycles give
    Z_complex≤3B.                                    (3)
This bound counts each possible cycle at most as required by choosing one containing bicycle; possible duplicate bicycles only improve an upper estimate.

## 4. Uniform bicycle expectation
Write p*=c/n. In G(n,p) the probability a prescribed e-edge set is present is (p*)^e. In G(n,M) that probability is (M)_e/(N)_e≤(M/N)^e=(p*)^e, with N=binom(n,2), and zero if e>M. Here (a)_e denotes the falling factorial. Thus the same upper bounds apply in either model.

For each triple of lengths a,b,k≥1, a theta contains v=a+b+k−1 vertices, e=a+b+k edges. The number of oriented path-sequence representations with distinct required vertices is at most n^v: choose ordered branch endpoints and each list of internal vertices. Each such representation specifies its edges, and every simple theta admits at least one such representation. Expected count for these lengths ≤n^v(p*)^e=c^{a+b+k}/n. Invalid length triples (such as two length-one parallel paths) introduce no additional graphs; summing over all triples for an upper bound is legitimate. For a figure-eight of cycle lengths a,b≥3, same count with v=a+b−1, e=a+b by choosing shared vertex and ordered lists around cycles. For a barbell cycle lengths a,b≥3 and path length k≥1, start cycles at path endpoints and choose ordered internal lists; again ≤n^{a+b+k−1} representations for e=a+b+k. Therefore, without any asymptotic approximation,
  E[B]≤ (1/n)[∑_{a,b,k≥1} c^{a+b+k}+∑_{a,b≥3}c^{a+b}+∑_{a,b≥3,k≥1}c^{a+b+k}]
       ≤3/[n(1−c)³].
(The sums converge for c<1; when c=0 graph has no edges and the bounds are trivial.)
By (2),(3),
  0≤E[Z]−E[F−1]≤ 9/[n(1−c)³].                       (4)
Also P(F−1≠Z)≤9/[n(1−c)³] directly by (2) and Markov, though the stronger implication P(any complex component)≤E[B] follows from the lemma. This is the elementary uniform error controlling all nonunicyclic behavior, and does not rely on conditioning on absence of giant components.

## 5. Exact cycle means and the two-sided estimate
A simple cycle of length ℓ≥3 has (n)_ℓ/(2ℓ) possible unoriented labelings. In G(n,p),
   E[Z_ℓ]=(n)_ℓ/(2ℓ)(c/n)^ℓ.
Use (n)_ℓ/n^ℓ≤1 and deficit 1−(n)_ℓ/n^ℓ≤ℓ(ℓ−1)/(2n), by the product bound ∏(1−u_i)≥1−∑u_i for u_i∈[0,1], or set falling factorial to zero for ℓ>n and note the same inequality remains true. Hence
  0≤L(c)−E[Z]≤(1/(4n))∑_{ℓ≥3}(ℓ−1)c^ℓ≤C_1/[n(1−c)²].
In G(n,M), exact cycle mean is (n)_ℓ/(2ℓ) (M)_ℓ/(N)_ℓ, zero if ℓ>M or ℓ>n. For M>0,
 (M)_ℓ/(N)_ℓ ≤(M/N)^ℓ
 and
 (M)_ℓ/(N)_ℓ ≥ (M/N)^ℓ · (M)_ℓ/M^ℓ.
The lower bound uses (N)_ℓ≤N^ℓ when ℓ≤N, and is interpreted as zero when ℓ>M. The relative deficit of the cycle expectation against c^ℓ/(2ℓ) is at most (ℓ(ℓ−1)/2)(1/n+1/M) (if ℓ exceeds n or M, right side≥1). Summing,
  0≤L(c)−E[Z]≤(1/4)(1/n+1/M)∑_{ℓ≥3}(ℓ−1)c^ℓ.
Since ∑_{ℓ≥3}(ℓ−1)c^ℓ=c³(2−c)/(1−c)² and M=c(n−1)/2, this is ≤C_2/[n(1−c)²] for n≥2. M=0 gives exact F=1 and L(0)=0. Combine these bounds with (4) to prove (1) in both models. For c_n=1−n^{−a}, 0<a<1/3, L(c_n)=(a/2)log n−3/4+o(1), giving the stated 1/4 additive limit; this is stronger than the fixed-c boundedness and does not assert any critical behavior.

## 6. Fixed subcritical Poisson law, both random graph models
Assume c_n→c<1. For c=0, E[Z]≤L(c_n)→0, so (2) suffices. For 0<c<1 choose c_0∈(c,1), eventually c_n≤c_0. For fixed K≥3 let Z_≤K sum simple cycles of length 3,...,K. We verify the classical Poisson moment argument directly.

For fixed r≥1, falling factorial (Z_≤K)_r counts ordered distinct r-tuples of cycles. For specified lengths ℓ_1,...,ℓ_r∈[3,K], vertex-disjoint tuples have exactly (n)_{∑ℓ_i}/∏_i(2ℓ_i) labelings and e=∑ℓ_i edges. In G(n,p), their expected contribution tends to ∏ c^{ℓ_i}/(2ℓ_i). In G(n,M), with M∼cn/2→∞, fixed e gives (M)_e/(N)_e∼(c_n/n)^e, hence same limit.

Every overlapping tuple of distinct cycles has union with some connected component containing at least two different simple cycles. Over the binary cycle space two distinct nonzero simple-cycle vectors are linearly independent, so that component has β≥2; every other union component contains at least one cycle and has β≥1. Consequently the entire union satisfies e−v=∑(β_i−1)≥1. For fixed r,K there are finitely many unlabeled tuples of this kind (union has at most rK vertices), each contributing ≤n^v(c_0/n)^e=O(1/n). Thus overlapping contributions vanish. Sum lengths and get
 E[(Z_≤K)_r]→[∑_{ℓ=3}^K c^ℓ/(2ℓ)]^r.
All ordinary moments follow by polynomial relation to falling factorials; Poisson moments determine its distribution, so Z_≤K converges in distribution to Poisson with the truncated mean. Since integer-valued random variables converging to an integer-valued distribution have pointwise atom convergence (use half-integer CDF differences), total variation convergence follows by truncating at a sufficiently large finite value.

The tail probability P(Z≠Z_≤K)≤E[Z−Z_≤K]≤∑_{ℓ>K}c_0^ℓ/(2ℓ) tends uniformly to zero as K→∞. Poisson variables with truncated means converge in total variation to Poisson(L(c)), e.g. couple by adding an independent Poisson of the nonnegative mean difference. Thus Z converges in total variation to Poisson(L(c)). Finally under the actual graph/embedding experiment, P(F−1≠Z)≤9/[n(1−c_n)³]→0 by (4), yielding the stated Poisson limit. These are standard cycle distribution facts; giving their elementary proof makes the exact transfer reproducible and does not claim first cycle Poisson theorem.

## 7. Prior and limitations
Primary arXiv:2211.01032v3 directly checked Conjecture1.13 p.6, Section7 p.34 disconnected convention, Section9 Conjectures9.1/9.2 p.50. Earlier SODA2024 statement Conj1.2 is cited by Patel. Patel MathDB direct full solution publicly visible, dated Aug22 2026, equations (3)–(13) exactly give §2 Euler bound, cycle expectation upper bound, logarithmic ratio0; §4–5 exact two-sided asymptotic, uniform barely-subcritical error and G(n,M) transfer do not appear there. Do not present this as first disproof. Ordinary searches for source+subcritical+face expectation found Patel's solution (credited), primary and related papers. Direct WRS full-text index 12,635 versions: exact ID, author names/random embeddings, random embedding faces subcritical, random graph faces expected embedding all zero. Hexagon direct exact source ID, random embeddings graphs, Campion Loth all zero. EvidencePress direct cached 454-paper API: source ID, random embedding, expected number of faces zero, Campion Loth two unrelated works. Internal exact ID search zero. Standard random graph cycle and subcritical component theory (e.g. Janson–Łuczak–Ruciński, *Random Graphs*) and Euler formula are classical; no originality claimed for those ingredients. Precise novelty of uniform quantitative face correction remains provisional. No claim about source's upper-bound conjecture for all p, critical window, or supercritical behavior. No external referee or Lean proof.
