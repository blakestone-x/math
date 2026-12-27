# Connected pure Hurwitz maps with linear genus: sharp logarithmic counting and permutation-bridge connectivity penalty

Candidate December 27, 2026. Independent audits required, no external release or settled priority claim.

## 1. Source, prior, exact scope

Guillaume Chapuy, Baptiste Louf, Harriet Walsh, *Random partitions under the Plancherel–Hurwitz measure, high-genus Hurwitz numbers and maps*, arXiv:2206.11315, https://arxiv.org/pdf/2206.11315, Annals of Probability 52(4), 1225–1252 (2024), §1.3 explicitly asks for estimates for connected pure Hurwitz maps in the high-genus regime, following Theorem1.4's sharp disconnected enumeration and Theorem1.5's sublinear-vertex components. This note establishes the **sharp leading logarithmic connected enumeration with additive O(n) in the logarithm**, uniformly for linearly many transpositions at or above minimum connectivity length. It does NOT give the next order n free-energy constant or an exp(o(n))-relative enumeration analogous to their disconnected theorem, nor the RSK bijection question. The latter stronger connected problem remains open here.

Primary prior ingredients credited: Cayley's labelled tree theorem, standard map dual and noncrossing matchings, and Chapuy–Féray–Fusy, *A simple model of trees for unicellular maps*, arXiv:1202.3252, https://arxiv.org/pdf/1202.3252, Theorem5 and §3.1 (PDF pp7,9), J. Combin. Theory A 120 (2013), 2064–2092, exact rooted unicellular map count in terms of C-decorated trees (signed odd-cycle permutations). We use a coarse direct bound on their exact count. Classical genus-zero Hurwitz formula n^{n−3}(2n−2)! already gives the minimal-length endpoint logarithmic scale, and is not claimed new. The two-half return lower bound below is elementary Cauchy–Schwarz; no new spectral identity or map bijection is claimed. The disconnected comparison explicitly uses CLW's Theorem1.4 and Cor1.6, not an independently new disconnected result.

Current direct author lists checked: https://www.liafa.univ-paris-diderot.fr/~chapuy/, https://baptiste.louf.fr/, https://sites.google.com/tcd.ie/harrietwalsh/research-papers. Related recent high-genus map enumeration/local-limit work and reflection-group Hurwitz work located but no exact connected-pure log estimate found in searches for source title, connected pure Hurwitz linear genus and transitive factorization asymptotics. Walsh's own 2022 talk proposal https://rmtmeetrp.sciencesconf.org/data/program/Walsh_RMTmeetRP_proposal.pdf explicitly states connected high-genus enumeration as goal. Live repo exact source 2206.11315 and Chapuy Louf Walsh Plancherel Hurwitz searches empty before investment and again just before freeze. No comprehensive specialty archive coverage or first-priority claim.

## 2. Theorem

Let n≥2, ℓ=2L even, and define H^conn_{n,ℓ} to be the number of ordered ℓ-tuples of transpositions (τ_1,...,τ_ℓ) of S_n with product identity and with graph on [n] formed by their unordered pairs connected. Repeated transpositions allowed, no loops. Equivalently their generated subgroup acts transitively (in fact is S_n) because connected edge transpositions generate S_n. This is the labelled pure connected Hurwitz count of the source; its connected orientable map genus is g=L−n+1. We distinguish from conventions dividing by n! or ℓ!.

For every fixed C≥1, uniformly over integers n−1≤L≤Cn,

 log H^conn_{n,2L} = (4L−n) log n + O_C(n).                    (1)

Equivalently H^conn_{n,ℓ}=n^{2ℓ−n} exp(O_C(n)). For L<n−1 no such tuple exists. In particular if ℓ/n→2θ with fixed θ≥1 and L≥n−1,

 log H^conn_{n,ℓ}/(n log n) → 4θ−1.

If random transpositions τ_i are iid uniform over binom(n,2) choices, let E_ℓ be return to identity and K_ℓ graph connectivity. Then, uniformly in the same range,

 log P(E_ℓ ∩ K_ℓ)=−n log n+O_C(n).                             (2)

Combined with CLW Corollary1.6 for ℓ∼2θn and θ≥1, their disconnected normalization gives the sharp conditional connectivity penalty

 log P(K_ℓ | E_ℓ)=−n log n+2ℓ log log n+O_θ(n)                 (3)

