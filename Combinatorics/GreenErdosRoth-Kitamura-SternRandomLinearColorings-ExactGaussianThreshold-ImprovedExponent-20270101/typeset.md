# Exact Gaussian threshold for random binary linear colorings in Green's Problem 25

## Abstract

Green's Problem 25, extending the 1989 Erdős–Sárközy–Sós investigation of Roth's monochromatic-sums problem, asks how many colors guarantee linearly many restricted monochromatic sums of an integer interval. Kitamura's recent construction using random binary linear colorings gives a failure at \(N^{23/40}\) colors by a fractional-moment bound on a two-state carry process. We identify the exact sharp threshold of this random-linear model, including its Gaussian transition window. The key is that the carry multiplicity at each output sum is exactly the number of its possible XOR masks, apart from the one forbidden diagonal mask. Random linear hashing yields pairwise-independent collision indicators for these distinct nonzero masks. Combining the resulting two-sided collision bounds with the prior quantitative Stern-diatomic central limit theorem of Bettin, Drappeau and Spiegelhofer gives uniform \(O(d^{-1/2})\) mean absolute error for the random restricted-sum density on a binary cube of dimension \(d\). The threshold exponent is \(\gamma=0.5716139\ldots\); we certify \(0.57159<\gamma<0.57163\) by exact rational arithmetic and prove failure for every sufficiently large interval of every fixed exponent above \(\gamma\), and indeed with \(N^\gamma\exp(O(\sqrt{\log N}))\) colors. This is a sharp model-level theorem, not a determination of the still open optimal threshold for arbitrary partitions or for atypically chosen deterministic linear maps.

## 1. Problem, antecedents, and exact statement

For an integer \(N\ge1\) and a partition \([N]=A_1\sqcup\cdots\sqcup A_k\) into nonempty parts, let
\[
 S(A_1,\ldots,A_k)=
 \bigcup_{i=1}^k\{x+y:x,y\in A_i,\ x\ne y\}.
\]
Green [1, Problem 25, printed p. 15] asks for which \(k\) it is guaranteed that \(|S|\ge N/10\). The restricted sum sign in the source excludes \(x=y\), and the right side is \(N/10\), not \(N^2/10\); the actual printed PDF was inspected. The source credits Erdős, Sárközy and Sós [2] for the historical lower and upper ranges. Xie and Huang's recent lower bound [3] uses quantitative Roth theory. It is a different direction and remains outside the present upper-bound model.

Kitamura [4] gives the upper construction with \(k=\lceil N^{23/40}\rceil\), \(23/40=0.575\), for all sufficiently large \(N\), via random binary linear colorings and a fractional carry-moment bound. The actual accessible primary repository README explains the random matrix, carry recurrence, and block estimate and links the Lean development. We credit that entire antecedent, including the binary construction and its moment estimate. We do not claim to reprove its formal verification here.

The distribution of the carry counts themselves is closely related to the classic Stern diatomic sequence. Bettin, Drappeau and Spiegelhofer [5, Theorem 1.1] prove an effective logarithmic central limit theorem with constants \(\alpha,\sigma>0\), with numerical values approximately \(\alpha=0.396212\ldots\), \(\sigma=0.148905\ldots\). Their prior result is a key input, not an asserted new central limit theorem for Stern's sequence.

Let \(\log_2\) denote logarithm base two, and put
\[
 \gamma=\frac{\alpha}{\log 2},\qquad
 \varsigma=\frac{\sigma}{\log 2},
\]
where \(\log\) without subscript is natural logarithm. Define \(\Phi\) to be the standard normal distribution function.

For \(d\ge1\), identify \(x\in\{0,\ldots,2^d-1\}\) with its binary vector \(\mathbf x\in\mathbb F_2^d\). For each \(t\ge0\) let \(H\) be a uniformly random \(t\)-by-\(d\) matrix over \(\mathbb F_2\), with independent fair entries. Its linear coloring sends \(x\) to \(H\mathbf x\). Let
\[
 B_d(H)=\{x+y:0\le x,y<2^d,\ x\ne y,\ H\mathbf x=H\mathbf y\},
 \qquad R_d(H)=\frac{|B_d(H)|}{2^{d+1}}. \tag{1}
\]
The chosen denominator counts every possible output bit word of length \(d+1\), including its single impossible largest value; it differs from the actual full sum range length by one.

