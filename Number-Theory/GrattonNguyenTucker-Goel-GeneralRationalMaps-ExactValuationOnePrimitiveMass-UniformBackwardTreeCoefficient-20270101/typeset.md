# Exact valuation-one primitive-prime mass for rational-map orbits

Blake Stone — January 1, 2027

## Abstract

Gratton, Nguyen and Tucker established conditional eventual squarefree primitive divisors in rational-map dynamics for dynamically unramified targets. We give a quantitative strengthening valid uniformly over controlled-height families of arbitrary rational maps, conditional on the reported moving-binary-forms inequality of December 11, 2026. The normalized logarithmic mass of valuation-one primitive primes has an exact limit. It equals the limiting fraction of distinct nonperiodic, unramified backward points whose first visit to the target occurs at the specified depth. This fraction is positive exactly for dynamically unramified targets, with a lower bound depending only on the map degree in that case. It is one for nonperiodic targets outside the forward critical orbit; for a periodic target of period \(p\) outside that orbit it is \(1-d^{-p}\). We give an explicit uniform truncation estimate for the backward-tree coefficient and prove that it is a rational number computable exactly from algebraic input. The field discriminant must be controlled: a degree restriction alone cannot give uniform valuation-one divisibility in arbitrary ambient extensions. Under the recently reported conditional dynamical Lang bound, the required height control holds in minimal coordinates and generated fields whenever the target's canonical height is controlled by that of the wandering point, in particular for preperiodic targets. The main mass theorem itself assumes only the moving-forms inequality and the stated height-control condition, not the dynamical Lang theorem.

## 1. Formulation, hypotheses and prior scope

Let \(K\) be a number field of degree \(e\le E\). Write \(h\) for the absolute logarithmic Weil height, also for the projective height of a nonzero homogeneous form or tuple of forms. Put \(\delta_K=e^{-1}\log|\operatorname{Disc}K|\). For distinct \(P,Q\in\mathbb P^1(K)\), define
\[
   \nu_{\mathfrak p}(P,Q)=v_{\mathfrak p}(P_0Q_1-P_1Q_0)
\]
after separately scaling each of the two homogeneous coordinate vectors to have minimum local valuation zero. This nonnegative integer is independent of the primitive representatives. In particular, \(\nu_{\mathfrak p}>0\) is equality of the two reductions in \(\mathbb P^1(\kappa(\mathfrak p))\).

Fix \(d\ge2\), choose a degree-\(d\) rational map \(f:\mathbb P^1_K\to\mathbb P^1_K\), a wandering point \(a\), and a target \(\beta\) not in the forward orbit \(\{f^j(a):j\ge0\}\). The latter exclusion is essential for the ordinary primitive-divisor convention: if an earlier term equals the target exactly, it is congruent to it at all primes. Write \(a_j=f^j(a)\) and \(A=\widehat h_f(a)>0\). Define
\[
 Z_n=\frac1e\sum_{\substack{\mathfrak p:\ \nu_{\mathfrak p}(a_n,\beta)=1;\\
                  \nu_{\mathfrak p}(a_j,\beta)=0\ (0\le j<n)}}
                    \log N\mathfrak p .
\tag{1}
\]
This is a logarithmic mass of valuation-one primitive prime ideals of the projective coincidence at time \(n\), not a count of primes. All primes of the specified field \(K\) are used in (1), not only those at which the given map coordinates have good reduction.

The mass theorem considers a fixed constant \(C>0\) and families satisfying
\[
 H:=1+h(f)+h(\beta)+\delta_K\le C A.
\tag{2}
\]
Here \(h(f)\) is the projective height of the coefficients of a pair of relatively prime binary forms representing \(f\) in the coordinates actually used in (1); no minimization is implicit in (2).

For an integer \(L\ge0\), let \(S_L=S_L(f,\beta)\) consist of the (geometric) nonperiodic points \(y\in\mathbb P^1(\overline K)\) such that
\[
 f^L(y)=\beta,\qquad e_y(f^L)=1,\qquad
 f^j(y)\ne\beta\quad(0\le j<L).
\tag{3}
\]
Thus the preimage is simple, its first visit to \(\beta\) occurs at depth \(L\), and it is not periodic. The degree-zero convention is \(S_0=\{\beta\}\) if \(\beta\) is nonperiodic, and \(S_0=\varnothing\) otherwise. Write \(s_L=|S_L|\).

**Theorem 1 (uniform exact mass law).** Assume the reported moving-binary-forms theorem of OpenAI (family 383, December 11, 2026), in the precise form (6) below. Then:

(a) For every \(f,\beta\) in characteristic zero the limit
\[
 \sigma(f,\beta)=\lim_{L\to\infty}\frac{s_L(f,\beta)}{d^L}
\tag{4}
\]
exists, lies in \([0,1]\), and satisfies
\[
 \left|\sigma(f,\beta)-d^{-L}s_L\right|\le
       \left(1+\frac{4d-4}{d}\right)d^{-L}.
\tag{5}
\]
The estimate is independent of coefficient heights, the target period, and the field.

(b) For fixed \(d,E,C\), as \(n\to\infty\), uniformly over all \(K,f,a,\beta\) satisfying the conditions above,
\[
 \frac{Z_n}{d^n\widehat h_f(a)}\longrightarrow \sigma(f,\beta).
\]
Equivalently, for every \(\epsilon>0\) there is \(N(d,E,C,\epsilon)\) such that the absolute difference is at most \(\epsilon\) for all \(n\ge N\) and all these inputs. The same law holds if finitely many prescribed residue characteristics are omitted, with the threshold also depending on them.