along ℓ≥2n−2. Thus an identity-bridge connectivity event has superexponentially small probability, with both log n and loglog n coefficients calibrated. The O(n) term in (1) remains unidentified; formula (3) inherits this uncertainty.

## 3. Lower bound by two connected half-walks

Let A be the set of length-L words of transpositions whose first n−1 edges form a spanning tree on the labelled vertices, in any order. The remaining L−n+1 transpositions arbitrary, independently chosen. Cayley's formula gives n^{n−2} possible trees, each with n−1 distinct transpositions, so

 |A|=n^{n−2}(n−1)! binom(n,2)^{L−n+1}.

All words in A have connected graph. By Stirling and L≤Cn,

 log |A|=2L log n+O_C(n).

In detail log(n−1)!=(n−1)log n+O(n), while log binom(n,2)=2log n−log2+log(1−1/n)=2log n+O(1). Substituting yields coefficient (n−2)+(n−1)+2(L−n+1)=2L−1 of log n, whose difference from 2L is O(log n) within O(n).

Partition A into A_σ by word product σ∈S_n. For any ordered pair (a,b)∈A_σ×A_σ, concatenate a with the reversed word of b. Since each transposition self-inverse, product is σσ^{-1}=identity. Graph connected already from the first half. This concatenation is injective as a map of pairs because the fixed half-length split recovers both words. Thus

 H^conn_{n,2L} ≥ ∑_σ |A_σ|² ≥ |A|²/n!,

by Cauchy–Schwarz on at most n! product classes. One may improve denominator to n!/2 by parity but it is immaterial. Taking logarithms gives ≥(4L−n)log n−O_C(n). This proof does not use disconnected Hurwitz asymptotics, a genus-zero identity factorization formula, or any independence between the two halves' products.

## 4. Map-count upper bound with explicit exponential redraw overhead

First recall the exact source identification. For a word of transpositions with connected graph, make one labelled graph edge per transposition, labelled by its position in the word, with endpoints the two transposed vertex labels. At each vertex cyclically order incident edge labels in increasing order, in the same orientation. This rotation system uniquely specifies a connected orientable cellular map (thicken vertices to disks and edges to ribbons, then cap boundary components). Word injective into maps because the edge labels and endpoint labels recover the ordered word. The face-boundary descent structure identifies faces with cycles of the product, precisely the pure Hurwitz map correspondence of CLW Definition 1.3 / accompanying §1.2 construction. In particular for identity product each of the n labels forms one cycle, so the map has exactly n faces. Euler's formula n−ℓ+n=2−2g yields g=L−n+1, showing impossibility when L<n−1. The upper bound below forgets the increasing-label condition, purity, and looplessness, but retains the vertex/edge/face counts and genus.

Write M for number of rooted connected orientable maps with n vertices, ℓ edges, n faces (arbitrary loops and multiple edges). Every such unrooted map has at least one rooting at a directed edge, since n≥2 and connected. Thus the number of unrooted maps is at most M. Each unrooted map admits at most n!ℓ! assignments of the vertex and edge labels (automorphisms can only reduce this number). Consequently

 H^conn_{n,ℓ} ≤ n!ℓ! M.                                      (4)

We now bound M by an exponential factor times a unicellular map count.

Every connected cellular map has a connected dual graph: paths across adjacent face interiors can be obtained by a path in the connected surface avoiding vertices and transverse to edges. Choose a spanning tree of the dual, consisting of n−1 edges of the original. Delete those original edges, in any leaf-pruning order of the current dual tree (dually contract the chosen tree edges). Each deleted edge separates two different current faces, since contraction of a tree edge cannot turn remaining tree edge into a loop. Its deletion fuses the two faces into a disk (interiors joined by the edge neighborhood); the graph remains connected because an original bridge would appear twice in the boundary of the same face, so cannot separate two distinct faces. All original vertices remain because no edge deletion disconnects or removes them (n≥2). At the end there is one face, same genus g by Euler, and
 m=ℓ−n+1
remaining edges. This integer is at least n−1≥1 in our range. Choose any surviving directed root edge of this unicellular map U; no need preserve original root. Every original rooted map admits at least one such representation; we count all reconstruction choices as an upper bound.