**Theorem 1 (uniform quantitative random-linear threshold).** Uniformly over all nonnegative integer \(t\), as \(d\to\infty\),
\[
 \boxed{\quad
 \mathbb E_H\left|R_d(H)-
 \left[1-\Phi\left(\frac{t-\gamma d}{\varsigma\sqrt d}\right)\right]\right|
       =O(d^{-1/2}).\quad} \tag{2}
\]
In particular if \(t=\gamma d+z\varsigma\sqrt d+o(\sqrt d)\), the random density converges in mean absolute error, hence in probability, to \(1-\Phi(z)\). If \(t/d\to\kappa>\gamma\), it converges to zero, and if \(t/d\to\kappa<\gamma\), to one. If one samples uniformly among full-row-rank matrices instead, the same conclusions hold whenever \(t\le(\gamma+\epsilon)d<d\), for a fixed sufficiently small positive \(\epsilon\); conditioning on full rank changes the law only exponentially little at these ranks.

In particular on the full interval \(N=2^d\), the fraction \(|B_d(H)|/N\) in the Gaussian window converges to \(2(1-\Phi(z))\). This gives the exact transition at the Green target \(N/10\) for typical random linear colorings: the boundary normal quantile is \(z=\Phi^{-1}(0.95)\). We do not claim a probability of exactly one half at equality of this limiting threshold, which would require a finer analysis.

**Theorem 2 (improved existence).** There is an absolute constant \(C>0\) such that for every sufficiently large \(N\) a partition of \([N]\) into
\[
 k(N)\le N^\gamma\exp(C\sqrt{\log N})
\tag{3}
\]
nonempty parts satisfies \(|S|<N/10\). For every fixed \(\epsilon>0\), one can instead take \(k=\lceil N^{\gamma+\epsilon}\rceil\) exactly, provided \(\gamma+\epsilon<1\), and even achieve \(|S|=o(N)\). A standalone exact rational certificate below proves
\[
 0.57159<\gamma<0.57163<23/40. \tag{4}
\]
Consequently every fixed exponent at least \(0.57163\) and less than one works for these upper constructions, in particular improving the prior exponent \(0.575\). Equation (3) is stronger than just a small fixed numerical improvement.

The result does not determine the unrestricted optimum in Green's problem. Nor does the low-rank half of (2) rule out a specially selected linear map, rather than a uniform random linear map, with better behavior.

## 2. Carry multiplicities are exactly XOR multiplicities

Fix a binary output sum \(s\in\{0,\ldots,2^{d+1}-1\}\). Let
\[
 h_d(s)=\#\left\{(u_0,\ldots,u_{d-1})\in\{0,1,2\}^d:
                   \sum_{i=0}^{d-1}u_i2^i=s\right\}.
\tag{5}
\]
Each vector \(u\) is the digitwise sum, before carrying, of two binary words. Conversely every such \(u\) is realizable as a digitwise sum: for \(u_i=0\) both bits are zero, for \(u_i=2\) both are one, and for \(u_i=1\) either bit may be the one. The XOR word \(c\) of the summands is the bit mask of the positions \(u_i=1\).

The map from the representations in (5) to XOR masks is injective for fixed \(s\). Indeed, treating \(c\) as its integer binary value,
\[
 s=c+2e,\qquad e=\sum_{\{i:u_i=2\}}2^i.
\]
Thus \(s,c\) determine \(e\), hence determine all digits \(u_i\). It is surjective onto the possible XOR masks by the preceding realization. A zero mask is precisely an equal-summand representation, present once if \(s\) is even and \(0\le s/2<2^d\). The largest impossible sum \(2^{d+1}-1\) is odd, so in our full output range this condition is simply \(s\) even. Consequently the number of distinct admissible nonzero XOR masks is
\[
 m_d(s)=h_d(s)-{\bf1}_{\{s\ {\rm even}\}}. \tag{6}
\]
In particular \(s\in B_d(H)\) if and only if the kernel of \(H\) contains at least one mask in this set. This uses distinct summands, not all ordinary same-color sums.

