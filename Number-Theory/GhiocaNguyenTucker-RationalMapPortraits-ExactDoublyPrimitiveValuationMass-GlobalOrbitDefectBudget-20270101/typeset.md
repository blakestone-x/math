# Exact doubly primitive valuation masses for dynamical portraits

Blake Stone — January 1, 2027

## Abstract

Ghioca, Nguyen and Tucker established conditional existence of squarefree doubly primitive divisors in almost all admissible dynamical portraits using a truncated Vojta inequality on \(\mathbb P^1\times\mathbb P^1\). We give an exact quantitative portrait law conditional on the fixed-degree moving-binary-forms inequality reported in December 2026. For rational maps of bounded degree and controlled-height wandering orbits, the primitive-prime logarithmic valuation distribution at reduction portrait \((m,n)\), normalized by \(d^{m+n}\widehat h_f(a)\), converges as \(n\to\infty\), uniformly in the preperiod \(m\ge0\) and in the maps, points and fields. Its finite rational coefficient vector is obtained by counting first entries into the wandering orbit, with local degrees. The degree-weighted sum is one at \(m=0\) and \(1-e_{f^{m-1}(a)}(f)/d\) for \(m\ge1\). For each orbit, at most \(2d-2\) indices \(m\) can depart from the generic profile concentrated at valuation one; uniformly their remaining deviation at large \(m\) decays as \(O(d^{-m})\). Both unweighted and valuation-weighted distributions converge uniformly over good-reduction primes. The squarefree coefficient is positive exactly when the first-entry tree has infinitely many simple descendants, which is the preperiod admissibility condition of the source. The new asymptotic concerns \(n\to\infty\); the separate fixed-period problem of [DP] is not claimed here.

## 1. Model and theorem

Let \(K\) be a number field of degree \(e\le E\). Fix degree \(d\ge2\) and a rational map \(f:\mathbb P^1_K\to\mathbb P^1_K\) with a wandering point \(a\in\mathbb P^1(K)\). Write \(a_j=f^j(a)\), \(A=\widehat h_f(a)>0\), and use the actual projective map coefficient height of the given coordinate model. Assume for a fixed constant \(C>0\) that
\[
 H=1+h(f)+\delta_K\le C A,\qquad
 \delta_K=\frac{\log|\operatorname{Disc}K|}{[K:\mathbb Q]} .
\tag{1}
\]
This is a base-map scale restriction; the moving target \(a_m\) need not itself have small height relative to \(A\).

For a good-reduction finite prime \(\mathfrak p\), the reduction of \(f\) is a degree-d morphism on the residue-field projective line. The reduction of \(a\) has **portrait \((m,n)\)** when its exact preperiod is \(m\ge0\) and the eventual cycle has exact period \(n\ge1\), as in [DP, Definition 1.1]. Denote the normalized integral valuation of the homogeneous determinant of two distinct points after separately making their local coordinates primitive by \(\nu_{\mathfrak p}(P,Q)\). For \(r\ge1\) define
\[
 Z_{m,n,r}=\frac1e\sum_{\substack{\mathfrak p\ {\rm good}:\
             \operatorname{portrait}_{\mathfrak p}(a)=(m,n)\\
             \nu_{\mathfrak p}(a_{m+n},a_m)=r}}
               \log N\mathfrak p .
\tag{2}
\]
Every prime contributing has a positive coincidence order by the portrait condition. This projective notion also measures coincidence at infinity; when both points are affine and the common reduction is finite, it is exactly the valuation of their affine difference used in [DP]. We exclude bad-reduction primes in (2) because the finite-field degree-d portrait is defined at good primes.

Let \(\mathcal O=\{a_j:j\ge0\}\) be the geometric forward orbit, whose points are mutually distinct. For \(L\ge1\) and \(m\ge0\), define the finite set
\[
 T_{m,L}=\{y\in\mathbb P^1(\overline K):
       f^L(y)=a_m,\ f^j(y)\notin\mathcal O\ (0\le j<L)\}.
\tag{3}
\]
Thus y enters the actual forward orbit **for the first time** at depth L, at its point \(a_m\). If \(m=0\), this is simply the full depth-L backward fiber. If \(m\ge1\), it is the full depth-L fiber of \(a_m\) with the depth-\((L-1)\) fiber of \(a_{m-1}\) removed. Indeed any earlier entry at \(a_u\) would imply \(u+L-j=m\) for its entry depth \(j<L\), since the orbit points are distinct, and hence the predecessor at depth \(L-1\) would necessarily be \(a_{m-1}\). Conversely visiting that predecessor is an earlier entry. In particular all allowed roots are nonperiodic since their image \(a_m\) is wandering.