Cut the surface along U; its unique face is an open disk with boundary walk of length 2m, including repeated visited vertices/corners. Each of the d=n−1 deleted edges is an internally disjoint arc in that disk, endpoints at face boundary corners (possibly multiple occurrences of the same vertex). Reinsert them by recording (i) for each of the 2m consecutive corners in the boundary walk from the root, the number of new edge endpoints in that corner in their cyclic order, then (ii) their noncrossing matching within the disk. The recorded endpoint order distinguishes repeated endpoints at the same vertex after a small local separation along the boundary, preserving the map's rotation order. Noncrossing perfect matchings of the cyclically ordered 2d endpoints have Catalan number Cat(d) choices, at most 4^d. The weak compositions of their total 2d into 2m slots number binom(2d+2m−1,2d)≤2^{2ℓ}. Given U, slots, and pairing, the reconstructed rotation system and hence map are determined; no extra genus data, since all arcs lie in the one disk and disjoint arcs are determined topologically by endpoint matching. Finally choose root of original reconstructed map among its 2ℓ directed edges. Even if the source root had been deleted, this last choice suffices. We do not count choices of deleted tree again: each original has at least one reconstruction encoding, and the encoding determines the reconstructed map. Therefore

 M ≤ 2ℓ · 2^{2ℓ} · 4^{n−1} · U_g(m),                          (5)

where U_g(m) denotes the number of rooted unicellular orientable maps of genus g with m edges. Since ℓ≤2Cn, the prefactor is exp(O_C(n)).

## 5. Bound the unicellular map count

The exact Chapuy–Féray–Fusy Theorem5 and §3.1 state

 U_g(m) = 2^{−m−1} Cat(m) c_g(m+1),

where c_g(N) counts permutations of N elements with all cycles odd, signed independently per cycle, and with N−2g cycles. Here N=m+1 and N−2g=n. Dropping the odd-cycle restriction and bounding sign choices by 2^N gives

 U_g(m) ≤ Cat(m) [N \atop N−2g],

with unsigned Stirling number of first kind on the right. The cycle-count generating polynomial for permutations is ∏_{j=0}^{N−1}(z+j), obtained by inserting the last element as a singleton cycle (factor z) or into an existing cycle at one of N−1 positions. Consequently
 [N \atop N−2g] = [x^{2g}] ∏_{j=1}^{N−1}(1+jx)
 ≤ binom(N−1,2g)(N−1)^{2g}
 ≤ 2^{N−1}(N−1)^{2g}.
Since Cat(m)≤4^m, we get U_g(m)≤8^m m^{2g}, including g=0. As m≤2Cn and 2g=O_C(n),

 log U_g(m) ≤ 2g log n + O_C(n).

Substitute (5) into (4) and use log(n!)=n log n+O(n), log(ℓ!)=ℓ log n+O_C(n) uniformly on ℓ∈[2n−2,2Cn]. Then

 log H^conn_{n,ℓ} ≤ (n+ℓ+2g)log n + O_C(n)
                     = (2ℓ−n+2)log n + O_C(n)
                     = (2ℓ−n)log n + O_C(n),

absorbing 2log n. Combined with the lower this proves (1). Dividing by binom(n,2)^ℓ gives (2), since log of denominator is 2ℓ log n+O_C(n).

## 6. Conditional identity-bridge consequence and exact limits of claim

CLW Corollary1.6 (equivalent to their Theorem1.4) for all fixed θ>0 and even ℓ∼2θn proves
 log P(E_ℓ) = −2ℓ(log log n −log θ−2log2+1)+o(n),
in particular −2ℓ log log n+O_θ(n). Subtract from (2) whenever θ≥1 with L≥n−1. This proves (3) and the exact leading conditional connectivity rarity, rather than merely disconnected typical giant component size. For θ<1 or L<n−1 the event is impossible, as stated.

At θ=1 and L=n−1, classical genus-zero pure Hurwitz formula can supply the order-n constant separately; not a new result here. At θ>1, the matching logarithmic first order is stronger than crude upper from all returning words, and additive O(n) removes any ambiguous n loglog n correction in the connected count. But no order-n constant has been identified, and a ratio of connected counts accurate to exp(o(n)) or finer remains the next question. No connected-map local limit, genus allocation law, combinatorial RSK interpretation, or general nonidentity target extension claimed. Independent source, map reconstruction and rate audits requested. 