Let \(X_s\) count the number of these nonzero masks in the kernel. For every nonzero mask its kernel-membership probability is \(2^{-t}\). For distinct nonzero masks the two membership events are independent: over \(\mathbb F_2\) the two masks are linearly independent, so for each random row their two dot products are independent fair bits. With \(\mu=m_d(s)2^{-t}\), it follows that
\[
 \mathbb E X_s=\mu,\qquad
 \operatorname{Var}X_s=m_d(s)2^{-t}(1-2^{-t})\le\mu .
\]
The union bound and the Cauchy–Schwarz lower bound on the probability of a positive nonnegative random variable give
\[
 \frac{\mu}{1+\mu}\le
       \mathbb P_H(s\in B_d(H))
       \le\min(1,\mu)  \quad(\mu\ge0). \tag{7}
\]
For \(\mu=0\) both sides are zero. No independence between events at different sums is needed.

This exact two-sided replacement of the one-sided fractional moment is the main new link to the Stern distribution.

## 3. Transfer of the prior Stern central limit theorem

For \(s\) in the full output range, read its first \(d\) bits from the least significant end. The pair \((a,b)\) counts ways of producing the output prefix with carry equal to zero or one. Initially \((a,b)=(1,0)\). Each output bit acts by
\[
 T_0(a,b)=(a,a+b),\qquad
 T_1(a,b)=(a+b,b). \tag{8}
\]
For example a zero output bit may arise from incoming carry zero with raw digit zero or two, or from incoming carry one with raw digit one; the first option with raw digit zero gives outgoing zero, while the other options give outgoing one. The one-bit rule follows by the same enumeration. At the end the highest bit of \(s\) chooses the corresponding component \(a\) or \(b\). This is exactly the Kitamura carry recursion [4].

Take \(s\) uniformly in its entire \(2^{d+1}\)-element range. Its \(d\) lower bits are iid fair bits and its highest bit is independently fair. The initial state \((1,0)\) is unchanged by \(T_1\); its first \(T_0\) changes it to \((1,1)\). Let \(J\) be the position of that first zero bit, with \(\mathbb P(J=j)=2^{-j}\) for \(1\le j\le d\), and the exceptional no-zero event of probability \(2^{-d}\).

Conditionally on \(J=j\le d\), the remaining \(d-j\) transformations are iid fair \(T_0,T_1\) applied to \((1,1)\). The two components have the same distribution by the symmetry interchanging the two transformations and their components. The actual Eq. (2.1) of [5] identifies one component of the analogous random product of the two shear matrices with a uniform value of the Stern sequence on the dyadic row \([2^r,2^{r+1})\) for \(r=d-j\). The conventions on product order and component order do not affect the distribution: the independent bit word is invariant under reversal and swapping the two bit symbols. Equivalently this is their description as a length-\(r\) random walk in the Calkin–Wilf tree. Since the carry-selected final component is independently fair, conditionally on \(J=j\) the law of \(h_d(s)\) is exactly the law of this Stern row value \(S_r\). All row values are positive; the exceptional no-zero event may produce either zero or one.

Theorem 1.1 of [5] gives constants \(\alpha,\sigma>0\) for which
\[
 \mathbb P\left\{\frac{\log S_r-\alpha r}{\sigma\sqrt r}\le z\right\}
 =\Phi(z)+O\left(\frac{(1+z^2)e^{-z^2/2}}{\sqrt r}\right)
 \quad\text{when } |z|=O(r^{1/6}). \tag{9}
\]
In particular the Kolmogorov error is \(O(r^{-1/2})\) uniformly in all real \(z\): within \(|z|\le r^{1/6}\) the displayed ratio is bounded, and outside that interval monotonicity and the values at its two endpoints give the same error, with even smaller Gaussian tails.

