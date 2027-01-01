# Relative Wendel laws for discrete sign samples at every sample size, and the sharp rare-absorption correction

Blake Stone — January 1, 2027

## Abstract

Wendel's distribution-free formula for origin exclusion from a convex hull assumes general position, which fails markedly for random sign vectors. Tikhomirov's 2025 theorem nevertheless gives an exponentially small absolute error for the classical formula in the discrete symmetric subgaussian model. For the iid sign model, we prove a relative rather than absolute law, uniformly over **every** sample size, including exponentially small exterior probabilities and samples large enough to occupy much of the hypercube. Conditional on the number \(m\) of distinct projective cube classes observed, the expected number of homogeneous separating dichotomies is \((1-O_A(d^{-A}))\) times Cover's maximal chamber count in dimension \(d\) on \(m\) hyperplanes, for any fixed \(A>0\). Its average over the exact occupancy law therefore gives the origin-exclusion probability with this same multiplicative precision. This yields a finite formula with \(O(d^2)\) explicit terms for arbitrary sample size, the usual relative Wendel expression before significant duplicate occupancy, and the analogous relative law for affine random-label classification. Moreover, in a fixed small linear neighborhood of the rank threshold and below, the complementary **absorption** probability has an exponentially accurate correction: the classical Wendel absorption probability plus \(\binom N2 2^{-d}\), the contribution of antipodal pairs. The decisive new input is Xie's recent random sign span theorem and sharper rectangular dependence theorem, together with Hu–Song–Wu's ordinary square singularity estimate for the absorption correction. We use these preprint results as stated. Classical arrangement counts, Wendel/Cover, Tikhomirov's discrete absolute theorem, and the full-hypercube threshold-function count of Xie are explicitly credited.

## 1. Model and the exact relative laws

Let \(d,N\ge1\). Let \(v_1,\ldots,v_N\) be independent uniform sign vectors in \(\{-1,1\}^d\). Write
\[
   W_{d,N}=\Pr(0\notin\operatorname{conv}\{v_1,\ldots,v_N\}).
\]
The hull is closed; thus exterior means its strict complement, without counting a boundary point as exterior. By strict separation of a point from a compact convex set, this is equivalent to the existence of a linear functional positive on all the vectors.

For \(m\ge1\) let
\[
                   C_d(m)=2\sum_{j=0}^{d-1}\binom{m-1}{j}
                                                               \tag{1}
\]
with the usual convention \(\binom ab=0\) when \(b>a\) for \(a\ge0\). This is the classical Cover maximal number of strictly realizable homogeneous dichotomies, or chambers of a central arrangement of \(m\) distinct hyperplanes in \(\mathbb R^d\). In particular \(C_d(m)=2^m\) for \(m\le d\). Independent centrally symmetric vectors in general position give Wendel's exterior probability \(2^{-N}C_d(N)\).

Put \(M=2^{d-1}\). A projective cube class is the two-element set \(\{v,-v\}\) for a cube vertex \(v\); the \(M\) classes correspond to the distinct possible central hyperplanes with cube normals. Let \(D_N\) be the number of occupied classes among \(N\) independent uniform draws from these \(M\) classes. It has the exact law
\[
             \Pr(D_N=m)=\frac{(M)_m{N\brace m}}{M^N},
             \quad 1\le m\le\min(M,N),                      \tag{2}
\]
where \((M)_m=M(M-1)\cdots(M-m+1)\) and \({N\brace m}\) is a Stirling number of the second kind.

**Theorem 1 (relative occupancy law).** For every fixed \(a>0\), uniformly over all integers \(N\ge1\), as \(d\to\infty\),
\[
 \boxed{\displaystyle
 (1-C_a d^{-a})\,2^{-N}\mathbb E C_d(D_N)
       \le W_{d,N}\le 2^{-N}\mathbb E C_d(D_N).}             \tag{3}
\]
There is no upper restriction on how \(N\) may grow with \(d\). The same relative bounds, with \(2^{-N} C_d(N)\) in place of the occupancy average, hold for \(N\le M\) distinct projective classes sampled uniformly without replacement and given independent fair signs.

