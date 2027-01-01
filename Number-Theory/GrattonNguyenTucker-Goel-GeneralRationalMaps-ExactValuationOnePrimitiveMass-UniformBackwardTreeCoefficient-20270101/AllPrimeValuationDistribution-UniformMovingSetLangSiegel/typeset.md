# The full prime-valuation distribution in rational-map orbits and uniform dynamical Lang–Siegel

Blake Stone — January 1, 2027

## Abstract

Assuming the reported moving-binary-forms inequality of December 11, 2026, we establish the exact limiting logarithmic distribution of **all** finite-prime coincidence valuations between an orbit point and an arbitrary nonexceptional target of a rational map. Unlike a primitive-divisor law, this includes recurrent coincidences. It is uniform over bounded-degree number fields and controlled-height families; convergence holds in the valuation-weighted \(\ell^1\) norm, even including bad-reduction primes. For a periodic target the answer is a geometric renewal of the first-hit multiplicity distribution: repeated traversals of the target cycle multiply valuation labels by its local degree and divide their unweighted mass by the iterate degree. The key additional estimate is a uniform sub-\(d\) growth bound on the geometric multiplicities of nonexceptional target cycles. We deduce uniform vanishing of the normalized local-height contribution of **moving** sets of primes of sublinear logarithmic size, including all archimedean local heights. The fixed-map, fixed-set dynamical Lang–Siegel limit is a classical theorem of Silverman and is explicitly credited. The contribution here is the full distribution and its uniform moving-set consequence, rather than the classical fixed-input conclusion.

## 1. Setting and main statements

Let \(K\) be a number field with \(e_K=[K:\mathbb Q]\le E\). Let \(f:\mathbb P^1_K\to\mathbb P^1_K\) be a rational map of degree \(d\ge2\), let \(a\in\mathbb P^1(K)\) be wandering, and let \(\beta\in\mathbb P^1(K)\) be outside the entire forward orbit of \(a\). Set
\[
 a_n=f^n(a),\qquad A=\widehat h_f(a)>0,\qquad
 H=1+h(f)+h(\beta)+\frac{\log|\operatorname{Disc}K|}{e_K}.
\]
The map coefficient height here is that of its actual projective coefficient tuple in the coordinates used below. Fix \(C>0\) and impose
\[
 H\le C A. \tag{1}
\]
No minimizing coordinates are implicit. The companion [1] explains the conditional dynamical Lang input that ensures this condition for appropriately generated fields and controlled target heights. We require (1) directly and do not use that additional conditional theorem.

For distinct projective points \(P,Q\), define \(\nu_{\mathfrak p}(P,Q)\) to be the integral valuation of their homogeneous determinant after separately normalizing each coordinate tuple to have minimum valuation zero. This is a nonnegative integer, independent of the primitive representatives. For \(m=1,2,\ldots\) write
\[
 V_{n,m}=\frac1{e_K}\sum_{\nu_{\mathfrak p}(a_n,\beta)=m}\log N\mathfrak p .
 \tag{2}
\]
In particular there is **no primitivity filter** in (2). All finite primes of the given \(K\) are included, and for any fixed input and time only finitely many valuations occur.

Let \(T_L\) be the set of geometric nonperiodic points \(y\) whose first visit to \(\beta\) occurs at time \(L\). Define the first-hit multiplicity counts \(t_{L,m}=|\{y\in T_L:e_y(f^L)=m\}|\). Here the local degree of the identity is one; at depth zero \(T_0=\{\beta\}\) if \(\beta\) is nonperiodic, and is empty otherwise. Put
\[
 M_d=2^{2d-2},\qquad
 \sigma_m=\lim_{L\to\infty}\frac{t_{L,m}}{d^L}\quad(1\le m\le M_d).
 \tag{3}
\]
All first-hit degrees are at most \(M_d\); the vector \(\sigma\) and its exact computability were established geometrically in the first-hit companion [2]. We recall their proof and bound in §2, so the input for the present arithmetic theorem is transparent.

A target is called exceptional if its full geometric backward orbit is finite. Otherwise it is nonexceptional. If \(\beta\) is periodic, write \(p\) for its exact period and \(b=e_\beta(f^p)\) for the local degree around one full cycle. If it is nonperiodic, no such \(p,b\) are needed. Extend \(\sigma_m\) by zero for all other indices.