We now obtain a quantitative law for the output counts. For \(j\le d/2\), set \(r=d-j\). The standardized variable at length \(d\), conditional on \(J=j\), is
\[
 \frac{\log h_d(s)-\alpha d}{\sigma\sqrt d}
   = \sqrt{r/d}\ \frac{\log S_r-\alpha r}{\sigma\sqrt r}
      -\frac{\alpha j}{\sigma\sqrt d}.
\]
Comparison with a standard normal therefore costs \(O(d^{-1/2}+j/\sqrt d+j/d)\) uniformly at every real CDF argument. Indeed the first term is (9), the shift error is bounded by the maximum normal density times \(O(j/\sqrt d)\), and the dilation error is \(O(j/d)\), using \(\sup_z |z|\phi(z)<\infty\) and \(\sqrt{r/d}\in[1/\sqrt2,1]\). Here \(\phi\) denotes the standard normal density. The probability of \(j>d/2\) or no zero is \(O(2^{-d/2})\), and \(\sum_j j2^{-j}=2\). Averaging proves
\[
 \sup_z\left|
 \mathbb P_s\left\{\frac{\log_2 h_d(s)-\gamma d}{\varsigma\sqrt d}\le z\right\}
 -\Phi(z)\right|=O(d^{-1/2}), \tag{10}
\]
with \(\log_2 0=-\infty\) on the rare zero-count event.

The same holds with \(m_d(s)\) in place of \(h_d(s)\). When \(h_d(s)\ge2\), (6) changes its base-two logarithm by at most one. When \(h_d(s)\le1\), its event probability is \(O(d^{-1/2})\) by (10) evaluated at the corresponding far-left normal argument. The normal CDF change under a raw logarithm shift of one is \(O(d^{-1/2})\). Thus, writing
\[
 V_d(s)=\log_2 m_d(s),\quad\text{with }\log_2 0=-\infty,
\]
we have
\[
 \sup_z\left|\mathbb P_s\{V_d(s)\le\gamma d+z\varsigma\sqrt d\}
              -\Phi(z)\right|=O(d^{-1/2}). \tag{11}
\]
In particular every interval of length one with finite real endpoints has probability \(O(d^{-1/2})\) under \(V_d\), uniformly in its position. This follows by subtracting its endpoint CDFs; atoms at endpoints are also \(O(d^{-1/2})\) by continuity of the normal comparison.

## 4. Sharp Gaussian window in mean absolute error

Let \(I_t(s)={\bf1}_{\{V_d(s)>t\}}\). The hash collision event behaves nearly deterministically outside a transition band of constant raw logarithmic width. From (7),
\[
 \mathbb E_H|{\bf1}_{\{s\in B_d(H)\}}-I_t(s)|
 \le 2^{-|V_d(s)-t|}
 \quad\text{if }m_d(s)>0. \tag{12}
\]
For \(V_d(s)\le t\) use the upper bound \(\mu=2^{V_d(s)-t}\). For \(V_d(s)>t\) use \(1-\mu/(1+\mu)\le1/\mu\). At equality the displayed bound one is valid, and when \(m_d(s)=0\) the error is exactly zero.

Average (12) over the uniform \(s\). Partition the finite real values of \(V_d(s)\) into intervals of length one to either side of \(t\). By (11) each interval has probability \(O(d^{-1/2})\), and the bound in (12) is at most a geometric factor \(2^{-k}\) in the \(k\)-th such band. Both infinite sums converge. Therefore
\[
 \mathbb E_H\left|R_d(H)-\mathbb P_s(V_d(s)>t)\right|
 \le \mathbb E_{s,H}|{\bf1}_{\{s\in B_d(H)\}}-I_t(s)|
 =O(d^{-1/2})
\]
uniformly in \(t\). A final application of (11) is exactly (2). Thus the conclusion is in mean absolute error of the random density itself, not merely an expectation of that density; it does not depend on unproved concentration or independence across sums.

For the full-row-rank statement, a uniformly chosen \(t\)-by-\(d\) matrix fails full row rank only if some nonzero row-combination vanishes. The union bound gives probability at most \((2^t-1)2^{-d}\), which is exponentially small at all stated ranks. Conditioning on an event of probability \(1-o(d^{-1/2})\) changes the expected absolute error of any bounded statistic by \(o(d^{-1/2})\). This completes Theorem 1.

## 5. Rigorous numerical interval for the threshold exponent

The following elementary certification of the mean exponent is included so that the numerical improvement over 23/40 does not rely on the approximate digits quoted by [5]. We use their identification of \(\alpha\) with the shear-product growth rate, also an immediate consequence of (9) and the mean-value estimate (1.3) of that paper.