Put \(M_d=2^{2d-2}\) and
\[
 t_{m,L,r}=|\{y\in T_{m,L}:e_y(f^L)=r\}|.
\tag{4}
\]
Here \(e_y\) denotes the local degree of the stated morphism. We denote vectors by bold notation, \(\mathbf e_r\) is the coordinate unit of index r, and their ordinary and weighted \(\ell^1\) norms are \(\|\mathbf u\|_1=\sum_r|u_r|\) and \(\|\mathbf u\|_{1,w}=\sum_r r|u_r|\). For \(m=0\) we may use the depth-zero vector \(\mathbf e_1\), for which the exact first visit is immediate.

**Theorem 1 (uniform two-index portrait law).** Assume the reported moving-binary-forms inequality of OpenAI, December 11, 2026, Theorem B, in the exact form (9) below. Then for each \(f,a,m\) the finite vector
\[
 \boldsymbol\theta_m=(\theta_{m,1},\ldots,\theta_{m,M_d}),\qquad
 \theta_{m,r}=\lim_{L\to\infty} d^{-L} t_{m,L,r},
\tag{5}
\]
exists and is nonnegative. Its entries are rational, exactly computable from algebraic input and the integer \(m\). For every \(L\ge1\) the normalized vector error is at most \((6d-6)d^{-L-1}\) in ordinary \(\ell^1\). Uniformly over all inputs satisfying (1) at fixed \(d,E,C\), and **simultaneously over all integers \(m\ge0\)**,
\[
 \lim_{n\to\infty}\ 
 \sum_{r\ge1} r\left|\frac{Z_{m,n,r}}{d^{m+n}A}-\theta_{m,r}\right|=0
 \quad(\theta_{m,r}=0\ {\rm for}\ r>M_d).
\tag{6}
\]
In particular the same holds in unweighted \(\ell^1\). The weighted sum of the limiting vector is exactly
\[
 \sum_r r\theta_{m,r}=
 \begin{cases}
 1,&m=0,\\
 1-e_{a_{m-1}}(f)/d,&m\ge1.
 \end{cases}
\tag{7}
\]
Thus ordinary positive logarithmic primitive portrait mass is equivalent to \(m=0\) or a nontotally-ramified orbit predecessor at \(m\ge1\), and its coefficient if positive is at least \(1/(dM_d)\). For \(m\ge1\) with totally ramified predecessor, no good-reduction prime has portrait \((m,n)\), for any n.

The valuation-one coefficient is positive exactly when the simple first-entry inverse tree at \(a_m\) is infinite. Equivalently for \(m=0\), \(f\) is dynamically unramified over \(a\); for \(m\ge1\) there is a simple preimage \(y\ne a_{m-1}\) of \(a_m\) over which \(f\) is dynamically unramified. These are precisely the geometric conditions \(m\in A_1(f,a)\) in [DP, Definition 1.5(i)]. Every positive valuation-one coefficient is bounded below by a positive constant depending only on d. Hence, under (1), there is a uniform threshold in n for positive squarefree projective portrait mass at all these admissible preperiods. The theorem does not claim an analogous result with n fixed and \(m\to\infty\), which involves the separate admissibility condition \(n\in A_2(f)\) in [DP, Definition 1.5(ii)].

**Theorem 2 (global defect budget and double-limit law).** Without any conditional arithmetic hypothesis, the coefficient vectors in (5) satisfy the following statements for every characteristic-zero map of degree d and wandering point. Define \(\boldsymbol\lambda_0=\mathbf e_1\) and \(\boldsymbol\lambda_m=(1-1/d)\mathbf e_1\) for \(m\ge1\).

* At most \(2d-2\) indices \(m\ge0\) have \(\boldsymbol\theta_m\ne\boldsymbol\lambda_m\).
* For algebraic input with \(\widehat h_f(a)=A>0\),
\[
 \sum_{m\ge0} d^m\|\boldsymbol\theta_m-\boldsymbol\lambda_m\|_1
 \le \frac3A\sum_{c\ {\rm critical}}(e_c(f)-1)\,\widehat h_f(c).
\tag{8}
\]
In particular the right side is \(O_{d,C}(1)\) when (1) holds. Thus \(\|\boldsymbol\theta_m-(1-1/d)\mathbf e_1\|_1=O_{d,C}(d^{-m})\) uniformly for \(m\ge1\). Combining with Theorem 1, as both \(m,n\to\infty\) the full weighted distribution converges uniformly to the generic vector \((1-1/d)\mathbf e_1\). In this range almost all normalized primitive portrait mass is at valuation one, with coefficient exactly \(1-1/d\). Since the support size of the coefficient vector is fixed by d, the assertion about the double limit also holds in the weighted norm.