**Theorem 1 (full valuation distribution).** Assume the reported moving-binary-forms inequality [O, Theorem B], explicitly (12) below. Define for every nonexceptional target the sequence \(\rho=(\rho_m)_{m\ge1}\) by
\[
 \rho_m=
 \begin{cases}
   \sigma_m,&\beta\text{ nonperiodic},\\[1mm]
   \displaystyle\sum_{\substack{j\ge0\\ b^j\mid m}}
          d^{-jp}\sigma_{m/b^j},&\beta\text{ periodic}.
 \end{cases}
 \tag{4}
\]
The series in the second case is geometric when \(b=1\); when \(b>1\), every fixed \(m\) has only finitely many eligible indices. Then:

(a) The coefficients are nonnegative rational numbers, exactly computable for algebraic data. They obey \(\sum_{m\ge1}m\rho_m=1\). Their weighted tails \(\sum_{m>M}m\rho_m\) tend to zero uniformly in the degree-\(d\) map and nonexceptional target as \(M\to\infty\).

(b) For fixed \(d,E,C\),
\[
 \sum_{m\ge1}m\left|\frac{V_{n,m}}{d^n A}-\rho_m(f,\beta)\right|\longrightarrow0
 \tag{5}
\]
as \(n\to\infty\), uniformly over every field and input satisfying (1) and with nonexceptional target. In particular the total logarithmic contact with multiplicities at the finite primes satisfies
\[
 \frac{1}{e_K d^n A}\sum_{\mathfrak p}
            \nu_{\mathfrak p}(a_n,\beta)\log N\mathfrak p
 \longrightarrow1
 \tag{6}
\]
uniformly. The normalized prime radical mass converges uniformly to \(\sum_m\rho_m\).

(c) Let \(S_n\) be any moving set of finite primes of the given field (it may depend on the map, input, and time), with
\[
 \frac{1}{e_Kd^n A}\sum_{\mathfrak p\in S_n}\log N\mathfrak p\longrightarrow0 .
 \tag{7}
\]
When (7) is uniform across the inputs, their contribution to the valuation-weighted contact in (6) tends uniformly to zero. The same holds for the sum of all positive archimedean proximity heights, normalized by \(d^nA\). Thus the combined local-height contribution of any such moving finite set and all infinite places tends to zero.

For exceptional targets, the normalized **unweighted** total contact \(\sum_m V_{n,m}/(d^nA)\) tends uniformly to zero under (1), even without the moving-forms assumption. The weighted conclusion (5)–(6) cannot be asserted for them. All these distinctions will be proved below.

The original classical fixed-map, fixed-set dynamical Lang–Siegel result is Silverman [S], *Integer points, Diophantine approximation, and iteration of rational maps*, Duke Math. J. 71 (1993), 793–829. Matsuzawa [M, §1, Question 1.1(2)] explicitly credits the dimension-one statement and generalizes aspects to higher dimensions. We do not reclaim Silverman's fixed-input conclusions or his unconditional approximation theorem. Hsia–Silverman [HS, Theorem 11] already gives quantitative uniform bounds on the number of quasi-integral orbit points for a fixed finite set of places and the stated height parameters, including all nonexceptional targets; Yap [Y, Theorems 1.1–1.2] improves the dependence on the cardinality of an S-integral set. These results concern exceptional-time counts or last times for fixed finite sets, not the distribution of all valuations at each sufficiently late time or the present moving-prime logarithmic-size regime. Our moving-set uniform claim follows from a stronger full valuation distribution under the explicit conditional input. The December 2026 preprint by Goel [G, Theorems 1.1–1.2] uses the reported Vojta result to obtain uniform S-unit/coset count bounds, S-integral counts and ordinary primitive divisors in the stated scope. None of these existing conclusions is claimed anew here. The present result differs from a count of S-integral orbit hits or an eventual primitive-prime existence assertion. The prior companions [1,2] address **primitive** primes only. Recurrent coincidences, including repeated cycles and their arbitrarily large valuations, are essential new content of (4)–(5).

## 2. The geometric all-depth distribution

We first verify the first-hit input, using the same recurrence as [2]. Any geometric first-hit path of length \(L\) visits distinct points at its positions \(0,\ldots,L-1\): a repetition would create a periodic tail and imply an earlier visit to the target. Therefore its local degree is a product of degrees of distinct critical points, apart from factors one. Riemann–Hurwitz gives total critical multiplicity \(2d-2\). For each critical degree \(q\ge2\), \(q\le2^{q-1}\); multiplying proves the bound \(M_d\). This includes periodic first-hit predecessors, which lie on the target cycle.