(c) The coefficient \(\sigma\) is positive exactly when \(f\) is dynamically unramified over \(\beta\): there are infinitely many distinct geometric points \(y\) for which some iterate sends \(y\) to \(\beta\) with local degree one. Moreover there is a number \(\gamma_d>0\) depending only on \(d\) such that every positive \(\sigma(f,\beta)\) is at least \(\gamma_d\).

(d) If \(\beta\) is outside the forward orbit of all critical points of \(f\) (meaning no \(f^j(c)=\beta\) for critical \(c\) and \(j\ge1\)), then \(\sigma=1\) when \(\beta\) is nonperiodic, and \(\sigma=1-d^{-p}\) when its exact period is \(p\).

In particular there is uniformly positive primitive logarithmic mass in case (c), subject to (2). In case \(\sigma=0\) the normalized mass tends uniformly to zero; in fact for each fixed map, target, field and wandering point, valuation-one primitive primes occur at only finitely many times in that case. For an explicitly given rational map and algebraic target, \(\sigma\) is rational and effectively computable exactly by finite arithmetic with algebraic numbers, as shown below. No complexity bound for this computation is claimed.

The historical primary theorem is Gratton, Nguyen and Tucker, *ABC implies primitive prime divisors in arithmetic dynamics*, arXiv:1208.2989, Bulletin of the London Mathematical Society 45 (2013), 1194–1208, DOI 10.1112/blms/bdt049, Theorem 1.2 and its proof in §5 [GNT]. They prove eventual existence of a squarefree primitive divisor under abc for a fixed wandering orbit with dynamically unramified target. In particular their selection of sufficiently many simple nonperiodic backward roots and their treatment of earlier collisions are antecedents. Nicole Looper [L], arXiv:1711.01507, establishes conditional uniform ordinary primitive-divisor bounds for unicritical families under its stated hypotheses. Dave Goel [G], Hexagon 2612.01670v1 (December 13, 2026), Theorem 1.2, already establishes conditional effective uniform good-reduction *ordinary* primitive divisors for arbitrary rational maps under controlled-height conditions, including periodic targets; we do not claim that conclusion as new. A separate antecedent, Ghioca–Nguyen–Tucker [DP], proves conditional squarefree doubly primitive divisors for almost all admissible preperiodic portraits, with a different two-index notion and a truncated Vojta hypothesis. The distinction here is the exact coefficient of the logarithmic valuation-one primitive mass, uniformity in arbitrary rational-map and target families satisfying (2), and the quantitative finite-depth description of this coefficient. The earlier companion [S] gives near-full mass for the unicritical critical orbit; it is a special instance of the present mechanism, which was not treated there.

## 2. Moving forms and basic height estimates

The sole arithmetic conjectural input to Theorem 1 is the reported Theorem B (Moving binary forms) of OpenAI, *The abc conjecture*, December 11, 2026, family 383 [O]. For every fixed degree bound \(E\), form degree \(r\ge3\), and \(\eta>0\), its statement gives
\[
 (r-2-\eta)h(P)\le N^{(1)}_K(F,P)+
           C_{E,r,\eta}(1+h(F)+\delta_K),
\tag{6}
\]
for squarefree binary forms \(F\) of degree \(r\) over \(K\) and points \(P\in\mathbb P^1(K)\) off the vanishing locus. Here \(N^{(1)}_K\) counts each finite prime of contact just once, after local primitive normalization of \(F\) and \(P\) separately. We use (6) only for degrees fixed before taking \(n\to\infty\), not for the growing iterate degree \(d^n\). This is explicitly a conditional deduction from that exact reported inequality; we do not claim to establish it.

For a nonzero binary form \(F\) of degree \(r\) and point \(P\) off its divisor, let \(v_{\mathfrak p}(F;P)\) denote the valuation of its value after the same primitive normalizations. Put
\[
 N_K(F,P)=e^{-1}\sum_{\mathfrak p}v_{\mathfrak p}(F;P)\log N\mathfrak p,\quad
 N^{=1}_K(F,P)=e^{-1}\sum_{v_{\mathfrak p}(F;P)=1}\log N\mathfrak p.
\]
By the product formula and the archimedean coefficient sup norm,
\[
 N_K(F,P)\le r h(P)+h(F)+\log(r+1).
\tag{7}
\]
Indeed at a finite place the valuation of the locally primitive value is \(v(F(P))-v_{\min}(F)-r v_{\min}(P)\). Summation and the archimedean inequality \(|F(P)|\le(r+1)\|F\|\|P\|^r\) give (7), including the usual complex-place weight. This also proves the standard coincidence bound for distinct projective points,
\[
 e^{-1}\sum_{\nu_{\mathfrak p}(P,Q)>0}\log N\mathfrak p
 \le h(P)+h(Q)+\log 2,
\tag{8}
\]
by applying (7) to the linear determinant form defined by \(Q\), or directly by the product formula.