The conditional input to Theorem 1 is not needed for the bare geometric vector identities of Theorem 2. Under a separately reported conditional dynamical Lang theorem, the height scale (1) holds in canonical-height-controlled models, for example minimizing K-coordinate models with field generated by their map coefficients and wandering point; the precise argument and the necessity of a discriminant restriction are given in [S, §7]. We retain that distinction. No unconditional number-field primitive-prime mass theorem is asserted.

Historical primary source: Ghioca, Nguyen and Tucker [DP], arXiv:1608.01361, *Squarefree doubly primitive divisors in dynamical sequences*, Math. Proc. Camb. Phil. Soc. 164 (2018), DOI 10.1017/S0305004117000500. Their Definition 1.1 defines the portrait and the affine squarefree refinement. Their Theorems 1.2 and 1.8, Proposition 7.2 and Theorem 6.4 prove conditional number-field existence in the corresponding scopes for fixed maps and fields (uniform in a positive lower canonical-height bound), assuming a truncated Vojta conjecture for \(\mathbb P^1\times\mathbb P^1\); they obtain the function-field result unconditionally. Proposition 7.10 proves that the admissibility sets are cofinite. The cyclic/predecessor obstruction is already explicit in their Definition 1.5 and Lemma 6.1, and their large-\(m\) avoidance argument (6.3) uses bounded height of critical points of a fixed iterate. These conclusions and techniques are antecedents. The contribution here is the exact weighted primitive-prime valuation profile, the uniformity over varying maps and fields satisfying (1) by a moving *one-dimensional* forms inequality, the global numerical defect budget over preperiods and the uniform asymptotic coefficient. No claim is made of a first existence theorem or of solving the different fixed-period portion of [DP].

## 2. Arithmetic local-form tools

We use the precise local-form facts of [S, §2] and [V, §2], recalled here to make the estimates transparent. For a nonzero homogeneous binary form \(F\) of degree r and a point x off its zero divisor, normalize the coefficients of F and the coordinates of x separately at every finite prime, each to integrality with minimum valuation zero. Let \(N(F,x)\) be the sum of the resulting value valuations with weights \(\log N\mathfrak p/e\), let \(N^{(1)}(F,x)\) count positive valuation primes once, and let \(N^{=1}(F,x)\) count exactly unit valuations. Assume the reported moving-binary-forms inequality [O, Theorem B] for fixed field degree bound E, degree r≥3 and \(\eta>0\):
\[
 (r-2-\eta)h(x)\le N^{(1)}(F,x)+
        O_{E,r,\eta}(1+h(F)+\delta_K)
\tag{9}
\]
for squarefree binary forms \(F\) over \(K\). The absolute projective heights here agree with [O], whose separate primitive normalization is explicit. By the product formula,
\(N(F,x)\le r h(x)+h(F)+\log(r+1)\).
Hence for each bounded degree, at \(\eta=1\),
\[
 \begin{aligned}
 N^{=1}(F,x)&\ge (r-6)h(x)-O(1+h(F)+\delta_K),\\
 N(F,x)-N^{(1)}(F,x)&\le 3h(x)+O(1+h(F)+\delta_K).
 \end{aligned}
\tag{10}
\]
These also hold for degrees zero, one and two by direct nonnegativity/contact upper bounds; take the constant form to have no contact. The lower estimate uses \(N^{=1}\ge2N^{(1)}-N\). The total **valuation-weighted** contact mass at primes with valuation at least two is at most \(2(N-N^{(1)})\), because \(v\le2(v-1)\) for integers \(v\ge2\).

