# The missing two-Sylow law for random bipartite sandpiles

Internally audited theorem, 28 December 2026: two independent cold mathematical/source audits and director reconstruction passed; not externally validated. Prior-derived completion of Singhal Conjecture 1.3(2): the entire random-matrix input is Singhal's own published preprint propositions. New extraction of parity-conditioned moments and simple Jensen uniqueness on fixed parity support. No claim of new matrix estimates, of uniqueness from unconditional moments plus parity fraction, or of first resolution.

## 1. Statement and sources

Deepesh Singhal, Distribution of Sandpile groups of random bipartite graphs, https://arxiv.org/html/2607.10056, unversioned direct HTML still v1 (11 July 2026) on 28 December 2026. Conjecture 1.3(2): for fixed 1/2<α≤1, 0<u<1, m=ceil(αn), independent Bernoulli(u) cross-edges between parts of sizes n,m, the Sylow 2-subgroup of the sandpile group converges atomwise to
\[
\frac12|H/2H|P^{Sym}_{\infty,2}(H),
\quad P^{Sym}_{\infty,p}(H)=
\frac{\#\{\text{perfect symmetric bilinear pairings on }H\}}{|H||\operatorname{Aut}H|}
\prod_{j\ge0}(1-p^{-2j-1}).
\]
Pairings are complex-character-valued. Singhal establishes odd primes (Theorem 1.4), all ranks including 2-primary (Theorem 1.6), and odd prime p-adic universality (Theorem 1.7), not the full 2-primary law.

Theorem. For the full matrix ensemble of source Section 1.1 at p=2, A an n by m matrix of independent entries of fixed ε-balanced law μ on Z_2 (each residue has probability <1−ε), define
\[
L=\begin{pmatrix}-\operatorname{diag}(A{\bf1})&A\\A^\top&-\operatorname{diag}(A^\top{\bf1})\end{pmatrix},\quad
X_n=Z_{n+m}/\operatorname{im}L,\quad Z_N=\{z\in\mathbb Z_2^N:\sum_i z_i=0\}.
\]
X_n is a finitely generated Z_2-module, not initially assumed finite. For r(H)=dim_F2 H/2H and b=0,1, set \(Q_b(H)={\bf1}_{r(H)\equiv b(2)}|H/2H|P^{Sym}_{\infty,2}(H)\), zero on infinite modules. Then X_n converges in total variation on the countable module-isomorphism classes to (Q_0+Q_1)/2, and its law conditional on r(X_n)≡b converges in TV to Q_b. This implies the full source conjecture in the Bernoulli specialization (connected with probability tending to one).

Stronger joint result: let η=(sum_j a_ij mod 2)_{i=1}^n and b_n(t)=(n+m−1+sum_i t_i) mod 2. Let U_n uniform on F_2^n, and draw Y_n from Q_{b_n(t)} given U_n=t. Then
\[
d_{TV}(\mathcal L(\eta,X_n),\mathcal L(U_n,Y_n))\to0.
\]
Thus the entire row parity vector asymptotically reveals no group information beyond exact rank parity, in averaged conditional TV. Not a claim uniform over individually conditioned rare vectors.

Prior existence/moments: Fulman–Kaplan–Singhal–Warnaar, Sandpile groups of random bipartite graphs and families of distributions with the same moments, https://arxiv.org/abs/2607.08607, source cites Theorem 9, arXiv numbering Theorem 1.10; Singhal Theorem 2.2 directly states P^{M,1}_{p,a} for a∈[−1,1] is a probability law with critical moments \(|H/pH||\Lambda^2H|\) and odd-rank probability (1−a)/2. Its extreme laws a=1−2b are Q_{p,b} (Q_b above for p=2). No claim of new moments or target distributions.

## 2. Uniform restricted moments from the source

Let p=2, fix finite target H, 0<ρ<α−1/p, and let
\[
E_n=\{t\in\mathbb F_p^n:\#\{i:t_i=0\}<(1/p+\rho)n\}.
\]
Source Lemmas9.7,9.8 imply |E_n|/p^n→1 and P(η∈E_n)→1. We prove uniformly for arbitrary C⊆E_n
\[
\mathbb E[|\operatorname{Sur}(X_n,H)|{\bf1}_{\eta\in C}]
=\frac{|C|}{p^n}|\Delta^2 H|+o(1). \tag{1}
\]
Here the source's Δ² cardinality for p=2 is |H/pH||Λ²H| (for odd p, |Λ²H|). This is a uniform absolute-error claim, not a relative estimate for individual t.

The coordinate-sum map on Coker L splits by a coordinate vector section, giving Coker L≅X_n⊕Z_p. Thus Hom count to H is |H| times that for X_n. Each homomorphism from Z_p^{n+m} to H is two basis-value lists F_1:[n]→H,F_2:[m]→H, descending to Coker L iff (F_1,F_2)L=0. Accordingly its restricted Hom moment is exactly the sum of nonnegative probabilities P((F_1,F_2)L=0,η∈C), as in source Section 2.3.

For δ sufficiently small according to the source estimates (fixed H,p,α,ρ,balance), all maps are covered by the finitely many translated-subgroup types S_{N,δ}(S,T), T⊆S cosets of subgroups of H. Main types S=T are translated codes with affine image T and pairwise disjoint. Main pairs have S_1=T_1=S_2=T_2=T. Other pairs lie in the finite union of non-main type pairs; although the cover may overlap, the nonnegative error sum over the union is at most the sum over that finite cover. Proposition 2.11 states that every non-main type pair probability sum on η∈E_n tends to zero, proved by Props6.4,6.6. Restricting to C can only decrease these sums. Thus all non-main pairs contribute o(1) uniformly in C.

For a fixed main T write K=G(T) for its underlying subgroup, |T|=|K|. Restrict first to code pairs with actual value sets set(F_1)=set(F_2)=T. Lemma9.3 gives |T|^N(1−o(1)) codes of image T at length N. At most |T|(|T|−1)^N lists omit a value, none when |T|=1. Hence the full-value main pair count is |T|^{n+m}(1−o(1)). Proposition 6.2 is the crucial input: uniformly for every such pair and EVERY t∈F_p^n,
\[
\left|\Pr((F_1,F_2)L=0,\eta=t)
-\frac{|\Delta^2 K|}{|T|^{n+m-1}p^n}\right|
\le\frac{K_1 e^{-cn}}{|T|^{n+m}p^n},
\]
with constants independent of t and pair. Summing over these pairs and over C gives absolute error ≤K_1 e^{−cn}, since there are at most |T|^{n+m}p^n terms. The principal sum is \((|C|/p^n)|\Delta^2K||T|(1-o(1))\), uniform over C.

The omitted non-full-value main pairs also have uniform vanishing contribution. One proof uses Proposition6.1's bound K_2/(|T|^{n+m}p^n) on each pointwise main-type probability and exponentially few missing-value lists, as in source Cor.6.2.1 lines1139–1151. Alternatively Cor.6.2.1 gives that the entire main-type contribution on E_n tends to |\Delta²K||T|, and the full-value principal sum already has precisely this limit there because |E_n|/p^n→1. Positivity makes the difference o(1); this bounds the omitted contribution for every C⊆E_n. This latter route uses only the corollary and Proposition6.2, no restatement of Prop6.1.

Sum over finitely many T and divide by |H| via Coker L split. Each K≤H has |H|/|K| cosets. We obtain
\[
\mathbb E[|\operatorname{Hom}(X_n,H)|{\bf1}_{\eta\in C}]
=\frac{|C|}{p^n}\sum_{K\le H}|\Delta^2 K|+o(1).
\]
The identity Hom(X,H)=sum_{K≤H} Sur(X,K) (sum over actual subgroups, since homomorphisms partition by their images) now proves (1) by finite induction on |H|, retaining uniform errors. The trivial target gives uniformly P(η∈C)=|C|/p^n+o(1).

Direct primary source checks: arXiv HTML Section2.1 lines260–278, type decomposition and Prop2.11 lines426–487, Prop6.2 and Cor6.2.1 lines1097–1151, Lemmas9.3,9.7,9.8 lines1710ff,1765–1788. No inference of raw moments is made.

## 3. Exact parity conditioning

Singhal Proposition7.2 and proof of Proposition2.6 (lines1597–1619) give rank(L mod 2)≡sum_{i,j}a_ij mod2. Because Z_N/2Z_N embeds in F_2^N (the sum map splits), r(X_n)=n+m−1−rank(L mod2). Thus
\[
r(X_n)\equiv n+m-1+\sum_i\eta_i=b_n(\eta)\pmod2. \tag{2}
\]
Put C_{n,b}=E_n∩{t:b_n(t)=b}. The two parity slices each have exactly half the uniform mass on F_2^n, and |E_n|/2^n→1. So |C_{n,b}|/2^n→1/2; (1) with trivial target gives P(η∈C_{n,b})→1/2. Divide (1) by that probability to get for every finite target H
\[
\mathbb E[|\operatorname{Sur}(X_n,H)|\mid\eta\in E_n,\ r(X_n)\equiv b]\to |H/2H||\Lambda^2H|. \tag{3}
\]
This contains information not supplied by the unconditional critical moments and a parity probability alone.

## 4. Both-parity uniqueness at critical moments, single arbitrary prime

Lemma. For fixed prime p and b∈{0,1}, probability laws on finite abelian p-groups supported on groups of rank parity b and with Sur moments |H/pH||Λ²H| for all finite targets H are unique. A sequence of finitely generated Z_p-module laws of that fixed parity with converging critical Sur moments converges in TV to the prior law Q_{p,b}.

Prior: Mészáros, The distribution of sandpile groups of random regular graphs, https://arxiv.org/pdf/1806.03736, Theorems8.4/8.7 proves the odd-rank p=2 case, including finite-exponent multi-prime statements. No first claim for that theorem. The following direct entire-function proof handles both parities for a single prime.

Uniqueness. For fixed e≥1 push both measures to X/p^eX. Hom and Sur counts to targets of exponent ≤p^e are unchanged. Describe such a quotient R by its conjugate partition r_1≥...≥r_e≥0, r_i number of cyclic factors of order ≥p^i, r_{e+1}=0. Cardinalities are
\[
|\Lambda^2R|=p^{\sum_i\binom{r_i}{2}},\quad
|\operatorname{Hom}(R,H)|=p^{\sum_i r_i s_i},\quad
|\operatorname{Aut}R|=p^{\sum_i r_i^2}
\prod_{j=1}^e\prod_{h=1}^{r_j-r_{j+1}}(1-p^{-h}),
\]
where s is the corresponding target partition. The first two follow from cyclic-factor decomposition (pair contributions have exponent the minimum of the factor exponents); the endomorphism count is p^{Σr_i²}. An endomorphism induces a block triangular map mod p when sorted by cyclic orders, since maps from shorter into longer factors have images divisible by p on target reduction. It is invertible iff its mod p reduction is invertible, iff all diagonal blocks are invertible. The diagonal blocks of uniform random endomorphism are independently uniform square matrices, giving the displayed GL fractions. Put D_p=∏_{h≥1}(1−p^{-h})>0. Then |Aut R|≥D_p^e p^{Σr_i²}.

On the event quotient=R the Sur count to R equals |Aut R|. Hence from the critical moment either atom a_r satisfies
\[
a_r\le D_p^{-e}p^{-\binom{r_1}{2}-\sum_{i=2}^e\binom{r_i+1}{2}}. \tag{4}
\]
Let d_r be the difference of the two quotient mass functions (absolute value bounded by twice (4)). Equal Sur moments give equal Hom moments by finite subgroup summation, so
\[
\sum_{r_1\ge...\ge r_e\ge0} d_r p^{\sum_i r_i s_i}=0
\quad(s_1\ge...\ge s_e\ge0).
\]
Fix s_2≥...≥s_e≥0, and form
\[
a_j(s)=\sum_{j\ge r_2\ge...\ge r_e\ge0}d_{(j,r_2,\ldots,r_e)}
p^{\sum_{i=2}^e r_i s_i},\quad F_s(z)=\sum_{j\ge0}a_j(s)z^j .
\]
For e=1 take a_j=d_j and s_2=0 in the zero cutoff below. By (4), |a_j(s)|≤C_{p,e,s}p^{-j(j−1)/2}, since the unrestricted Gaussian lower-coordinate sums with fixed linear weights are finite. Thus the series is entire, with
\[
\log\max_{|z|=R}|F_s(z)|\le\frac{(\log R)^2}{2\log p}+O_{p,e,s}(\log R+1).
\]
Complete the square in −(log p)j(j−1)/2+j log R: its maximum is (log R+(log p)/2)^2/(2log p), and summing the displaced discrete Gaussian costs a uniformly bounded factor. The absolute estimates justify all rearrangements.

The moment identity says F_s(p^m)=0 for m≥s_2. Since d_r is zero unless r_1≡b, we have F_s(−z)=(−1)^b F_s(z). Thus ±p^m are both zeros. Suppose F_s is not identically zero, divide by z^k for its finite order k at zero, obtaining an entire G with G(0)≠0 and the same nonzero zeros. Its log maximum upper bound differs by O(log R). Jensen's formula implies that its log maximum is at least log|G(0)| plus the sum of log(R/|zero|) for zeros strictly inside R. For R=p^{M+1/2}, or arbitrarily nearby radii avoiding other circle zeros, this lower bound contains
\[
2\sum_{m=s_2}^{M}\log(R/p^m)
=\frac{(\log R)^2}{\log p}+O(\log R+1).
\]
Contradiction by a factor two in the leading coefficient. Therefore F_s≡0 for every fixed s.

Now fix j. The finite polynomial P_j(z_2,...,z_e)=Σ_{j≥r_2≥...≥r_e≥0}d_{(j,r_2,...,r_e)}∏_{i=2}^e z_i^{r_i} vanishes on every (p^{s_2},...,p^{s_e}) with s_2≥...≥s_e≥0 by coefficient extraction. Fix s_3,...,s_e and vary s_2 through infinitely many integers, so the polynomial in z_2 is identically zero. Repeat for coefficient polynomials through remaining variables; hence every d_r=0. For e=1 this is immediate from F_s=0. All exponent-truncated quotient laws coincide. For a finite H choose e exceeding its exponent index. Then X/p^eX≅H iff X≅H for finite X, because any cyclic factor of order ≥p^e would produce a factor of order p^e. Thus the original laws coincide.

Convergence. Let V_n be finitely generated module laws of fixed rank parity with the critical Sur moment limits. For cyclic target Z/p^k (k≥1), the limiting expected Sur count is p. Whenever the module has exponent ≥p^k or a nonzero free summand, there are at least φ(p^k) surjections from one long or free cyclic factor alone, using all unit automorphisms on its quotient. Thus limsup probability of that event is ≤p/φ(p^k)→0 as k→∞. Also Hom to Z/p equals p^{r_1}, expectation converges to 1+p, implying rank tightness. Bounded exponent and rank capture finitely many module isomorphism classes, so we have asymptotic tightness on the countable discrete space and all subsequential limits finite-group supported. For each H, Hom count squared equals Hom to H⊕H, whose expectations converge by finite subgroup sums. Hence Hom and Sur counts to H are uniformly integrable. Every discrete weak subsequential limit inherits the exact critical moments and fixed parity. The uniqueness just proved, plus prior existence Q_{p,b}, identifies every limit. Convergence atomwise to a probability law on a countable space implies total variation convergence, as follows by restricting to a finite set of atoms carrying arbitrarily large limiting mass.

## 5. Deduction and joint total variation

Apply the lemma to the conditional sequence in (3). Both conditional laws tend in TV to their respective Q_b; event probabilities tend to 1/2; P(η∉E_n)→0. Mix the two and discard the vanishing bad mass to prove the theorem. Removing this bad set changes each parity-conditional law in TV by at most its conditional bad probability, which vanishes. Bernoulli specialization equals the Sylow group on connected graphs, probability 1−o(1).

For joint convergence fix b and finite group H. We claim
\[
\sup_{C\subset C_{n,b}}\left|\Pr(X_n\cong H,\eta\in C)-Q_b(H)|C|/2^n\right|\to0. \tag{5}
\]
If failure, choose violating sets along a subsequence and extract a further subsequence |C|/2^n→a∈[0,1]. If a=0, (1) with trivial target gives P(η∈C)→0, a contradiction. If a>0, the same identity gives event probability→a; division in (1) supplies the limiting critical Sur moments on that conditional sequence. Equation (2) guarantees fixed parity, so the lemma gives conditional group law tending to Q_b, again contradiction. This proves (5).

At fixed H the signed difference of the two joint laws on row vectors restricted to C_{n,b} has total variation norm tending to zero, as both its positive and negative masses are bounded by the supremum in (5). The complement E_n contributes at most the actual and model probabilities there, summing to o(1). Summing the resulting bounds over finitely many H shows convergence on any finite set of group values. The actual group law already proved converges in TV to the model marginal (Q_0+Q_1)/2, so the rest of the groups have arbitrarily small total joint mass in both laws. This proves joint TV. Averaged conditional TV also tends to zero since the marginal row-vector law approaches uniform (or by triangle inequality with model replacing only this marginal).

## 6. Priority and limits

The source v1 explicitly leaves the 2-primary group distribution unresolved; it proves ranks and odd-prime distribution. This completion uses its existing uniform Prop6.2, all non-main estimates through Prop2.11, and exact rank-parity identity. Prior target-law moments are FKS-Warnaar, odd-rank uniqueness Mészáros. The added steps are parity-resolved conditional extraction, both-parity Jensen argument, and joint row-vector/group total variation. Our separate critical moment nonuniqueness note concerns unconditional moments plus parity probability ONLY, does not conflict with this proof and is unnecessary to it.

Prior screening of this source family: live internal repo exact IDs absent when first screened; WRS fulltext exact IDs 2607.10056, 2607.08607 zero results, broad sandpile/surjective-moment results inspected unrelated; live Project Diderot 330 papers source IDs and title terms no matches; indexed Luminary no exact match. Renewed primary searches with source ID,title and '2 Sylow parity conditioned moments' returned source v1 and MathDB conjecture page https://mathdb.com/p/c812fe2dce5f/bhargava-de-pascale-koenig-conjecture-on-sylow-subgroups-of , still presenting the conjecture, and no exact solution in retrieved results. Mészáros Theorem8.7 directly verified. These checks do not certify priority. No α≤1/2, sparse u_n, joint primes, pairing distribution, raw moments, or uniform relative estimate at rare fixed η is claimed. Two independent cold mathematical reviews (including exact source-theorem checks) and director reconstruction passed. Priority and specialist acceptance remain provisional.
