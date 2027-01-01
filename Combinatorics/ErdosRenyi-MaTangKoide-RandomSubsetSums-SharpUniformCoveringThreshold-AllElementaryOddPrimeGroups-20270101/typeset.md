# The sharp covering threshold for random subset sums in every elementary abelian group of odd characteristic

Blake Stone — January 1, 2027

## Abstract

Let \(G=(\mathbb Z/p\mathbb Z)^d\), with \(p\) any odd prime and \(N=p^d\to\infty\). For each fixed desired success probability \(0<q<1\), the minimum number \(f_G(q)\) of uniformly chosen distinct group elements whose subset sums cover the whole group satisfies
\[
 f_G(q)=\log_2N+\log_2\log N+O_q(1)
\]
uniformly over both \(p\) and \(d\). The upper bound is the classical Erdős–Rényi bound. The lower bound, in particular for fixed \(p\) and arbitrarily growing \(d\), follows from a new uniform relative void estimate in the range of means linear in the number of samples. The proof adapts Koide's local broken-circuit technique to the vector matroid over the group's own odd prime field, eliminating the arithmetic Smith-multiplicity errors in his rational-matroid analysis. An elementary three-bit concentration inequality and a dense-hyperplane incidence bound yield a uniform circuit envelope without any restriction on the number of group generators. This supplies the full sharp second-order covering scale in high-rank odd elementary groups, extending the earlier prime-order and generator-restricted results, which are explicitly credited.

## 1. Scope and statement

Write \(G=\mathbb F_p^d\) additively, where \(p\) is an odd prime, \(d\ge1\), and \(|G|=N\). Let \(\Sigma(a)\) be the set of all indexed subset sums of \(k\) independent uniform elements \(a_1,\ldots,a_k\), including the empty subset. Define \(f_G(q)\) to be the minimum \(k\) for which a uniformly random \(k\)-element subset of \(G\) has all of \(G\) as its subset-sum set with probability at least \(q\).

Erdős and Rényi [1, Theorem 2] give the universal upper bound
\[
f_G(q)\le \log_2N+\log_2\log N+O_q(1).
\qquad \text{(1)}
\]
Their original independent-sample bound transfers at \(k=O(\log N)\) to sampling without replacement, since the repeat probability is at most \(\binom{k}{2}/N=o(1)\); one may use a fixed slightly higher success probability before conditioning. Erdős and Hall [2] proved a Poisson empirical representation law under Condition A and a smaller lower correction for cyclic groups. Ma and Tang [3, Theorem 1.2] proved the positive second-order lower coefficient \(1/(2\log2)\) for prime-order groups. Their Problem 4.1 asks for the sharp worst-case coefficient over groups. As of October 2026, Koide [4] proves the all-orders sharp worst-case threshold to constant accuracy and his main theorem proves it uniformly for all groups with generator number
\[
d(G)\le\theta\log N/\log\log N,\qquad 0<\theta<1.
\]
It includes cyclic groups and bounded-generator groups. It does **not** include arbitrary growing \(d\) for fixed odd prime \(p\). The related Cinna Davis work [5] gives the worst-case coefficient via mixed binary/ternary groups. No first worst-case theorem or first prime-order sharp theorem is asserted here.

In a separate preceding work we characterized the finite-mean Poisson transition by \(|2G|\to\infty\), addressing the 1978 Erdős–Hall Condition A necessity suggestion. The present paper concerns *growing* means and full coverage; only the classical upper bound and primary Koide technique are needed to prove it, and we give a self-contained finite-field proof of the lower bound. The deterministic problem on the minimum possible (rather than random) subset-sum basis of \(\mathbb F_3^d\), also posed in [2, p.450], is not answered.

**Theorem 1 (Uniform covering scale).** Uniformly for all sequences of odd primes \(p\) and dimensions \(d\) with \(N=p^d\to\infty\), and every fixed \(0<q<1\),
\[
\boxed{ f_G(q)=\log_2N+\log_2\log N+O_q(1). }\qquad \text{(2)}
\]
In fact take \(k_-=\lfloor\log_2 N+\log_2\log N-6\rfloor\). At \(k=k_-\), the probability of coverage tends to zero, uniformly in \(p,d\), with an upper bound \(O(N^{-\kappa})\) for some absolute \(\kappa>0\). The same holds in the independent sample model. Here and below \(\log\) is the natural logarithm.