At a prime with valuation one, its coefficient in \(2N^{(1)}-N\) is one, and at every prime of valuation at least two that coefficient is nonpositive. Hence (6)–(7) imply, for \(F\) squarefree of degree \(r\ge3\),
\[
 N_K^{=1}(F,P)\ge
       (r-4-2\eta)h(P)-O_{E,r,\eta}(1+h(F)+\delta_K).
\tag{9}
\]
The upper bound \(N^{=1}\le r h(P)+h(F)+\log(r+1)\) is always valid. For degrees zero, one and two the resulting lower estimate with \(\eta=1\), namely \((r-6)h(P)-O(1+h(F)+\delta_K)\), is trivially valid because \(N^{=1}\ge0\). Therefore (9) in that weaker \(r-6\) version can be used for *every* bounded degree, including the constant form whose contact count is zero.

We record two standard uniform height estimates and their needed justifications.

* There is \(c_d\) such that \(|h(f(P))-d h(P)|\le c_d(1+h(f))\). The upper estimate is the coefficient evaluation inequality. The lower follows by the homogeneous resultant identities for \(f=[F_0:F_1]\): multiples of powers of both X and Y by the nonzero resultant are combinations of \(F_0,F_1\) with coefficients of bounded-degree integer polynomial expressions in the input coefficients. At each place these give the lower bound on the norm of the image tuple in terms of the original point norm. Summing, the resultant scalar cancels by the product formula, the coefficient expressions cost \(O_d(1+h(f))\), and archimedean sums cost degree-dependent constants. Telescoping after division by \(d^j\) gives
\[
 |h(f^j(P))-d^j\widehat h_f(P)|\le c'_d(1+h(f))
 \quad(j\ge0).
\tag{10}
\]
In particular \(\widehat h_f(\beta)\le h(\beta)+c'_d(1+h(f))\), and if \(\beta\) is periodic every point of its cycle has height at most \(c'_d(1+h(f))\). A wandering point of \(K\) has positive canonical height by Northcott and (10).

* For fixed \(L\), the pair \(F_0^{[L]},F_1^{[L]}\) representing \(f^L\) can be chosen as the homogeneous compositional iterates of \(F_0,F_1\), of degree \(d^L\). Their joint coefficient height is \(O_{d,L}(1+h(f))\), by the height bounds on fixed polynomial expressions in a projectively normalized coefficient tuple. The binary form
\[
 B_u(X,Y)=\beta_1 F_0^{[u]}(X,Y)-\beta_0F_1^{[u]}(X,Y)
 \quad (0\le u\le L)
\tag{11}
\]
(including \(B_0=\beta_1X-\beta_0Y\)) is nonzero, and \(h(B_u)=O_{d,L}(H)\). Every homogeneous factor in a factorization over \(K\) into degrees at most \(d^L\) has projective coefficient height \(O_{d,L}(H)\). For this last assertion, the nonarchimedean Gauss norm is multiplicative and the archimedean coefficient sup norm of a bounded-degree univariate polynomial differs from its Mahler measure by fixed degree factors. Mahler measure is multiplicative. Dehomogenization, including factors at infinity (powers of Y), yields
\[
 h(U)+h(V)=h(UV)+O_{d,L}(1)
\]
for any homogeneous factorization of bounded degree. Both projective heights on the left are nonnegative.

Let \(\mathcal B_f\) be the bad reduction primes of these map coordinates. Their total normalized logarithmic weight is \(O_d(1+h(f))\). More generally for any two coprime homogeneous forms of degrees at most \(d^L\) the set of primes at which the reductions of separately primitive forms have a common geometric root has weight
\[
 O_{d,L}(1+h(U)+h(V)).
\tag{12}
\]
Indeed their resultant is a nonzero bihomogeneous integer polynomial in the coefficients, of bounded bidegree. A prime of coincident roots has positive valuation of the resultant of the normalized forms. Summing these orders and using the product formula and the archimedean evaluation bound proves (12). The resultant of \(F_0,F_1\) gives the preceding bad reduction estimate. A constant nonzero form is primitive and nonvanishing everywhere and can simply be ignored in this estimate. Similarly constants arising from choices of primitive representatives contribute no additional prime sets.

At good reduction primes, local primitive representatives of \(f\) compose to good reduction representatives of \(f^u\), and the value of such a lift on any primitive point is primitive. For (11), when \(\beta\) is represented by a primitive tuple, its coefficients are then primitive: an identically zero reduction of the form would make the reduced map constant at \(\beta\), contrary to its degree \(d^u\) (and for \(u=0\) this is immediate). Consequently
\[
 v_{\mathfrak p}(B_u;P)=\nu_{\mathfrak p}(f^u(P),\beta)
 \qquad(\mathfrak p\notin\mathcal B_f).
\tag{13}
\]
For any factorization \(B_u=\lambda\prod_i G_i^{m_i}\) over \(K\), local primitive normalization and the nonarchimedean multiplicativity of the Gauss norm imply \(v_{\mathfrak p}(B_u;P)=\sum_i m_i v_{\mathfrak p}(G_i;P)\). The scalar \(\lambda\) disappears. These facts ensure that multiplicities of irreducible factors and primitive coincidence orders are compatible even in arbitrary projective coordinates.

## 3. The coefficient of the limiting backward tree