The nonperiodic first-hit levels \(T_L\) are pairwise disjoint. Let \(\mathbf t_L=(t_{L,m})_{m=1}^{M_d}\). A nonperiodic point of \(T_L\) has all its preimages in \(T_{L+1}\). If it has first-hit degree \(m\), its \(d\) preimages counted with multiplicity would supply \(d\) copies of the \(m\)-coordinate unit vector in the absence of criticality. Each critical preimage of degree \(q\) changes these entries by \(\mathbf e_{mq}-q\mathbf e_m\), of unweighted \(\ell^1\) norm at most \(q+1\le3(q-1)\). Every critical point supplies such a change at most once, since its image belongs to at most one level. If \(\beta\) is periodic of period \(p\), at depths \(1,\ldots,p\) there may also be injections of nonperiodic children from the unique periodic first-hit predecessor of the preceding level, at most \(d-1\) children per step. There are no other injections, and none for a nonperiodic target. This proves the exact recurrence
\[
 \mathbf t_{L+1}=d\mathbf t_L+\mathbf C_L+\mathbf I_{L+1},
 \quad \sum_L\|\mathbf C_L\|_1\le 6d-6,\quad
 \|\mathbf I_{L+1}\|_1\le d-1 ,
\]
with both corrections supported on finitely many levels for any fixed input. Dividing by \(d^{L+1}\) and telescoping proves (3) and the uniform approximation bound
\[
 \sum_{m=1}^{M_d}m\left|\sigma_m-\frac{t_{L,m}}{d^L}\right|
 \le M_d\left(1+\frac{6d-6}{d}\right)d^{-L}=C_d d^{-L}.
 \tag{8}
\]
The finite critical and periodic correction formula also proves the rationality of \(\sigma\). For algebraic inputs their first-hit times can be detected exactly using the height escape test and Northcott's bounded-height finiteness, as detailed in [1, §3] and [2, §3]: the computable one-step lower estimate \(h(f(y))\ge d h(y)-M(f)\) shows that an iterate above a cutoff strictly greater than \(M(f)/(d-1)\) and \(h(\beta)\) cannot later hit \(\beta\); an orbit remaining bounded in its fixed number field must repeat. Interleaving exact algebraic equality tests with lower real height approximations handles equality at the cutoff. Thus the finite list of critical values and the target cycle give effective rational coefficients. This is a finite algorithm, not a complexity claim.

For a nonperiodic target every depth-\(L\) preimage first hits at that depth, and their total local multiplicity is \(d^L\). For periodic \(\beta\) and \(L\ge p\), the earlier-hit part of the depth-\(L\) fiber is exactly the depth-\((L-p)\) fiber, with its multiplicities multiplied by \(b=e_\beta(f^p)\). The remaining first-hit points are nonperiodic, since any periodic predecessor first hits in fewer than \(p\) steps. Thus
\[
 \sum_m m\sigma_m=
 \begin{cases}1,&\beta\text{ nonperiodic},\\
  1-b/d^p,&\beta\text{ periodic}.
 \end{cases}\tag{9}
\]
A periodic target is exceptional precisely if all cycle degrees equal \(d\), equivalently \(b=d^p\). Indeed in that case each point of the cycle has only its preceding cycle point as preimage. Conversely if the full backward orbit \(W\) is finite, \(f^{-1}(W)\subseteq W\) and every fiber of each member of \(W\) is nonempty and disjoint from the other fibers. Therefore \(f^{-1}(W)=W\) and each geometric fiber is a singleton of degree \(d\); the map permutes \(W\), including the target. In particular an exceptional target must be periodic, with period at most two by Riemann–Hurwitz.

We need a degree-uniform geometric estimate on nonexceptional periodic cycles. Define
\[
 \gamma_d=d^{2/3}(d-1)^{1/3}<d.
\]
If \(p=1\) or \(p=2\), at least one cycle degree is at most \(d-1\) because the target is nonexceptional, hence \(b^{1/p}\le d^{(p-1)/p}(d-1)^{1/p}\le\gamma_d\). If \(p\ge3\), at most two of the cycle points can have local degree \(d\), since such a point uses \(d-1\) units of the Riemann–Hurwitz budget. All other cycle degrees are at most \(d-1\), so \(b\le d^2(d-1)^{p-2}\) and again \(b^{1/p}\le\gamma_d\). Also \(b\le M_d\) since the cycle has distinct points and uses each critical point at most once. In particular
\[
 0<\frac b{d^p}\le\left(\frac{\gamma_d}{d}\right)^p<1.
 \tag{10}
\]