The occupancy expression in (3) also has the finite closed form
\[
 \boxed{\displaystyle
 \mathbb E C_d(D_N)
 =2\!\!\sum_{\substack{0\le s\le d-1\\s\equiv d-1\pmod2}}
      \binom Ms
      \sum_{j=0}^{s}(-1)^j\binom sj(1-j/M)^N .}              \tag{4}
\]
This uses only \(O(d^2)\) explicit terms, even when \(N\) is extremely large. It is an exact expression for the deterministic approximation target; its alternating-sum evaluation need not be numerically stable in ordinary fixed-precision arithmetic.

Before significant occupation effects the original Wendel expression itself has high relative precision:

**Corollary 2.** For all \(N\ge1\),
\[
 (1-C_a d^{-a}-C dN/M)\,2^{-N}C_d(N)
       \le W_{d,N}\le 2^{-N} C_d(N),                       \tag{5}
\]
with absolute \(C\) and every fixed \(a>0\) for sufficiently large \(d\). In particular the relative error tends to zero whenever \(dN/M\to0\); for \(N\le e^{(\log2-\epsilon)d}\) it is smaller than every inverse power of \(d\), for every fixed \(\epsilon>0\).

These theorems also describe the random number of realizable dichotomies itself, not just its expectation:

**Corollary 3.** Fix \(a,b>0\). For a uniform sample of \(m\) distinct projective cube classes, for every \(1\le m\le M\) the number \(\mathcal R\) of chambers obeys
\[
       \Pr(\mathcal R<(1-d^{-a})C_d(m))=O_{a,b}(d^{-b}),    \tag{6}
\]
uniformly in \(m\). For iid sampling with replacement of any \(N\), the same statement holds with \(C_d(D_N)\). Assigning an independent fair label to every sampled point gives strict homogeneous separability probability exactly \(W_{d,N}\). In dimension \(d\), strict **affine** separability of independent fair labels on the iid cube points has probability \(W_{d+1,N}\) (and thus the same explicit law with dimension \(d+1\)).

Our second main theorem concerns the complementary extreme tail. Define
\[
                 P_{d,N}^{\rm gen}=1-2^{-N}C_d(N).
\]
For \(N\le d\) this is zero; for \(N>d\) it is Wendel's general-position absorption probability. We prove:

**Theorem 4 (sharp rare-absorption correction).** There are absolute constants \(\epsilon_0,c>0\) such that, uniformly over integers \(1\le N\le(1+\epsilon_0)d\), as \(d\to\infty\),
\[
 \boxed{\displaystyle
 \Pr(0\in\operatorname{conv}\{v_1,\ldots,v_N\})
    = P_{d,N}^{\rm gen}+\binom N2\,2^{-d}
                   +O(2^{-d}e^{-cd}).}                     \tag{7}
\]
For sampling without replacement among projective classes, with independent fair signs, the antipodal-pair term is absent: the absorption probability is \(P_{d,N}^{\rm gen}+O(2^{-d}e^{-cd})\) in this range. This part applies only to the small rank-boundary neighborhood and below, not the entire critical capacity window around \(N=2d\). It concerns membership in the hull, not necessarily membership in its interior.

For \(2\le N\le d\) the generic formula is zero, and the second term in (7) is the leading nontrivial absorption probability. For \(N=d+s\), fixed integer \(s\ge1\), the Wendel term equals \(2^{-d-s+1}\sum_{j=0}^{s-1}\binom{d+s-1}{j}\), so antipodal pairs dominate for \(s=1,2\), compete at \(s=3\), and give a lower-order explicit correction for larger fixed \(s\). The uniform error in (7) is exponentially smaller than the displayed antipodal correction, even if the generic probability dominates it.

## 2. Source results and exact mathematical inputs

Wendel [W, 1962] and Cover [C, 1965] give the general-position formula and maximal-chamber count. Tikhomirov [T, arXiv:2304.13133v5, August 9, 2025, Theorem 1.2, printed p.1] proves for iid symmetric unit-variance subgaussian entries, including the sign law,
\[
 P_{d,N}^{\rm gen}\le
 \Pr(0\in\operatorname{conv}\{v_i\}_{i=1}^N)
 \le P_{d,N}^{\rm gen}+2e^{-c_0d}\qquad (N>d).                \tag{8}
\]
He also proves the corresponding upper/lower **absolute** bounds for interior absorption. His Remark 1.4 explicitly emphasizes that the sign sample of size \(2d\) is not in general position with high probability. Thus this general discrete Wendel extension is a prior, not a contribution claimed here. In contrast, (3) and (5) control the *relative* probability of exterior exclusion, which can be drastically smaller than the error in (8), and (7) identifies the actual rare absorption correction at a different scale. We do not improve his full general symmetric-distribution theorem or assert relative interior-absorption results outside our stated scope.

