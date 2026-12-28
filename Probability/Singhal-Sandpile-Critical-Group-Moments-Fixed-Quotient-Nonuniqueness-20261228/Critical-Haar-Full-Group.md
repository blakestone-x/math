# Full two-adic group law on the tight side of the critical bipartite aspect window

Internally audited theorem, 28 December 2026; two independent cold mathematical/source reviews and director reconstruction passed. Depends on the [audited critical rank theorem](Critical-Window-Two-Rank.md). Only Haar-uniform Z_2 edge entries, not Bernoulli graph higher digits. Gives a full defective limiting measure on finite groups and conditional total variation on the tight branch. External priority remains provisional.

## 1. Statement and dependencies

Let A have n by m independent additive Haar entries in Z_2, and define the bipartite Laplacian
\[
L=\begin{pmatrix}-\operatorname{diag}(A{\bf1})&A\\A^\top&-\operatorname{diag}(A^\top{\bf1})\end{pmatrix}.
\]
Let X_n be its image quotient of the coordinate-sum-zero submodule of Z_2^{n+m}. Assume (m−n/2)/sqrt n→h∈R. Let z be the number of even left row sums, exactly Bin(n,1/2), S_n=(z−n/2)/sqrt n, and \(\mu(H)=\tfrac12|H/2H|P^{Sym}_{\infty,2}(H)\) the probability law already defined by Fulman–Kaplan–Singhal–Warnaar, arXiv:2607.08607, and Singhal, arXiv:2607.10056v1. This is the target above the critical ratio but here h is finite.

Theorem.
1. Conditional on z<m, X_n converges in total variation over module-isomorphism classes to μ.
2. More precisely the joint subprobability law of (S_n,X_n) on z<m converges to the product of the law of S∼N(0,1/4) restricted to S<h and μ (weak in the real coordinate, discrete in the group coordinate). The group distribution is asymptotically independent of the realized Gaussian surplus on this branch.
3. For every finite 2-group H,
\[
\Pr(X_n\cong H)\to \Phi(2h)\,\mu(H).
\]
The missing mass 1−Φ(2h) escapes through diverging two-rank; no ordinary tight full-group limit at finite h. In fact \(\Pr(z\ge m,\operatorname{rank}X_n\le K)\to0\) for every fixed K. The statement is a defective measure on finite groups, not a normalization error. All X_n are finite almost surely in the Haar model: deleting one coordinate yields determinant a nonzero polynomial in the independent Haar entries, witnessed by a spanning tree (set exactly its edge weights to1, others0), and a nonzero polynomial over Q_2 has zero set of additive Haar measure0 on compact products, by induction/Fubini on coordinates and finitely many univariate roots. Finiteness also follows on the good branch from the lifting argument below.

Prior Shaked Koplewitz, Sandpile groups of random bipartite graphs, https://arxiv.org/pdf/1705.07519, direct v1 Theorems1,7, establishes leading binomial positive-part rank threshold. Deepesh Singhal https://arxiv.org/html/2607.10056, direct v1 Theorem1.7 above-threshold odd-prime full law, Theorem1.8 all-prime rank law, Section1.1 balanced p-adic matrix model. Its α>1/2 conjectural full p2 distribution does not include the moving critical window. This companion's parent mathematical input is the [exact critical two-rank theorem](Critical-Window-Two-Rank.md). It proves for unbiased reductions modulo2 that conditional on z<m, rank X_n converges to J independent asymptotically of S_n on that branch, with
\[
P(J=r)=\frac{c}{2}\frac{2^{-r(r-1)/2}}{\prod_{i=1}^r(1-2^{-i})},\quad
c=\prod_{\ell\ge1}(1-2^{-(2\ell-1)}).
\]
This follows from alternating Fourier mixing in a dimension m−1−z=o(n) and exact rank identity; the opposite branch r(X_n)≥(z−m)_+ deterministically. It also proves conditional right-even-row matrix B (z by m, each uniform on 1^\perp) has full row rank on z<m with probability 1−o(1), except when m−z=O(1) which itself has vanishing probability. The identity is valid for all first-digit realizations. These results are dependencies, not duplicated claims here.

The new step is full lifting of all higher digits by an exact radical pattern condition and Haar symmetric Schur complement.

## 2. Deterministic lifting lemma for Haar linear symmetric pencils