Start the recurrence (8) from \((1,1)\), and write \(r=a/(a+b)\in[0,1]\). One step replaces \(r\) by one of
\[
 f_0(r)=\frac{r}{1+r},\qquad f_1(r)=\frac1{2-r},
\]
and multiplies the sum \(a+b\) by \(1+r\) or \(2-r\), respectively. Let
\[
 g(r)=\frac12\log((1+r)(2-r))
     =\frac12\log2+\frac12\log(1+r(1-r)/2). \tag{13}
\]
It is the expected one-step natural logarithmic growth, and is Lipschitz with constant \(1/4\), by differentiating on \([0,1]\).

For a common fair bit \(b\),
\[
 \mathbb E_b |f_b(x)-f_b(y)|
 \le\frac58|x-y| \quad(x,y\in[0,1]).
\tag{14}
\]
To prove this, assume \(x\le y\), use monotonicity, and integrate the average derivatives \(\tfrac12((1+r)^{-2}+(2-r)^{-2})\) between \(x,y\). This average is convex on \([0,1]\), with endpoint maximum \(5/8\). Iteration gives the same contraction to the corresponding power. There is a unique invariant probability measure on \([0,1]\): existence follows from compactness and continuity of the averaged transition, by averaging successive state laws; uniqueness follows from (14) by coupling any two initial laws and testing bounded Lipschitz functions. Let \(\pi\) be this measure. Since \(|1/2-r|\le1/2\) for every state, common-bit coupling from initial state \(1/2\) and a \(\pi\)-distributed state yields
\[
 \left|\mathbb E g(r_L)-\int g\,d\pi\right|
 \le\frac18(5/8)^L. \tag{15}
\]
Here \(r_L\) denotes the ratio after \(L\) fair transformations.

The growth constant \(\int g\,d\pi\) equals \(\alpha\) from [5]. Indeed the expected logarithm of the sum after \(d\) transformations, divided by \(d\), tends to \(\int g\,d\pi\) by the telescoping sum of one-step expected increments and (15). The components of the positive integer pair starting from \((1,1)\) have ratio of larger to smaller at most \(d+1\): adding the smaller to the larger increases that ratio by one, and adding the larger to the smaller makes the new ratio at most two. Thus the log of the sum differs from that of either component by at most \(\log(d+2)\). Equation (2.1) and the mean statement of [5, Theorem 1.1] therefore give the same rate \(\alpha\).

Take \(L=20\). Enumerate all \(2^{20}\) bit words, obtaining positive integer pairs \((a,b)\) by (8). Put
\[
 u=\frac{ab}{2(a+b)^2}\in(0,1/8].
\]
Using the alternating finite series for \(\log(1+u)\), its sum through term eight is a lower bound and its sum through term seven an upper bound. At a fixed scale \(10^{12}\), rounding each rational term outwards with integer division gives an exact certified enclosure for the word average \(M=\mathbb E\log(1+u)\):
\[
 \frac{99277948437}{10^{12}}
       \le M\le\frac{99277951575}{10^{12}}.
\tag{16}
\]
The same integer scale, using \(\log2=2\operatorname{arctanh}(1/3)\) with its first sixteen terms and a geometric bound on the remaining positive series, certifies
\[
 \frac{693147180553}{10^{12}}
    \le\log2\le\frac{693147180570}{10^{12}}.
\tag{17}
\]
By (13) and (15),
\[
 \frac12+\frac{M/2-(1/8)(5/8)^{20}}{\log2}
 \le \gamma
 \le\frac12+\frac{M/2+(1/8)(5/8)^{20}}{\log2}.
\]
The lower numerator is positive with the certified endpoint of (16). Substitution of the lower and upper rational endpoints of (16),(17), with the appropriate denominator direction, gives exactly (4). No random sampling is part of this numerical proof.

A standalone integer-arithmetic certificate accompanies the manuscript. It enumerates the \(1,048,576\) words recursively; for each word all logarithmic bounds use rational numerators and denominators represented by arbitrary-precision integers, with outward integer division. The final inequality comparisons are cross-multiplied integers. Its replay also checks independently the exact XOR/carry count (6),(8) on all ordered binary pairs for dimensions 1 through 8, namely 87,380 ordered pairs and 1,020 output sums. All checks passed.

## 6. Interval upper bound and significance