Write \(f=[F_0:F_1]\) using a coprime degree-d binary lift. For a fixed iterate L its compositional lift \([F_0^{[L]}:F_1^{[L]}]\) has coefficient height \(O_{d,L}(1+h(f))\). For a target point b define \(B_{u,b}=b_1F_0^{[u]}-b_0F_1^{[u]}\), including \(u=0\) by the identity map. Each nonzero form and each of its homogeneous factors of fixed bounded degree has coefficient height \(O_{d,L}(1+h(f)+h(b))\), by fixed polynomial expressions and the product of Mahler measures at archimedean places together with Gauss-norm multiplicativity at finite places. At good reduction primes, the normalized valuation \(v_{\mathfrak p}(B_{u,b};x)\) equals \(\nu_{\mathfrak p}(f^u(x),b)\). For a factorization of a form, its normalized contact valuation equals the sum of the normalized factor contacts with their multiplicities. If two forms of bounded degree are coprime, the total normalized weight of primes where their primitive reductions have a common geometric root is \(O_{d,L}(1+h(G)+h(G'))\), by their nonzero resultant and the product formula. Constant forms are ignored in common-root tests. These estimates are justified directly in [S, §2] and apply to rational maps including infinity.

Finally the standard canonical-height comparison and determinant contact bound, derived in the same section, are
\[
 \begin{aligned}
 h(a_j)&=d^j A+O_d(1+h(f)),\\
 e^{-1}\sum_{\mathfrak p:\,P\equiv Q}\log N\mathfrak p
         &\le h(P)+h(Q)+\log2 \qquad(P\ne Q).
 \end{aligned}
\tag{11}
\]
In particular under (1), \(H_m:=1+h(f)+h(a_m)+h(a_{m-1})+\delta_K=O_{d,C}(d^m A)\) for \(m\ge1\). At m=0 omit the \(a_{m-1}\) term and the same bound holds. This is the moving target scale throughout.

## 3. Geometric coefficients, disjoint trees and defect costs

For the set (3), all intermediate orbit points before entry are distinct, since a repetition would make y preperiodic and it cannot subsequently hit a wandering point. By Riemann–Hurwitz, the sum over geometric critical points c of \(q_c-1\), where \(q_c=e_c(f)\ge2\), equals \(2d-2\). Therefore every first-entry path has local degree at most \(\prod_c q_c\le 2^{2d-2}=M_d\), using \(q\le2^{q-1}\). This proves the finite degree-class support.

All the sets \(T_{m,L}\) with \(m\ge0,L\ge1\) are pairwise disjoint, across **both** indices: a point outside \(\mathcal O\) has a unique first entry time and entry point if it ever enters. A child of any \(y\in T_{m,L}\) is again outside \(\mathcal O\), since \(f(\mathcal O)\subset\mathcal O\), and it belongs to \(T_{m,L+1}\). Conversely all points in the latter set arise this way. There are no later injections from within \(\mathcal O\).

For \(m=0\), the depth-one vector is obtained from \(d\mathbf e_1\) by replacing, for each critical point \(c\) with \(f(c)=a_0\), the \(q_c\) copies at degree one by a single at local degree \(q_c\). Set \(q_m=0\) for \(m=0\); for \(m\ge1\) put \(q_m=e_{a_{m-1}}(f)\). Then in every case
\[
 \mathbf t_{m,1}=(d-q_m)\mathbf e_1+
  \sum_{\substack{c\ {\rm critical}:f(c)=a_m\\
                     c\ne a_{m-1}\ {\rm if}\ m\ge1}}
         (\mathbf e_{q_c}-q_c\mathbf e_1).
\tag{12}
\]
If \(q_m=d\), the off-predecessor fiber is empty, as it must be. For \(L\ge1\), write \(r_y=e_y(f^L)\) for \(y\in T_{m,L}\). Its preimages would give d copies of degree \(r_y\) without criticality; a critical child of local degree \(q_c\) gives one of degree \(q_c r_y\), replacing \(q_c\) copies. Thus
\[
 \begin{aligned}
 \mathbf t_{m,L+1}&=d\mathbf t_{m,L}+\mathbf C_{m,L},\\
 \mathbf C_{m,L}
   &=\sum_{\substack{c\ {\rm critical}\\f(c)\in T_{m,L}}}
        (\mathbf e_{q_c r_{f(c)}}-q_c\mathbf e_{r_{f(c)}}).
 \end{aligned}
\tag{13}
\]
Each error costs at most \(q_c+1\le3(q_c-1)\) in \(\ell^1\). A critical point can contribute to at most one correction in (12) or (13) across all m,L, because its first entry into \(\mathcal O\) is unique. A critical predecessor on \(\mathcal O\) is excluded for its successor's initial layer in (12), and contributes to no off-orbit correction at any m.

It follows by dividing (13) by \(d^{L+1}\) that
\[
 \boldsymbol\theta_m=d^{-1}\mathbf t_{m,1}
        +\sum_{L\ge1}d^{-L-1}\mathbf C_{m,L},
 \qquad
 \|\boldsymbol\theta_m-d^{-L}\mathbf t_{m,L}\|_1
       \le (6d-6)d^{-L-1}.
\tag{14}
\]
The series has finite support, since each correction has to involve a critical point. This gives rationality and the uniform finite-depth error. Every local degree is ≤\(M_d\), so the norm error multiplied by M gives a weighted norm error. As in [S, §3] and [V, §3], all necessary critical points and their local degrees can be computed with algebraic arithmetic in finitely many charts. For each fixed m, determine whether a critical point or critical value reaches \(a_m\) by the effective height-escape and orbit-repeat procedure of [S, §3]: a computable bound \(M(f)\) in \(h(f(y))\ge d h(y)-M(f)\) gives an escape cutoff larger than \(\max(h(a_m),M(f)/(d-1))+1\); interleave exact algebraic orbit equality/repeat tests with lower rational approximations to heights. A point that escapes thereafter increases in height beyond the target, while a nonescaping fixed-field orbit must repeat by Northcott. If a hit is found, test the predecessor at depth \(L-1\) to determine whether the entry is allowed, and multiply local degrees along the preceding path to identify its correction in (12) or (13). If the critical point itself is the excluded predecessor it is treated by \(q_m\). This finite procedure computes the rational sum (14). It does not decide or require simultaneous first-entry tests against the whole infinite orbit and makes no complexity claim.

Taking the scalar product with the vector of degree weights \(r\), every term of \(\mathbf C_{m,L}\) has weighted sum zero, as does every correction in (12). This also follows directly from multiplicity counts in the complementary fiber: the excluded predecessor branch at depth L has total multiplicity \(q_m d^{L-1}\). Thus
\(\sum_r r t_{m,L,r}=(d-q_m)d^{L-1}\); dividing and passing to the limit gives (7). The positivity and uniform lower bound of the ordinary coefficient follow because all indices are at most \(M_d\), and when \(d-q_m>0\) the weighted sum is at least \(1/d\). When \(q_m=d\), \(a_{m-1}\) is the only preimage of \(a_m\) with degree d. At good reduction primes the primitive fiber form is a scalar multiple of the predecessor linear form to power d, whose primitive reduction has only that root. Hence whenever the target returns after n steps, the preceding iterate reduces to the orbit predecessor, so its preperiod is smaller than m (formal portrait criterion in §4). This excludes every such portrait at good primes.

### Exact global budget

If \(\boldsymbol\theta_m\) differs from \(\boldsymbol\lambda_m\), the right side of (12)–(14) must include either a critical orbit predecessor (if \(m\ge1\)), a critical initial off-orbit child, or a critical correction at later depth. These critical points are globally disjoint across m by uniqueness of first entry as above. Hence at most the number of distinct critical points, which is at most \(2d-2\), of the coefficient vectors can differ from their generic values. This includes m=0.

For the quantitative weighted budget (8), an off-orbit critical point contributing at an initial depth \(j=1\) or later depth \(j=L+1\) satisfies \(f^j(c)=a_m\). Thus
\[
       d^{m-j}=\widehat h_f(c)/A .
\tag{15}
\]
The coefficient correction from that point has norm at most \(3(q_c-1)d^{-j}\). If the point is the critical predecessor itself, \(f(c)=a_m\) and the normalized baseline defect is only \((q_c-1)/d\), so the same estimate with j=1 applies. Multiplying each inequality by \(d^m\), summing over m, and counting each critical point at most once gives exactly (8). Its right side is bounded in terms of d and C under (1), because the critical locus has a fixed bounded-degree homogeneous equation whose coefficient height is \(O_d(1+h(f))\) (the determinant of derivatives of the homogeneous lift, or the corresponding projective derivative). Each geometric critical-point height is consequently \(O_d(1+h(f))\) by the factor-height estimate, and its canonical height is at most its ordinary height plus \(O_d(1+h(f))\) by (11). Combined with \(1+h(f)\le C A\) and total ramification \(2d-2\), this yields the stated bound and proves all of Theorem 2's geometric assertions.

### Valuation-one positivity and admissibility

The simple-root subtrees of (12)–(13) are obtained by retaining only local degree-one edges. If there are infinitely many simple first-entry points, one of the finitely many simple initial branches has an infinite descendant tree, with nonempty layers at every depth. For m=0 one may alternatively start at the target itself. Layers in this nonperiodic subtree are pairwise distinct, so only at most \(B=2d-2\) layers contain a critical value. Outside those layers every point gives d simple children. Let \(M=4d-3\) and \(q=\lceil\log_d M\rceil\). Among the first \((B+1)q+B\) transitions starting at the chosen infinite branch there is a run of q good transitions, forcing at least M simple descendants at a bounded depth \(L\le1+(B+1)q+B\) in \(T_{m,L}\). No later injection to simple-root classes occurs. Their total deficit in descendant counts across later depths is at most \(4d-4\): each critical child of local degree \(p\ge2\) removes p children from the simple class, \(p\le2(p-1)\), and critical values occur at disjoint first-entry levels. Thus their limiting normalized coefficient is at least
\(d^{-L}(M-(4d-4)/d)\ge d^{-L}\).
This is a positive lower bound depending only on d. Conversely finitely many simple first-entry points give zero simple counts for every sufficiently large depth. For m≥1, an infinite simple subtree is equivalent to the existence of an off-predecessor simple preimage dynamically unramified over itself; for m=0 it is the dynamically unramified target condition itself. This proves the exact characterization stated in Theorem 1 and matches [DP, A1]. In the zero-coefficient case, choosing a depth with no admissible simple roots also shows that no good squarefree portrait prime occurs at sufficiently large n for this fixed \(m,f,a,K\): the excluded predecessor factors cannot occur at an exact portrait, and remaining factors have multiplicity at least two. We establish the underlying local implication in the next section.

## 4. The uniform exact arithmetic distribution

Fix a depth \(L\ge1\), chosen independently of \(m,n,f,a,K\), and suppose \(n>L\). Write
\[
       x=a_{m+n-L},\qquad \beta=a_m,\qquad
       \beta^-=a_{m-1}\ \text{ if }m\ge1 .
\]
The binary form \(B_{L,\beta}\) is nonzero and does not vanish at x, because \(a_{m+n}\ne a_m\). Its roots with multiplicity are the depth-L fiber over \(\beta\). If \(m\ge1\), let \(B_-=B_{L-1,\beta^-}\). Every root of \(B_-\) is an excluded root of \(B_{L,\beta}\), and their multiplicities are multiplied by \(q_m=e_{a_{m-1}}(f)\). Conversely all excluded roots belong to this predecessor fiber. If \(m=0\) there is no excluded part.

For each \(1\le r\le M_d\), let \(G_r\) be the squarefree form of degree \(t_{m,L,r}\) having exactly the allowed roots of local degree r, taking 1 for an empty class. The sets are Galois stable; one obtains the forms by grouping irreducible factors of \(B_{L,\beta}\). We have, up to a nonzero scalar,
\[
 B_{L,\beta}=\left(\prod_{r=1}^{M_d}G_r^{\,r}\right)
 \begin{cases} 1,&m=0,\\ B_-^{\,q_m},&m\ge1.\end{cases}
\tag{16}
\]
All nonconstant factors shown are pairwise coprime; their heights are \(O_{d,L}(H_m)\) by §2. Define \(\mathcal R\) to consist of the good-reduction primes at which any two distinct nonconstant factors shown in (16) have a common geometric root upon primitive reduction. Their total normalized weight is \(O_{d,L}(H_m)\) by the resultant bound. No restriction on the absolute values or valuations of the moving target coordinates is used.

At any good prime, (16) and primitive local multiplicativity give the actual coincidence valuation
\[
 \nu_{\mathfrak p}(a_{m+n},a_m)
       =\sum_r r\,v_{\mathfrak p}(G_r;x)
          + q_m v_{\mathfrak p}(B_-;x)
\tag{17}
\]
where the last term is absent at \(m=0\). This identity is exact even at a prime of \(\mathcal R\). Moreover when \(m\ge1\), \(v_{\mathfrak p}(B_-;x)>0\) is precisely the equality
\(a_{m+n-1}\equiv a_{m-1}\pmod{\mathfrak p}\).

### The reduction-portrait criterion

At a good prime, if \(a_{m+n}\) reduces to \(a_m\), the latter reduction is on a cycle of period dividing n. It has exact period n if and only if it has no return at any \(1\le j\le n/2\). Indeed a proper divisor of n is at most n/2, and a return sooner than n contradicts exact period n. Conditional on exact period n of the reduction of \(a_m\), the original reduction has preperiod exactly m if and only if \(m=0\), or
\[
         a_{m+n-1}\not\equiv a_{m-1}\pmod{\mathfrak p}.
\tag{18}
\]
To prove this, if \(m\ge1\), the predecessor \(a_{m-1}\) is either nonperiodic, in which case the preperiod is exactly m, or periodic on the same cycle, in which case it must be the unique cyclic predecessor of \(a_m\), namely \(a_{m+n-1}\) after reduction. Conversely that equality puts it on the cycle, so the preperiod is smaller. This is the same predecessor obstruction as in [DP, Lemma 6.1]. Consequently any prime of portrait \((m,n)\) has zero contact with the predecessor factor in (17), irrespective of whether it belongs to \(\mathcal R\). When the excluded branch is the entire fiber, equality of \(a_{m+n}\) and target forces the excluded predecessor contact at good primes, proving the impossibility assertion of §3.

### Lower mass in each valuation class

At a good prime outside \(\mathcal R\) with contact one on \(G_r\), the other displayed factors have zero contact. Hence (17) gives actual valuation r and the preperiod condition (18), once exact period n is known. We remove primes where the period is a proper divisor of n. They lie in the union of the equality-prime sets \(a_{m+j}\equiv a_m\) with \(1\le j\le n/2\), by the period criterion. The actual points are distinct, so by (11) the weight of this union is at most
\[
 \sum_{1\le j\le n/2}[h(a_{m+j})+h(a_m)+\log2]
      =O_{d,C}\big(d^{m+n/2}A+(n+1)H_m\big).
\tag{19}
\]
This treats all m at once and requires no periodic-target orbit comparison, since the moving target itself is the selected orbit point. Bad-reduction primes have total weight \(O_d(H)\) by the map resultant estimate. Thus the logarithmic mass \(U_r\) of good primes outside \(\mathcal R\) with contact one on \(G_r\) and portrait \((m,n)\) satisfies
\[
 (t_{m,L,r}-6)h(x)-\Delta
       \le U_r\le t_{m,L,r}h(x)+\Delta,\qquad
 \Delta=O_{d,L,E,C}\big(d^{m+n/2}A+(n+1)H_m\big).
\tag{20}
\]
This uses (10) for each squarefree \(G_r\); the error constant \(\Delta\) is uniform over the finitely many classes and includes (19), resultant bad sets and the height term. Every such \(U_r\) consists of genuine valuation-r portrait primes, so \(Z_{m,n,r}\ge U_r\). Extend \(U_r\) by zero beyond \(M_d\).

### Weighted mass of every remaining class

At any good portrait prime, (17) has no predecessor term by (18). Its actual valuation is therefore \(\sum_{r=1}^{M_d}r v_{\mathfrak p}(G_r;x)\), even if several factors meet there. Outside \(\mathcal R\) at most one factor can contribute. If its contact is one, the prime was included in the corresponding \(U_r\). Every remaining good portrait prime outside \(\mathcal R\) therefore meets a \(G_r\) with contact at least two. Their total actual-valuation-weighted mass is bounded by \(\sum_{r\le M_d}r\) times the corresponding individual sums of local contact valuations at least two. By (10) this is \(O_d(h(x))+O_{d,L,E}(H_m)\), using the bounded number and multiplicity of classes. The constant in front of \(h(x)\) depends only on d and not on L.

For portrait primes in \(\mathcal R\), use the exact sum of contact valuations (17) with zero predecessor term. Each factor's contacts equal to one there contribute at most \(w(\mathcal R)=O_{d,L}(H_m)\), where \(w(S)=e^{-1}\sum_{\mathfrak p\in S}\log N\mathfrak p\); its contacts at least two contribute at most \(2(N-N^{(1)})\) times its multiplicity \(r\). Equation (10) thus again bounds the total actual valuation weight over the whole exceptional set by \(O_d(h(x))+O_{d,L,E}(H_m)\). This handles all large valuations without asserting they are uniformly bounded primewise. Crucially only good-reduction primes enter the definition of portrait in (2), so no uncontrolled bad-reduction valuation appears in (17). The earlier collision removal was unweighted in (20) but only pertains to the unit-contact \(U_r\) comparison, where multiplying by \(r\le M_d\) is harmless; no claim bounding the full valuation of nonportrait primes is needed.

We conclude
\[
 \sum_{r\ge1} r(Z_{m,n,r}-U_r)
               \le O_d(h(x))+O_{d,L,E}(H_m).
\tag{21}
\]
The summands are nonnegative. Combine (20), (21), and the fact that the \(U_r\) have fixed finite support, to obtain
\[
 \sum_{r\ge1}r|Z_{m,n,r}-t_{m,L,r}h(x)|
    \le O_d(h(x))+
         O_{d,L,E,C}\big(d^{m+n/2}A+(n+1)H_m\big).
\tag{22}
\]
This also gives the stated obstruction when no simple allowed roots exist at a fixed depth L: any good portrait prime has positive valuation in at least one allowed group and no excluded predecessor contact, so if every group has \(r\ge2\), (17) says actual valuation is at least two, even at primes in \(\mathcal R\).

### Uniform limit

Using \(H_m=O_{d,C}(d^m A)\) and (11),
\(h(x)=d^{m+n-L} A+O_d(H)\).
The weighted sum \(\sum_r r t_{m,L,r}\le d^L\), by (7)'s finite-fiber counterpart. Dividing (22) by \(d^{m+n} A\) and replacing \(t_{m,L,r}h(x)/(d^{m+n}A)\) by \(d^{-L}t_{m,L,r}\), we get
\[
 \sum_{r\ge1}r\left|
  \frac{Z_{m,n,r}}{d^{m+n}A}-d^{-L}t_{m,L,r}\right|
 \le O_d(d^{-L})+
    O_{d,L,E,C}\big(d^{-n/2}+(n+1)d^{-n}\big).
\tag{23}
\]
The constants are independent of m and all inputs. Combining with the geometric finite-depth estimate (14), whose weighted version just multiplies by \(M_d\), gives (6) by choosing L first and n sufficiently large thereafter. The uniform double limit of Theorem 2 follows from (8) and (6), again using the bounded support of \(\boldsymbol\theta_m\) to pass from unweighted to weighted coefficient errors. All the claims of Theorem 1 follow, including positivity of the ordinary and squarefree coefficients and their corresponding thresholds, by the positive-gap conclusions of §3.

## 5. Affine source convention and scope

Our primary definition (2) is projective and uses good-reduction primes. For a comparison with the precise affine convention in [DP, Definition 1.1], consider pairs whose two selected iterates \(a_m,a_{m+n}\) are finite affine points over K. At primes with finite common reduction, both affine values are locally integral, so their determinant contact valuation equals the valuation of their affine difference. To restrict the histogram to these primes, discard the primes where \(a_m\) has reduction infinity. Their total unweighted logarithmic weight is at most \(h(a_m)=O_{d,C}(d^mA)\). In the weighted norm their contribution also tends uniformly to zero as \(n\to\infty\): split valuations at \(M_d\), so the contribution with \(r\le M_d\) is at most \(M_d h(a_m)/(d^{m+n}A)=O_{d,C}(d^{-n})\), and the remainder with \(r>M_d\) tends uniformly to zero by (6) and the finite coefficient support. Hence the exact same normalized distribution law holds on the finite-reduction subset of those pairs, including squarefree primes in the source's affine definition. An affine squarefree portrait prime at which both values have reduction infinity need not be projectively squarefree: both affine values then have negative valuations, and if their affine difference has positive valuation one then their normalized determinant valuation is even larger, by the sum of the two denominator valuations. Such primes might contribute to the affine squarefree count but are confined to the same excluded denominator prime set, of unweighted weight \(O_{d,C}(d^mA)\). Thus the affine **valuation-one** source mass has the same limit. We do not assert equality of the higher affine valuations at primes with common reduction infinity. The full histogram theorem and its weighted law are stated in the natural projective convention or on the finite-reduction subset, where valuations coincide exactly.

The exclusion of bad reduction is also substantive: outside good primes one cannot apply the finite-field degree-d portrait criterion used here. No claim is made for a general bad-reduction dynamical convention. The base scale (1) is not removable by degree bounds alone, as the ramification example in [S, §7] shows for valuation-one finite primes in varying ambient fields; the good-reduction condition does not prevent extension ramification. All uses of the reported height inequality have fixed bounded degree, and no separate uniform exceptional-period claim or unconditional Vojta proof is made.

**Exact finite diagnostics.** The accompanying BigInt polynomial script checks 620 identities over ten polynomial and rational maps, with orbit targets \(m=0,\ldots,4\) and backward depths \(L=1,\ldots,4\): root multiplicity bounds, predecessor-fiber removal and weighted size, critical correction mass and global defect/exceptional-index budgets. These finite tests are not a verification of the assumed height inequality or of the general proof.

References:

- [DP] D. Ghioca, K. D. Nguyen, T. J. Tucker, *Squarefree doubly primitive divisors in dynamical sequences*, Math. Proc. Camb. Phil. Soc. 164 (2018), DOI https://doi.org/10.1017/S0305004117000500 , https://arxiv.org/abs/1608.01361 . Definition 1.1, Definition 1.5, Theorems 1.2, 1.8 and 6.4, Lemma 6.1, Proposition 7.2 and Proposition 7.10. Actual primary PDF https://arxiv.org/pdf/1608.01361 .
- [O] OpenAI, *The abc conjecture*, December 11, 2026, family 383, Theorem B (Moving binary forms), immutable primary statement https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L188-L198 .
- [S] B. Stone, *Exact valuation-one primitive-prime mass for rational-map orbits*, January 1, 2027. Companion, immutable https://github.com/blakestone-x/math/blob/0373e0ff507233287acb389820f954d04cde2a9f/Number-Theory/GrattonNguyenTucker-Goel-GeneralRationalMaps-ExactValuationOnePrimitiveMass-UniformBackwardTreeCoefficient-20270101/paper.md .
- [V] B. Stone, *The complete primitive-prime valuation distribution in rational-map dynamics*, January 1, 2027, companion, immutable https://github.com/blakestone-x/math/blob/2b5c7a6e50bf812a7295492cf52f0e8636ec41fc/Number-Theory/GrattonNguyenTucker-Goel-GeneralRationalMaps-ExactValuationOnePrimitiveMass-UniformBackwardTreeCoefficient-20270101/CompletePrimitiveValuationDistribution/paper.md . Sections 2–5 establish the one-target full histogram and fixed-input weighted law. The present result differs by the moving orbit target, exclusion of its actual predecessor branch, uniform double-index normalization, and global orbit defect budget.
