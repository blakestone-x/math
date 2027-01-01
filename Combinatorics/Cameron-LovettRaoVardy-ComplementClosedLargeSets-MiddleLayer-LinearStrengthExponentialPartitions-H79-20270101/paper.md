# Complement-closed large sets in the middle layer: linear strength and exponentially many classes

January 1, 2027. A transfer of the quantitative Lovett–Rao–Vardy large-set theorem to Peter Cameron's historical Problem 79. Candidate for independent review.

## Abstract

Cameron's Problem 79 asks whether for every integer \(m>3\) there exists a complement-closed \(t\!-\!(2m,m,\lambda)\) simple design of some strength \(t>1\) whose number of blocks is a proper divisor of \(\binom{2m}{m}\). The Hadamard conjecture is cited as sufficient. We prove the existence assertion unconditionally for all sufficiently large \(m\), and much more: the entire middle layer can be partitioned into \(\exp(m/20+O(\log m))\) complement-closed simple designs, each of strength at least \(2\lfloor m/200\rfloor+1\). A general interval of strength/partition-size parameters is given. The proof applies the explicit parameter-dependent theorem of Lovett, Rao and Vardy to the \((m-1)\)-sets of a \((2m-1)\)-set, chooses a common large divisor of all required binomial coefficients using primes, and lifts the resulting large set by complementation about one distinguished point. The all-small-\(m\) remainder of the original question is not addressed; the general large-set theorem is an essential prior input and is not reproved.

## 1. Source, definitions, and theorem

The actual author problem list [C], Problem 79, asks for a simple design as described in the abstract. The number of blocks is required to *properly divide* the size of the complete middle-layer design, not merely be strictly smaller. The complement of every block must be a block. The condition is for arbitrary \(m>3\), with \(t>1\) and \(\lambda>0\) not predetermined.

A simple \(t\!-\!(v,k,\lambda)\) design is a collection of distinct \(k\)-element subsets of a \(v\)-element point set, each \(t\)-element subset lying in exactly \(\lambda\) blocks. It follows by double counting that the number of blocks containing any \(s\)-set, \(0\le s\le t\), is
\[
  \lambda_s=|D|\frac{\binom{k}{s}}{\binom{v}{s}}.
\]
A large set means a partition of all \(k\)-sets into simple designs of the same parameters. We use the full partition, not a design with repeated blocks.

**Theorem 1 (a parameter region).** Fix real numbers \(0<\tau<1\), \(0<\sigma<1-\tau\) satisfying
\[
 6\tau\log(2e/\tau)+6\tau\log(8e/\tau)+7\sigma < 2\log 2. \tag{1}
\]
For all sufficiently large integers \(m\), there is an integer \(\ell_m>1\) satisfying
\[
 \log\ell_m=\sigma m+O(\log m)
\]
such that the collection of all \(m\)-subsets of a \(2m\)-element set can be partitioned into \(\ell_m\) complementary-block-closed simple designs of common strength
\[
 t_m+1,\qquad t_m=2\left\lfloor\frac{\tau m}{2}\right\rfloor.
\]
Each design has exactly \(\binom{2m}{m}/\ell_m\) blocks and the parameter at strength \(t_m+1\) equals
\[
    \frac{1}{\ell_m}\binom{2m-t_m-1}{m-t_m-1}. \tag{2}
\]
There is no assertion that (1) is a sharp necessary region.

**Corollary 2.** Take \(\tau=1/100\), \(\sigma=1/20\). Then for all sufficiently large \(m\), Cameron's requirement is met by each part of a partition into exponentially many such designs, with linearly growing strength. In particular the existence question holds for every sufficiently large \(m\) without any Hadamard conjecture. The finite set of smaller parameters is not settled here.

The numerical inequality is comfortably strict: \(6\tau\log(200e)+6\tau\log(800e)+7/20<1.19<2\log2\). For example \(\log200<5.30\), \(\log800<6.69\) and \(\log2>0.69\) give the same strict inequality with ample margin.