Let v_e∈Z_2^N be finitely many vectors and set M=Σ_e a_e v_e v_e^T (or its negative), independent additive Haar a_e∈Z_2. Condition on their entire residue vector mod2; let M_0 be reduction mod2 and R=ker M_0⊂F_2^N, dimension r. Take an F_2 basis of R, and write x_e∈F_2^r for the list of evaluations of v_e on that basis by the usual dot product. Suppose the rank-one matrices x_e x_e^T span Sym_r(F_2) as an F_2-vector space (ordinary symmetric matrices, not the alternating subspace). Then conditional on this residue vector,
\[
\operatorname{Coker}M\ \stackrel{d}{=}\ \operatorname{Coker}(2G_r), \tag{1}
\]
where G_r is additive Haar on Sym_r(Z_2). The assertion includes r=0, when both groups are trivial and no span condition is needed.

Proof. Choose an invertible integral matrix P over Z_2 whose last r columns reduce to the prescribed radical basis and first N−r to any complement basis. Such a lift is invertible since its mod-two determinant is nonzero; e.g. use entries0,1. The complement restriction of the symmetric form M_0 is nondegenerate: a vector in complement orthogonal to complement is also orthogonal to radical, hence in radical, contradiction if nonzero. Write
\[
P^T M P=\begin{pmatrix}U&V\\V^T&W\end{pmatrix},
\]
where U has invertible mod2 reduction and V,W are zero mod2. Congruence Schur elimination gives Coker M≅Coker(W−V^TU^{-1}V) since U is invertible over Z_2. The latter is exactly Coker(2F(a)) where F(a)=(W−V^TU^{-1}V)/2 is symmetric integral.