The main input is a relative void theorem. Put \(M=2^k-1\), \(\lambda=M/N\). For an arbitrary set of \(m\ge1\) distinct group elements \(B\), let \(P_B\) denote the probability that no **nonempty** indexed subset sum belongs to \(B\), and \(\mu=m\lambda\).

**Theorem 2 (Relative void law in odd characteristic).** Suppose
\[
\lambda\ge1,\qquad \mu\to\infty,\qquad \mu\le k/40.
\qquad \text{(3)}
\]
Then uniformly over all odd primes, dimensions, and prescribed sets \(B\) satisfying these assumptions,
\[
P_B=e^{-\mu}(1+o(1)). \qquad \text{(4)}
\]
Moreover, if \(\mu\ge c_0 k\) for a fixed \(c_0>0\), the relative error is \(O(e^{-\kappa_0 k})\) for some \(\kappa_0>0\) depending only on \(c_0\). We state (4) for the independent model; the separate transfer to coverage for a random set is given in §5. For \(B\subseteq G\setminus\{0\}\), (4) is also a void law with the empty subset included. This proof does not assert the sharp constant or full limiting distribution in the ultimate narrow full-coverage window.

## 2. Samplewise broken-circuit cancellation over the prime field

For the fixed odd prime \(p\), regard each normal \(v\in\{0,1\}^k\setminus\{0\}\) as an element of \(\mathbb F_p^k\). For a label \(b\in B\), the event \(a(v)=b\) means \(\sum_i v_i a_i=b\) in \(G=\mathbb F_p^d\). Let \(\mathcal E\) be all \(L=mM\) labelled events \((v,b)\), with a fixed total order. For a sample \(a\) write \(J(a)\) for its satisfied events. Two distinct labels of the same normal cannot both be satisfied.

For the distinct normals of \(J(a)\) use the ordinary vector matroid over \(\mathbb F_p\). A circuit is a minimally dependent set of normals; its broken circuit is the set obtained by deleting its least labelled event. A set is called NBC if it is independent and contains no broken circuit (taken only from the actually satisfied events \(J(a)\)). These definitions use the prime field of the group, **not** the rational vector matroid.

For a fixed independent labelled set \(S\) of size \(r\), the simultaneous equations have probability exactly \(N^{-r}\): the \(r\) independent rows define a surjective map \((\mathbb F_p^d)^k\to(\mathbb F_p^d)^r\). On the full fiber of those equations the value \(a(v)\) of every normal \(v\) in their prime-field span is constant, since it is the corresponding unique linear combination of the specified target values with respect to the independent rows. Hence whether a broken circuit in \(J(a)\) is contained in \(S\) is independent of the sample within the fiber. Indeed its missing normal must lie in the span of its remaining normals, a subset of \(S\). Thus the event "\(S\subseteq J(a)\) and \(S\) is NBC in \(J(a)\)" has probability either zero or exactly \(N^{-r}\).

Let \(w_r\) be the number of independent labelled \(r\)-sets with the latter nonzero probability, with \(w_0=1\) and \(w_r=0\) for \(r>k\). In particular
\[
0\le w_r\le\binom Lr. \qquad \text{(5)}
\]
Over a rational matroid for arbitrary abelian groups the fiber probability need not be uniform; the advantage of this prime-field model is that no arithmetic multiplicities remain.

**Lemma 3 (Pointwise truncation).** For every \(R\ge0\),
\[
(-1)^R\left(\sum_{r=0}^R(-1)^r w_r N^{-r}-P_B\right)\ge0,
\quad
\left|\sum_{r=0}^R(-1)^r w_r N^{-r}-P_B\right|
\le w_{R+1}N^{-R-1}.
\qquad \text{(6)}
\]

**Proof.** If \(J(a)\) is empty, its only NBC set is the empty set. Otherwise let \(e\) be the least event in \(J(a)\). No broken circuit in this sample contains \(e\). Adjoining \(e\) to an NBC set that omits it preserves independence: if a circuit is created, that circuit contains \(e\) and its broken circuit was already present. Adjoining \(e\) also preserves the no-broken-circuit property, since none contains \(e\). Therefore toggling \(e\) pairs all NBC sets of the sample, with opposite parity of cardinality. In a sum truncated at size \(R\), all pairs cancel except possibly the sets of size \(R\) not containing \(e\), which all have sign \((-1)^R\). This proves the signed bound after taking expectations. The bounds for adjacent truncations sandwich \(P_B\), giving the remainder estimate. \(\square\)