## 2. The quantitative prior theorem

We apply Lovett–Rao–Vardy [LRV], Theorem 9, rather than merely their fixed-parameter Theorem 1. Here is precisely the specialization used.

Let \(B\) be all \(k\)-subsets of a \(v\)-element set, and let \(V\) be the rational linear span in \(\mathbb Q^B\) of the incidence functions \(f_A(b)={\bf1}_{A\subseteq b}\), where \(|A|=t\). Suppose \(1\le t\le\min(k,v-k)\). This space contains constant functions (sum the incidence functions), and its symmetry group acts transitively on \(B\) by permutations of the point set. Its dimension is at most \(\binom vt\). The functions themselves give an integer basis with sup norm at most \(1\) by choosing an independent subfamily. The bounded integer basis parameter of \(V^\perp\), in the \(\ell_1\) norm, can be taken to satisfy
\[
 c_3\le (4ev/t)^{2t},
\]
as used explicitly in the proof of [LRV, Theorem 1, p.6] from Kuperberg–Lovett–Peled [KLP, §3.3, p.21, Claim 3.2 and the conclusion with \(c_4=8^t\binom{k}{t}\)]. If integer rounding of this upper bound is desired, take the integer part since the basis norms are integers. Any fixed enlargement by a constant yields the same argument below. We may take \(c_2=2\) to avoid conventions about strict positivity of this parameter.

The integral lattice spanned by the incidence columns has the following uniform condition for the target vector \(\frac1\ell\sum_{b\in B}(f_A(b))_{|A|=t}\) to lie in the lattice:
\[
       \ell\mid\binom{v-s}{k-s}\qquad(0\le s\le t). \tag{3}
\]
This is the exact Wilson/Graver–Jurkat criterion stated in [KLP, Theorem 3.7], specialized in [LRV, proof of Theorem 1]. Indeed a target with all entries \(\lambda=\binom{v-t}{k-t}/\ell\) belongs to the lattice iff \(\binom{k-s}{t-s}\) divides \(\lambda\binom{v-s}{t-s}\), and these equivalent conditions follow from
\[
 \frac{\binom{v-t}{k-t}\binom{v-s}{t-s}}{\binom{k-s}{t-s}}
 =\binom{v-s}{k-s}.
\]
The incidence rows used here are independent over the rationals when \(t\le\min(k,v-k)\): this is the classical full-row-rank fact for inclusion matrices, explicitly confirmed by [KLP, Theorem 3.11] and its nonzero diagonal entries (all \(\binom{k-s}{t-s}>0\)). Thus the stated lattice criterion applies directly to the indicated incidence coordinates. Equivalently one may choose any basis for \(V\); the lattice condition is basis-independent.

Under these conditions, [LRV, Theorem 9] asserts a partition of \(B\) into \(\ell\) equal simple \(t\)-designs whenever
\[
 |B|>C\,(\dim V)^6\ell^7c_3^3
                   [\log(\dim V\,c_2c_3\ell)]^3 \tag{4}
\]
for an absolute constant \(C\). Its proof invokes the conditions in this exact form. In particular \(v,k,t,\ell\) are allowed to vary; it is the quantitative inequality (4), not an assumption of uniformity in a fixed-parameter asymptotic theorem, that we verify. All of the existence and lattice/basis machinery in this section is prior.

## 3. A large common divisor of all incidence counts

Set \(v=2m-1\), \(k=m-1\), and \(t=t_m\). For all large \(m\), these satisfy the preceding conditions. Consider the primes in
\[
                 m<p\le 2m-1-t. \tag{5}
\]
For every such prime and every \(s=0,\ldots,t\),
\[
 \binom{v-s}{k-s}
   =\frac{(2m-1-s)!}{(m-1-s)!\,m!}
\]
is divisible by \(p\), in fact exactly once: both denominator factorial arguments are below \(p\), the numerator factorial argument is at least \(p\) and strictly less than \(2p\), and \(p^2>2m-1\) for all large \(m\). Consequently every product of distinct primes from (5) simultaneously satisfies (3), including \(s=0\), the divisibility of the total number of blocks.