For k≥1, alter a_e→a_e+2^k b_e with integral b_e, holding initial residues. Then the blocks change by multiples of 2^k, and the difference of Schur corrections V^TU^{-1}V is divisible by 2^{k+1}. Indeed each old V,V^T is divisible2. The two cross terms involving increment of V are divisible by 2^{k+1}; double increment by 2^{2k}; the difference of inverses U'^{-1}−U^{-1}=−U'^{-1}(U'−U)U^{-1} divisible2^k, multiplied on both sides by even V, so also vanishing modulo 2^{k+1}. Therefore
\[
F(a+2^k b)-F(a)\equiv 2^{k-1}\sum_e (b_e\bmod2)\,x_e x_e^T
\pmod{2^k},
\]
with an immaterial sign if M negative. This calculation proves both that F mod 2^k depends only on a mod 2^{k+1}, and that conditional on all a digits through mod 2^k, the k-th output digit (digit index k−1) is uniform over Sym_r(F_2): next Haar input digits independent fair bits and their linear map onto Sym_r is surjective by hypothesis. Uniformity holds with any fixed offset from the known lower digits. By induction every finite output prefix modulo2^k is uniformly distributed on Sym_r(Z/2^k), starting k=1 with fixed mod2 input. Thus the entire F conditional law is additive Haar on Sym_r(Z_2), proving (1). No independence of Schur blocks is assumed, and no iterative changing-basis issue arises: one fixed P from first digit suffices at every lifting level. Haar G_r has nonsingular determinant almost surely by polynomial zero-set argument, so no hidden free part. This is an exact finite-n conditional result.

For ordinary additive Haar symmetric M of arbitrary finite size N, the same conclusion holds conditional on any first-digit symmetric matrix of nullity r: use basis vectors in the full upper-triangular coordinate system instead of incidence rank-one generators. Alternatively conditional increment is uniform on full Sym_N(F_2), congruence by invertible P induces a bijection, and the bottom symmetric block is a surjective projection. Therefore the law K_r of Coker(2G_r) is the ordinary Haar-symmetric conditional cokernel law given first-digit nullity r, independent of size N and initial matrix. Its rank is exactly r by construction. This standard Haar Schur argument is included to identify the limit shape, not claimed new.

## 3. Radical pattern condition in the random bipartite model

Delete one right vertex as sink. The reduced Laplacian M is, up to sign, a sum of independent incidence squares a_{ij}(e_i−e_j)(e_i−e_j)^T, where a sink endpoint has coordinate vector0. Its Coker is isomorphic to X_n: embedding vectors with one omitted coordinate in the full zero-sum lattice by making sink coordinate minus the sum identifies columns at other vertices with reduced matrix columns, since full Laplacian column sums vanish; the omitted full column is minus the sum of remaining columns since row sums vanish. Thus apply Section2 to this pencil.

All reduction statements below condition on mod2 digits only. As in rank companion, partition left rows into even B, odd C, z/o rows. Let K=ker B⊂F_2^m, containing 1, and K_0=K∩{y_sink=0}, canonically K/<1>. Conditional on row-sum residues, B rows are independent uniform on 1^\perp. On the tight branch z<m, with probability 1−o(1) we have rank B=z, d=m−1−z=o(n), and reduced-Laplacian rank deficit r bounded in probability by the proved rank limit. More explicitly m−z→∞ in probability restricted to z<m, by binomial atom bounds; the rectangular defect inequality (2) in the rank companion forces full row rank in probability. Also z near n/2 and hence d=o(n) with probability tending to one.

The projection from R=ker M_0 to right non-sink coordinates is injective on rank B=z. Indeed a reduced-kernel vector extends by zero sink coordinate to a full-Laplacian kernel vector, since the omitted equation follows by summing rows. In Schur-eliminated equations, its right vector y lies in K_0, the odd left coordinates are determined by y, and the even left coordinates solve B^T x+Ty=0. If y=0, odd coordinates vanish and B^T x=0 forces x=0 since B has full row rank. Thus projection to K_0 is injective.

Fix an integer r_0≥1. We show that on typical z in the tight branch, with probability 1−o(1), simultaneously for every 1≤r≤r_0 and every independent r-tuple (y_1,...,y_r) in K_0, the list of patterns of their right non-sink coordinates
\[
(y_1(j),\ldots,y_r(j)),\quad j\ne \text{sink},
\]
contains **every** vector of F_2^r. To prove this, condition on left row sums, so B rows uniform on the even hyperplane independently (without any extra conditioning on full rank). For any fixed independent r-tuple in the sink-zero subspace F_2^{m-1}, its vectors are independent modulo <1>: a nonzero combination of them cannot give 1 because their sink coordinates are zero. Thus each even row annihilates all r vectors with probability exactly 2^{-r}, independently, giving 2^{-rz} for K_0 membership of the tuple. For a fixed missing pattern v∈F_2^r, count all (even dependent) tuples of lists avoiding it in the non-sink coordinates, at most (2^r−1)^{m-1}. A union bound over missing patterns and independent tuples is therefore at most
\[
2^r(2^r-1)^{m-1}2^{-rz}
=2^r\,2^{r(m-1-z)}(1-2^{-r})^{m-1}. \tag{2}
\]
On z<m with z within n^{2/3} of n/2, the first variable exponent is O_{r_0}(n^{2/3}) and m∼n/2, so (2) tends to zero exponentially, uniformly over 1≤r≤r_0. The conditioning is only on row sums; conditioning on B full rank not needed for this bound. The atypical z event has vanishing probability by Hoeffding. Conditional on the tight branch remains valid because its probability tends to Φ(2h)>0.

Now if r=dim R≤r_0 and rank B=z and the above pattern property holds, take any basis of R. Its right-coordinate projections are independent in K_0 by injectivity. Their right-coordinate patterns contain every F_2^r. Fix a single left vertex i. The evaluation vector x_{ij} of each incidence edge e_i−e_j on that basis is the evaluation at i plus the evaluation at j mod2. With i fixed and all right j (even just nonsink), this realizes every vector x∈F_2^r, since addition of fixed left value permutes patterns. Consequently the incidence squares x_{ij} x_{ij}^T span Sym_r(F_2): coordinate vectors give diagonal basis E_aa, and x=e_a+e_b gives E_aa+E_bb+E_ab+E_ba, so subtraction of already obtained diagonal matrices gives every off-diagonal symmetric basis. This holds in characteristic2 exactly; the space is ordinary symmetric, not only alternating. The edge family includes every potential cross edge with Haar random coefficient, irrespective of first residue (zero residues still have independent higher Haar bits). The conclusion would not follow for graph Bernoulli coefficients.

The probability that this deterministic span hypothesis fails conditional on z<m tends to zero: for arbitrary ε>0 first pick r_0 so rank>r_0 has limiting conditional probability <ε by the rank result; B full rank and pattern property then fail with probability o(1). Let ε→0. For r=0 no pattern issue. Hence on the tight branch, with probability tending to one over first digits, conditional on those digits the exact cokernel law is K_r of (1).

## 4. Identification of the full shape law

For Haar symmetric M of size N, prior theorem of Clancy–Kaplan–Leake–Payne–Wood, On a Cohen–Lenstra Heuristic for Jacobians of Random Graphs, https://arxiv.org/abs/1402.5129, gives limiting group law P^{Sym}_{∞,2}; also cited as Singhal Theorem1.11 (Wood) for balanced symmetric entries. Its rank probabilities are given by Singhal Prop2.5 from Wood Cor.9.4 and are strictly positive for each r. We explain why its conditional group shapes at fixed rank r are K_r. As shown in Section2, for each N≥r its conditional law given first-digit nullity r is exactly K_r; the event has positive probability (take diagonal modulo2 with N−r ones). As N→∞ the ordinary symmetric group law converges atomwise to a probability, so TV by finite-tail argument. Thus conditioning on fixed rank, with positive limiting probability, also converges in TV to P^{Sym}_{∞,2} conditioned on r. Since the prelimit law here is exactly fixed K_r, we get
\[
K_r(H)=\frac{P^{Sym}_{∞,2}(H)}{\Pr_{P^{Sym}}(\operatorname{rank}=r)}
\quad(\operatorname{rank}H=r).
\]
The desired law μ is the rank-only tilt of P^{Sym} by 2^r/2, so has the identical conditional shape K_r for every r. Its rank marginal is exactly J, by FKS-Warnaar and source Conjecture1.5(2)/Theorem1.6 (or their explicit rank formulas, checked as follows). Prior P^{Sym} rank law is \(p_r=[\prod_{i≥1}(1+2^{-i})]^{-1}2^{-r(r+1)/2}/\prod_{i=1}^r(1-2^{-i})\); the tilt 2^r/2 gives the displayed J formula since \(c=\prod_{i≥1}(1+2^{-i})^{-1}\) by cancelling even factors of (1−2^{-i}). Therefore mixing K_r against J equals μ.

Let E_good denote the span-success first-digit event in Section3 on z<m. Given all first digits there the conditional group law is precisely K_r. Outside this event probability tends zero conditional on z<m. Thus the true conditional law differs in TV by o(1) from the law first sampling its actual first-digit rank r on z<m, then drawing K_r independently of the rest. This follows by integrating conditional TV bounded above by 1 on failure and zero otherwise, no estimates of higher-rank exceptional groups needed. The conditional rank distribution converges in TV to J by the rank companion's joint discrete result and proper normalization. Mixing through a fixed probability kernel K_r contracts TV; the resulting shape mixture tends to μ, proving claim1.

For joint claim2, apply the same comparison retaining S_n as a deterministic function of first digits. On the tight branch (S_n,r) converges to independent restricted S and J in the precise subprobability weak/discrete sense of the parent theorem, and the mass-tightness in r allows first restricting finitely many values. For bounded continuous test in real coordinate and bounded function of group, mixing K_r preserves convergence on that finite set and the tails are uniformly small. This proves the joint assertion (equivalently weak convergence on R×countable discrete space of groups).

Finally near the positive branch, deterministic rank lower bound r≥(z−m)_+ in parent identity shows for any fixed K, P(z≥m,r≤K) ≤P(m≤z≤m+K)=O((K+1)/sqrt n). Thus no finite H atom survives from z≥m. On z<m event probability tends Φ(2h), giving claim3. This also verifies exact defective limiting mass; no ordinary limiting group law is asserted at critical ratio.

## 5. Prior and review

Direct Koplewitz2017 Theorem7 leading rank positive-part binomial scale credited; Singhal v1 and the FKS-Warnaar distribution identity fully credited. Classical Haar symmetric matrix shape and Schur lifting credited as standard. The claimed distinct content is all-pattern surjectivity for the critical bipartite radical, exact Haar higher-digit lifting condition and the complete critical-window defective group law. Target above-threshold μ known. Direct fresh web searches for Haar p-adic bipartite sandpile critical threshold α=1/2 and conditioned symmetric Haar shape returned cited source, FKS-Warnaar, Koplewitz, directed/rank prior and classical symmetric matrix papers, no actual defective critical full group law. Earlier source-family specialist gates direct WRS, Diderot, repo negative, Koplewitz-specific direct WRS fulltext and live Diderot gates completed, no exact competing result located. No priority guarantee; two audits of rank dependency and exact group proof passed. No graph Bernoulli higher-digit law, biased modulo2, α≤1/2 fixed full group beyond escaping rank, or full canonical pairing distribution asserted.