Let \(g_{L,m}\) count **all** geometric depth-\(L\) preimages of \(\beta\) of local degree \(m\), with no first-hit or nonperiodic requirement. This is a finite vector of nonnegative integers with \(\sum_m m g_{L,m}=d^L\). When \(\beta\) is nonperiodic it equals the first-hit vector. When \(\beta\) is periodic, every nonperiodic point of the depth-\(L\) fiber has first-hit depth \(L-jp\) for exactly one \(0\le j\le J=\lfloor L/p\rfloor\). Its local degree at depth \(L\) equals its first-hit degree multiplied by \(b^j\), by the chain rule and the \(j\) full cycle traversals after its first hit. There is exactly one remaining periodic predecessor; its first-hit depth is \(L\bmod p\), and its depth-\(L\) local degree is at most \(M_d b^J\). This partitions the entire fiber, even when \(L<p\).

Denote by \(\mathsf T_b\) the pushforward of a sequence of masses under the index map \(m\mapsto bm\); it is an isometry for unweighted \(\ell^1\), and scales the weighted norm \(\|x\|_*=\sum_m m|x_m|\) by \(b\). The preceding partition shows that \(d^{-L}g_L\), apart from the one periodic contribution of weighted norm at most \(M_d b^J/d^L\), equals
\[
 \sum_{j=0}^{J} d^{-jp}\mathsf T_b^j
          (d^{-(L-jp)}\mathbf t_{L-jp}).
\]
Apply (8) to compare with the partial series in (4): the weighted error is at most
\(C_d d^{-L}\sum_{j=0}^J b^j+M_d b^J/d^L\).
The weighted tail of the infinite series, by (9), equals \((b/d^p)^{J+1}\), because the multiplicity-weighted first-hit mass is \(1-b/d^p\). Using (10), this proves, uniformly in all nonexceptional inputs,
\[
 \|d^{-L}g_L-\rho\|_*
 \le C'_d (L+1)(\gamma_d/d)^L.
 \tag{11}
\]
The bound remains valid for a nonperiodic target by (8). Also (9) and the geometric series prove \(\sum_m m\rho_m=1\). Rationality and computation of each coordinate follow from (3) and the finite cycle data, as noted after (4).

For use in the arithmetic argument, let \(\mathcal M_L=\{m:g_{L,m}>0\}\). Its weighted **label sum** (not the sum with geometric counts) is bounded by \(C_d (L+1)\gamma_d^L\): all possible labels are \(m_0 b^j\) for \(1\le m_0\le M_d\), \(0\le j\le J\), plus the one periodic label bounded by \(M_d b^J\); sum these upper bounds, using \(b^J\le\gamma_d^L\). For nonperiodic targets the label sum is bounded by \(M_d(M_d+1)/2\). This bound on the sum of distinct multiplicities, not just their largest value, is why the full arithmetic weighted error below is uniform.

Finally the weighted tails of \(\rho\) are uniformly small. For \(b=1\) or a nonperiodic target there is no mass at indices greater than \(M_d\). For \(b\ge2\), all terms of series depth \(j<q\) have indices at most \(M_d^q\) since \(b\le M_d\). The sum of weighted masses from terms \(j\ge q\) is exactly \((b/d^p)^q\le(\gamma_d/d)^q\) by (9),(10). This gives the uniform tail assertion in Theorem 1(a).

## 3. Fixed-depth arithmetic approximation, including bad primes

