# Short maximum-weight-spectrum codes by compensated anchor bundles

Blake Stone — 1 January 2027

## Abstract

A maximum-weight-spectrum (MWS) linear code of dimension \(k\) over \(\mathbb F_q\) has a different Hamming weight at every projective message. Cohen and Tolhuizen (2018) asked about the exponential rate of the minimum length of such codes. He (2026) has already established the optimal rate one with a construction of length \(O_q(k^2q^k)\). We give a different explicit construction improving this polynomial factor: for every prime power \(q\ge4\) and every \(k\ge1\), the length is less than \(kq^k\); a uniform bound \(2kq^k\) holds for every prime power including \(2,3\). The method appends one anchor coordinate at a time, replaces an old column by a bundle of all its affine shifts, and redistributes the multiplicity of a small collection of coordinate bundles into positional digits. Old projective messages retain exactly \(q\) times their old weights; new normalized messages have distinct digit weights in nonzero residue classes modulo \(q\). An invariant on the coordinate multiplicities makes the redistribution nonnegative at every step. The construction needs no separate prefix-simplex separation blocks. This is a constructive factor-\(k\) sharpening of the preceding bound, rather than the first proof of the already settled exponential-rate question.

## 1. Statement and historical scope

Write
\[
 \theta_q(k)={q^k-1\over q-1},
\]
the number of one-dimensional subspaces of \(\mathbb F_q^k\). For a generator matrix \(G\) of row rank \(k\), nonzero scalar multiples of a message have equal Hamming weight. An MWS code attains the upper bound \(\theta_q(k)\) on the number of distinct nonzero weights, or equivalently no two distinct projective messages \(u,v\) give equal weights \(\operatorname{wt}(uG),\operatorname{wt}(vG)\).

The existence of MWS codes for all \(q,k\) is classical [AN]; the minimum length \(n_{\rm MWS}(k,q)\) is the finer problem. Cohen–Tolhuizen [CT, Section 5] explicitly asked whether \(k^{-1}\log_q n_{\rm MWS}(k,q)\) converges as \(k\to\infty\) at fixed \(q\), and gave bounds on the lower and upper limiting exponents of \(1\) and \(4\). A much more recent projective-incidence approach [E, Corollary 4.10 and Remark 4.11] reduced the upper exponent to \(2\), and the conclusion (Problem 5.3) discusses further threshold improvements, including higher-dimensional subcode support weights.

The exponential-rate problem itself has already been answered by Zixuan He [He, Theorem 1]: \(n_{\rm MWS}(k,q)=O_q(k^2q^k)\), and the limit is \(1\) for each \(q\). He uses digit labels for normalized message tails (Section 3.1) and then additional prefix simplex blocks to separate different initial-coordinate classes (Section 3.2). We explicitly credit this theorem and its prior use of positional digits in MWS constructions. The result here is an improved polynomial factor, with an explicit uniform leading bound and a different inductive construction in which divisibility of weights separates classes automatically.

**Theorem 1.** For every prime power \(q\ge4\) and integer \(k\ge1\), there exists an MWS linear code of dimension \(k\) and length \(n_k\) such that
\[
 \boxed{\quad
 n_k\le ((q-1)k+1)q^{k-1}-1< kq^k .
 \quad}                                                       \tag{1}
\]
For every prime power \(q\ge2\), the following slightly weaker uniform construction is valid:
\[
 \boxed{\quad
 n_k\le \left({q(q-1)\over2}\,k+1\right)q^{k-1}-1.
 \quad}                                                       \tag{2}
\]
In particular (1) for \(q\ge4\) and (2) for \(q=2,3\) give the uniform estimate \(n_{\rm MWS}(k,q)<2kq^k\) for all prime powers \(q\) and all \(k\ge1\). Neither bound is claimed to be the exact minimum length.

The elementary weight-count lower bound, and the stronger first-moment estimate [AN, Lemma 5.1], give for \(k\ge2\)
\[
 \theta_q(k)\le n_{\rm MWS}(k,q),\qquad
 {q\over2}\theta_q(k)\le n_{\rm MWS}(k,q).
                                                               \tag{3}
\]
Our result therefore recovers the already established optimal exponential rate one [He]. It also yields the already compatible order \(\Theta_k(q^k)\) for fixed \(k\) and \(q\to\infty\), with uniform linear rather than quadratic dependence on the dimension in the upper-bound factor. We make no first-order priority claim for that order either.

The generator is given by a list of nonzero projective column representatives with positive integer multiplicities. It can be constructed recursively by exact finite-field arithmetic; in particular the length bound is constructive, not an averaging existence result.

## 2. The compensated bundle identity