There are at most \(B=2d-2\) distinct geometric critical values of \(f\), by Riemann–Hurwitz, which gives total critical multiplicity \(2d-2\). A point \(w\) has \(d\) preimages counted with local degree, and its number of *simple* preimages falls short of \(d\) by the sum of local degrees of its critical preimages. Over all \(w\) the sum of these deficits is at most
\[
 D_*=4d-4
\tag{14}
\]
because at a critical point of local degree \(q\ge2\), \(q\le2(q-1)\). Each \(S_L\) is geometrically finite and Galois stable. The sets at distinct depths are disjoint by the first-hit condition. A simple preimage of a point in \(S_L\) is nonperiodic, because the image of a periodic point is periodic. It first hits \(\beta\) at depth \(L+1\), and the local degree of the composition is one.

If \(\beta\) is nonperiodic, every \(y\) with \(f^L(y)=\beta\) is nonperiodic and cannot hit \(\beta\) earlier, since doing so would make \(\beta\) periodic. Thus every member of \(S_{L+1}\) arises as a simple preimage of a member of \(S_L\). If \(\beta\) is periodic, there is also the possibility that \(f(y)\) is periodic. A periodic point first hitting \(\beta\) has to be on the same cycle; at any depth \(L\) there is at most one such point, the unique cyclic predecessor at that depth, and it can have first-hit depth \(L\) only when \(L<p\) for the period \(p\). It must itself have an unramified path to \(\beta\) to contribute to a simple preimage of depth \(L+1\). Its simple nonperiodic children are at most \(d-1\), since it has at least its one periodic predecessor counted with positive degree. Denote their number by \(b_{L+1}\). In either case,
\[
 s_{L+1}=d s_L-\ell_L+b_{L+1},\qquad
 \ell_L\ge0,\quad \sum_{L\ge0}\ell_L\le D_*,
 \quad 0\le b_{L+1}\le d-1.
\tag{15}
\]
Here \(b=0\) for a nonperiodic target; for a periodic target \(b_{L+1}=0\) if \(L\ge p\). The loss \(\ell_L\) is the sum of critical-preimage deficits over \(S_L\); the disjointness of all \(S_L\) proves the bound in (15).

Dividing (15) by \(d^{L+1}\) shows that the normalized sequence is a Cauchy sequence and that its tail difference after depth L is bounded by
\[
 \sum_{k\ge L}\frac{\ell_k+b_{k+1}}{d^{k+1}}
 \le \frac{D_*}{d^{L+1}}+
       (d-1)\sum_{k\ge L}d^{-(k+1)}
 =\left(1+\frac{D_*}{d}\right)d^{-L}.
\]
Also \(s_L\le d^L\). This proves (4) and (5).

If the target is outside the forward critical orbit, every backward preimage is simple, so \(\ell_L=0\) at all depths. Nonperiodic targets have \(s_L=d^L\). For a period-\(p\) target all first-hit cyclic predecessors for depths \(0,\ldots,p-1\) have \(d-1\) nonperiodic simple children; hence \(b_j=d-1\) for \(1\le j\le p\), zero thereafter, and \(s_0=0\). The normalized limit is \((d-1)\sum_{j=1}^{p}d^{-j}=1-d^{-p}\), proving (d).

### Positivity and a uniform positive coefficient

We justify (c) beyond qualitative eventual branching. An infinite set of distinct unramified backward points is equivalent to infinitely many distinct nonperiodic first-hit unramified preimages: if a point reaches \(\beta\) unramified at a later visit, its path to its first visit is unramified. Periodic backward points are contained in the finite target cycle if it exists. Thus if the target is dynamically unramified there is an infinite tree of simple nonperiodic descendants beginning at either the nonperiodic target itself, or one of the off-cycle entrances in (15).

For periodic \(\beta\), such an infinite entrance can be chosen at a uniformly bounded depth \(j\le 2B+1\). Here an entrance at depth \(j\) means a simple nonperiodic child of the periodic first-hit predecessor at depth \(j-1\). There are finitely many entrances (at most \(p(d-1)\)); one must have an infinite unramified descendant tree. Consider all entrance depths prior to the first infinite entrance. At a depth where the preceding periodic predecessor has no simple off-cycle child, it is a critical value: otherwise it would have d simple children, of which only one is periodic. The periodic predecessors before the first infinite entrance are distinct and the backward path must be unramified there to reach that entrance. Thus at most B such zero-entrance depths occur. At every depth with a nonzero but exclusively finite collection of simple off-cycle descendant trees, choose one leaf of one of those trees. A leaf has no simple preimage and hence is a critical value. These leaves for different entrance depths are distinct: each nonperiodic point has a unique forward path and hence a unique first entrance to the periodic cycle. They are also distinct from cycle points. Thus there are at most B such nonzero finite-entrance depths. This bounds the first infinite entrance by \(2B+1\). For nonperiodic \(\beta\) simply begin at depth zero.

Choose \(M=D_*+1\) and \(q=\lceil\log_d M\rceil\). In any nonperiodic unramified subtree which is infinite, every layer is nonempty, by finite branching (or by choosing arbitrarily deep descendants). Layers are mutually disjoint since their root is nonperiodic, and a layer containing a critical value is one of at most B layers. Among the first \((B+1)q+B\) transitions there must be a consecutive run of at least q transitions with no critical value in the input layer: if all runs of good transitions had length at most \(q-1\), their total, interspersed with at most B bad transitions, would be at most \((B+1)(q-1)+B\). Throughout the good run the simple-layer size is multiplied by d. Its final layer thus has at least \(d^q\ge M\) points. These points are in the corresponding global first-hit sets \(S_L\); descendants of a nonperiodic entrance cannot hit the target before the prescribed path, because that would put the nonperiodic entrance on the forward periodic cycle. For the nonperiodic target first-hit is automatic. We obtain \(s_L\ge M\) for some
\[
 L\le L_d:=2B+1+(B+1)q+B.
\]
Subsequent normalized loss is at most \(D_* d^{-(L+1)}\); injection terms are nonnegative. Therefore
\(\sigma\ge (M-D_*/d)d^{-L}\ge d^{-L_d}\).
We may take \(\gamma_d=d^{-L_d}\).