We recall the precise conditional assumption and elementary height estimates of [1, §2]. For a nonzero homogeneous binary form \(F\) of degree \(r\), and \(x\) not a root, let \(v_{\mathfrak p}(F;x)\) denote its value valuation after separately making its coefficients and \(x\) locally primitive. Let \(N(F,x)\) be the normalized sum of these nonnegative valuations times \(\log N\mathfrak p\), \(N^{(1)}(F,x)\) the contact prime sum (count each once), and \(N^{=1}(F,x)\) the sum over contact exactly one. The product formula gives \(N(F,x)\le r h(x)+h(F)+\log(r+1)\). The reported moving-binary-forms theorem [O] states, for squarefree \(F\), fixed \(r\ge3,E,\eta>0\),
\[
 (r-2-\eta)h(x)
 \le N^{(1)}(F,x)+O_{E,r,\eta}\left(1+h(F)+\frac{\log|\operatorname{Disc}K|}{e_K}\right).
 \tag{12}
\]
It uses precisely the separate primitive normalization just stated. At \(\eta=1\), subtraction and \(N^{=1}\ge2N^{(1)}-N\) yield
\[
 \begin{aligned}
 N^{=1}(F,x)&\ge(r-6)h(x)-O_{E,r}(1+h(F)+\delta_K),\\
 \sum_{v_{\mathfrak p}(F;x)\ge2}
       \frac{v_{\mathfrak p}(F;x)\log N\mathfrak p}{e_K}
 &\le6h(x)+O_{E,r}(1+h(F)+\delta_K),\qquad
 \delta_K=e_K^{-1}\log|\operatorname{Disc}K|.
 \end{aligned}\tag{13}
\]
The second follows since \(v\le2(v-1)\) for \(v\ge2\), while \(N-N^{(1)}\le3h(x)+O(1+h(F)+\delta_K)\). Degrees one and two satisfy these weaker estimates directly from the elementary upper bound and nonnegativity; constant forms have zero contact. We use (12) only at degrees fixed before letting time tend to infinity.