Let \(C_s(k)\) count ordered \(s\)-tuples of distinct nonzero binary normals forming a circuit over \(\mathbb F_p\). Two distinct nonzero binary normals are never proportional, and so all such circuits have size \(s\ge3\). For any \(r\), the discrepancy in (5) is bounded by
\[
\binom Lr-w_r\ \le\
M\binom m2\binom{L-2}{r-2}
+\sum_{s=3}^{r+1}\frac{m^s C_s(k)}{s!}
 \binom{L-s+1}{r-s+1}.
\qquad \text{(7)}
\]
The binomial coefficient is zero outside its ordinary range. To verify the bound, a labelled set repeating a normal is covered by the first term, counting any pair of two distinct labels of that normal. A set with distinct normals that is dependent contains a circuit and therefore a broken part of a circuit. An independent set not counted by \(w_r\) has a violated NBC condition on its fiber, hence contains the broken part of a labelled circuit in \(\mathcal E\). Counting all possible labelled circuits, without any consistency requirement on their labels, bounds both cases. There are \(m^s C_s(k)/s!\) choices of such a circuit, each giving a prescribed broken part of \(s-1\) elements of \(\mathcal E\) by the ordering. After choosing that part, at most the displayed binomial coefficient many labelled \(r\)-sets contain it. This overcount suffices.

Compare the signed truncated sum of (6) with the corresponding sum for \(L\) independent Bernoulli events of probability \(1/N\), for which the void probability is \((1-1/N)^L\). For \(1\le T\le k\), use truncation \(R=T-1\) and both remainder bounds: by (5) and \(\binom LT N^{-T}\le\mu^T/T!\), one can bound the two remainders together by \(2\mu^T/T!\). Consequently
\[
|P_B-(1-1/N)^L|
\le\sum_{r=0}^T\left(\binom Lr-w_r\right)N^{-r}
+2\mu^T/T!.
\qquad \text{(8)}
\]
Including the nonnegative term \(r=T\) on the right is harmless. All the arguments to this point are finite and exact.

## 3. Uniform circuit envelope in every odd prime field

We prove a bound independent of \(p\). The following incidence technique is adapted from Koide's rational-hyperplane count [4, Lemma on counting dense hyperplanes, Proposition and Lemma on circuit envelopes], with a different density input suitable for all odd prime fields.

Consider an \(s\)-dimensional vector space over \(\mathbb F_p\), and call a hyperplane cube-spanned if its intersection with \(\{0,1\}^s\) spans it. Put
\(\rho_H=|H\cap\{0,1\}^s|/2^s\).
Every \(j\)-dimensional subspace meets the cube in at most \(2^j\) points: some \(j\) coordinate projections give an injective linear map on the subspace, and the projected Boolean patterns lie in a \(j\)-cube.

**Lemma 4 (Dense hyperplane count).** For integer \(1\le l\le s\),
\[
\#\{H:\ H\text{ cube-spanned},\ \rho_H\ge2^{-l}\}
\le4\,2^{2sl-s-l^2}.
\qquad \text{(9)}
\]

**Proof.** Put \(t=s-l\). Each such hyperplane has at least \(2^t\) Boolean points and thus contains at least
\[
\prod_{j=0}^{t-1}(2^t-2^j)
=2^{t^2}\prod_{i=1}^t(1-2^{-i})
\ge\tfrac14\,2^{t^2}
\]
ordered independent \(t\)-tuples of Boolean vectors. In choosing the next vector, the span of the previous \(j\) vectors contains at most \(2^j\) Boolean points. The product lower bound follows from its first two factors \(3/8\) and the remaining product at least \(1-\sum_{i\ge3}2^{-i}=3/4\); \(t=0,1\) are immediate. There are at most \(2^{st}\) ambient ordered tuples. Any one independent tuple can be contained in at most \(2^{s(s-1-t)}\) cube-spanned hyperplanes, since it can be completed to a hyperplane basis by \(s-1-t\) additional Boolean points, each of at most \(2^s\) possible types. Count incidences and divide. The exponent \(s(s-1)-t^2\) equals \(2sl-s-l^2\). \(\square\)

**Lemma 5 (Uniform three-bit concentration).** For every odd prime \(p\), if the normal of \(H\) has no zero coordinate and \(s\ge3\), then \(\rho_H\le3/8\).