Conversely if \(f\) is not dynamically unramified, there are only finitely many nonperiodic first-hit simple backward points, so \(s_L=0\) for sufficiently large L and \(\sigma=0\). This establishes (c), including the uniform gap between zero and positive coefficients.

### Exact rational evaluation

Equation (15) actually gives
\[
 \sigma=s_0+\sum_{j\ge1}\frac{b_j}{d^j}
                  -\sum_{L\ge0}\frac{\ell_L}{d^{L+1}},
\tag{15a}
\]
with only finitely many nonzero terms: the injection sequence vanishes after the target period, and each positive loss involves at least one critical value, which belongs to at most one first-hit level. Thus \(\sigma\) is rational. To see exact effectivity rather than just eventual stabilization of approximations, it suffices to determine the first-hit depths and the simple-path status of the finitely many algebraic critical values and of the backward target cycle.

For a fixed algebraic map, a computable constant \(M_f\) in the one-step bound \(h(f(y))\ge d h(y)-M_f\) can be obtained from the explicit homogeneous resultant identities in Section 2, with coefficient height upper bounds evaluated by algebraic arithmetic. For an explicitly given algebraic starting point \(w\) and target \(\beta\), both orbits and all equality tests take place in a fixed effectively presented number field containing the input. Choose a computable rational cutoff \(T\) strictly greater than \(\max\{h(\beta),M_f/(d-1)\}+1\). One may use a larger rational upper bound on these quantities if heights are not represented exactly. Iterate \(w\), looking for its first visit to \(\beta\) and for a repeated orbit point. Also look for an iterate of height strictly greater than \(T\). The latter event certifies that every subsequent iterate has increasing height above \(T\), by the one-step inequality, and therefore never hits \(\beta\). This procedure terminates: in the absence of a hit or escape, Northcott's theorem in the fixed field forces an orbit repetition. Implementation need not decide equality of real logarithmic heights at the cutoff: exact equality of algebraic orbit points is decidable, and lower rational approximations to heights can be tested in parallel at successively higher precision for the iterates already computed. If an actual escape occurs, some such approximation eventually exceeds \(T\); if no escape occurs a repetition is detected. A repeat prior to a hit certifies no future hit. Hence the first-hit question and its depth are decidable, without any conjectural arithmetic input. Likewise iterate \(\beta\) itself, with the same cutoff test, to determine whether it is periodic; repetition gives its exact eventual cycle and preperiod, while escape rules out periodicity.

The finite critical points of \(f\) and their local degrees are computable from homogeneous polynomial equations (equivalently solve the critical derivative equation in affine charts, including the chart at infinity), as are their critical values. For every critical value \(w\), use the first-hit procedure, determine whether \(w\) is periodic by the orbit test, and if it is not, test whether the path to \(\beta\) is simple by multiplying its finitely many local degrees. It belongs to \(S_L\) exactly when its first hit is at depth L, its path is simple, and it is nonperiodic. At that depth its contribution to \(\ell_L\) equals the sum of the local degrees at all critical points mapping to \(w\), as in (14). Summing these finitely many contributions determines every nonzero \(\ell_L\). If \(\beta\) is periodic, its backward cycle is its same finite cyclic orbit read in reverse. For each depth prior to the first return to \(\beta\), test local degree one along the path on that cycle, and count the simple nonperiodic children of its corresponding predecessor by exact multiplicities in the appropriate map fiber. These are precisely the \(b_j\) of (15), with no need to enumerate arbitrarily deep preimages. If \(\beta\) is nonperiodic all injections vanish. These finite computations evaluate (15a) exactly as a rational number. This is a structural effectivity result; no polynomial-time or explicit uniform bit-cost bound is asserted.

## 4. Lower bound on primitive valuation-one mass

Fix a depth \(L\ge1\). Constants in this and the next section may depend on \(d,L,E,C\), but not on \(f,K,a,\beta,n\). Take \(n>L\) and put \(x=a_{n-L}\). The vanishing divisor of \(B_L\) of (11) is exactly \(f^{-L}(\beta)\), its multiplicities being the local degrees of \(f^L\). Since \(S_L\) is Galois stable, it is the zero divisor of a squarefree homogeneous form \(G_L\) of degree \(s_L\) over \(K\). This follows by collecting the corresponding irreducible factors of \(B_L\), including the factor for infinity if present. We take \(G_L=1\) if \(S_L=\varnothing\). Write \(B_L=G_L Q_L\) up to a nonzero scalar. The forms \(G_L,Q_L\) are coprime because every chosen root is simple. Their coefficient heights are \(O_{d,L}(H)\) by Section 2.