The prime number theorem in its Chebyshev-function form \(\vartheta(x)=\sum_{p\le x}\log p=x+o(x)\) gives
\[
 \sum_{m<p\le 2m-1-t}\log p=(1-\tau)m+o(m).
\]
In view of the strict inequality \(\sigma<1-\tau\), this sum exceeds \(\sigma m\) for all sufficiently large \(m\). List the primes in (5) in increasing order and multiply them until the logarithm of their product first reaches \(\sigma m\). The resulting integer \(\ell\) satisfies
\[
          \sigma m\le\log\ell\le\sigma m+\log(2m), \tag{6}
\]
and all of (3) hold. This uses the ordinary PNT, without any short-interval or arithmetic-progression prime-distribution assumption.

## 4. Verification of the uniform existence inequality

For \(v=2m-1,k=m-1\),
\[
 \log|B|=\log\binom{2m-1}{m-1}
                 =2m\log 2+O(\log m)
\]
by Stirling's formula. The standard binomial estimate and the preceding \(c_3\)-bound give
\[
 \begin{split}
  \log(\dim V)&\le t\log(ev/t),\\
  \log c_3&\le 2t\log(4ev/t).
 \end{split}
\]
Since \(t/m\to\tau>0\) and \(v/m\to2\), these upper bounds become, respectively,
\[
 m\tau\log(2e/\tau)+o(m),\qquad
 2m\tau\log(8e/\tau)+o(m).
\]
The logarithm of the last log-power factor in (4) is \(O(\log m)\), because \(\log(\dim V\,c_2c_3\ell)=O(m)\); the absolute constant \(C\) also contributes only \(O(1)\). With (6), the logarithm of the entire right side of (4) is bounded above by
\[
 m\{6\tau\log(2e/\tau)+6\tau\log(8e/\tau)+7\sigma\}+o(m).
\]
The strict margin in (1) makes this less than \(\log|B|\) for every sufficiently large \(m\), proving (4). The threshold depends on \(\tau,\sigma\) and the absolute prior constant; no numerical threshold is asserted.

Apply [LRV, Theorem 9]. There is a partition \(D_1,\ldots,D_\ell\) of the \((m-1)\)-subsets of the \((2m-1)\)-element point set \(X\) into simple \(t\)-designs. For each part, every \(s\)-set of \(X\), \(0\le s\le t\), belongs to exactly \(\binom{v-s}{k-s}/\ell\) members. This follows also by comparing its count with the total complete design's corresponding count.

## 5. Complement-closed lift and the extra strength

Introduce one new distinguished point \(\infty\) and write \(Y=X\cup\{\infty\}\), so \(|Y|=2m\). For each part form
\[
 \widetilde D_j=\{A\cup\{\infty\}:A\in D_j\}
       \ \cup\ \{X\setminus A:A\in D_j\}. \tag{7}
\]
The two displayed families are disjoint because the first contains \(\infty\) and the second does not. Both maps are injective. Their images consist of complementary pairs of \(m\)-sets in \(Y\), and every such pair contains precisely one member containing \(\infty\). Thus the \(\widetilde D_j\) partition the full middle layer, each part is complement-closed, and
\[
 |\widetilde D_j|=2|D_j|=\binom{2m}{m}/\ell.
\]

First, each \(\widetilde D_j\) is a \(t\)-design. One can check every incidence directly: for \(S\subseteq Y\), \(|S|=s\le t\), if \(\infty\in S\), only the first type in (7) can contain \(S\), and the number of such blocks is \(1/\ell\) times the corresponding count over all \(A\in B\), by the \((s-1)\)-design property of \(D_j\). If \(\infty\notin S\), the first type requires \(A\supseteq S\) and the second requires \(A\cap S=\emptyset\). The first count is \(1/\ell\) of the complete count by the \(s\)-design property; the second is also, by inclusion-exclusion over all subsets of \(S\), each of size at most \(s\le t\). For the complete set of \(A\)'s, the lifted blocks constitute *every* \(m\)-set exactly once, so these counts sum to \(\binom{2m-s}{m-s}/\ell\) in both cases.