**Proof.** If \(X,Y\) are independent fair bits and \(a,b\ne0\) in \(\mathbb F_p\), the distribution of \(aX+bY\) has four equally weighted candidate values \(0,a,b,a+b\). If \(a\ne b\) and \(a\ne-b\), these are all distinct. Otherwise precisely two coincide and the other two are distinct from each other and from the repeated value, since \(p\) is odd and \(a,b\ne0\). Thus its two greatest point masses have sum at most \(3/4\). Adding an independent third fair bit times a nonzero coefficient \(c\) averages the masses at two distinct points, so the maximum point mass is at most \(3/8\). Condition on all remaining bits to conclude the same for the zero-level set of the full-support normal. \(\square\)

The column space of an \(s\)-row circuit matrix is an \((s-1)\)-dimensional cube-spanned hyperplane whose unique normal up to scalar has all coordinates nonzero: a zero coordinate would give a dependence on a proper subset of rows. Its columns can only be chosen from \(H\cap\{0,1\}^s\). For any such \(H\) there are at most \((2^s\rho_H)^k\) column sequences. We sum this upper bound, dropping the requirement that the columns actually span it, to bound all circuits.

**Proposition 6 (Circuit envelope).** For \(s\ge3\) and \(k\ge4s\),
\[
C_s(k)\le8^s\,2^{sk}(3/8)^k. \qquad \text{(10)}
\]

**Proof.** For hyperplanes with \(\rho_H\ge1/4\), (9) at \(l=2\) and Lemma 5 bound the sum of \(\rho_H^k\) by
\[
A=2^{3s-2}(3/8)^k.
\]
The other positive densities fall into bins \(2^{-l}\le\rho_H<2^{1-l}\), \(3\le l\le s\), since zero is always a Boolean point of these linear hyperplanes. By (9) each such bin contributes at most
\[
B_l=4\,2^{(2l-1)s-l^2-(l-1)k}.
\]
For \(k\ge4s\) we have
\[
B_3/A=2^{2s-5}(2/3)^k\le1/32,\qquad
B_{l+1}/B_l=2^{2s-2l-1-k}\le1/2.
\]
The first inequality follows since \(2^{2s}(2/3)^{4s}=(64/81)^s\le1\); the second follows immediately from \(k\ge4s\). Thus all bins together contribute at most \((17/16)A\le8^s(3/8)^k\). Multiply the sum by \(2^{sk}\) for the column sequences. \(\square\)

Notably no step here uses a large \(p\) relative to the truncation order or a generator-rank bound. The only characteristic-specific inequality is Lemma 5, which fails in characteristic two; in that case sums of fair bits can be uniform on two points, with maximum \(1/2\). This difference is essential.

## 4. The growing-mean relative void law

Set \(\eta= m2^k/N=\mu+m/N=\mu(1+1/M)\). Sum (7) against \(N^{-r}\) for \(r\le T\), using \(\binom Lj\le L^j/j!\). For the repeat term the contribution is at most \(e^\mu M\binom m2/N^2\). For the circuit term extend the remaining-index sum to the whole exponential series, obtaining at most
\[
 e^\mu\sum_{s=3}^{T+1}\frac{m^s C_s(k)}{s! N^{s-1}}.
\]
If \(4(T+1)\le k\), (10) bounds the sum following \(e^\mu\) by
\[
N(3/8)^k\sum_{s=3}^{T+1}(8\eta)^s/s!
\le N(3/8)^k e^{8\eta}.
\]
Combine this with (8) and multiply by \(e^\mu\). The independent Bernoulli comparison has
\[
0\le1-e^\mu(1-1/N)^L\le\frac{\mu}{N-1};
\]
indeed \(-\log(1-1/N)-1/N\le1/(N(N-1))\) by the positive logarithm series and \(1-e^{-x}\le x\). We have proved the exact sufficient error bound
\[
\boxed{
\left|e^\mu P_B-1\right|\le
e^{2\mu}\left[\frac{M\binom m2}{N^2}+N(3/8)^k e^{8\eta}\right]
+\frac{2e^\mu\mu^T}{T!}+\frac{\mu}{N-1}
}
\qquad \text{(11)}
\]
whenever \(1\le T\le k-1\) and \(4(T+1)\le k\).