We use two theorems from Xie's new preprint [X, arXiv:2609.29756v2, November 20, 2026]. Actual Theorem 3 and Remark 4, printed p.3, assert for \(1\le r\le d-1\) and iid uniform cube vectors \(u_1,\ldots,u_r\) that outside probability \(C_a d^{-a}\), for any fixed \(a>0\), the vectors are independent and
\[
             \operatorname{span}(u_1,\ldots,u_r)\cap\{-1,1\}^d
                  =\{\pm u_1,\ldots,\pm u_r\}.               \tag{9}
\]
The explicitly displayed exponent is 99 and Remark 4 allows every fixed exponent with its implicit constant. We use the full rectangular endpoint and its uniform error over \(r\).

Actual Theorem 7, printed p.5, gives for \(r\le d-1\),
\[
 \Pr(u_1,\ldots,u_r\text{ dependent})
       =2\binom r2 2^{-d}+O(2^{-d}e^{-c_X' d}).              \tag{10}
\]
Distinct elementary proportional-pair constraints have intersections of probability at most \(2^{-2d}\), unless inconsistent, since each coordinate must obey two independent signed equalities. Their union has probability \(2\binom r2 2^{-d}-O(d^4 2^{-2d})\) by Bonferroni. Subtracting this union from (10) gives, reducing the constant in the exponential if necessary,
\[
 \Pr(u_1,\ldots,u_r\text{ dependent and no proportional pair})
                        \le C 2^{-d}e^{-c_X d} \quad(r\le d-1)
                                                               \tag{11}
\]
for a fixed absolute \(c_X>0\). This stronger exponential estimate enters Theorem 4; the span theorem (9) alone is the input for Theorems 1–3.

Finally Hu, Song and Wu [HSW, arXiv:2609.39463v2, October 16, 2026, Corollary 1.2] give the ordinary square sign singularity estimate, in particular
\[
                   \Pr(A_d\text{ singular})\le C d^2\,2^{-d}.
                                                               \tag{12}
\]
We need only this upper bound, and only for the expected number of full-size dependent sets in Theorem 4. Xie's much stronger exact rectangular residual bound (11) is applied only in sizes at most \(d-1\). These are two recent preprint results used as stated, not independently reproved here.

Xie's own Theorem 1 counts all affine Boolean threshold functions on the entire cube, and his Theorem 6 further analyzes the full arrangement's specification numbers. In the lifted dimension this corresponds to the entire projective cube arrangement. We expressly credit the full-hypercube endpoint; the new conclusions are the all-sample-size relative **sampling law**, the exact occupancy correction and the sharp rare absorption correction.

## 3. Reduced broken circuits and random projective samples

We record the only arrangement-theoretic ingredient. For a list of \(m\ge1\) nonzero normals in \(\mathbb R^d\) with a fixed linear order on their indices, a circuit is a minimally linearly dependent nonempty subset of indices. A broken circuit is obtained by removing the least index from a circuit. A subset is NBC (no broken circuit) if it contains no broken circuit. Such a subset is independent, since any dependent subset contains a circuit and hence its broken circuit. Whitney's broken-circuit theorem and Zaslavsky's region formula together give
\[
        \#\{\text{chambers of the central arrangement}\}
                  =\#\{\text{NBC subsets}\}.                \tag{13}
\]
These classical theorems hold for a central real arrangement of any rank, and for repeated/parallel nonzero normals by the associated loopless matroid (simplification does not affect the characteristic polynomial or arrangement regions). We use no general-position assumption here.

Let index 1 be the least. No broken circuit contains it: either the circuit contains 1, in which case it is the deleted index, or it does not. Thus an NBC subset containing 1 is paired with its deletion of 1, and an NBC subset not containing 1 is paired with its union with 1. The latter remains NBC because no broken circuit contains 1. This gives
\[
 \mathcal R=2\,\#\{I\subseteq[m]\setminus\{1\}:I\text{ is NBC}\}.
                                                               \tag{14}
\]
Each paired set is independent and has size at most \(d\), so the subsets \(I\) in this formula have size at most \(d-1\). In particular it proves \(\mathcal R\le C_d(m)\).

The following sufficient condition ensures that a tested subset \(I\) is NBC:
- its corresponding normals are independent;
- no normal with index outside \(I\) belongs to their real span.

Indeed if a broken circuit \(C\setminus\{e\}\) is contained in \(I\), the deleted element \(e\) cannot lie in \(I\) (otherwise \(I\) is dependent). Minimality of a circuit gives that \(e\)'s normal belongs to the span of the remaining circuit, hence to the span of \(I\), contradicting the second condition. This statement remains true in the presence of parallel normals; the condition explicitly excludes such a duplicate of an index in \(I\) outside that subset.

Now take an ordered uniform sample of \(m\) **distinct projective cube classes**, \(1\le m\le M\). Choose any representative normal per class (orientation affects neither the arrangement nor linear spans), and fix the index order. For a prescribed subset \(I\subseteq[m]\setminus\{1\}\) of size \(j\le d-1\), the marginal law of its classes is a uniform ordered list of \(j\) distinct projective classes. Equivalently, it is the law of iid cube normals modulo sign conditioned on their projective classes being all distinct. This conditioning event has probability at least
\[
                1-\binom j2/M\ge \tfrac12
\]
for all sufficiently large \(d\), uniformly in \(j\le d-1\), by the simple pair union bound. Thus failure of (9) for this distinct-class subset has probability at most \(2C_a d^{-a}\), by dividing the unconditional failure probability by the conditioning probability. On success, its span contains no projective cube class besides its own \(j\), and the entire sample was distinct. The two sufficient conditions above are therefore satisfied irrespective of the rest of the sample. The empty subset \(j=0\) is automatically NBC, because the normals are all nonzero.

By linearity of expectation, (14) and (1) now imply
\[
              (1-\tilde C_a d^{-a})C_d(m)
                      \le\mathbb E\mathcal R\le C_d(m)
                 \quad(1\le m\le M).                        \tag{15}
\]
All errors are uniform in \(m\); there was no union bound over the exponentially many subsets. This is why failure of global general position is immaterial to the relative conclusion. The same observation allows \(m=M\): the entire distinct projective-cube arrangement has the high region count first established by Xie, which we explicitly credit.

For (6), the nonnegative relative deficit \(1-\mathcal R/C_d(m)\) has expectation \(O_{a'}(d^{-a'})\) by (15) for arbitrary fixed \(a'\). Markov's inequality with threshold \(d^{-a}\) and \(a'=a+b\) proves (6), including the uniformity over \(m\).

## 4. Independent orientations, exact occupancy and relative small-sample law

First suppose the projective classes are fixed but the representative orientations are independent fair signs. For any fixed representatives, all \(2^m\) orientation choices are equally likely. A choice has its hull excluding zero precisely if some linear functional is strictly positive on every oriented normal. Each realizable strict sign pattern of this arrangement describes an open convex set (an intersection of strict halfspaces), hence lies in one chamber, and conversely each chamber gives exactly one strict sign pattern. The number of favorable orientation choices is therefore exactly \(\mathcal R\). Hence exterior probability is \(\mathcal R/2^m\) conditional on the classes, and (15) proves the distinct-sample statement in Theorem 1.

For \(N\) iid sign vectors with replacement, conditional on the ordered projective classes \(w_1,\ldots,w_N\), their independent orientations are again uniform over \(2^N\) choices, including the choices for each repeated class. The number of favorable orientation choices is still exactly the number \(\mathcal R\) of chambers of the arrangement of the **distinct** projective classes: within a repeated class all favorable orientations must agree when written relative to its chosen canonical normal. Distinct chambers give distinct sign vectors on the full list of \(N\) indices, and no additional favorable orientations occur. Thus
\[
                             W_{d,N}=2^{-N}\mathbb E\mathcal R .
                                                               \tag{16}
\]
Conditional on its occupied-class count \(D_N=m\), the set of occupied classes is a uniform \(m\)-subset of the \(M\) cube classes, by exchangeability of their names. Apply (15) conditionally and integrate over \(m\). Its uniform relative error gives (3) directly, even though the weights \(\Pr(D_N=m)\) are arbitrary and \(W_{d,N}\) may be exponentially or superexponentially small. The same conditional use of (6) proves its with-replacement version. The occupancy formula (2) is the ordinary count of onto functions of \(N\) labeled draws to \(m\) labeled classes.

To derive (4), Pascal's identity implies for each \(m\ge1\)
\[
 \sum_{j=0}^{d-1}\binom{m-1}{j}
    =\sum_{\substack{0\le s\le d-1\\s\equiv d-1\pmod2}}\binom ms.
\]
Indeed \(\binom ms=\binom{m-1}s+\binom{m-1}{s-1}\), and summing every other \(s\) on the right covers each \(j=0,\ldots,d-1\) once (interpreting coefficients outside the range as zero). For any fixed \(s\) projective classes the probability that all are occupied is
\(\sum_{j=0}^s(-1)^j\binom sj(1-j/M)^N\)
by ordinary inclusion-exclusion of the events that each designated class is missed. By exchangeability, its product with \(\binom M s\) equals \(\mathbb E\binom{D_N}s\). The parity identity in (1) then gives (4). If \(s>M\) the whole term is omitted as zero; for large \(d\) all indicated \(s\le M\).

For (5) we can apply the same NBC argument directly to a labeled iid list, **allowing repeated hyperplanes**. Fix any \(I\subseteq[N]\setminus\{1\}\) of size \(j\le d-1\) (automatically \(j\le N-1\)). The iid span success event (9) has probability at least \(1-C_a d^{-a}\), with independence within the subset. Given these normals, the independence of the omitted iid vectors implies the chance that any of the other \(N-j\) normals has a class among those of \(I\) is at most \(j(N-j)/M\). On the success event this is the only way a normal outside \(I\) could lie in their span. Thus the sufficient NBC condition holds with probability at least \(1-C_a d^{-a}-dN/M\). Apply linearity of expectation in (14), now on the full ordered list with repetitions and the bound \(C_d(N)\). Use (16) to prove (5). The lower estimate is vacuous if its factor is negative, but meaningful uniformly throughout the indicated small-occupancy regime. The exact relative formula (3) is stronger in the crowded occupancy regime.

Finally strict homogeneous separation of iid fair labels conditional on the sign data is exactly the favorable strict-pattern count divided by \(2^N\). Averaging and (16) gives the claimed classification identity. For affine labels in \(\mathbb R^d\), lift \(v_i\) to \((1,v_i)\in\mathbb R^{d+1}\), so an affine functional is a homogeneous one on the lifted vectors. Multiplying each lifted vector independently by its fair sign label gives
\((\varepsilon_i,\varepsilon_i v_i)\), which is exactly an iid uniform sign vector in dimension \(d+1\), because each of the \(2^{d+1}\) patterns has the same probability. Strict separation of those independent lifted normals to the all-positive side is precisely the classification event, and its probability is \(W_{d+1,N}\). We do not identify weak homogeneous threshold conventions allowing a zero margin with strict dichotomies.

## 5. Rare absorption: conditional distinct-class law

We now prove Theorem 4. All constant choices below are absolute, using the \(c_X\) from Xie's rectangular residual (11).

Choose \(\epsilon_0\in(0,1/4)\) so small that
\[
    (1+\epsilon_0)\,h(\epsilon_0/(1+\epsilon_0))
                             <\tfrac14\min(c_X,\log2),       \tag{17}
\]
where \(h(s)=-s\log s-(1-s)\log(1-s)\). By continuity at zero this is possible. The \(O(1)\) errors from integer floors and \(d-1\) instead of \(d\) do not affect the exponential rate, so for all sufficiently large \(d\), uniformly over \(d\le m\le(1+\epsilon_0)d\),
\[
 \binom m{d-1},\ \binom md
             \le\exp(\kappa d),\qquad
             \kappa=\tfrac12\min(c_X,\log2).                 \tag{18}
\]
One can see this by the standard binomial entropy bound \(\binom ab\le e^{a h(b/a)}\): with \(m/d\le1+\epsilon_0\), the upper-index entropy is bounded by its value at the right endpoint up to \(o(d)\); also \(\binom m{d-1}\) and \(\binom md\) increase with \(m\) for fixed \(d\). These choices henceforth are fixed.

Consider \(m\) distinct projective classes sampled uniformly, with fair independent orientations, and write \(p_{d,m}^{\rm dist}\) for their absorption probability. We first prove uniformly over \(1\le m\le(1+\epsilon_0)d\) that
\[
                p_{d,m}^{\rm dist}
                     =P_{d,m}^{\rm gen}+O(2^{-d}e^{-c_1 d})
                                                               \tag{19}
\]
for some absolute \(c_1>0\).

If \(m\le d-1\), the probability of any linear dependence is at most \(C2^{-d}e^{-c_Xd}\) under the distinct-class law, by (11) divided by the probability of no proportional pair in the iid sample, which is at least \(1/2\) for large \(d\). A hull absorption requires linear dependence, while \(P_{d,m}^{\rm gen}=0\). This proves (19) in the entire smaller-size range, including \(m=1\) (which cannot absorb zero).

For \(d\le m\le(1+\epsilon_0)d\), let \(\mathcal G\) be the event that every subset of at most \(d-1\) projective normals is linearly independent. If a smaller subset were dependent, it could be padded to a dependent \(d-1\) subset. Each fixed \(d-1\) subset has the uniform distinct projective law, so again by (11) and division by its no-proportional-pair probability,
\[
          \Pr(\mathcal G^c)\le C\binom m{d-1}2^{-d}e^{-c_X d}
                             \le C2^{-d}e^{-c_X d/2},         \tag{20}
\]
using (18) and \(\kappa\le c_X/2\). This is the key point where a **rectangular exponential residual**, not merely (9), is needed.

On \(\mathcal G\), every circuit has size at least \(d\). Consequently no subset of size less than \(d-1\) can contain a broken circuit. Among subsets of size \(d-1\), the only way to fail the NBC condition is to be the broken circuit of a \(d\)-element circuit. Each such circuit yields at most one broken circuit, and if counted in (14) the broken circuit avoids the least index. Therefore on \(\mathcal G\),
\[
                   0\le C_d(m)-\mathcal R
                    \le 2\,\#\{\text{dependent }d\text{-subsets}\}.
                                                               \tag{21}
\]
The bound is valid whether the full arrangement has rank \(d\) or has rank only \(d-1\). In the latter case all \(d\)-subsets are dependent, and (14) still holds. On \(\mathcal G^c\) we simply use \(0\le C_d(m)-\mathcal R\le 2^m\).

For a fixed \(d\)-subset of the distinct projective sample, its oriented law is the iid uniform \(d\times d\) sign ensemble conditioned on no proportional pair of rows. This conditioning event has probability at least \(1/2\) by the same union bound as before. Therefore the ordinary singularity upper bound (12) yields
\[
    \mathbb E\#\{\text{dependent }d\text{-subsets}\}
                                      \le C\binom md d^2 2^{-d}. \tag{22}
\]
Since distinct-sample exterior probability is \(\mathbb E\mathcal R/2^m\), the absorption difference from general position is nonnegative. Equations (20)–(22) give
\[
\begin{split}
 0\le p_{d,m}^{\rm dist}-P_{d,m}^{\rm gen}
 &\le \Pr(\mathcal G^c)
           +2^{1-m}\mathbb E\#\{\text{dependent }d\text{-subsets}\}\\
 &\le C2^{-d}e^{-c_X d/2}
           +C d^2 e^{\kappa d}2^{-2d},
\end{split}                                                     \tag{23}
\]
where \(m\ge d\). Both terms are \(O(2^{-d}e^{-c_1d})\) by \(\kappa\le(\log2)/2\), after reducing \(c_1>0\) to absorb the polynomial factor. This proves (19) uniformly in all the claimed range. We used no approximation to the orientation law or uniformity over dependent subspaces.

## 6. Adding antipodal pairs in the with-replacement law

Return to \(N\) iid cube vectors, with \(1\le N\le(1+\epsilon_0)d\). Call a pair antipodal if \(v_i=-v_j\). Each such pair forces zero into the convex hull. For any fixed pair its probability is \(2^{-d}\). Any two distinct pair constraints have joint probability \(2^{-2d}\) (even if they share one index, each independent other normal is fixed by that common one). Bonferroni gives
\[
 \Pr(\text{some antipodal pair})=\binom N2 2^{-d}
                                       +O(N^4 2^{-2d}).       \tag{24}
\]

Conditional on the projective sample with \(D_N=m\) occupied classes and their multiplicities, no antipodal pair occurs exactly when all repetitions within any one class share the same orientation. Of the \(2^N\) independent uniform orientations, exactly \(2^m\) have that property. Conditional on it, the \(m\) distinct class orientations are independent fair signs, and all repetitions are redundant for the hull. The event of no antipodal pair, given the projective list, thus has probability \(2^{m-N}\); this factor depends only on \(m\). Conditional on \(m\) the occupied set is uniform, so we obtain the exact identity
\[
 \Pr(0\in\operatorname{conv}\{v_i\})
  =\Pr(\text{some antipodal pair})
      +\mathbb E\bigl[2^{D_N-N}p_{d,D_N}^{\rm dist}\bigr].    \tag{25}
\]
This is not the same as conditioning on no projective repeats: proportional but positively identical oriented duplicates are allowed by the second term.

By (19), replacing \(p^{\rm dist}_{d,m}\) in the expectation by \(P^{\rm gen}_{d,m}\) adds only \(O(2^{-d}e^{-c_1 d})\). To control the difference between this generic mixture and \(P^{\rm gen}_{d,N}\), first note that \(P^{\rm gen}_{d,m}\) is nondecreasing in \(m\): it is zero for \(m\le d\), and in general equals \(\Pr(\operatorname{Bin}(m-1,1/2)\ge d)\), which is nondecreasing by coupling the binomial trials. Therefore
\[
\begin{split}
 0&\le P^{\rm gen}_{d,N}
          -\mathbb E[2^{D_N-N}P^{\rm gen}_{d,D_N}]\\
  &\le P^{\rm gen}_{d,N}\Pr(D_N<N) .                          \end{split} \tag{26}
\]
Indeed the summand equals the generic \(N\)-probability exactly whenever no projective collision occurs, and otherwise lies between zero and it. By a union bound \(\Pr(D_N<N)\le\binom N2/M=O(d^2 2^{-d})\). Also \(P^{\rm gen}_{d,N}=0\) for \(N\le d\), and for \(d<N\le(1+\epsilon_0)d\) the binomial tail above is bounded by \(e^{-c_0d}\) for an absolute \(c_0>0\), via the usual Hoeffding bound: the deviation \(d-(N-1)/2\) is a fixed positive fraction of \(d\). Thus (26) is \(O(2^{-d}e^{-c_2d})\) after absorbing the polynomial factor. These estimates are uniform in the whole stated rank-neighborhood range, not just for fixed \(N-d\).

Substituting (24), (19), and (26) into (25) gives exactly (7), choosing some absolute \(c>0\) smaller than the available exponents; \(O(N^4 2^{-2d})\) is of the same negligible type for \(N=O(d)\). This completes the proof.

In particular the term \(\binom N2 2^{-d}\) is not an arbitrary additive error: its coefficient comes from the actual elementary geometric mechanism of antipodal pairs. The distinct-projective law separates that mechanism from the residual loss of general position. For larger sample sizes outside the small rank-neighborhood, Theorem 1's relative *exterior* law remains valid, but (7) is not claimed there.

## 7. Reproducible tests, references and limitations

The standalone companion `WendelCoverOccupancyExactDiagnostic.py` enumerates every nonempty subset of the distinct projective cube classes in dimensions one through four, constructs its exact circuits by rational elimination, and compares the NBC count and reduced NBC count with the number of sign orientations not admitting a positive circuit (equivalently, origin exclusion). It also compares the explicit occupancy expression (4) with direct integer occupancy recurrences for dimensions one through seven and sample sizes one through twelve. The replay yields:

```
PASS 274 exact arrangements / 6650 oriented hull tests
PASS 84 exact occupancy inclusion-exclusion comparisons
```

These are finite exact diagnostics for the combinatorial identities, not an alternative proof of any of the asymptotic estimates.

The chamber identity counts strict sign assignments. The formula is not intended for margins bounded away from zero, for nonstrict hyperplane classifications, or for origin absorption in the relative interior of lower-dimensional hulls (the latter changes the event). The results concern iid fair signs, or uniformly sampled distinct projective cube classes with independent orientations. The ordinary discrete absolute theorem of [T] covers broader subgaussian ensembles; we do not claim that our relative conclusions extend to them.

The leading relative chamber count is near-maximal even when actual general position fails with high probability. The proof is a counting argument about the fraction of good subsets, not a claim that all subsets are independent. For the with-replacement law the projective occupancy factor is indispensable when sampling heavily; the generic Cover expression \(C_d(N)\) without that correction need not be accurate at large \(N\).

[W] James G. Wendel, *A problem in geometric probability*, Mathematica Scandinavica **11** (1962), 109–112. Classical exact exterior probability in general position.

[C] Thomas M. Cover, *Geometrical and statistical properties of systems of linear inequalities with applications in pattern recognition*, IEEE Transactions on Electronic Computers **EC-14** (1965), 326–334. Classical maximal strict homogeneous dichotomy count.

[WBZ] Classical Whitney broken-circuit expansion of the characteristic polynomial and Thomas Zaslavsky, *Facing up to arrangements: Face-count formulas for partitions of space by hyperplanes*, Memoirs of the American Mathematical Society **1**(154), 1975. Their combination is exactly (13); a standard accessible exposition is Richard P. Stanley, *An Introduction to Hyperplane Arrangements*, Lectures 2 and 4 (Theorems 2.5 and 4.12 in the Park City lecture notes, https://people.math.binghamton.edu/zaslav/Oldcourses/580.F19/stanley.intro-hyperplane-arrs.parkcity-pre.pdf). Stanley deletes the greatest rather than least element in his broken-circuit convention; reversing the ground-set order is equivalent. The elementary reduction (14) is included to specify how we apply those theorems to central and potentially non-generic arrangements.

[T] Konstantin Tikhomirov, *On the probability that the convex hull of random points contains the origin*, arXiv:2304.13133v5 (August 9, 2025), https://arxiv.org/pdf/2304.13133v5 . Actual Theorem 1.2 gives (8), and Remark 1.4 notes the sign model's failure of global general position in the central capacity window. Theorem 1.6 also treats random linear programs; we do not claim a new general random LP result. Our contribution is the relative all-size exterior law and near-rank absorption correction for fair signs, not the first discrete Wendel theorem.

[X] Xinyuan Xie, *Boolean threshold functions, neuron capacity, and memory retrieval*, arXiv:2609.29756v2 (November 20, 2026), https://arxiv.org/pdf/2609.29756v2 . Actual Theorem 3 and Remark 4, printed p.3, give (9), including the full \(r=d-1\) endpoint and arbitrary fixed polynomial error. Theorem 7, printed p.5, gives (10). Theorem 1 supplies the near-maximal number of threshold functions of the full cube, i.e. the corresponding full lifted arrangement endpoint. Our claims beyond that endpoint concern random subsets, repeated sampling and the induced absorption law. Both random-span and rectangular-dependence theorems are credited as essential inputs.

[HSW] Xuanang Hu, Zeyan Song and Xinglong Wu, *Sharp singularity asymptotics for discrete random matrices*, arXiv:2609.39463v2 (October 16, 2026), https://arxiv.org/pdf/2609.39463v2 . Corollary 1.2 gives the full leading square sign singularity estimate, and we use only (12).

Targeted direct searches by the source arXiv IDs, discrete relative Wendel/Cover, occupancy and sign-cube near-boundary absorption found the cited current absolute and full-hypercube results but no matching relative all-sample-size occupancy formula or rare-absorption correction. Raw WRS (14,045 records) and AIRR (5,021 records) exact-title/source-ID queries give no matching result; the AIRR title *Sharp Wendel bounds at fixed Tukey depth* treats laws giving zero mass to hyperplanes through the origin, a different setting. This bounded comparison is not a claim of first use of the classical arrangement machinery. The conclusions derived here depend on the two cited late-2026 preprints as stated; no independent verification of their entire constituent proofs is asserted.
