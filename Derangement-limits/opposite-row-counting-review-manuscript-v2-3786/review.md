---
title: "Counting unmarked permutations in opposite-sign two-row grids"
subtitle: "Exact cut identities, error growth and Gaussian cell counts"
date: "18 December 2026"
geometry: "margin=0.84in"
fontsize: 11pt
documentclass: article
colorlinks: true
linkcolor: NavyBlue
urlcolor: NavyBlue
abstract: |
  Opposite-sign two-row monotone grids admit an exact positional-cut ledger and a sharp distinct-count asymptotic. With arbitrary positive cell weights, canonical counts satisfy a lattice local Gaussian law and the Gaussian fluctuation is independent of limiting gridding multiplicity. We also give a linear-time exact spectral formula for the exponential positional discrepancy and leading constants for every placement of a single bottom leaf and for separated leaves, even at equal error rates. These results complement exact distinct D-finiteness.
toc: true
toc-depth: 1
numbersections: true
header-includes:
  - \usepackage[dvipsnames]{xcolor}
  - \usepackage{microtype}
  - \usepackage{booktabs}
  - \usepackage{tikz}
---

**Review draft, revision 2.** This manuscript collects independently internally audited statements. It has not been externally reviewed or submitted.

# Introduction

A monotone grid describes a permutation by cutting its plot into rectangles and requiring each cell to be increasing, decreasing, or empty. Marking the cuts makes many enumeration problems straightforward. Forgetting them can change both exact counts and limiting probabilities. This manuscript treats two-row grids whose top cells all decrease and bottom cells all increase, allowing arbitrary blanks. The reverse convention follows by symmetry.

For each fixed connected template there is an exact count of positional cuts after forgetting the height, and this count estimates the unmarked count to exponentially small relative error. The resulting leading correction to the marked count is \(1-s/g\), where \(s\) is the number of shared columns and \(g\) depends on only the three column-type counts. Arbitrary positive cell weights give a canonical weighted law, a lattice local central limit theorem with an explicit covariance determinant, and a limiting multiplicity independent of Gaussian fluctuations. The exact distinct generating function is D-finite even though the finite counts need not be preserved by rearranging columns.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=1.25cm,y=0.8cm,line width=.65pt]
\foreach \x/\b in {0/3,4/2} {
 \draw[gray] (\x,0) rectangle ++(3,2);
 \draw[gray] (\x,1)--++(3,0);
 \draw[gray] (\x+1,0)--++(0,2);
 \draw[gray] (\x+2,0)--++(0,2);
 \foreach \j in {0,1,2} {\draw[RoyalBlue] (\x+\j+.23,.2)--++(.54,.60);}
 \foreach \j in {0,1,2} {\ifnum\numexpr\j+1\relax=\b\relax
  \else \draw[BrickRed] (\x+\j+.23,1.8)--++(.54,-.60);\fi}
}
\node at (1.5,-.4) {shared, shared, bottom-only};
\node at (5.5,-.4) {shared, bottom-only, shared};
\end{tikzpicture}
\caption{The same three column types, in different order. At size seven both templates have 23,865 full marks and 12,391 positional marks, but they give 3,582 and 3,539 distinct permutations.}
\end{figure}

## Comparison with earlier work and counting units