For an arbitrary \(N\), let \(d=\lceil\log_2 N\rceil\), so \(2^{d-1}<N\le2^d\) for \(N>1\). Choose a fixed \(z\) large enough that \(1-\Phi(z)<1/80\) and take
\[
 t=\lceil\gamma d+z\varsigma\sqrt d\rceil.
\]
By (2), for sufficiently large \(d\) the expected density \(R_d(H)\) is less than \(1/40\). Some \(H\) has density below \(1/40\), giving
\[
 |B_d(H)|<2^{d+1}/40<N/10 .
\]
Restrict the coloring to the first \(N\) integers in its zero-based representation and, if desired, shift them up by one to obtain \([N]\). The restriction cannot create new same-color pairs, and the shift translates all pair sums by two, preserving their number. The number of nonempty colors is at most \(2^t\), which is bounded by \(N^\gamma\exp(C\sqrt{\log N})\) for some absolute \(C\). This proves (3).

For a fixed \(0<\epsilon<1-\gamma\), instead take \(t=\lceil(\gamma+\epsilon/2)d\rceil\). Theorem 1 shows mean density tending to zero, so a suitable \(H\) has \(o(2^d)=o(N)\) monochromatic sums after restriction. For all sufficiently large \(N\), \(2^t\le N^{\gamma+\epsilon}\le N\). If the actual number of nonempty colors is smaller than \(\lceil N^{\gamma+\epsilon}\rceil\), split existing parts until equality. Refinement cannot create monochromatic pairs. The conclusion follows. In particular the strictly certified upper endpoint 0.57163 is itself a permissible fixed exponent.

For clarity, the lower-rank half of Theorem 1 describes the failure of the **random-linear strategy** below its threshold: almost all possible sums are then generated. It is not a universal lower bound on the number of colors needed by other constructions, even by exceptional deterministic linear maps. The original general Green25 question remains open.

## References and verification scope

[1] B. Green, *100 Open Problems*, January 2026 revision, Problem 25, printed p. 15. Direct author PDF https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf . Actual restricted-sum symbol and N/10 threshold checked visually.

[2] P. Erdős, A. Sárközy, V. T. Sós, *On a conjecture of Roth and some related problems I*, in Irregularities of Partitions, 1989, pp. 47–58, DOI 10.1007/978-3-642-61324-1_4. Historical original restricted monochromatic-sum question and quantitative results explicitly credited.

[3] J. Xie and D. Huang, *A lower bound for monochromatic sums in Green's Problem 25*, 2026, primary formalization record https://palomar-registry.org/entry?id=PALOMAR-2026-12-03-000005&version=1 . It imports a quantitative Roth bound for the substantially stronger recent guaranteed-sums regime. We do not address that unrestricted lower-bound direction.

[4] K. Kitamura, *A Lean proof of an improved upper bound for Green's Open Problem 25*, 2026, primary repository https://github.com/KitaKen1/green-25-upper-bound . Actual README's mathematical explanation and source links record the binary linear coloring, carry recursion, fractional moment method and exponent 23/40. We explicitly use that antecedent and replace its moment upper bound with a two-sided occupancy calculation.

[5] S. Bettin, S. Drappeau, L. Spiegelhofer, *Statistical distribution of the Stern sequence*, Commentarii Mathematici Helvetici 94 (2019), 241–271, DOI 10.4171/CMH/460. Direct author preprint https://drappeau.perso.math.cnrs.fr/documents/distrib.pdf , Theorem 1.1, Eq. (1.2), Eq. (1.3), Eq. (2.1), and Theorem 2.1(iv). This paper establishes the logarithmic normal law, its quantitative error, the constants and their shear Lyapunov interpretation. We credit all of these probabilistic antecedents; our contribution is their exact transfer to random-linear monochromatic sums via injective XOR masks and pairwise-independent hashing, with the full density window.

Current exact Green25, Kitamura, Stern/random-linear threshold and Gaussian-window searches located the above antecedents but no matching exact method-window theorem. Independent raw WRS 14,045 and AIRR 5,212 records and the existing own-tree snapshot 86,168 paths gave no exact match. The attached exact finite arithmetic script independently certifies the numerical comparison and carry/XOR diagnostics. Independent proof and final release gate pending.