Under (3) choose \(T=\lceil4\mu\rceil\). Then \(4(T+1)\le16\mu+8\le(2/5)k+8<k\) eventually. The arithmetic is uniform as \(N\to\infty\): \(\lambda\ge1\) implies \(N\le M<2^k\), and \(\lambda\le\mu\le k/40\) implies \(2^k/N\le k/40+1/N\), hence \(N\ge 2^k/(1+k/40)\). Also \(m\le\mu\le k/40\), so \(\eta-\mu=m/N=o(1)\). The repeat term in (11) is at most \(e^{2\mu}\mu m/(2N)\), exponentially small in \(k\). The circuit term is at most
\[
\exp\big(-k\log(4/3)+10\mu+o(1)\big)
\le\exp\big(-(\log(4/3)-1/4)k+o(1)\big)
\qquad \text{(12)}
\]
because \(N\le2^k\). Its exponent is strictly negative: \(\log(4/3)>2/7>1/4\), from the positive arctanh series. The factorial remainder satisfies
\[
e^\mu\mu^T/T!\le
\exp\{\mu+T(1+\log(\mu/T))\}
\le\exp\{-(4\log4-5)\mu\}.
\qquad \text{(13)}
\]
Here \(4\log4-5>0\), since \(\log2>2/3\) and \(8/3>5/2\). The function \(t(1+\log(\mu/t))\) is decreasing for \(t\ge4\mu\). The remaining term \(\mu/(N-1)\) is also exponentially small in \(k\). This proves (4) and the stated exponential relative error when \(\mu\ge c_0 k\). This result allows \(m\) to grow as long as (3) holds.

## 5. Full covering and its uniform quantiles

Put \(k=k_-\) as in Theorem 1. Then
\[
k=\log_2N+\log_2\log N+O(1),\qquad
\lambda=(2^k-1)/N\in[\log N/128-1/N,\ \log N/64].
\]
Thus \(\lambda\to\infty\) and both \(\lambda,2\lambda\) satisfy (3) with a fixed positive lower multiple of \(k\): \(2\lambda\le\log N/32\), whereas \(k/40\sim\log N/(40\log2)\), and \(1/32<1/(40\log2)\) since \(\log2<4/5\). The exponential-error part of Theorem 2 applies uniformly to every one- and two-element target set among nonzero elements.

Let \(U\) count nonzero elements not represented by nonempty subset sums. Equation (4) gives
\[
\mathbb E U=(N-1)e^{-\lambda}(1+O(e^{-\kappa_0 k})),
\quad
\mathbb E(U(U-1))=(N-1)(N-2)e^{-2\lambda}(1+O(e^{-\kappa_0 k})).
\]
In particular \(\mathbb E U\ge \tfrac12(N-1)N^{-1/64}\to\infty\). Expanding the variance and using the relative estimates yields
\[
\frac{\operatorname{Var}U}{(\mathbb E U)^2}
=O\left(e^{-\kappa_0 k}+1/N+1/\mathbb E U\right)=O(N^{-\kappa})
\qquad \text{(14)}
\]
for some absolute \(\kappa>0\), reducing it if necessary to absorb constants. Chebyshev gives \(\Pr(U=0)=O(N^{-\kappa})\). Full coverage (including the empty subset) is exactly \(U=0\), proving the independent-model lower bound. For the random \(k\)-element subset model, condition the ordered independent sample on the event that all elements are distinct. Its probability is \(1-O(k^2/N)\), and therefore its coverage probability is at most the independent-model probability divided by \(1-O(k^2/N)\). This preserves (14)'s polynomial rate. Monotonicity of coverage in the sample size, by a uniform-ordering coupling, then gives \(f_G(q)>k_-\) for each fixed \(q>0\) eventually. Combining with the classical upper (1) proves Theorem 1.

## 6. Finite exact diagnostic

As a supporting check, we independently enumerated every independent sample for five small field/group/target choices, including characteristic three, multiple targets, and a rank-two residual group. On each sample we enumerated its satisfied labelled events, all circuits and NBC sets, and verified the signed inequalities and adjacent-truncation remainders pointwise. We then recovered \(w_r\) from the summed NBC counts by multiplying by \(N^r/N^k\), checked their integrality, checked the coefficient discrepancy (7) using a separate exhaustive circuit enumeration of the full Boolean-normal family, and checked exact equality of the full signed sum with the independently counted void probability. The exact output is below; \(C\) counts unordered circuits and \(U\) counts samples with no target hits.