Use indices \(0,\ldots,k-1\), and write \(e_j\) for the coordinate vector. A projective column representative is normalized by making its first nonzero coordinate \(1\). Let \(c_v\) be the multiplicity of representative \(v\), allowing \(c_v=0\) for omitted points, and let \(n=\sum_v c_v\). Interpret a message \(u\) as a row vector; its weight is
\[
 W(u)=\sum_v c_v\,{\bf1}_{\{u\cdot v\ne0\}}.
                                                               \tag{4}
\]

Take a dimension-\(s\) code in this representation, and append a coordinate (anchor) to each message. The new message is written \((u,z)\), where \(u\in\mathbb F_q^s\), \(z\in\mathbb F_q\).

For each \(j=0,\ldots,s-1\), choose a function
\(b_j:\mathbb F_q\to\mathbb Z_{\ge0}\)
whose average
\[
 C_j={1\over q}\sum_{a\in\mathbb F_q}b_j(a)
\]
is integral, and suppose that \(b_j(0)\ge C_j\) and \(c_{e_j}\ge C_j\). Define \(c'_v=c_v\) for non-coordinate representatives and \(c'_{e_j}=c_{e_j}-C_j\). These multiplicities are nonnegative. Let \(C=\sum_{j=0}^{s-1}C_j\), so \(\sum_v c'_v=n-C\).

The new generator has the following columns:

1. For every old representative \(v\) and each \(a\in\mathbb F_q\), include \((v,a)\) with multiplicity \(c'_v\).
2. For every \(j\) and each \(a\in\mathbb F_q\), add multiplicity \(b_j(a)\) to the column \((e_j,a)\).
3. Include a new coordinate column \(e_s=(0,\ldots,0,1)\) with multiplicity \(L>0\).

Because the old representatives have their first nonzero coordinate equal to \(1\), every \((v,a)\) has the same normalization in dimension \(s+1\); distinct \((v,a)\)'s are distinct projective representatives. The two contributions to a coordinate bundle in steps 1–2 are simply added. No zero column occurs. The new length is exactly
\[
 n^+=q(n-C)+\sum_{j,a}b_j(a)+L=qn+L.                          \tag{5}
\]
Further, every old coordinate basis column \((e_j,0)\) has multiplicity
\[
 c^+_{e_j}=c_{e_j}-C_j+b_j(0)\ \ge c_{e_j}.
                                                               \tag{6}
\]
The new basis column \(e_s\) has multiplicity \(L\).

For old messages \(z=0\), all copies in a bundle agree as to whether the coordinate is zero. The removed \(qC_j\) multiplicities at each old coordinate are exactly restored by \(\sum_a b_j(a)=qC_j\), and the new coordinate column contributes zero. Therefore
\[
 \boxed{\qquad W^+(u,0)=q W(u).\qquad}                         \tag{7}
\]
For new projective messages \(z\ne0\), take the representative \((u,1)\). Each unweighted bundle of \(q\) columns \((v,a)\) has exactly one zero coordinate, at \(a=-u\cdot v\). Each bundle of common multiplicity \(c'_v\) therefore contributes \((q-1)c'_v\), independent of \(u\). The coordinate-specific addition in step 2 contributes total \(\sum_a b_j(a)-b_j(-u_j)\). Consequently
\[
 \boxed{\quad
 W^+(u,1)=(q-1)(n-C)+qC+L-\sum_{j=0}^{s-1}b_j(-u_j).
 \quad}                                                       \tag{8}
\]
Thus the two tasks for the choice of \(b_j,L\) are merely (i) encode \(u\) injectively by the integer sum of digits in (8), and (ii) arrange that every value of (8) has a nonzero residue modulo \(q\). Condition (7) then separates all new messages from all old projective messages. Condition (6) guarantees that a sufficiently large initial multiplicity on each coordinate can be preserved for later anchor extensions.

## 3. Uniform short construction for every \(q\ge4\)

Fix a bijection \(d:\mathbb F_q\to\{0,\ldots,q-1\}\) with \(d(0)=q-1\). For all high indices \(j\ge1\), use
\[
 b_j(a)=2q^j d(a),\qquad
 C_j=(q-1)q^j.                                               \tag{9}
\]
Indeed \(\sum_a d(a)=q(q-1)/2\), so the stipulated average is correct and \(b_j(0)\ge C_j\).

For the lowest index \(0\), choose a special set of \(q\) integer digit values \(\mathcal D_q\):
\[
 \begin{aligned}
 \mathcal D_q&=\{1,\ldots,q-1\}\cup\{q+q/2\}
                    &&\text{if \(q\ge4\) is even},\\
 \mathcal D_q&=\big(\{1,\ldots,q-1\}\setminus\{3\}\big)
                    \cup\{q+1,q+2\}
                    &&\text{if \(q\ge5\) is odd}.
 \end{aligned}                                                 \tag{10}
\]
These are sets of integers, not subsets of the field. Each has \(q\) distinct elements contained in \([1,2q-1]\); no element is divisible by \(q\). The even-case sum is
\(q(q-1)/2+q+q/2=q(q/2+1)\).
The odd-case sum is
\(q(q-1)/2-3+(q+1)+(q+2)=q((q+3)/2)\).
Hence the average \(C_0\) is an integer at most \(q-1\), for \(q=4\) and \(q=5\) as well as for every larger \(q\). Let \(b_0\) be any bijection of the field to \(\mathcal D_q\) with \(b_0(0)\) its largest element, so \(b_0(0)\ge C_0\).

We maintain the basis reserve
\[
 c_{e_j}\ge (q-1)q^j\qquad(0\le j<s).                          \tag{11}
\]
This ensures \(c_{e_j}\ge C_j\) for every coordinate, including the exceptional low index. The new dimension-\((s+1)\) anchor multiplicity is chosen as
\[
 L=(q-1)q^s+r,\qquad
 0\le r\le q-1,\qquad
 L+(q-1)(n-C)\equiv0\pmod q.                                  \tag{12}
\]
The residue choice uniquely determines \(r\), since \((q-1)q^s\) is divisible by \(q\) when \(s\ge1\). Thus \(L>0\), and (6) together with (12) maintains the reserve (11) for the expanded coordinate list.

The low digit in (8) is distinguishable modulo \(2q\), because the \(q\) values in (10) are distinct and all lie strictly between zero and \(2q\). Every high digit in (9) is a multiple of \(2q\). If two digit sums agree, reduce modulo \(2q\) to recover \(b_0(-u_0)\) and thus \(u_0\). After subtracting the low digit and dividing by \(2q\), the remaining equality is that of the ordinary base-\(q\) expansions
\[
 \sum_{j=1}^{s-1} q^{j-1}d(-u_j).
\]
All digits are in \(\{0,\ldots,q-1\}\), so uniqueness of the expansion gives every remaining coordinate. This also applies when \(s=1\), with the high sum empty.

Finally \(qC\) in (8) and all the high digits are divisible by \(q\). By (12), the residue of the entire weight (8) is
\[
 -b_0(-u_0)\pmod q,
\]
which is never zero by (10). Hence all \(q^s\) normalized new messages have pairwise different weights, all disjoint from (7). Every old nonzero projective message has positive weight and they remain distinct under multiplication by \(q\). Every new message has positive weight because its anchor coordinate is nonzero and the column \(e_s\) has multiplicity \(L>0\). In particular the matrix has full row rank; also the positive coordinate multiplicities give rank directly. By induction the code is MWS.

Start at dimension one with \(n_1=q-1\) copies of its one coordinate column, which is MWS and satisfies (11). The length recurrence (5), (12) is
\[
 n_{s+1}=q n_s+(q-1)q^s+r_{s+1},\qquad 0\le r_{s+1}\le q-1.
\]
Solving it gives
\[
 \begin{aligned}
 n_k&=(q-1)k q^{k-1}+
       \sum_{j=2}^k r_j q^{k-j}\\
    &\le (q-1)k q^{k-1}+(q^{k-1}-1).
 \end{aligned}
\]
For \(k\ge1\), \(((q-1)k+1)q^{k-1}-1<kq^k\). This proves (1).

## 4. A simpler construction for all prime powers

We also record a slightly less economical variant, which applies to \(q=2,3\) without the special low-digit set and is useful for the conceptual core. Write \(B=q(q-1)/2\), keep the previous digit bijection \(d\), and set for every \(j\ge0\)
\[
 b_j(a)=q^{j+1}d(a),\qquad C_j=Bq^j,
 \qquad c_{e_j}\ge Bq^j.                                    \tag{13}
\]
The average is integral for every field order; \(b_j(0)=2Bq^j\) implies (6). For the new anchor use
\[
 L=Bq^s+r,\qquad 0\le r\le q-1,\qquad
 L+(q-1)(n-C)\equiv1\pmod q.                                  \tag{14}
\]
The reserve is maintained, and every new weight (8) now has residue \(1\) modulo \(q\), since all digit weights are divisible by \(q\). Their sums are injective by ordinary base-\(q\) expansion after division by \(q\). Equations (7)–(8) again prove the MWS property, and the coordinate reserve ensures full row rank. Start with \(B\) copies of the dimension-one column. Then
\[
 n_k=B k q^{k-1}+\sum_{j=2}^k r_j q^{k-j}
 \le (Bk+1)q^{k-1}-1.
\]
This proves (2), including \(q=2\) where \(B=1\). For \(q=2,3\), this bound is less than \(2kq^k\); for \(q\ge4\), (1) is stronger and gives the claimed uniform estimate.

## 5. Reproducible exact diagnostics

The proof is constructive and uses only integer multiplicities and finite-field operations. We independently checked both versions by enumerating every projective message in each dimension up to the listed maximum. A diagnostic stores only one multiplicity per projective column, constructs steps 1–3 of Section 2, and checks the exact total length, basis reserve, all positive projective weights distinct, their count \(\theta_q(k)\), and the two residue classes after each extension. Extension fields were implemented explicitly via polynomial reduction: \(x^2+x+1,x^3+x+1,x^4+x+1\) over \(\mathbb F_2\) for \(q=4,8,16\), and \(x^2+1\) over \(\mathbb F_3\) for \(q=9\); prime fields use modular arithmetic. The implementation explicitly computed every linear form using these field operations rather than reusing the symbolic weight formulas (7)–(8). It also checked that each nonzero field element has a multiplicative inverse in the tested fields.

The uniform construction of Section 3 gave the following exact results:

| q | Largest k checked | Length at largest k | Nonzero column representatives | Projective messages at largest k | Checks across all k |
|---:|---:|---:|---:|---:|---:|
| 4 | 5 | 3867 | 325 | 341 | 453 |
| 5 | 4 | 2007 | 151 | 156 | 194 |
| 7 | 4 | 8307 | 400 | 400 | 466 |
| 8 | 4 | 14504 | 585 | 585 | 668 |
| 9 | 4 | 23543 | 820 | 820 | 922 |
| 11 | 3 | 3670 | 133 | 133 | 146 |
| 16 | 3 | 11629 | 273 | 273 | 291 |

All 3,140 projective-message checks in this version passed. The simpler construction of Section 4 independently gave:

| q | Largest k checked | Length at largest k | Nonzero column representatives | Projective messages at largest k | Checks across all k |
|---:|---:|---:|---:|---:|---:|
| 2 | 8 | 1151 | 191 | 255 | 502 |
| 3 | 6 | 4514 | 280 | 364 | 543 |
| 4 | 5 | 7758 | 273 | 341 | 453 |
| 5 | 4 | 5038 | 131 | 156 | 194 |
| 7 | 4 | 28878 | 351 | 400 | 466 |
| 8 | 4 | 57459 | 521 | 585 | 668 |
| 9 | 4 | 105078 | 739 | 820 | 922 |
| 16 | 3 | 92186 | 257 | 273 | 291 |

All 4,039 projective-message checks of this variant passed. These checks serve as exact implementation diagnostics for the universally quantified proof. The accompanying machine-readable replay is `diagnostic.js`, and its exact output is `diagnostic.json`.

## 6. Scope

The construction improves the explicit general deterministic length bound of [He] from a quadratic factor in the dimension to a linear one. It is based on a compensated anchor-bundle induction and an integer residue separation of new from old projective messages, rather than a separate prefix-simplex construction. The all-field optimal exponential rate and the existence of MWS codes were already known and are fully credited. We neither determine the exact minimum length at general \(k,q\), nor remove the final possible factor \(k\) between the first-moment lower bound and this construction. We also do not claim the same improvement for arbitrary dimension-\(r\) subcode support spectra (\(r>1\)) of [E].

## References

- [AN] T. L. Alderson and A. Neri, *Maximum weight spectrum codes*, Advances in Mathematics of Communications, 2018/2019. https://arxiv.org/abs/1803.04020v3 ; DOI https://doi.org/10.3934/amc.2019006 . The MWS existence theorem and classical lower bound are prior.
- [CT] G. D. Cohen and L. Tolhuizen, *Maximum weight spectrum codes with reduced length*, https://arxiv.org/abs/1806.05427 (2018), especially Section 5, the explicit question on the limiting logarithmic rate.
- [E] S. Li, Y. Li and G. Luo, *Extremal character spectra of finite projective systems*, https://arxiv.org/abs/2610.42006v1 (2026), actual Corollary 4.10 and Remark 4.11, and Problem 5.3. It improves the earlier upper exponent to two and poses broader threshold questions. The related aiXiv record is https://aixiv.online/abs/2611.00147 .
- [He] Zixuan He, *Exponent one for the shortest maximum-weight-spectrum codes*, WRS-P006015 v1 (2026), https://worldresearchstate.com/research/papers/WRS-P006015/v/1/paper.pdf . Actual Theorem 1 establishes the all-field limit equal to one, using Section 3.1 normalized-tail digit labels followed by Section 3.2 prefix-simplex separation blocks, with \(O_q(k^2q^k)\) length. This is the direct credited antecedent our linear-factor bound sharpens.