The point \(x\) is off the divisor of \(B_L\), since \(a_n\ne\beta\); in particular the form \(G_L\) does not vanish at \(x\). By (9) with \(\eta=1\), including low degrees as described there,
\[
 N_K^{=1}(G_L,x)\ge (s_L-6)h(x)-O_{d,L,E}(H).
\tag{16}
\]
Remove primes in \(\mathcal B_f\) and primes at which the forms \(G_L,Q_L\) have a common geometric root after primitive reduction. Their weight is \(O_{d,L}(H)\), by (12). At every remaining prime counted by \(N^{=1}(G_L,x)\), the valuation of \(Q_L\) at the point is zero, and hence (13) proves \(\nu_{\mathfrak p}(a_n,\beta)=1\).

We must remove the nonprimitive primes, which is the core uniformity issue. Define the weight of a prime set by \(w_K(T)=e^{-1}\sum_{\mathfrak p\in T}\log N\mathfrak p\).

First, those primes with an earlier coincidence \(a_j\equiv\beta\pmod{\mathfrak p}\) for \(0\le j\le n/2\) have total weight at most
\[
 \sum_{0\le j\le n/2}[h(a_j)+h(\beta)+\log2]
 =O_d\big(d^{n/2}A+(n+1)H\big).
\tag{17}
\]
Use (8) for each pair, legitimate by the no-exact-visit assumption, and (10) to sum the geometric heights.

For an earlier coincidence with \(n/2<j<n\), let \(k=n-j\le n/2\). At a good prime the two coincidences imply \(f^k(\beta)\equiv\beta\). If \(f^k(\beta)\ne\beta\) over \(K\), use (8) again for these pairs. Their total weight is
\[
 \sum_{\substack{1\le k\le n/2\\f^k(\beta)\ne\beta}}
    [h(f^k(\beta))+h(\beta)+\log2]
 =O_d(d^{n/2}H+(n+1)H),
\tag{18}
\]
by (10) and \(\widehat h_f(\beta)=O_d(H)\).

The only remaining case is periodic \(\beta\) of exact period \(p\), and a coincidence at \(j>n/2\) with \(p\mid k=n-j\). Thus \(p\le n/2\). If \(j\ge n-L\), then \(u=j-(n-L)\in\{0,\ldots,L-1\}\) and \(f^u(x)\equiv\beta\pmod{\mathfrak p}\). The point reduction is consequently a common root of \(G_L,B_u\), by good reduction and (13). These forms are coprime by the first-hit condition (3), so the union over \(u<L\) of such bad resultant primes has weight \(O_{d,L}(H)\).

If instead \(j<n-L\), then \(x=f^{n-L-j}(a_j)\) reduces to a point of the target's cycle. For each cycle point \(\beta_i=f^i(\beta)\), \(0\le i<p\), the linear form having \(\beta_i\) as its root is coprime to \(G_L\), because the latter has only nonperiodic roots. Its height equals \(h(\beta_i)=O_d(1+h(f))\), by (10) and zero canonical height. The union of the resultant bad-prime sets with these linear forms has weight \(O_{d,L}(pH)=O_{d,L}(nH)\) by (12). This removes all such coincidences, including when the period itself is large: no uniform boundedness of periods is used in this proof. If \(p>n/2\) the equality \(f^k(\beta)=\beta\) cannot arise in this range.

We have proved that the unwanted mass in (16), outside the previous coefficient bad sets, is bounded by \(O_{d,L}(d^{n/2}(A+H)+(n+1)H)\). The remaining primes contribute to (1), so
\[
 Z_n\ge (s_L-6)h(a_{n-L})-
 O_{d,L,E}\big(d^{n/2}(A+H)+(n+1)H\big).
\tag{19}
\]
This bound does not require that the source field be minimally generated; that distinction is made only in the uniform scale (2). The entire argument uses projective coincidences, not affine numerator conventions.

## 5. Upper bound capturing exactly the same coefficient

At depth \(L\) let \(\widetilde S_L\) consist of every simple first-hit root of \(B_L\), including any periodic one; there is at most one periodic first-hit root, as established in Section 3. Thus \(|\widetilde S_L|\le s_L+1\), and the set is Galois stable. Write \(\widetilde G_L\) for its squarefree form, again taking the constant 1 for an empty set.

For each primitive valuation-one prime in (1) outside \(\mathcal B_f\), (13) gives \(v_{\mathfrak p}(B_L;x)=1\). Factor \(B_L\) into its distinct homogeneous irreducibles over \(K\). By local primitive multiplicativity, exactly one factor of multiplicity one has valuation one, and all others have valuation zero. Let \(U\) be that factor. If a geometric root of \(U\) visits \(\beta\) at any earlier depth \(u<L\), then \(U\mid B_u\) as a homogeneous factor (by irreducibility over K, including the possible linear infinity factor). Primitive local multiplication then gives \(v_{\mathfrak p}(B_u;x)>0\); by (13) this is an earlier coincidence at time \(n-L+u\), contradicting primitivity. The property of first hit is Galois invariant, so \(U\) belongs to \(\widetilde G_L\). It follows that every such prime contributes to the contact count of \(\widetilde G_L\). We may use the full, untruncated count as an upper bound. The bad reduction primes have weight \(O_d(H)\), including any that happen to be primitive of valuation one. By (7) and the factor height estimate,
\[
 Z_n\le (s_L+1)h(a_{n-L})+O_{d,L}(H).
\tag{20}
\]
The extra one in the coefficient accounts for a possible periodic first-hit root when \(L<p\); it is harmless in the uniform limit. This is necessary for handling arbitrarily large periods without a separate preliminary theorem.