| \(p\) | \(d\) | \(k\) | target labels | samples | \(C\) | pointwise signed tests | \(U\) | \(w_0,\ldots,w_k\) |
|---:|---:|---:|---|---:|---:|---:|---:|---|
| 3 | 1 | 3 | 1 | 27 | 17 | 108 | 4 | 1,7,21,23 |
| 3 | 1 | 4 | 1,2 | 81 | 588 | 405 | 1 | 1,30,370,1950,3250 |
| 5 | 1 | 3 | 1,3 | 125 | 17 | 500 | 10 | 1,14,78,155 |
| 3 | 2 | 3 | 1,4 (base-three labels) | 729 | 17 | 2916 | 155 | 1,14,84,196 |
| 5 | 1 | 4 | 2 | 625 | 638 | 3125 | 65 | 1,15,105,355,465 |

Reproducible standalone checker: [exact-nbc-certificate.js](exact-nbc-certificate.js), independently rerun in JavaScript with all five rows and PASS. These finite diagnostics verify the local algebraic/combinatorial identities on the stated instances, not the asymptotic claims, which follow from the analytic estimates above.

## References and prior scope

[1] P. Erdős and A. Rényi, *Probabilistic methods in group theory*, J. Analyse Math. 14 (1965), 127–138, Theorem 2, printed pp.132–136, actual primary https://www.renyi.hu/~p_erdos/1965-15.pdf (directly checked). Classical universal upper covering scale.

[2] P. Erdős and R. R. Hall, *Some new results in probabilistic group theory*, Comment. Math. Helv. 53 (1978), 448–457, actual PDF https://www.renyi.hu/~p_erdos/1978-45.pdf. Printed pp.448–450 empirical theorem, Condition A and separate elementary-ternary deterministic question.

[3] J. Ma and Q. Tang, *An Erdős problem on random subset sums in finite abelian groups*, arXiv:2602.05768v2, https://arxiv.org/html/2602.05768v2. Theorem 1.2 and concluding Problem 4.1 directly checked. Prime-order second-order lower coefficient and growing-mean Poisson-like estimate prior.

[4] A. Koide, *Constant-Accuracy Thresholds for Random Subset Sums in Finite Abelian Groups*, Figshare v1 (15 October 2026), DOI https://doi.org/10.6084/m9.figshare.34528845.v1. Actual full TeX https://ndownloader.figshare.com/files/71447041 directly inspected, particularly sections on exact fibres and local broken circuits, circuit density and moving cutoffs, and the main uniform result restricted by \(d(G)\log\log N\le\theta\log N\). The samplewise NBC truncation and dense hyperplane incidence mechanism are expressly adapted from this work, not claimed as original. Our replacement of the rational matroid by the prime-field matroid removes its arithmetic-error term for elementary groups and the odd-field three-bit inequality removes the real-sign-based Littlewood–Offord restriction, allowing arbitrary dimension uniformly.

[5] C. Davis, *Ma–Tang's random subset-sum threshold conjecture*, https://itsdavis.com/solved-conjectures/results/ma-tang-random-subset-sums/proof/ and https://itsdavis.com/solved-conjectures/results/ma-tang-random-subset-sums/bounded-remainder/. The mixed binary/ternary and bounded odd residual factor constructions are distinct from arbitrary elementary odd prime groups. These and Koide already resolve the worst-case second-order question, so (2) is not claimed as a first resolution of that question.

Fresh current searches for high-rank elementary odd prime groups, uniform relative void law, and full covering threshold found [3]–[5] and neighboring deterministic additive-basis questions, but not an unrestricted high-rank elementary odd-prime theorem matching (2),(4). The raw WRS 14,045-record and AIRR 5,212-record title/abstract scans found no matching theorem; adjacent fixed-dimensional deterministic additive-basis/permanent results do not concern this random covering law. The full own-repository tree at commit 933ef8aeba88f76c7c4055b459c7373aced41a4d (86,866 paths) was independently screened: no matching covering-threshold or four-torsion manuscript beyond the finite-mean antecedent below. The mathematical argument was independently cold-reconstructed by two research peers and the coordinating reviewer, with exact local diagnostic replay. The contribution claimed here is the uniform all-dimension odd prime-field result, including fixed odd characteristic, and not a new proof of the already established universal upper bound.

[6] Companion, *Random subset sums in all finite abelian groups: exact Poisson phase and complete binary residual law*, immutable repository [paper](https://github.com/blakestone-x/math/blob/fa4e981a5a491601c422ff0ebac1f51fb87090e3/Combinatorics/MaTangKoide-ErdosHall-RandomSubsetSums-ExactPoissonPhaseAllFiniteAbelianGroups-CompleteBinaryResidualLaw-20270101/paper.md). That work concerns the finite-mean phase; the present diverging-mean relative void estimate is a separate quantitative extension.