For fixed \(L\ge1\), put \(x=a_{n-L}\) with \(n>L\). Choose a lift \(f^L=[F_0:F_1]\) by homogeneous compositional iterates of a degree-\(d\) lift of \(f\); its degree is \(D=d^L\). The form \(B=\beta_1F_0-\beta_0F_1\) vanishes on precisely the depth-\(L\) fiber, with the local multiplicities of \(f^L\). Since the geometric multiplicity classes are Galois stable, collecting the irreducible factors of \(B\) gives a factorization up to nonzero scalar
\[
 B=\prod_{m\in\mathcal M_L}G_m^m,
 \tag{14}
\]
where each \(G_m\) is a squarefree homogeneous form of degree \(g_{L,m}\) (including any possible root at infinity), and distinct forms in (14) are coprime. The coefficients of the fixed iterate lift, \(B\), and every factor have projective heights \(O_{d,L}(H)\). Indeed composition yields fixed-degree polynomial expressions in the original coefficient tuple, and bounded-degree factor heights follow by Gauss norm multiplicativity at finite places and the bounded-degree coefficient/Mahler comparison at infinite places; see [1, §2]. The usual resultant height bound also shows that the sum of normalized orders of the resultant of the pair \(F_0,F_1\), after local primitive pair normalization, is \(O_{d,L}(H)\). For two coprime bounded-degree homogeneous forms the normalized logarithmic weight of primes of common roots after reduction is \(O_{d,L}(1+h(G)+h(G'))\). These estimates use nonzero resultants; product formula plus the appropriate multihomogeneous coefficient height bounds suffice.

Define \(\mathcal B_L\) to include the bad reduction primes of the lift of \(f^L\) and the common-root primes of every two distinct \(G_m\). All these results hold at **all** finite primes, with no excluded residue characteristics. The logarithmic weight \(w(\mathcal B_L)=e_K^{-1}\sum_{\mathfrak p\in\mathcal B_L}\log N\mathfrak p\) is \(O_{d,L}(H)\). At primes outside \(\mathcal B_L\), the lift evaluated on primitive point coordinates is primitive, and \(B\) with locally primitive target tuple has primitive coefficient tuple. Then exactly
\[
 \nu_{\mathfrak p}(a_n,\beta)
  = v_{\mathfrak p}(B;x)
  =\sum_{m\in\mathcal M_L}m\,v_{\mathfrak p}(G_m;x).
 \tag{15}
\]
Additivity in the last expression holds even at bad primes because the local Gauss norm is multiplicative and removes the coefficient scalar. At any prime outside \(\mathcal B_L\) at most one \(G_m\) can have positive contact.

We spell out the required comparison at excluded primes; it is important for the full weighted claim. Fix a prime and take locally primitive coefficients of the **pair** \(F_0,F_1\), and a primitive target tuple. Let \(R_{\mathfrak p}\) be the valuation of the nonzero resultant of that normalized pair. Write \(g_{\mathfrak p}\ge0\) for the common coefficient content order of the raw \(B=\beta_1F_0-\beta_0F_1\) at this prime. Since at least one of \(\beta_0,\beta_1\) is a unit, the row \((\beta_1,-\beta_0)\) extends to a matrix in \(\mathrm{GL}_2(\mathcal O_{\mathfrak p})\). Apply this matrix to the lift pair. Its resultant is unchanged up to a unit, since the transformation rule is multiplication by the determinant to degree \(D\). The row equal to raw \(B\) is divisible in all coefficients by a local uniformizer to the power \(g_{\mathfrak p}\); homogeneity of the resultant in this row gives \(D g_{\mathfrak p}\le R_{\mathfrak p}\). For locally primitive input coordinates, the output tuple may have minimum valuation \(u_{\mathfrak p}\ge0\). By the defining normalization of the projective determinant,
\[
 \nu_{\mathfrak p}(a_n,\beta)
 =v_{\mathfrak p}(B;x)+g_{\mathfrak p}-u_{\mathfrak p}
 \le v_{\mathfrak p}(B;x)+g_{\mathfrak p}.
 \tag{16}
\]
Here the left occurrence of \(B\) in the \(v_{\mathfrak p}(B;x)\) notation is coefficient-primitive; the scalar raw content is added explicitly. Consequently
\[
 \sum_{\mathfrak p}\frac{g_{\mathfrak p}\log N\mathfrak p}{e_K}
 \le \frac1D\sum_{\mathfrak p}\frac{R_{\mathfrak p}\log N\mathfrak p}{e_K}
 =O_{d,L}(H).
 \tag{17}
\]
This only needs the elementary resultant upper bound, and works regardless of the amount of cancellation in the output pair. In particular we do not rely on an unjustified assertion of good reduction or small coincidence order at a bad prime.

Let \(U_m\) be the normalized logarithmic mass of primes outside \(\mathcal B_L\) that have valuation exactly one with \(G_m\). By (15) these have actual coincidence valuation \(m\). Therefore \(0\le U_m\le V_{n,m}\), with \(U_m=0\) off \(\mathcal M_L\). Equations (13) and the elementary upper contact bound imply
\[
 |U_m-g_{L,m}h(x)|\le6 h(x)+O_{d,L,E}(H)
 \quad(m\in\mathcal M_L).
 \tag{18}
\]
Indeed removing \(\mathcal B_L\) from a unit-contact mass removes at most its logarithmic weight. The additive \(H\) errors here can be taken uniformly across the finite multiplicity labels at fixed \(d,L\).

We bound the entire remaining **valuation-weighted** mass. Outside \(\mathcal B_L\), primes not counted by any \(U_m\) have contact at least two with their unique positive-contact \(G_m\). The second bound in (13), multiplied by its label \(m\) and summed over all \(G_m\), bounds this weighted mass by \(6h(x)\sum_{m\in\mathcal M_L}m+O_{d,L,E}(H)\). At primes **inside** \(\mathcal B_L\), (16),(14) bound the actual weighted mass by that of the corresponding form contacts plus the raw content term (17). The portions of the form contacts of order at least two are bounded by exactly the same (13) estimates, this time applied over all primes (one could even combine the two sets without counting their bound twice). The remaining form unit contacts have weighted mass at most \(w(\mathcal B_L)\sum_{m\in\mathcal M_L}m=O_{d,L}(H)\). This remains valid if several forms meet the same bad prime, since we use an upper bound by a sum and do not classify it as a unit-contact success. We have proved
\[
 \sum_{r\ge1}r(V_{n,r}-U_r)
 \le C h(x)\sum_{m\in\mathcal M_L}m+O_{d,L,E}(H)
 \tag{19}
\]
for an absolute \(C\); all differences are nonnegative. Combining (18),(19) gives
\[
 \sum_{m\ge1}m\,|V_{n,m}-g_{L,m}h(x)|
 \le C' h(x)\sum_{m\in\mathcal M_L}m+O_{d,L,E}(H).
 \tag{20}
\]
The absolute coefficient multiplying the label sum in (20) is independent of the fixed depth \(L\). Unlike a bound using \(\max m\) times the number of all \(d^L\) geometric preimages, the label-sum estimate of §2 makes (20) asymptotically sharp. This argument controls the full all-prime weighted norm with arbitrarily large valuations, not just each entry at bounded \(m\). No previous-coincidence exclusion or earlier-prime estimates are needed here, since we include all contacts.

## 4. Uniform limit and moving local-height sets

By the canonical height comparison for degree-\(d\) maps (from homogeneous resultant identities and telescoping),
\[
 |h(a_j)-d^j A|\le O_d(1+h(f)),\qquad
 h(x)=d^{n-L}A+O_d(H).
 \tag{21}
\]
Use (1). Since \(\sum_m m g_{L,m}=d^L\), dividing (20) by \(d^n A\), replacing \(h(x)/(d^n A)\) by \(d^{-L}\), and using the bound on the label sum from §2 yields
\[
 \left\|\frac{V_n}{d^n A}-d^{-L}g_L\right\|_*
 \le O_d((L+1)(\gamma_d/d)^L)
       +O_{d,L,E,C}(d^{-n}) .
 \tag{22}
\]
For each accuracy choose a fixed \(L\) sufficiently large so that the first term and (11) are smaller than the desired bound. Then choose \(n>L\) sufficiently large with these fixed parameters. This proves the uniform weighted limit (5) on the entire family, conditional only on (12). In particular summing the normalized masses multiplied by their index yields (6), and summing without that multiplier establishes the radical mass conclusion.

For a set \(S_n\) as in (7), truncate the valuations at an arbitrary integer \(M\). The contribution of valuation at most \(M\) from these primes to their normalized weighted contact is at most \(M\) times the left side of (7), which tends to zero for fixed \(M\). The remaining contribution is at most the full weighted tail of the normalized vector \(V_n/(d^n A)\) at these indices. By (5) and the uniform tail of \(\rho\), this can be made uniformly arbitrarily small by choosing \(M\) large first. This proves the moving-set finite-place assertion.

For the infinite places write the usual local determinant proximity with the maximum norm:
\[
 \lambda_v(P,Q)=\log\frac{\|P\|_v\|Q\|_v}
                            {|P_0Q_1-P_1Q_0|_v}.
\]
Use standard product-formula normalizations, so that the local degrees at archimedean places enter with multiplicity one or two and the nonarchimedean normalized sum of the local quantities is \(e_K^{-1}\sum_{\mathfrak p}\nu_{\mathfrak p}\log N\mathfrak p\). The product formula for the nonzero determinant gives the exact equality of the sum of all these local quantities with \(h(P)+h(Q)\). At any archimedean embedding the maximum-norm triangle inequality gives \(\lambda_v\ge-\log2\) (in absolute value before the complex-place weight). Therefore the sum of positive archimedean proximities differs from the ordinary signed archimedean sum by at most \(\log2\) after normalization by field degree. By (1),(21), \((h(a_n)+h(\beta))/(d^nA)\to1\) uniformly, while (6) says the normalized finite sum tends to that same value. The normalized sum of positive archimedean proximities thus tends uniformly to zero, since \(A\ge1/C\). Combining with (7) proves all of Theorem 1(c).

When \(\beta\) is exceptional, each depth-\(L\) fiber contains only its unique periodic predecessor, of local degree \(d^L\), so \(B\) in (14) is a power of a linear form \(G\). At all good primes the contact radical mass is bounded by \(N(G,x)\le h(x)+O_{d,L}(H)\), and bad primes add \(O_{d,L}(H)\) to the radical mass regardless of their valuations. Divide by \(d^nA\), use (21), and then send fixed \(L\) large to prove uniform vanishing of the normalized unweighted mass. This uses no (12). However weighted mass can escape to arbitrarily large valuation labels or to the infinite places: for \(f(z)=z^d,\beta=0,a=q\) an integer \(q>1\), all finite coincidences occur at the primes of \(q\), with their valuations multiplied by \(d^n\). Their normalized weighted mass is exactly one while every bounded index eventually vanishes. The same exceptional target with \(a=1/q\) has no finite coincidences at all and its high proximity occurs at infinity. Both are wandering rational inputs obeying (1) for a suitable fixed \(C\). Hence nonexceptionality is essential for a tight normalized weighted distribution and the stated uniform local-height conclusion.

Together these proofs establish the theorem.

## 5. Examples and exact prior scope

For a nonperiodic target outside the forward critical orbit, all preimages are simple, and \(\rho_1=1\), with no other positive coefficients. For a periodic target outside the forward critical orbit, the cycle local degree is \(b=1\), so the first-hit mass \(\sigma_1=1-d^{-p}\) becomes \(\rho_1=1\) after geometric renewal. This recovers the natural asymptotically squarefree all-contact law in these situations.

For a fixed point with local degree \(b>1\) that is nonexceptional, even if every off-cycle branch has first-hit degree one, the repeated cycle traversals create support at \(b^j\), with \(\rho_{b^j}=d^{-j}\sigma_1\); the weighted distribution is a geometric mass of ratio \(b/d\). In more general cases distinct renewal terms may reach the same valuation, and the sum in (4) includes their actual overlaps rather than treating them as distinct labels.

The earlier primitive valuation histogram [2] gives the same first-hit coefficients but does not retain repeated target-cycle contacts. The present weighted norm and uniform all-prime result use the exact full fibers grouped by multiplicity, the uniform subdegree bound on nonexceptional cycles, and explicit control of bad-prime coefficient content. Classical dynamical approximation results, as well as uniform integrality-count and primitive existence results, remain credited for their actual scope. We make no claim to prove the assumed moving-forms inequality, nor a new unconditional version of Silverman's theorem. No assertion is made that the local-height convergence holds uniformly without (1), at exceptional targets, or in arbitrary higher-dimensional arithmetic dynamics.

[1] B. Stone, *Exact valuation-one primitive-prime mass for rational-map orbits*, January 1, 2027. Immutable companion https://github.com/blakestone-x/math/blob/0373e0ff507233287acb389820f954d04cde2a9f/Number-Theory/GrattonNguyenTucker-Goel-GeneralRationalMaps-ExactValuationOnePrimitiveMass-UniformBackwardTreeCoefficient-20270101/paper.md , §§2–3, 7; moving form normalizations, height bounds, first-hit coefficient and generated-field scope.

[2] B. Stone, *The complete primitive-prime valuation distribution in rational-map dynamics*, January 1, 2027. Immutable companion https://github.com/blakestone-x/math/blob/2b5c7a6e50bf812a7295492cf52f0e8636ec41fc/Number-Theory/GrattonNguyenTucker-Goel-GeneralRationalMaps-ExactValuationOnePrimitiveMass-UniformBackwardTreeCoefficient-20270101/CompletePrimitiveValuationDistribution/paper.md , geometric §3 and primitive arithmetic law (with the linked uniform all-prime weighted extension). The first-hit local degree bound, finite correction series and first-hit count approximations are credited here.

[O] OpenAI, *The abc conjecture*, December 11, 2026, family 383, Theorem B, moving binary forms, exact immutable primary statement https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L188-L198 .

[S] J. H. Silverman, *Integer points, Diophantine approximation, and iteration of rational maps*, Duke Math. J. 71 (1993), 793–829. Classical unconditional dynamical Lang–Siegel approximation in dimension one for fixed inputs and finitely many places.

[M] Y. Matsuzawa, *Growth of local height functions along orbits of self-morphisms on projective varieties*, Int. Math. Res. Not. 2023, 3533–3575, DOI 10.1093/imrn/rnab341, https://arxiv.org/abs/2005.08093 . Introduction, Question 1.1(2), and discussion immediately preceding §1.1 explicitly credits the dimension-one result of [S]; higher-dimensional extensions.

[G] D. Goel, *The Uniform Dynamical S-Unit Conjecture Holds with Linear Bounds; Dynamical Lang Captures Minimal Resultants*, Hexagon 2612.01670v1, December 13, 2026, https://hexagonmath.org/pdf/2612.01670v1 . Theorems 1.1–1.2, uniform orbit S-unit/coset hits, relative S-integrality and ordinary primitive-divisor bounds. These are distinct from the logarithmic valuation distribution.


[HS] L.-C. Hsia and J. H. Silverman, *A quantitative estimate for quasiintegral points in orbits*, Pacific J. Math. 249 (2011), 321–342, DOI https://doi.org/10.2140/PJM.2011.249.321, https://arxiv.org/abs/0910.4498 . Theorem 11, quantitative fixed finite-place-set quasi-integral orbit bound for nonexceptional targets.

[Y] J. W. Yap, *S-Integral Points in Orbits on \(\mathbb P^1\)*, https://arxiv.org/abs/2312.05094 . Theorems 1.1–1.2, cardinality-dependent quasi-linear count of S-integral hits and height dependence.