## 6. Uniform limit and the finite-zero case

With (10) and (2), for every fixed \(L\),
\[
 h(a_{n-L})=d^{n-L}A+O_d(CA).
\]
Combining (19) and (20), and using \(s_L\le d^L\) and \(H\le C A\), shows for \(n>L\) that
\[
 \begin{aligned}
 \frac{Z_n}{d^n A}&\ge \frac{s_L-6}{d^L}-
 O_{d,L,E,C}\big(d^{-n/2}+(n+1)d^{-n}\big),\\
 \frac{Z_n}{d^n A}&\le \frac{s_L+1}{d^L}+
 O_{d,L,E,C}(d^{-n}).
 \end{aligned}
\tag{21}
\]
For the desired tolerance choose \(L\) first so that \((7+D_*/d+1)d^{-L}\) is below half that tolerance. Then (5) and (21), by taking \(n\) sufficiently large in terms of this fixed L and the other fixed parameters, give (b). The mass of all primes above any fixed list of rational primes \(T\) is at most \(\sum_{p\in T}\log p\), since \(\sum_{\mathfrak p\mid p}[\kappa(\mathfrak p):\mathbb F_p]\le e\). Dividing by \(d^n A\), and using \(A\ge1/C\) from (2), proves the assertion with these characteristics omitted.

When \(\sigma=0\), there are only finitely many simple first-hit preimages, by Section 3, including periodic ones. For one fixed map and target take \(L\) so large that \(\widetilde S_L=\varnothing\). The upper-bound factor argument in Section 5 shows that any valuation-one primitive prime at time \(n>L\) must be a bad reduction prime. For the fixed given map there are finitely many such primes; any particular prime can be primitive at most once. Thus there are only finitely many such times. This is a qualitative fixed-input conclusion; no uniform bound on the time of the last exceptional bad prime is asserted.

Theorem 1 is proved.

## 7. Automatically controlled families and necessity of the field restriction

Condition (2) is satisfied in natural families if one additionally assumes the reported conditional dynamical Lang bound for rational maps. We give a precise reduction rather than claim this separate conjecture here.

A December 13, 2026 manuscript, *Sums of two powerful numbers and canonical heights of rational maps*, Hexagon 2612.01710v1 [DL], Theorem B, states, conditional on the reported truncated Vojta inequality on products of projective lines, that for fixed degree bounds \(d,E\) there is \(c_{d,E}>0\) such that every wandering K-point of every degree-d rational map over \([K:\mathbb Q]\le E\) satisfies
\[
 \widehat h_f(a)\ge c_{d,E}\left(1+\min_{\gamma\in\mathrm{PGL}_2(K)}
                                         h(\gamma f\gamma^{-1})\right).
\tag{22}
\]
This is also closely related to Goel [G], Theorem 1.4, whose source discusses uniform minimal-resultant dynamical Lang and ordinary primitive divisors. Both these external results are credited. We take (22) conditionally on its precise stated hypothesis, not as an independent consequence proved here.

Assume a coordinate model such that \(1+h(f)\le C_0 A\), as is ensured in a minimizing K-coordinate model by (22). Suppose also that \(\widehat h_f(\beta)\le C_1 A\) for a fixed \(C_1\), which includes all preperiodic targets. Equation (10) gives \(1+h(f)+h(a)+h(\beta)\ll_{d,C_0,C_1} A\). If \(K\) is the field generated by the coordinates of \(a,\beta\) and the coefficient ratios of \(f\) in these chosen coordinates, it follows that \(\delta_K\ll_{d,E,C_0,C_1}A\). The coefficient ratio height is bounded by \(h(f)\) for each ratio relative to one nonzero coefficient, because projecting to the selected pair of coefficients does not increase projective height. The analogous assertion holds for point coordinates relative to one nonzero coordinate.

To justify the discriminant estimate, let \(K\) be generated by a fixed finite list of elements \(\xi_j\) of degrees at most E with individual heights at most T. Multiply each by the leading coefficient of its primitive minimal polynomial to obtain an algebraic integer generator of height at most \((E+1)T\). The monomials in these generators of total degree at most \(e-1\) span \(K\) over \(\mathbb Q\): the degree filtration begins with dimension one, and if it stops increasing it is stable under multiplication by all generators, hence is all of K. Choose an integral basis of a full-rank sublattice of the ring of integers consisting of e such monomials. The absolute values under every embedding are bounded by \(\exp(O_E(T))\) for each monomial, since the degree of the field is at most E. Expansion of the embedding determinant bounds its square by \(\exp(O_E(1+T))\). That square is its lattice discriminant, an integer square multiple of the field discriminant. This proves \(\delta_K=O_E(1+T)\). Applying it to the coefficient ratios and point coordinates proves (2) for these generated models. It also covers nonminimal models whenever their actual coefficient height is already controlled as stated; minimization is only a sufficient way to obtain that control.