[Alshammari and Bevan](https://dmtcs.episciences.org/en/articles/14018) established concentration and a limit shape for marked permutations of connected monotone grids, and determined the asymptotic correction for one-corner classes. The single-shared-column examples here overlap with those correction factors; our argument addresses simultaneous height moves in any number of shared columns in this opposite-row setting. [The two-by-two review manuscript](https://github.com/blakestone-x/math/blob/b9e0ea5361a27fdaee33cd84c766f8c3e2b7c28c/Derangement-limits/bevan-fully-occupied-two-by-two-review-3729/review.pdf) treats a different exact-enumeration problem. Sections below intentionally distinguish marked \(A_n\), positional \(P_n\), and distinct \(N_n\). Under weights, \(P_n\) and \(N_n\) use canonical marks; neither is a generic weighted sum over optional marks.

# Exact ledger and unweighted asymptotics

A marked permutation is a permutation together with all horizontal and vertical grid cuts, including cuts adjacent to empty cells. Fix a finite two-row monotone template: the bottom occupied cells increase, the top occupied cells decrease, and cells may be blank. Remove all-blank columns. Let \(u,v\) count the occupied top and bottom cells respectively, and \(s\ge1\) count the columns occupied in both rows. Write \(g>h\ge0\) for the eigenvalues of \(\begin{pmatrix}u&s\\s&v\end{pmatrix}\). For each \(n\), let \(A_n\) count marked permutations, \(P_n\) count permutations marked with positional cuts only, and \(N_n\) count unmarked permutations. Take \(A_0=1\). Then for \(n\ge1\),
\[
 P_n=A_n-sA_{n-1},\qquad
 0\le P_n-N_n=O(e^{-cn}A_n),\qquad
 N_n/A_n\longrightarrow 1-s/g,
\]
for some \(c>0\) depending on the fixed template. All templates with the same \(u,v,s\) have the same \(A_n,P_n\), and their \(N_n\) differ by at most an exponentially small relative error. They need not have identical \(N_n\). Simultaneous reversal of positions and column order gives the other row-sign convention.

Let \(\alpha=(s-1)/2\). The marked asymptotic is
\[
 A_n\sim C g^n n^{-\alpha},\qquad
 C=\frac{g}{g-h}s^{s/2}
    \left(\frac{g(g-h)}{4\pi s^2}\right)^\alpha,
\]
and the distinct asymptotic has prefactor \(C(1-s/g)\). Let \(G\) count all legal marks of a permutation, and let \(a_m=(s)_m/g^m\) with \((s)_m\) the falling factorial, zero for \(m>s\). For \(0\le m\le s\) the limiting probabilities of \(G=m+1\) are \((m+1)(a_m-2a_{m+1}+a_{m+2})\) under uniform marked sampling and \((a_m-2a_{m+1}+a_{m+2})/(1-s/g)\) under uniform distinct sampling.

## Exact ledger for forgetting height

At a fixed permutation and positional cuts, every point in a single-row column imposes a lower or upper rank bound on the height \(y\), the largest bottom-row rank. Each pair in a column in ascending positional and value order forbids putting both in the top, hence imposes \(y\ge\min\) of its ranks. A descent forbids both in the bottom and imposes \(y<\max\) of its ranks. So legal heights form an integer interval or are empty. Summing vertices minus adjacent edges of these intervals counts \(P_n\).

The edge from \(y\) to \(y+1\) changes only the point of rank \(y+1\). Its column must be shared, and the point must be last in that column: it is both the smallest top and the largest bottom point in its two assignments, and any point later in the column would violate monotonicity under one of the assignments. Delete it and standardize to get an arbitrary size-\((n-1)\) mark of height \(y\) and a specified shared column. Conversely insert the new rank \(y+1\) at the end of that column (even if empty), shifting the positional cuts at and after its right boundary. Both heights are admissible. This bijection gives precisely \(sA_{n-1}\) edges.

## Exponentially few underlying permutations have multiple positional vectors

Use the [bounded-height-diameter lemma of 3744](https://github.com/blakestone-x/math/blob/d643dfd7f67c3baed1a9a257660373522b61552d/Derangement-limits/opposite-uniform-two-row-distinct-dfinite-3744/theorem.md): any two legal heights differ by at most \(B=u+v-1\). The row-column graph is connected because \(s\ge1\). The proof of [Alshammari–Bevan Theorem 3.8 and Proposition 3.7](https://arxiv.org/html/2408.00607v4) gives a unique positive maximizing population vector and an exponential probability bound outside any fixed small neighbourhood of it. More explicitly, the multinomial bounds give a polynomial error factor for each type, the number of types is polynomial, and compactness gives a strict exponential rate gap off the neighbourhood; a nearest integer type to the interior optimum gives a lower bound at the optimal rate up to a polynomial factor.

Conditional on populations there are independent uniform multiset words for labels of columns in each row by value and for labels of rows in each column by position. This is a bijective encoding: match each occurrence to the appropriate occurrence of the cell in the other word, reversing the order for a decreasing cell. Choose a fixed small \(\delta>0\) so that the first and last \(\lfloor\delta n\rfloor\) ranks in each row are disjoint on the population event. Each of these windows has more than \(B\) entries of every occupied label, outside an exponentially small exceptional probability. For instance sampling without replacement has mean bounded below linearly, and exponential lower-tail decay by the hypergeometric bound (or by sequentially bounding at each draw the probability of a label miss before its \((B+1)\)-st occurrence and summing possible hit positions). Call such a mark typical. Every occupied cell also contains more than \(2B\) points.

Given a typical mark and any alternative, delete the points between their heights, at most \(B\). The row assignments on survivors now agree. At each original positional boundary, moving the first survivor of the right column left fails, as does moving the last survivor of the left column right. A blank receiving cell blocks immediately. Otherwise in the relevant row the first survivor lies at its leading rank extreme and the last survivor lies at its trailing rank extreme in disjoint windows (top read in decreasing order). Thus appending the donor's leading point after the receiving column's trailing point, or prepending its trailing point before the receiving column's leading point, causes a forbidden pair.

For a fixed row classification the legal positional segments in each prescribed column have a hereditary property under taking subsegments. Left-to-right maximal-prefix greedy recovers the inherited cuts by the no-extension property and produces coordinatewise maximal cuts: by induction, if any alternative extends the next right cut beyond the greedy cut, its segment contains the suffix from the greedy left cut through that extension. The right-to-left argument gives coordinatewise minimal cuts. Hence every survivor remains in its original column. A deleted point to be switched is in the last \(B\) ranks of its original row in positional order, so an old-row predecessor in its own original column survives. It cannot switch to an earlier column. If it moved later, it would precede that column's survivors. Its proposed new row there is either blank or has survivors; it exceeds all bottom survivors on a downward switch and is smaller than all top survivors on an upward switch, and either condition gives a forbidden pair in the new column. Consequently not even a switched point changes columns. Every permutation with two positional vectors therefore has no typical mark, and \(P_n-N_n\) is bounded by the total number of atypical marks.

## Marked series and sharp constant

Write
\[
 H_s(w)=\sum_{\ell\ge0}w^\ell
   \sum_{\ell_1+\dots+\ell_s=\ell}\binom{\ell}{\ell_1,\dots,\ell_s}^{\!2}.
\]
The multiset words above give factors \(e^x,e^y\) for single-row columns in the two row-population exponential series. A shared column contributes
\(e^{x+y}\sum_{j\ge0}(xy)^j/(j!)^2\): the coefficient of \(x^a y^b\) is \(\binom{a+b}{a}/(a!b!)\) by Vandermonde. Multiply all contributions and convert each coefficient at \(x^a y^b\) by \(a!b!\). Summing over total size gives
\[
 \sum_{n\ge0}A_n z^n
 =\frac{1}{(1-uz)(1-vz)}
 H_s\!\left(\frac{z^2}{(1-uz)(1-vz)}\right);
\]
for each \(\ell\) the two binomial series have factors \((1-uz)^{-\ell-1}\) and \((1-vz)^{-\ell-1}\).

For \(s\ge2\), \(H_s\) is the normalized \((s-1)\)-torus average of \([1-w|1+\sum e^{it_j}|^2]^{-1}\). After substitution the integrand for the \(z\)-series is the reciprocal of \(1-(u+v)z+(uv-|1+\sum e^{it_j}|^2)z^2\). Its larger reciprocal root \(g(t)\) peaks only at zero on the torus. The smaller root is \(h(t)\). Near zero the coefficient is \((g(t)^{n+1}-h(t)^{n+1})/(g(t)-h(t))\), with the smaller root exponentially negligible. Away from zero it is at most \((n+1)g(t)^n\), including coincident roots, since both are nonnegative. The quadratic drop of \(g(t)\) is
\(\frac{s^2}{g-h}t^\top (s^{-1}I-s^{-2}\mathbf1\mathbf1^\top)t\),
with matrix determinant \(s^{-s}\). Gaussian integration of \(g(t)^n\), with amplitude \(g/(g-h)\) and torus measure \((2\pi)^{1-s}dt\), yields \(C\). If \(s=1\) the reciprocal quadratic already yields \(C=g/(g-h)\). Thus \(A_{n-1}/A_n\to 1/g\), as claimed. Removing all-blank columns preserves the result, and the fraction is strictly larger than \(1/2\) if any single-row column remains, since in that case \(g>2s\).

## Multiplicity of marks

For fixed \(i,j\ge0\), a typical mark allows an upward move by \(i\) and a downward move by \(j\) exactly if its \(i\) smallest top and \(j\) largest bottom points are in distinct shared columns whose terminal row is the requested one. Indeed two moved points of one row in the same column would have the wrong direction in their new row, and a terminal row cannot support a move in both directions. If the distinct terminal conditions hold, each move is possible; by the interval property they need not be performed simultaneously.

Let \(p,q\) be the unit positive left and right singular vectors of the incidence matrix of occupied cells, with singular value \(\sqrt g\). The limiting proportion in an occupied cell is \(p_r q_c/\sqrt g\), by Alshammari–Bevan Proposition 3.7; the row total is \(p_r^2\). Each fixed rank request in row \(r\) therefore sees shared column \(c\) with limiting probability \(q_c/(\sqrt g p_r)\); for any fixed number of requests the row word samples tend to independent draws. Independently the column terminal probability in that column is \(p_r/(p_{\rm top}+p_{\rm bottom})\). Since \(q_c=(p_{\rm top}+p_{\rm bottom})/\sqrt g\) on a shared column, summing over distinct shared columns gives joint limiting tail \(a_{i+j}\). Mixed differencing and summing the \(m+1\) cases with \(i+j=m\) gives the marked mass. Marked sampling is size biased by \(G\), so division by \((m+1)(1-s/g)\) gives the distinct mass.

## Scope and related work

The filled result is [3747](https://github.com/blakestone-x/math/blob/4401a149708a529b7fa66fe17f473d22213e4f4c/Derangement-limits/repeated-chevron-half-multiplicity-3747/theorem.md). The marked five-cell series in [3734](https://github.com/blakestone-x/math/blob/b53b29f425bac12249df1e95dbd013e4edc3ecd6/Derangement-limits/five-cell-exterior-leaf-exact-enumeration-3734/theorem.md) is included at \(u=2,v=3,s=2\). The single-shared-column correction factors overlap with the appropriate one-corner cases in [Alshammari–Bevan, §4](https://arxiv.org/html/2408.00607v4#S4). We do not claim priority or cover disconnected templates or arbitrary mixed signs. Exact finite verification finds that the templates shared/shared/bottom-only and shared/bottom-only/shared have the same \(A_7=23865\) and \(P_7=12391\), but \(N_7=3582\) and \(3539\) respectively.


# Weighted counts and the lattice Gaussian law

Use the scope and conventions of [3758](https://github.com/blakestone-x/math/blob/cfc7efc74af24c1e842448e80b601df81016574d/Derangement-limits/opposite-rows-blank-spectral-ledger-3758/theorem.md): top occupied cells decreasing, bottom occupied cells increasing, at least one shared column, all-blank columns removed. Give each occupied cell a fixed positive multiplier \(w_{rc}\). Write \(a_j\) and \(b_j\) for the top and bottom weights of shared column \(j\), and let \(U,V\) sum all top and bottom weights. For shared columns \(j=1,\dots,s\), put \(c_j=\sqrt{a_jb_j}\), \(\sigma=\sum_j c_j\), and \(Q=\sum_j b_j\). Let \(g>h\ge0\) be the two eigenvalues of \(\begin{pmatrix}U&\sigma\\\sigma&V\end{pmatrix}\). Put \(\alpha=(s-1)/2\) and \(\Delta=\sigma^{s-2}\prod_j c_j\), which equals \(1\) when \(s=1\). Define the weight of a mark as the product of its cell multipliers over points.

A_n(w) sums the weights over all marked permutations. P_n(w) sums the weights of the minimum-height mark for each positional cut vector of each permutation. N_n(w) sums the weights of one canonical mark per permutation, choosing first minimum height over all marks and then lexicographically smallest positional cut vector. Then
- \(P_n(w)=A_n(w)-Q A_{n-1}(w)\) exactly, for \(n\ge1\);
- \(0\le P_n(w)-N_n(w)=O(e^{-cn}A_n(w))\), locally uniformly in positive \(w\);
- \(A_n(w)\sim C(w)g^n n^{-\alpha}\) locally uniformly, with \(C(w)=\frac{g}{g-h}(g(g-h)/(4\pi))^\alpha/\sqrt{\Delta}\). Thus \(N_n(w)\sim C(w)(1-Q/g)g^n n^{-\alpha}\).

In particular let X count the cells of the canonical gridding of a uniformly chosen unmarked permutation, and take d to be the number of occupied cells. With \(L(\theta)=\log g(w_{rc}=e^{\theta_{rc}})\), \(\mu=\nabla L(0)\), and \(\Sigma=\nabla^2 L(0)\),
\[
 \frac{X-n\mu}{\sqrt n}\Rightarrow \mathcal N(0,\Sigma).
\]
The all-ones direction is the only null direction of \(\Sigma\). The same CLT holds under any positive fixed weighted canonical law, taking gradient/Hessian at log w. Cell count proportions are \(\mu_{rc}=B_{rc}p_rq_c/\sqrt g\), where \(B_{rc}=\sqrt{w_{rc}}\) on occupied cells and is zero otherwise, and \(p,q\) are its positive unit top singular vectors. On the fixed count hyperplane this is a genuinely nondegenerate multivariate law.

Under this same canonical weighted law, let G be the full gridding multiplicity of the permutation. For \(i,j\ge0\), let \(T_{i,j}\) be \(g^{-i-j}\) times the sum over injective choices of \(i+j\) shared columns of the product of their top weights for the first i ordered requests and bottom weights for the last j. The limiting tail of G is
\[
  \Pr(G\ge i+1)\longrightarrow
  \frac{T_{i,0}-T_{i,1}}{1-Q/g}.
\]
G is asymptotically independent of the centered Gaussian cell-count vector. This is an exact formula for the limiting tilted law, not an identity of unweighted versus weighted multiplicity when the weights are different.

## Weighted insertion and tilted typicality

By 3758 the height slice of a fixed positional vector is an integer interval or empty. Subtract from all marks every non-minimal member of its interval. A non-minimal member is the upper endpoint of exactly one adjacent-height edge. Deleting the switched point in that edge leaves any size-(n−1) mark plus a specified shared column, and its weight in the upper endpoint is precisely the bottom-cell weight of that column. Thus the weighted subtraction is Q A_(n−1)(w). Canonical global minimum is one of the remaining positional minima, so P_n−N_n is nonnegative and supported on permutations with multiple positional vectors.

For a type \(\gamma\) (normalized cell populations), the row and column multinomial word systems give the exponential rate
\(F(\gamma)=H(C\mid R)+H(R\mid C)+\sum_{rc}\gamma_{rc}\log w_{rc}\).
Define row transitions \(K_{rc}=B_{rc}q_c/(\sqrt g\,p_r)\) and column transitions \(J_{cr}=B_{rc}p_r/(\sqrt g\,q_c)\), which each sum to one in the conditioning index and satisfy \(K_{rc}J_{cr}=w_{rc}/g\). Consequently
\[
 F(\gamma)=\log g-\sum_r\gamma_r D(\gamma_{C|r}\Vert K_{r\cdot})-\sum_c\gamma_c D(\gamma_{R|c}\Vert J_{c\cdot}).
\]
Use the convention that empty marginal terms vanish. Equality forces all nonzero row and column masses to propagate across every occupied incident cell, by strict positivity of K and J. Since the graph is connected, equality then enforces the unique \(\gamma\)_rc = p_r B_rc q_c/\(\surd\)g, as follows by equating \(\gamma\)_r K_rc to \(\gamma\)_c J_cr and walking connected paths; normalization fixes the common ratio. For w in a compact neighbourhood of any positive fixed vector, \(\Gamma\) is interior uniformly, and continuity+compactness give a uniform rate gap outside any fixed small neighbourhood of \(\Gamma\). The multinomial entropy bounds, polynomial number of types and rounding \(\Gamma\) to a nearest type give a uniform exponential probability bound. Conditional words are still independent uniform multiset words since the weight is constant given type. The endpoint-richness event of 3758 then has exponentially small complement, locally uniformly, by the same without-replacement estimate. Its geometric pinning proof is independent of weights. Every mark of a permutation with two positional vectors is thus atypical; summing weights of those positional minima is bounded by the weighted total of atypical marks. This proves the nonnegative error claim.

## Weighted series and saddle

Use formal variables \(x,y\) for the top and bottom population. A shared column contributes
\(\exp(a_jx+b_jy)\sum_{r\ge0}[(a_jb_j)xy]^r/(r!)^2\); a single-row column contributes only its exponential. Multiply and extract \(x^a y^b\), then multiply by \(a!b!\). Thus the marked ordinary series is
\[
 \frac{1}{(1-Uz)(1-Vz)}
 H\!\left(\frac{z^2}{(1-Uz)(1-Vz)}\right),\quad
 H(t)=\sum_{\ell\ge0}t^\ell\sum_{\sum r_j=\ell}\binom{\ell}{r_1,\ldots,r_s}^{\!2}\prod c_j^{2r_j}.
\]
On the (s−1)-torus H is the average of 1/[1−t |c_s+\(\Sigma\)_(j<s)c_j exp(i\(\phi\)_j)|²]. The larger reciprocal root of the substituted denominator peaks uniquely at \(\phi\)=0 and the smaller root is negligible there. Away from zero the complete coefficient is bounded by (n+1) times the larger root to the nth power; the roots are nonnegative by UV\(\ge\)\(\sigma\)². The quadratic loss of the squared modulus is \(\phi ^T D \phi \) with \(D=\sigma\,\mathrm{diag}(c_1,\ldots,c_{s-1})- (c_i c_j)_{i,j<s}\). The determinant lemma gives det D = \(\sigma\)^(s−2)\(\prod\) c_j. Root derivative with respect to the squared modulus is 1/(g−h); integrating the Gaussian gives C(w). For s=1 use the exact reciprocal quadratic. Each estimate is locally uniform by strict positivity, compactness, and continuity of the saddle parameters, which also keeps D uniformly positive definite near each fixed weight vector. Since g>V\(\ge\)Q, the leading unmarked constant is positive.

## CLT and covariance

The canonical weighted moment generating function is \(N_n(w\exp(t/\sqrt n))/N_n(w)\). Uniform asymptotics and Taylor expansion of the smooth L show that after centering at n\(\nabla\)L(log w) it tends to exp(t^T \(\Sigma\) t/2) for every real t; the usual mgf convergence theorem or scalar projections give the stated CLT. Perron differentiation gives \(\nabla\)L=\(\Gamma\). To check covariance precisely, fix p to be the positive unit Perron vector at the base point. The Rayleigh quotient B(\(\theta\))B(\(\theta\))^T tested with this fixed p is
\[
 R(\theta)=\sum_{rc}p_r^2e^{\theta_{rc}}
 +2p_{\rm top}p_{\rm bottom}\sum_{j\ \mathrm{shared}}e^{(\theta_{{\rm top},j}+\theta_{{\rm bottom},j})/2}.
\]
The function L−log R is nonnegative and vanishes at the base point, so its Hessian there is positive semidefinite. The Hessian of log R is the covariance of the exponent vectors in this finite positive exponential sum. Each standard basis vector has positive mass, so its only possible null direction is along the all-ones vector, which is exactly null because all exponents have total degree one. Global scaling also shows L has linear change in this direction and the CLT is transverse to it.

## Multiplicity and independence

At a typical weighted random mark, the fixed upward and downward requests occupy distinct shared columns and each must be terminal in the original row, as in the unweighted theorem. Conditioning on types close to \(\Gamma\), the finite row requests become independent samples with proportions \(\Gamma_{rc}/\Gamma_r\); terminal probabilities in distinct columns tend independently to \(\Gamma_{rc}/\Gamma_c\). Their product is \(\Gamma_{rc}^2/(\Gamma_r\Gamma_c)=w_{rc}/g\). Hence the joint tails tend to \(T_{i,j}\), locally uniformly in the positive weights. A typical mark is canonical precisely when no downward move is possible. Combining this with at least \(i\) upward moves gives tilted marked probability tending to \(T_{i,0}-T_{i,1}\). Canonical selection alone has limiting probability \(1-Q/g\). Atypical contributions are exponentially small. Multiplying the centered moment generating function by the tail probability under the \(e^{t/\sqrt n}\) tilt proves joint convergence to the product law. Its multiplicity support is contained in \(\{1,\ldots,s+1\}\). At \(w=1\), \(T_{i,j}=(s)_{i+j}/g^{i+j}\).

No novelty claim or arbitrary mixed signs. Population concentration and the unweighted marked maximum are consistent with [Alshammari–Bevan](https://arxiv.org/html/2408.00607v4), Prop. 3.7 and Theorem 3.8; their one-corner overlaps are credited as in 3758. The claim here adds the canonical weighted ledger, all fixed positive tilts and asymptotic independence of the canonical fluctuations from multiplicity.


## Stronger pointwise type counts and a joint local CLT

Let k_rc be a nonnegative integer cell-population vector of total n and let A(k), P(k), N(k) count marked, positional-minimum, and canonical griddings of this exact type. Let k_r and k_c be its row/column sums. With a vanished-row/column term interpreted as zero, the following finite identities and uniform relative approximation hold:
\[
 A(k)=\frac{\prod_r k_r!\prod_c k_c!}{\prod_{rc} k_{rc}!^2},\qquad
 \frac{P(k)}{A(k)}
 =1-\sum_{c\ \mathrm{shared}}\frac{k_{{\rm bottom},c}^2}{k_{\rm bottom}k_c},\qquad
 0\le\frac{P(k)-N(k)}{A(k)}=O_\delta(e^{-c_\delta n})
\]
whenever each occupied k_rc\(\ge\)\(\delta\)n. The multinomial exact formula is the row/column multiset-word encoding. In the weighted ledger take the coefficient of \(\prod\)w_rc^{k_rc}; each shared-bottom subtraction is A(k−e_bottom,c), and its factorial ratio is stated. At this exact type, every cell has enough population and all type-conditioned endpoint windows fail exponentially rarely uniformly in k_rc\(\ge\)\(\delta\)n. The geometric pinning lemma shows that only such atypical marks can be excluded when going from positional minima to canonical marks. The main factor is uniformly strictly positive on the \(\delta\)-interior simplex: on each shared column \(k_{{\rm bottom},c}/k_c<1\), with uniform gap because the top cell holds at least \(\delta\)n points; also \(\sum_{\rm shared}k_{{\rm bottom},c}/k_{\rm bottom}\le1\).

There is a joint pointwise population/multiplicity formula. Set \(\gamma=k/n\), \(\rho_{rc}=\gamma_{rc}^2/(\gamma_r\gamma_c)\), and define \(T_{i,j}(\gamma)\) as the sum of products of \(\rho\) over injective shared-column choices for the i top and j bottom requests. For \(N_{\ge i+1}(k)\) counting only those canonical griddings whose permutation has at least i+1 legal marks,
\[
  \frac{N_{\ge i+1}(k)}{A(k)}
      =T_{i,0}(\gamma)-T_{i,1}(\gamma)+O_\delta(n^{-1}),
\]
uniformly on each \(\delta\)-interior and for fixed i. Indeed conditional fixed rank requests from the two row words have independent-draw approximation with total variation \(O_\delta(n^{-1})\), found by comparing sampling with replacement to sampling without replacement. Independently the relevant column terminal probabilities are their exact column proportions. Each requested row label and corresponding terminal row has product \(\rho\). Off the atypical set the canonical condition is no downward move, so subtracting one downward request gives the formula. The exceptional error is exponentially smaller than O(1/n). At i=0 the separate exact-ledger argument improves the error to exponential.

For completeness there is a genuine lattice local CLT for canonical cell counts, not just weak convergence. Fix any positive tilt w. Use the first d−1 occupied cell counts as free integer coordinates, the last determined by n, and write \(X'\) for this vector, \(\Gamma'\) for its limiting proportions. Let \(K\) be the negative Hessian of \(F\) in these affine simplex coordinates at \(\Gamma\). For every \(\eta<1/6\), uniformly at integer \(k'\) with \(\|k'-n\Gamma'\|=O(n^{1/2+\eta})\),
\[
 \Pr_w(X'=k')
 =\frac{\sqrt{\det K}}{(2\pi n)^{(d-1)/2}}
    \exp\!\left(-\tfrac{1}{2n}(k'-n\Gamma')^T K (k'-n\Gamma')\right)(1+o(1)).
\]
To check definiteness, in ambient tangent directions \(\sum v_{rc}=0\),
\[
 -D^2F(\Gamma)[v,v]
 =2\sum_{rc}\frac{v_{rc}^2}{\Gamma_{rc}}
  -\sum_r\frac{v_r^2}{\Gamma_r}
  -\sum_c\frac{v_c^2}{\Gamma_c}.
\]
Each row and column deficit is nonnegative by Cauchy–Schwarz. Equality requires \(v_{rc}/\Gamma_{rc}\) constant on each row and each column, hence constant throughout by connectedness and therefore zero by the tangent condition. Uniform Stirling in the \(\delta\)-interior shows the tilted marked type mass is \(e^{nF}(2\pi n)^{(2+m)/2-d}\) times smooth positive \(\sqrt{\prod_r\gamma_r\prod_c\gamma_c}/\prod_{rc}\gamma_{rc}\) times \(1+O_\delta(n^{-1})\), where m is the number of retained columns. Multiply by the pointwise positional factor just established. In the displayed window Taylor's cubic error in the exponent is \(O(n^{-1/2+3\eta})=o(1)\); outside a fixed neighbourhood strict entropy loss yields a uniform exponential bound, and inside it the negative quadratic controls the tails. The usual Gaussian lattice Riemann sum gives the normalizing constant (hence does not require any complex saddle assumptions). The covariance in free coordinates is \(K^{-1}\), equivalently the corresponding principal block of the Hessian of L, as may also be obtained by differentiating the stationarity equations. The same formula jointly with fixed multiplicity \(G\ge i+1\) has the multiplicative limiting tail factor from §4 when that factor is positive, and an additive \(o(1)\) in the prefactor otherwise.

The finite weighted ledger and independent marked series were checked on 175 nonconstant-weight size-template pairs (all 25 connected column-type sequences of width at most three and sizes zero through six). For all-shared width three at size six, top weights (3,4,5), bottom (5,4,3), the checked (A,P,N) is (65,284,588;25,245,100;3,145,465).


**Determinant identity.** With \(m\) retained columns and \(d=m+s\), put \(J=\sqrt{\prod_r\Gamma_r\prod_c\Gamma_c}/\prod_{rc}\Gamma_{rc}\). Summing the type asymptotic of marked populations directly gives marked prefactor \((2\pi)^{-\alpha}J/\sqrt{\det K}\): the Stirling power is \((2+m)/2-d\) and the Gaussian lattice sum contributes \((d-1)/2\), leaving \(-\alpha\). Comparison with the torus saddle of §2 therefore provides
\[
 \det K=J^2\Delta\left(\frac{g-h}{g}\right)^2
            \left(\frac{2}{g(g-h)}\right)^{s-1},
 \qquad
 \det\operatorname{Cov}_{\infty}(X')=(\det K)^{-1},
\]
where the last determinant refers to the limiting covariance of centered and \(1/\sqrt n\)-scaled free coordinates. The choice of omitted cell changes these free lattice coordinates by a unimodular transformation, so the determinant is independent of which coordinate is omitted.


# Exactly how large is the positional discrepancy?

Let \(\Delta_n=P_n-N_n\) for a fixed unweighted template. The stronger statement below determines its **ordinary** exponential growth limit even for disconnected templates or a single occupied row. Write \(u,v,s\) for the occupied top, occupied bottom and shared-column counts. Remove completely blank columns before scanning.

For an adjacent pair of remaining columns and row \(r\), record either of these options when available:

1. **E (same-row order):** both columns have row \(r\). Let \(t\) count the two opposite cells that are occupied; the shared-weight loss is \(t-\sqrt t\).
2. **S (row switch):** the left column has the opposite row and the right column has row \(r\). The shared-weight loss is one if the right column is shared and zero otherwise.

For each row \(r\) keep the smallest available loss \(d_r\). The error growth is the larger top eigenvalue of the corresponding matrices
\[
 \begin{pmatrix}u-1&s-d_{\rm top}\\s-d_{\rm top}&v\end{pmatrix},
 \qquad
 \begin{pmatrix}u&s-d_{\rm bottom}\\s-d_{\rm bottom}&v-1\end{pmatrix},
\]
omitting unavailable rows and taking zero if there is no mode. Thus one scan and at most two explicit radicals suffice. The conclusion concerns initially unit weight, not discrepancies for arbitrary fixed preweights.

**Proof outline with reconstruction.** Witnesses are pairs of full marks with distinct positional vectors. Their count and \(\Delta_n\) agree up to polynomial factors in \(n\). Delete the bounded band of values changing rows between the two marks, as in the height-diameter argument below. If positional cuts still differ, the first differing cut that extends beyond the other mark orders all points in one common row across two endpoint cells, with no surviving points in intervening columns. The ordered row merges into one, while the other row, comprising \(t\) endpoint cells, merges with weight \(t\) by binomial counting of its label assignments. This is mode E. If only cut differences across deleted points remain, choose a switched point moving from left to right after choosing the order of the two marks. It is signed-trailing in its new row, so that target cell has no surviving points following it; all intervening columns are empty. This is S. Conversely, one can insert a point in the ordered seam of E or choose adjacent heights at a switch seam in S, realizing two positional cuts; bounded reconstruction multiplicities are polynomial. The weighted marked growth gives the top eigenvalues of these modified Gram matrices. Any nonadjacent mode is entrywise dominated by an adjacent one: for S use the first available right target row; for E choose an adjacent pair with the common row if possible, otherwise the first intervening opposite-only column yields an adjacent S. These reductions apply before taking a maximum, and each surviving mode has an ordinary growth limit by the marked enumeration. The [full mode proof](https://github.com/blakestone-x/math/blob/538d87c9dd6dfcf9500527ab5ac881bd83174fcd/Derangement-limits/closed-spectral-formula-all-opposite-row-errors-3768/theorem.md) and [adjacency proof and exact checks](https://github.com/blakestone-x/math/blob/b2bb49954cfff6c2cbbda1cca707330cd035adc6/Derangement-limits/closed-spectral-formula-all-opposite-row-errors-3768/linear-scan.md) supply all cases.

## An error rate can change under a column permutation

Let \(S\) be a shared column and \(B\) a bottom-only column. The layouts \(SBB\) and \(BSB\) have identical \(A_n\) and \(P_n\). The first has error rate \((3+\sqrt5)/2\); the second has error rate 3. This is strict, so \(N_n(SBB)>N_n(BSB)\) eventually, and their signed difference has \(n\)th-root limit 3.

## Equal error rates can still separate exact counts

For either exterior placement \(S^sB\) or \(BS^s\), \(s\ge2\), write \(A_n^*\) for the full marked count of \(S^s\) alone. Both discrepancy rates are \(2s\), but
\[
 \Delta_n(S^sB)\sim\frac{s+1}{2s}A_n^*,\qquad
 \Delta_n(BS^s)\sim\frac12 A_n^*,\qquad
 N_n(BS^s)-N_n(S^sB)\sim\frac{A_n^*}{2s}.
\]
Here \(A_n^*\sim s^{s/2}\pi^{-(s-1)/2}(2s)^n n^{-(s-1)/2}\). The mechanism is an adjacent unit transfer at the exterior seam. Merge its column pair: a marked transfer is precisely a chosen point in the terminal or initial bottom run of that shared column. If \(W_n\) is the total run length summed over these marked plots, then \(W_n/A_n^*\to1\). Height intervals make the unmarked edge counts \(W_n-(s-1)W_{n-1}\) and \(W_n-sW_{n-1}\) respectively. The one extra height insertion is allowed at the end of the merged column only in the left-leaf orientation. Outside-seam changes and adjacent edges with no common height are subcritical; the surviving positional cuts form integer intervals, so counting their edges counts the excess over one. See the [proof and checker](https://github.com/blakestone-x/math/blob/3aa837d49a4d26c9519b3641ef7c840b95463fc7/Derangement-limits/exterior-positional-discrepancy-prefactors-3772/theorem.md).

## A single interior leaf

The one-leaf comparison can be completed at leading discrepancy order. If \(a,b\ge1\) and \(a+b=s\), then
\[
 \Delta_n(S^aBS^b)\sim\frac{2s+1}{2s}A_n^*.
\]
The two exterior placements and any interior placement therefore have three different leading constants, despite the same error rate. All interior placements share the same leading constant; their finer signed differences are not determined here.

The proof keeps both seams instead of adding independent counts of marked plots. Outside an exponentially small set, the two neighboring shared blocks have macroscopic populations and both a blocking top ascent and a blocking bottom descent after removing the full bounded height band. The top ascent localizes both cuts to one gap; the bottom descent and the trailing ranks of the band force feasible positional vectors onto a single L-shaped path. An occupied pair of arms has a legal center, and the two one-seam interval arguments give connectivity. Counting common-height unit edges therefore gives the discrepancy, up to a subcritical error. Height deduplication gives \(2W_n-(2s-1)W_{n-1}\), with the same \(W_n\) as before, proving the formula. The [interior proof and exact replay](https://github.com/blakestone-x/math/blob/bc0ac8c1f43f51430a116f3412e891b06d052875/Derangement-limits/interior-positional-discrepancy-prefactors-3780/theorem.md) check the forced path and ledger.

## Several separated leaves

The path-and-edge proof extends to \(s\ge3\) shared columns and \(d\ge1\) bottom leaves, provided no two leaves are adjacent. Let \(\ell,r\) count \(S\!\to\!B\) and \(B\!\to\!S\) seams, and let \(A_n^*\) be the full marked count with one fewer leaf. If \(g\) and \((p_t,p_b)\) are the Perron eigenvalue and positive eigenvector of \(\bigl(\begin{smallmatrix}s&s\\s&s+d-1\end{smallmatrix}\bigr)\), respectively, the discrepancy is asymptotic to
\[
 \frac{p_b}{p_t}
 \left[\ell+r-\frac{(s-1)\ell+sr}{g}\right] A_n^* .
\]
For fixed counts this leading term depends only on the two end types. When the layouts exist, the eventual distinct-count ranking is: both endpoints have leaves; left endpoint only; right endpoint only; neither endpoint. Layouts within the same end type are tied to this order.

The additional argument fixes every ordinary seam by top ascents and bottom descents after bounded deletion, leaving a single special leaf as the only source of cut variation. The unit-edge count is then the sum of the directional ledgers. Details, parameter checks and an exact finite replay are in the [separated-leaf proof](https://github.com/blakestone-x/math/blob/a720322ff8a9394c7989fec59f4c51a7ddf186ef/Derangement-limits/isolated-bottom-leaf-discrepancy-3785/theorem.md). Adjacent leaves may have additional dominant modes and are not covered by this result.

# Exact D-finiteness for opposite rows

Let a fixed signed monotone grid have two rows, with all occupied cells in its top row decreasing and all occupied cells in its bottom row increasing (or all top increasing and all bottom decreasing). Blanks are arbitrary. Then the ordinary generating function counting **distinct permutations** is D-finite. More strongly, count each permutation by the translation class of its feasible-height set, or by the number of consecutive feasible-height runs: each such series is also D-finite. This result gives an exact finite rational-diagonal expression for the unmarked coefficients and for the Euler correction for repeated double-chevron columns, not just a gridded or overlap generating function, and not a claim of algebraicity.

## Feasible heights have uniformly bounded diameter

Let a, b denote the numbers of occupied top and bottom columns. If either row is entirely blank, every griddable permutation has a unique feasible height (0 or n as appropriate); use bound \(B=0\). Otherwise let \(B=a+b-1\). Suppose heights \(l<u\) both occur in full griddings of a given permutation. Take the induced permutation of the values \(l+1,\ldots,u\), in their original position order. A gridding at \(l\) puts all these points in the top, cutting them into at most \(a\) consecutive decreasing blocks after ignoring empty intersections. Thus their induced permutation has at most \(a-1\) ascents. The gridding at \(u\) puts them into at most \(b\) consecutive increasing blocks, hence at most \(b-1\) descents. Every one of the \(u-l-1\) adjacent comparisons is one of these, giving \(u-l\le B\). For reversed row signs interchange ascent and descent without changing the bound. No claim that every interior height is feasible. At the fully empty two-row matrix take the trivial distinct generating function 1.

## A unique regular refined-word representation for every legal height

Fix a height y and read the permutation by increasing position. For the first column consume the maximal prefix meeting that column's two signed cell constraints, including no point in a blank cell. From the resulting cursor repeat greedily for each subsequent column. Each step is meaningful because the empty prefix is legal. This greed reaches the end iff any gridding at y reaches the end: if a legal split has cuts \(c_i\), the inductive greedy cursor \(g_{i-1}\) is at least \(c_{i-1}\). If it has already passed \(c_i\), the next greedy cursor is at least \(c_i\). Otherwise the segment from \(g_{i-1}+1\) through \(c_i\) is a suffix of column i in that gridding, so is valid by monotonicity/blank heredity and is consumed. Thus \(g_i\ge c_i\) for every i. Necessity is tautological. The first k−1 greedy cuts define one uniquely marked gridding at every legal y; the last column fills the remainder.

These greedy constraints preserve the refined-word method from the [generic D-finite overlap theorem](https://github.com/blakestone-x/math/blob/8d564ffb37727fc5e27ef83c1ebbaeea54d87613/Derangement-limits/d-finite-mark-overlap-and-cut-cubes-3742/theorem.md). In detail, take finitely many labeled griddings and prescribed differences between their y cuts. Impose legality of all marks by superposing all their cuts, recording a finite weak-order type, and encoding by balanced strip words with same-cell pair order restrictions. Additionally, in each mark and for each positional cut \(g_i<n\), isolate the next point p (position \(g_i+1\)) using a labeled auxiliary x cut at \(g_i+1\), at fixed distance one from \(g_i\). Isolate its y coordinate in the same construction by labeled auxiliary y cuts \(w,w+1\), fixed distance one, and require occupancy of the intersection rectangle of these two singleton strips. These auxiliary y coordinates are uniquely forced by the tagged point; one could instead use regular pair projection if the special point shares a fine y strip with other points. Multiple greedy cuts assigning the same next point simply coalesce their two singleton tag boundaries, and carry distinct labels. If \(g_i=n\), record this equality with the outer boundary in the weak-order case and introduce no tag; every later cut must also equal n.

For an ordinary legal mark, a tagged next point can be added to its immediately previous column iff that column is not maximal. Failure has exactly two possibilities: its row's cell is blank, or there exists a point q of the same row in that preceding column whose value, compared to p's, violates the required sign of the previous cell. The former is deterministic in that weak-order type. In the latter, choose the condition “at least one occupied refined rectangle in the previous column, that row, and on the requisite side of p's tagged value.” This finite OR is a regular word condition on occupancy (do not count a choice of q). With p singleton on the value axis, comparisons with q are determined by the fine y-strip ordering. A previous column can be empty; then the OR correctly rejects maximality unless that next point belongs to a blank row cell. Failure to add the next point is sufficient for maximality by hereditary prefix legality. Hence a valid mark with these conditions is exactly the unique greedy mark. All tagging auxiliary boundaries are uniquely determined, and the finite weak-order and support languages count each joint mark with no witness multiplicity.

Apply the full rational-diagonal proof: for each fine rectangle c use x-word count variable \(X_c\) and y-word count variable \(Y_c\). The product of regular-language generating functions is rational; fixed singleton width conditions and distances use finite compositions. Substitute \(X_c=t\prod_{d\ne c}u_d,\ Y_c=u_c\). The full diagonal \([t^n\prod_c u_c^n]\) equates the two populations of every letter and records the common permutation size n. Finite sums of these diagonals are D-finite by Lipshitz. Thus for each finite signed offset set S, the series \(F(S)\) counting a permutation with one distinguished legal height y and all heights \(y+s\) for \(s\in S\) legal (implicitly s=0) is D-finite, without positional multiplicity. Identical offsets need only one label. The auxiliary tags are only a device to impose regular saturation; they do not count additional configurations.

## Counting distinct and counting exact height profiles

A permutation with a legal height has exactly one least legal height. At each candidate y, exclude lower legal heights at distances \(1,\ldots,B\); by the diameter bound these are all possibilities. Inclusion–exclusion gives an explicit ordinary GF
\[
 N(z)=\sum_{S\subseteq\{1,\ldots,B\}}(-1)^{|S|}F(-S)(z).
\]
Here \(F(-S)\) is defined by the fixed difference labels above; out-of-range heights have no gridding and so contribute zero to corresponding intersection counts. This exactly counts each permutation once. Since each summand is a finite rational-diagonal expression, this is a constructive D-finite distinct enumeration. If desired choose a specified exact set \(H\subseteq[0,B]\) of feasible offsets from the minimum, always containing 0. Require every s in H to occur, exclude all earlier offsets in [-B,-1] and all undesired offsets in [0,B], and apply inclusion–exclusion over that finite set. This gives a D-finite series for every exact profile; sum selected profiles to count all permutations having multiple legal runs or any prescribed number of runs.

For three identical double-chevron columns \(B=5\). There are at most 32 terms in the simple distinct formula (some may combine by symmetry). The previously proved Euler height-run series is exactly \(E=F(\varnothing)-F(\{-1\})\), counting first y in each run, so \(E-N\) is the exact overcount correction via the same rational diagonals. This is not merely brute-force data or marked multiplicity; nor does it claim that at most two runs, a one-height gap, or a closed elementary GF have been proved. The stronger profile construction exactly enumerates any of those subfamilies if desired, regardless of whether the profile occurs.

## Context

This extends the fixed **joint gridding** counting machinery rather than claiming the ordinary distinct series of every monotone grid is D-finite. Restriction to one opposite orientation per row is essential to the diameter proof; same-row mixed signs can evade it. Relevant primary prior art is [Bevan's thesis](https://oro.open.ac.uk/43875/1/PhDThesis.pdf) for marked grid enumeration, his [PP25 lecture](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf), [Alshammari–Bevan](https://arxiv.org/abs/2408.00607) for distinct asymptotics, and Lipshitz for rational diagonal D-finiteness. Targeted prior-art searches did not locate an equivalent distinct-enumeration theorem for the displayed family; no priority or external peer-review claim.



# Comparison examples outside the opposite-row scope

The following three exterior-leaf examples use a decreasing bottom leaf, so they are **not** consequences of the opposite-row theorem. They illustrate the same cut-counting obstruction in a separate exact method. Each counts distinct permutations with no marked cuts. The pinned companion proofs give the full algebraic expressions, mover classifications, and finite checks.

| Top and bottom signs | Counts at sizes 5, 6, 7 | Exact proof |
|---|---:|---|
| \(--0\) and \(++-\) | 113, 563, 2,814 | [Exterior leaf](https://github.com/blakestone-x/math/blob/b53b29f425bac12249df1e95dbd013e4edc3ecd6/Derangement-limits/five-cell-exterior-leaf-exact-enumeration-3734/theorem.md) |
| \(-+0\) and \(-+-\) | 116, 597, 3,058 | [Striped leaf](https://github.com/blakestone-x/math/blob/b9e0ea5361a27fdaee33cd84c766f8c3e2b7c28c/Derangement-limits/five-cell-striped-exterior-leaf-enumeration-3736/theorem.md) |
| \(-+0\) and \(++-\) | 114, 580, 2,982 | [Third signing](https://github.com/blakestone-x/math/blob/b9e0ea5361a27fdaee33cd84c766f8c3e2b7c28c/Derangement-limits/five-cell-exterior-leaf-third-enumeration-3737/theorem.md) |

When more general signed templates have disconnected cut spaces, Euler counting can return a number of components rather than 1. The [corrected component theorem](https://github.com/blakestone-x/math/blob/3d5b37cb8f3f2676da93be71a9641b5c7f334e06/Derangement-limits/two-row-corrected-euler-component-moments-3748/theorem.md) and [three-column profiles](https://github.com/blakestone-x/math/blob/0012cdf12688e1b0a13058e089d169701c6817cd/Derangement-limits/three-chevron-exact-height-profiles-3749/theorem.md) treat those questions separately. No general mixed-sign distinct D-finiteness or algebraicity claim is made here.

## Reproduction and scope

The [unweighted proof and checker](https://github.com/blakestone-x/math/tree/cfc7efc74af24c1e842448e80b601df81016574d/Derangement-limits/opposite-rows-blank-spectral-ledger-3758) replay 200 exact size-template tests. The [weighted proof and checker](https://github.com/blakestone-x/math/tree/180ef6a9816a442949b88afd1989f6b7f6c1c2b4/Derangement-limits/weighted-opposite-row-local-gaussian-3761) replay 175 integer-weight cases. Run each listed packet's `python3 check.py`. No external certification or priority is asserted. Open directions include leading positional-error constants for arbitrary layouts and finer differences between layouts with equal leading errors.