Second, \(t\) was chosen even. A complement-closed simple design of even strength \(t\) in a middle layer is automatically a design of strength \(t+1\). Here is the full argument, independent of the construction. For \(S\) of odd size \(t+1\) and variables \(x_i={\bf1}_{i\in b}\) for \(i\in S\), the polynomial
\[
        \prod_{i\in S}x_i+\prod_{i\in S}(1-x_i) \tag{8}
\]
has degree at most \(t\), since the top-degree terms have coefficients \(1\) and \((-1)^{t+1}=-1\). The mean of every monomial of degree at most \(t\) on any of our \(t\)-designs equals its mean on the entire middle layer. Hence the mean of (8) has the same value on both collections. Both collections are complement-closed, so the two summands in (8) have equal means separately on either one. This gives equality of the means of \(\prod x_i\) on the two collections, which is precisely the incidence condition at size \(t+1\). Thus the strength-\((t+1)\) parameter is (2).

The right side of (2) is necessarily integral by this direct argument (also, its numerator factorial top is \(2m-t-1\) and both denominator arguments are below every prime in (5)). Since \(\ell>1\), the block count of every part properly divides the size of the complete middle layer. This finishes the proof.

For context, the lift (7) has a converse at even strength: given any complement-closed \((2s+1)\)-design with block size half of the point set, restricting to blocks containing a fixed point and then removing that point gives a \(2s\)-design on the remaining points by the incidence condition. This is why no special lattice computation for the complement-pair quotient is required. It is not asserted to be a new design-theoretic correspondence.

## 6. Scope and sources

[C] Peter J. Cameron, *Problems*, actual author list, Problem 79 (historical question in the design-theory context), https://cameroncounts.github.io/web/QM/oldprob.html . The exact requirements and the Hadamard implication are in the source. This note gives an unconditional asymptotic answer, not an all-\(m\) proof.

[LRV] Shachar Lovett, Sankeerth Rao Karingula, Alexander Vardy, *Probabilistic existence of large sets of designs*, J. Combin. Theory Ser. A **176** (2020), 105286; preprint https://arxiv.org/pdf/1704.07964 , actual pp.5–7, Theorem 9 and proof of Theorem 1 on p.6. The quantitative theorem and its lattice/basis specialization, not just the fixed-parameter headline corollary, are expressly credited. Their proof is the only non-elementary combinatorial existence input. We do not claim novelty for large-set existence or for their general method.

[KLP] Greg Kuperberg, Shachar Lovett, Ron Peled, *Probabilistic existence of regular combinatorial structures*, https://arxiv.org/pdf/1302.4295 , actual §3.3, especially Theorem 3.7 (Wilson/Graver–Jurkat criterion) and its design setup. The prior theorem permits the needed parameter growth via the stated explicit bound; the ordinary PNT and Stirling formula are classical.

The specific combination of common prime divisors, growing-parameter large-set existence, and complementary lift yields the claimed middle-layer asymptotic existence and linear-strength/exponential-part-count region. Independent scoped current-primary and last-90-day searches, including the exact original Problem 79, did not find a matching all-large-middle-layer result; the returned self-complementary hypergraph literature concerns a different operation (a permutation mapping a hypergraph to the complement of its edge set), not closure under pointwise block complementation. The full WRS 14,045-record and AIRR 5,212-record indexes had no exact match. The full own-repository snapshot 416b53ee (87,218 paths) also had no exact match. Three independent reviewers cold-checked every proof step, including the actual LRV quantitative inequality and the lattice/basis specialization in its primary PDF. These are scoped prior checks, not a proof of absolute priority. No absolute first-claim or optimality claim is made.