There is a genuine obstruction to removing the discriminant/field control from the formulation. Fix \(f(X)=X^2+1,\ a=1,\ \beta=0\) over \(\mathbb Q\). The orbit grows and never equals zero. The target is not periodic and avoids the forward critical orbit (the critical points are 0 and infinity; 0 maps successively to 1,2,5,... and infinity to infinity). Hence \(\sigma=1\) by Theorem 1(a,d), independent of any arithmetic hypothesis. At a chosen time \(n\) take the positive integer \(a_n\) and let \(m_n\) be the product of all odd rational primes dividing it to exponent exactly one (or the empty product 1). Choose a positive squarefree integer \(M_n\) divisible by all those primes and by 2 (and if desired multiply by any additional odd prime not already present). Over \(K_n=\mathbb Q(\sqrt{M_n})\), every odd prime of valuation exactly one in \(a_n\) over \(\mathbb Q\) is ramified, and the prime 2 is ramified as well because \(M_n\) is even squarefree. Their normalized integral valuations in \(K_n\) are therefore at least two. Every prime dividing \(a_n\) to higher exponent over \(\mathbb Q\) also has valuation at least two after extension. Its other primes have zero valuation. Since the target is zero and the orbit is integral, the projective coincidence order is exactly that valuation. Thus \(Z_n=0\) over \(K_n\) at this chosen time, while \(d^n A>0\) and the geometric coefficient remains \(\sigma=1\). All maps, targets, and points are fixed rational numbers, and \([K_n:\mathbb Q]=2\); only the ambient field varies. This example explicitly falsifies a version of uniform eventual valuation-one primitive divisors, or uniform mass convergence, in all arbitrary extensions of bounded degree without a discriminant restriction. Ordinary primitive divisors do not have this obstruction, because ramification does not remove divisibility.

## 8. Scope and references

The theorem establishes a conditional quantitative exact mass law, not a new unconditional proof of abc, an unconditional dynamical Lang theorem, a count of primitive prime ideals, nor a uniform last exceptional time for dynamically ramified maps. No separate conjecture on arboreal Galois groups is used. The main theorem assumes only the precise moving binary forms inequality (6) at fixed degrees and (2); the automatically controlled family statement uses the additional reported conditional theorem (22).

- [GNT] C. Gratton, K. Nguyen, T. Tucker, *ABC implies primitive prime divisors in arithmetic dynamics*, arXiv:1208.2989, https://arxiv.org/abs/1208.2989 , Bull. Lond. Math. Soc. 45 (2013), 1194–1208, DOI https://doi.org/10.1112/blms/bdt049 . Theorems 1.1–1.2, Proposition 5.1 and §5; fixed-map abc primitive-divisor and squarefree primitive-divisor mechanism. Author PDF https://people.math.rochester.edu/faculty/ttucker/Papers.dir/Prim.pdf .
- [L] N. Looper, *The abc-Conjecture implies uniform bounds on dynamical Zsigmondy sets*, https://arxiv.org/abs/1711.01507 , Transactions of the AMS, DOI https://doi.org/10.1090/tran/8082 . Unicritical uniform ordinary primitive-divisor theorem.
- [G] D. Goel, *The Uniform Dynamical S-Unit Conjecture Holds with Linear Bounds; Dynamical Lang Captures Minimal Resultants*, Hexagon 2612.01670v1, December 13, 2026, https://hexagonmath.org/pdf/2612.01670v1 . Theorem 1.2 uniform ordinary good-reduction primitive divisors for controlled-height targets; Theorem 1.4 and §8.
- [DL] *Sums of two powerful numbers and canonical heights of rational maps*, Hexagon 2612.01710v1, December 13, 2026, https://hexagonmath.org/pdf/2612.01710v1 . Theorem B, §6.1, conditional lower canonical-height bound in terms of the minimizing model height.
- [DP] D. Ghioca, K. Nguyen, T. Tucker, *Squarefree doubly primitive divisors in dynamical sequences*, Math. Proc. Camb. Phil. Soc. 164 (2018), DOI https://doi.org/10.1017/S0305004117000500 , https://arxiv.org/abs/1608.01361 . Two-index portrait existence under truncated Vojta (number fields), distinct from the one-target mass law.
- [O] OpenAI, *The abc conjecture*, December 11, 2026, family 383, Theorem B (Moving binary forms). Primary manuscript and exact statement: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L188-L198 .
- [S] B. Stone, *Uniform near-full valuation-one primitive prime mass in unicritical orbits*, January 1, 2027, companion manuscript: https://github.com/blakestone-x/math/blob/3233a48ad9e51feb8c6bbd0c363c15987032ab92/Number-Theory/LooperGrattonNguyenTucker-UnicriticalOrbits-UniformNearFullValuationOnePrimitiveMass-20270101/paper.md . The earlier special-case proof uses an elementary uniform canonical-height lower bound in that family.

## Reproducible finite diagnostic

The independent integer-polynomial replay computes homogeneous iterate forms, simple roots via polynomial gcd with derivatives, removes all earlier target-hit roots by gcd, and removes periodic roots by their exact rational linear factors, with a separate infinity-multiplicity test. It verifies the backward-size recurrence, possible injections from the target's cycle, and total critical-loss bound in 20 explicit polynomial and nonpolynomial rational-map examples, with 448 checks. These include dynamically ramified targets with a nonempty finite simple branch, critical cycles, period-two and period-three unramified target cycles, infinity targets, and nonperiodic targets. All pass. These tests check the geometric mechanism only, not the conditional height input or a numerical approximation of the arithmetic limit.

Companion diagnostic files: `ExactBackwardCoefficientDiagnostic.js` and `ExactBackwardCoefficientDiagnostic-output.json`.
