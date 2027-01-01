# The complete primitive-prime valuation distribution in rational-map dynamics

Blake Stone — January 1, 2027

## Abstract

For a wandering orbit of a degree-d rational map, the primitive prime ideals occurring at its first projective coincidence with a target decompose according to their integral valuations. Conditional on the reported moving-binary-forms inequality of December 11, 2026, we prove an exact limiting distribution of their logarithmic masses, uniformly over bounded-degree and controlled-height families. Its coefficients are the limiting normalized counts of geometric first-hit backward points classified by local degree. This finite vector is rational and effectively computable, with a uniform finite-depth approximation error. Its support lies in \(1,\ldots,2^{2d-2}\), and the total mass with larger valuations is uniformly negligible. The degree-weighted sum of the coefficients is one for nonperiodic targets, and \(1-e_\beta(f^p)/d^p\) for targets of exact period \(p\). Thus ordinary primitive radical mass is positive exactly for nonexceptional targets, while valuation-one mass is positive exactly for dynamically unramified targets. For each fixed input, even the valuation-weighted mass converges over all primes. We distinguish that fixed-input conclusion from the uniform unweighted distribution, because primes in finite exceptional sets may have large valuations in varying families. These statements extend the valuation-one mass theorem of the companion [S], and do not claim a new proof of the conditional arithmetic input.

## 1. Model and statements

We retain the notation, normalization, and height condition of [S], summarized here. Let \(K\) be a number field of degree \(e\le E\), \(f\) a rational map on \(\mathbb P^1_K\) of degree \(d\ge2\), \(a\in\mathbb P^1(K)\) a wandering point and \(\beta\in\mathbb P^1(K)\) outside its entire forward orbit. Write \(a_n=f^n(a)\), \(A=\widehat h_f(a)>0\), and assume
\[
 H:=1+h(f)+h(\beta)+\delta_K\le C A,\qquad
 \delta_K=\frac{\log|\operatorname{Disc}K|}{[K:\mathbb Q]}.
\tag{1}
\]
The actual map coefficient height is used, in the coordinate model employed to measure primes. For distinct points \(P,Q\), let \(\nu_{\mathfrak p}(P,Q)\) be the normalized integral valuation of their homogeneous determinant after separate local primitive normalization. For each \(m\ge1\) define
\[
 Z_{n,m}=\frac1e
 \sum_{\substack{\mathfrak p:\ \nu_{\mathfrak p}(a_n,\beta)=m\\
       \nu_{\mathfrak p}(a_j,\beta)=0\ (0\le j<n)}}
                      \log N\mathfrak p .
\tag{2}
\]
Thus \(Z_{n,1}\) is exactly the mass in [S]. Every sum (2) is over all prime ideals of the specified field, and all but finitely many of its entries vanish for any given \(n\).

For \(L\ge0\), let \(T_L\) be the set of all geometric nonperiodic points \(y\) whose **first** visit to \(\beta\) is at time \(L\); no restriction on local degree is made. Put
\[
 t_{L,m}=|\{y\in T_L:e_y(f^L)=m\}| .
\tag{3}
\]
If \(\beta\) is nonperiodic, \(T_0=\{\beta\}\), with local degree one; for periodic \(\beta\) it is empty. We use the bound
\[
 M_d=2^{\,2d-2}.
\tag{4}
\]

**Theorem.** Assume the reported moving-binary-forms inequality [O, Theorem B], in the exact form (11) below, for the stated fixed field and form degrees.

1. For every rational map of degree \(d\) in characteristic zero, the vector
\[
 \boldsymbol\sigma=(\sigma_1,\ldots,\sigma_{M_d}),\qquad
 \sigma_m=\lim_{L\to\infty}d^{-L}t_{L,m}
\tag{5}
\]
exists, consists of nonnegative rational numbers (for an algebraic map and target these are exactly computable), and satisfies the following uniform truncation bound:
\[
 \sum_{m=1}^{M_d}
      |\sigma_m-d^{-L}t_{L,m}|
 \le \left(1+\frac{6d-6}{d}\right)d^{-L}.
\tag{6}
\]
There are no first-hit local degrees larger than \(M_d\).

2. As \(n\to\infty\), uniformly over all number fields and inputs satisfying (1) at fixed \(d,E,C\),
\[
 \sum_{m\ge1}\left|
     \frac{Z_{n,m}}{d^n A}-\sigma_m
   \right|\longrightarrow0,
 \qquad\text{with }\sigma_m=0\quad(m>M_d).
\tag{7}
\]
In particular the sum of primitive-prime logarithmic weights at all valuations \(m>M_d\), normalized by \(d^n A\), tends uniformly to zero. Omitting any fixed finite set of rational residue characteristics does not change (7).

3. The coefficient vector has weighted sum
\[
 \sum_{m=1}^{M_d}m\sigma_m=
 \begin{cases}
  1,&\beta\text{ not periodic},\\[2mm]
  1-e_\beta(f^p)/d^p,&\beta\text{ of exact period }p.
 \end{cases}
\tag{8}
\]
Consequently \(\sum_m\sigma_m>0\) exactly for nonexceptional targets (targets with infinite backward orbit), and whenever positive this unweighted sum is at least \(1/(dM_d)\). The component \(\sigma_1\) satisfies the exact unramified-target characterization and positive gap theorem of [S]. The statement for all \(m\) is new here; it does not assert that any particular positive component other than \(\sigma_1\) has a uniform lower bound over maps.

4. For each **fixed** field, map, target and wandering point as above,
\[
 \sum_{m\ge1}m\left|
      \frac{Z_{n,m}}{d^n A}-\sigma_m
   \right|\longrightarrow0.
\tag{9}
\]
In particular the logarithm of the primitive part with multiplicities, over all primes in the specified field, has the limit (8) after normalization. Equation (9) is not asserted uniformly over arbitrary families (1). We give the exact finite-set exclusion under which a quantitative uniform approximation is available in the proof.

Theorem 1 of [S] treated \(\sigma_1\) alone, including the necessary discriminant qualification and examples proving that degree-bounded ambient extensions without that qualification can destroy valuation-one mass. Those limitations continue to apply. The additional conditional dynamical Lang result and the reduction in [S, §7] show that (1) holds for generated fields in suitably minimizing coordinate models, if the target's canonical height is bounded by a constant multiple of \(A\), in particular for preperiodic targets. The principal theorem here uses the stated scale (1) and the moving forms inequality only.

Historical context is unchanged: Gratton–Nguyen–Tucker [GNT] prove conditional eventual squarefree primitive divisors for fixed dynamically unramified targets, and Looper [L] and Goel [G] prove conditional uniform ordinary primitive-divisor existence in their respective scopes. Ghioca–Nguyen–Tucker [DP] establish squarefree doubly primitive divisors for admissible two-index portraits. These results are explicitly credited. Neither the ordinary primitive-divisor existence question nor the conditional height inequalities are claimed as new. The new statement is the full finite valuation histogram, exact limit coefficients and their weighted identity, and uniformity of the unweighted histogram for arbitrary controlled-height rational-map models.

## 2. Height and local-form tools from the companion

For reference we state the tools proved in [S, §2], including their exact normalization. For a nonzero binary form \(F\) of degree \(r\) over \(K\) and \(x\) off its divisor, let \(N(F,x)\) denote the normalized sum of finite-prime valuation contact orders after separately making the coefficients of \(F\) and coordinates of \(x\) locally primitive; \(N^{(1)}(F,x)\) counts each prime of positive contact once; \(N^{=1}(F,x)\) counts those with contact exactly one. The product formula yields
\[
 N(F,x)\le r h(x)+h(F)+\log(r+1).
\tag{10}
\]
The precise arithmetic assumption [O, Theorem B, December 11, 2026] is that for fixed \(E,r\ge3,\eta>0\), whenever \([K:\mathbb Q]\le E\) and \(F\) is squarefree,
\[
 (r-2-\eta)h(x)\le N^{(1)}(F,x)
        +O_{E,r,\eta}(1+h(F)+\delta_K).
\tag{11}
\]
Thus for squarefree \(F\) of fixed bounded degree, at \(\eta=1\),
\[
 \begin{aligned}
 N^{=1}(F,x)&\ge (r-6)h(x)-O(1+h(F)+\delta_K),\\
 N(F,x)-N^{(1)}(F,x)&\le 3 h(x)+O(1+h(F)+\delta_K).
 \end{aligned}
\tag{12}
\]
The first follows since \(N^{=1}\ge2N^{(1)}-N\); the second by subtraction. For \(r=0,1,2\), these weaker estimates follow directly from nonnegativity and (10), and the constant form has zero contact. The constants may be chosen uniformly for \(0\le r\le d^L\) with one fixed \(L\); no growing-degree use is made. Write \(w(T)=e^{-1}\sum_{\mathfrak p\in T}\log N\mathfrak p\) for a set of finite primes. The second bound in (12) shows that the total **unweighted** logarithmic weight of primes of contact at least two is at most \(3h(x)+O(1+h(F)+\delta_K)\), and the total of their full contact valuations times logarithmic prime weights is at most twice this bound. Indeed for integers \(q\ge2\) both \(1\le q-1\) and \(q\le2(q-1)\).

The other companion estimates will be used with precisely their original hypotheses. For a fixed depth \(L\), choose a homogeneous lift \(f=[F_0:F_1]\) of degree \(d\), and write \(F_j^{[u]}\) for its compositional iterates of degree \(d^u\). Let
\[
 B_u(X,Y)=\beta_1 F_0^{[u]}(X,Y)-\beta_0F_1^{[u]}(X,Y)
 \quad (0\le u\le L),\qquad B_0=\beta_1X-\beta_0Y .
\tag{13}
\]
These nonzero forms and all their bounded-degree homogeneous factors have coefficient heights \(O_{d,L}(H)\). The bad reduction prime set \(\mathcal B_f\) has weight \(O_d(H)\). If two relatively prime forms \(U,V\) of degrees bounded in terms of \(d,L\) are given, the primes at which their locally primitive reductions have a common geometric root have weight \(O_{d,L}(1+h(U)+h(V))\), by the nonzero homogeneous resultant. At every good prime the value of the primitive normalized \(B_u\) at a primitive point has valuation exactly \(\nu_{\mathfrak p}(f^u(x),\beta)\). For factorization of a form, its normalized value valuation is additive across factors with their multiplicities, by Gauss-norm multiplicativity. Finally the canonical height comparison and determinant coincidence inequality are
\[
 |h(a_j)-d^j A|\le O_d(1+h(f)),\qquad
 w\{\mathfrak p:P\equiv Q\}\le h(P)+h(Q)+\log2
 \quad(P\ne Q).
\tag{14}
\]
The comparison applies to any point in place of \(a\); a periodic point has canonical height zero. The proofs by resultants, product formula and telescoping are given explicitly in [S, §2]. These tools impose no lower bound on residue characteristic and remain valid in nonmonic rational-map coordinates.

## 3. A multiplicity-valued backward tree

### Finite support of degrees

A point \(y\) whose first visit to \(\beta\) is at \(L\) has distinct iterates \(y,f(y),\ldots,f^{L-1}(y)\). Indeed if \(f^i(y)=f^j(y)\) for \(i<j<L\), the tail from \(i\) is periodic of period dividing \(j-i\). Its later visit to \(\beta\) at \(L\) would then imply a visit earlier than L by reducing the index modulo \(j-i\) within this tail, a contradiction. By the chain rule for local degrees,
\[
 e_y(f^L)=\prod_{i=0}^{L-1}e_{f^i(y)}(f).
\]
Only critical points contribute a factor greater than one, and they are all distinct along this first-hit path. For an integer \(q\ge1\), \(q\le2^{q-1}\). Riemann–Hurwitz gives \(\sum_c(e_c(f)-1)=2d-2\), where c ranges over the critical points of \(f\). Hence \(e_y(f^L)\le M_d\) as in (4). This proof includes periodic first-hit points, although they are omitted from \(T_L\).

### Exact vector recurrence

Let \(\mathbf e_m\) be the coordinate unit vector of index \(m\) in \(\mathbb R^{M_d}\), and \(\mathbf t_L=(t_{L,m})_{m=1}^{M_d}\). Distinct levels \(T_L\) are disjoint by the first-hit condition. A preimage \(z\) of \(y\in T_L\) is always nonperiodic, has no earlier visit to \(\beta\), and belongs to \(T_{L+1}\). Conversely, the points of \(T_{L+1}\) not arising in this way must be nonperiodic children of a periodic first-hit predecessor. There is at most one such predecessor at any depth, and it exists only at depths \(0,\ldots,p-1\) when \(\beta\) has exact period \(p\).

If the local degree of the path from \(y\in T_L\) to \(\beta\) is \(m_y\), its \(d\) preimages counted with multiplicity would give \(d\) copies of \(\mathbf e_{m_y}\) in the absence of new criticality. For each critical preimage \(c\) of \(y\) with local degree \(q_c\), replace \(q_c\) such copies by the single vector \(\mathbf e_{q_c m_y}\). The latter index is at most \(M_d\) by the first-hit proof above. Thus
\[
 \mathbf t_{L+1}=d\mathbf t_L+\mathbf C_L+\mathbf I_{L+1},
 \qquad
 \mathbf C_L=\sum_{\substack{c\text{ critical}\\ f(c)\in T_L}}
  \bigl(\mathbf e_{q_c m_{f(c)}}-q_c\mathbf e_{m_{f(c)}}\bigr).
\tag{15}
\]
Here \(\mathbf I_{L+1}\) has one positive unit contribution, at its actual local degree, for each new nonperiodic child of the periodic first-hit predecessor. This vector vanishes when the target is nonperiodic, or when \(L\ge p\) for a periodic target. Otherwise there are at most \(d-1\) children of this type (one geometric periodic child is always present), so
\(\|\mathbf I_{L+1}\|_1\le d-1\).
Each critical point can contribute to at most one \(\mathbf C_L\), since its critical value belongs to at most one \(T_L\). The individual \(\ell^1\) cost is \(q_c+1\le3(q_c-1)\) for \(q_c\ge2\). Therefore
\[
 \sum_{L\ge0}\|\mathbf C_L\|_1\le 3(2d-2)=6d-6.
\tag{16}
\]
Dividing (15) by \(d^{L+1}\) and summing the tail gives the uniform estimate
\[
 \sum_{k\ge L}\frac{\|\mathbf C_k\|_1+\|\mathbf I_{k+1}\|_1}{d^{k+1}}
 \le \frac{6d-6}{d^{L+1}}+d^{-L},
\]
as required for (6). The vectors are nonnegative before the limit, and \(\sum_m t_{L,m}\le d^L\), so the same holds for their normalized limit. All critical corrections have finite depth support by the disjoint-level argument; all injections likewise if the target is periodic, at depths at most the finite period. Thus
\[
 \boldsymbol\sigma=\mathbf t_0+
           \sum_{L\ge0}\frac{\mathbf C_L+\mathbf I_{L+1}}{d^{L+1}}
\tag{17}
\]
is a finite rational sum, proving rationality.

For algebraic data this finite sum is exactly computable. We give the required effective detection rather than assume an oracle for deep critical-orbit coincidences. An explicit constant in the one-step height lower bound \(h(f(x))\ge d h(x)-M(f)\) is computable from the homogeneous resultant identities as in [S, §2]. A point of height strictly greater than \(\max\{h(\beta),M(f)/(d-1)\}+1\) can never subsequently hit \(\beta\), since all later heights exceed that threshold and increase. Take a rational upper estimate for this threshold. For any algebraic starting point, iterate in the fixed field generated by all relevant inputs; interleave exact equality and repetition tests with successively sharper lower approximations to the real heights already computed. If an escape above the cutoff occurs, some lower approximation detects it. Otherwise Northcott forces a repeated orbit point, detected by exact algebraic arithmetic. Thus first visit to \(\beta\) is decidable, together with its depth if it occurs, and similarly one can determine periodicity and, when relevant, the period of \(\beta\). There is no need to decide equality of logarithmic heights exactly at the cutoff. This is the same elementary effectivity mechanism as in [S, §3].

Compute every geometric critical point \(c\), the degree \(q_c=e_c(f)\), and its critical value \(w=f(c)\). Test whether \(w\) is nonperiodic and ever first hits \(\beta\). When it does, compute the path's local degree \(m_w\) by multiplying its finite local degrees; this identifies the contribution to \(\mathbf C_L\) in (15). All roots, local degrees and equality tests are finite polynomial computations over algebraic numbers, including the infinity chart. For periodic \(\beta\), read its cycle backwards and at each first-hit predecessor count nonperiodic children by their multiplicities in the fiber polynomial; multiply them by the known degree of the cycle path to \(\beta\). These give exactly \(\mathbf I_j\). Equation (17) now yields every coefficient by rational arithmetic. No bound on the computational complexity of this algorithm is claimed.

### Weighted sum and positivity

If the target is nonperiodic, every backward point at depth \(L\) first hits then and is nonperiodic. Counting geometric fibers with their local degrees gives total multiplicity \(d^L\). Thus \(\sum_m m t_{L,m}=d^L\) for every \(L\), proving the first case of (8).

If \(\beta\) has exact period \(p\), for \(L\ge p\) the depth-L backward points that visit before L form precisely the depth-\((L-p)\) fiber. Indeed if a first visit occurs earlier, its difference from L is a positive multiple of the period; conversely every point in that earlier fiber returns after p more steps. For \(y\) in the depth-\((L-p)\) fiber the degree of the depth-L path is
\[
 e_y(f^L)=e_y(f^{L-p})\ e_\beta(f^p),
\]
and so the total multiplicity removed by excluding earlier visits is \(e_\beta(f^p)d^{L-p}\). Every remaining first-hit point is nonperiodic at \(L\ge p\), since every periodic point that reaches \(\beta\) is on its cycle and first reaches in fewer than p steps. Hence \(\sum_m m t_{L,m}=d^L-e_\beta(f^p)d^{L-p}\). Passing to the limit in the finite vector proves (8).

If \(e_\beta(f^p)=d^p\), every point on the cycle is totally ramified with degree d, hence each cycle point has only its preceding cycle member as geometric preimage. The target is exceptional. Conversely if the full geometric backward orbit of \(\beta\) is finite, call this finite set \(W\). Then \(f^{-1}(W)\subseteq W\) and the nonempty fibers of distinct points in \(W\) are disjoint; since every geometric fiber has at least one point, \(|f^{-1}(W)|\ge |W|\). Thus equality holds and \(f^{-1}(W)=W\) with every geometric fiber a singleton. The map permutes \(W\), and \(\beta\) is on a totally ramified cycle. It follows that the second case of (8) vanishes exactly for exceptional periodic targets; nonperiodic targets have weighted sum one and are not exceptional. If the periodic target is nonexceptional then at least one cycle degree is \(\le d-1\); consequently \(e_\beta(f^p)/d^p\le(d-1)/d\). Its weighted sum is therefore at least \(1/d\). Since every coordinate is nonnegative and its index is at most \(M_d\), the asserted lower bound \(1/(dM_d)\) for the unweighted sum follows. The valuation-one component of (15) is exactly the recurrence in [S], which proves the dynamically unramified characterization and its uniform positive gap separately.

## 4. Fixed-depth comparison of the entire arithmetic distribution

Fix \(L\ge1\) and let \(n>L\), \(x=a_{n-L}\). Partition the nonperiodic first-hit roots of \(B_L\) into classes by their local degree \(m\le M_d\). Their sets are Galois stable because first-hit depth, periodicity and multiplicity are Galois invariant. Let \(G_{L,m}\) be the squarefree homogeneous form over \(K\) having exactly the roots in class m, with degree \(t_{L,m}\), and take 1 if the class is empty. It follows by grouping irreducible factors of \(B_L\) that
\[
 B_L=\lambda \left(\prod_{m=1}^{M_d}G_{L,m}^{\,m}\right) G_{\mathrm{rem}},
 \qquad \lambda\in K^\times,
\tag{18}
\]
where the nonconstant forms among \(G_{L,m},G_{\mathrm{rem}}\) are pairwise coprime. The remainder contains precisely the roots excluded by the nonperiodic first-hit condition, with their original multiplicities. The degrees involved are bounded by \(d^L\), the number of groups by \(M_d+1\), and all coefficient heights are \(O_{d,L}(H)\). Since \(a_n\ne\beta\), \(x\) is off all their divisors.

Let \(\mathcal B_L\) be the union of \(\mathcal B_f\) and the primes of common geometric roots of any two distinct nonconstant forms in (18) upon primitive reduction. Its weight is \(O_{d,L}(H)\) by the resultant bounds in §2. For \(\mathfrak p\notin\mathcal B_L\), at most one form in (18) can have positive contact at \(x\). If that form is \(G_{L,m}\), the actual coincidence order is exactly
\[
           \nu_{\mathfrak p}(a_n,\beta)=m\,v_{\mathfrak p}(G_{L,m};x).
\tag{19}
\]

A primitive prime outside \(\mathcal B_L\) not coming from a \(G_{L,m}\) must arise from a periodic **first-hit** root of the remainder. To prove this, factor the remainder over K. If the prime is a contact prime of an irreducible factor having any root with first visit before L, the entire factor divides \(B_u\) at that earlier depth u: first-hit depth is Galois invariant. Thus primitive value multiplicativity gives \(v_{\mathfrak p}(B_u;x)>0\), hence an earlier coincidence at time \(n-L+u<n\) by good reduction. This contradicts primitivity. Therefore only periodic first-hit factors may contribute. There is at most one such root, defined over K, namely the unique cyclic predecessor at depth L when \(L<p\) for a periodic target. Its local degree is at most \(M_d\). Its contact contributes total unweighted logarithmic mass at most \(h(x)+O_d(H)\) by (10) for a linear form; the weighted-by-valuation contribution of primitive primes from that root is at most \(M_d[h(x)+O_d(H)]\). For the latter conclusion in case two distinct factors of the remainder meet after reduction, any factor with an earlier-hit root would still be a contact factor and contradict primitivity; so a primitive prime can meet only the one periodic first-hit factor. There is no need to add internal resultant exclusions for the remainder.

For each m, the contact weight of \(G_{L,m}\) where its normalized valuation equals one is
\[
 (t_{L,m}-6)h(x)-O_{d,L,E}(H)
 \le N^{=1}(G_{L,m},x)
 \le t_{L,m}h(x)+O_{d,L}(H)
\tag{20}
\]
by (10), (12). Primes in \(\mathcal B_L\) account for at most its weight in each of these unweighted sums. For the other primes of unit contact, the actual valuation is m by (19). We must still discard those failing primitivity, using the same collision argument as [S], which we detail for all groups below.

### Uniform nonprimitive estimate

Among good primes with a coincidence at time n, those coinciding at a prior \(j\le n/2\) have total weight at most
\[
 \sum_{j\le n/2}[h(a_j)+h(\beta)+\log2]
       =O_d(d^{n/2} A+(n+1)H)
\tag{21}
\]
by (14), since \(a_j\ne\beta\).

If \(n/2<j<n\), let \(k=n-j\le n/2\). The reduction equality of both \(a_j,a_n\) to \(\beta\) implies that \(f^k(\beta)\) and \(\beta\) coincide after reduction at this good prime. If they are distinct over K, summing the determinant coincidence estimate over these k bounds the total weight by \(O_d(d^{n/2}H+(n+1)H)\). Indeed \(\widehat h_f(\beta)=O_d(H)\) by the height comparison. If \(f^k(\beta)=\beta\), then \(\beta\) is periodic of period \(p\le n/2\). For an earlier coincidence with \(j\ge n-L\), it causes \(B_u(x)\) to vanish after reduction for \(u=j-(n-L)<L\). The form \(B_u\) is coprime to every \(G_{L,m}\) by the first-hit condition. Their common-root bad primes have weight \(O_{d,L}(H)\), summed over \(u<L\) and \(m\le M_d\). If instead \(j<n-L\), \(x\) reduces to a point of the target cycle, and every \(G_{L,m}\) is coprime to the linear form of each such cycle point since its roots are nonperiodic. As a cycle point has height \(O_d(1+h(f))\) by (14) and zero canonical height, the union of these resultant bad primes has weight \(O_{d,L}(pH)=O_{d,L}(nH)\). If the period is larger than \(n/2\), the equality case cannot occur. This bounds the entire set of unwanted contacts on all the \(G_{L,m}\)'s by
\[
 O_{d,L}(d^{n/2}(A+H)+(n+1)H).
\tag{22}
\]
It is a bound on their logarithmic weights; the argument does not require any independent uniform bound on the target period.

Let \(U_{n,m}\) be the total logarithmic weight of primes outside \(\mathcal B_L\) that have contact exactly one with \(G_{L,m}\) at \(x\) and are primitive at \(n\). Equations (19)–(22) give
\[
 (t_{L,m}-6)h(x)-\Delta\le U_{n,m}
 \le t_{L,m}h(x)+\Delta,\qquad
 \Delta=O_{d,L,E}\big(d^{n/2}(A+H)+(n+1)H\big).
\tag{23}
\]
We can take the same nonnegative \(\Delta\) for every m. Moreover \(0\le U_{n,m}\le Z_{n,m}\), because these are genuine primitive primes of valuation m.

### Controlling all other valuations at once

For each m, by (12) the total logarithmic weight of primes with \(v_{\mathfrak p}(G_{L,m};x)\ge2\) is at most \(3 h(x)+O_{d,L,E}(H)\). Even their total weighted by that local contact order is at most twice the bound. By (19), when such a prime is outside \(\mathcal B_L\) its actual valuation is at most \(M_d\) times that local order. Thus over **all** such groups, independently of their actual valuations (including arbitrarily large ones), the sum of the unweighted logarithmic masses is \(O_d(h(x))+O_{d,L,E}(H)\); the sum weighted by actual valuation is bounded by the same expression with another \(d\)-dependent constant. The constants in front of \(h(x)\) are independent of L, because there are at most \(M_d\) groups and the coefficient 3 in (12) is absolute. It is this observation, combined with the fixed degree-in-path bound, that allows us to control an entire distribution rather than individual entrywise limits.

As already shown, primitive primes outside \(\mathcal B_L\) not contacting any \(G_{L,m}\) must contact the one possible periodic first-hit linear factor. Both their unweighted mass and their mass weighted by actual valuation are \(O_d(h(x))+O_d(H)\). Lastly, primes in \(\mathcal B_L\) have unweighted mass \(O_{d,L}(H)\), even if their coincidence orders are high. Therefore
\[
 \sum_{r\ge1}Z_{n,r}-\sum_{m=1}^{M_d}U_{n,m}
 \le O_d(h(x))+O_{d,L,E}(H).
\tag{24}
\]
All quantities on the left are nonnegative. If we write \(Z^{\mathrm{good},L}_{n,r}\) for the version of (2) with only primes outside \(\mathcal B_L\), the corresponding **weighted** estimate is
\[
 \sum_{r\ge1}r Z^{\mathrm{good},L}_{n,r}
     -\sum_{m=1}^{M_d}m U_{n,m}
 \le O_d(h(x))+O_{d,L,E}(H).
\tag{25}
\]
The restriction in (25) is essential for the uniform statement: no bound of this order on large valuations at the finite excluded prime set was used or established.

Extend \(t_{L,m}\) and \(U_{n,m}\) by zero to \(m>M_d\). Equations (23) and (24) and the triangle inequality give
\[
 \sum_{m\ge1}|Z_{n,m}-t_{L,m}h(x)|
       \le O_d(h(x))+O_{d,L,E}
              \big(d^{n/2}(A+H)+(n+1)H\big).
\tag{26}
\]
Indeed the sum of deviations between \(U\) and \(t h(x)\) is at most \(M_d(6h(x)+\Delta)\); the sum of differences between \(Z\) and \(U\) is exactly bounded in (24), since \(Z\ge U\) coordinatewise. Likewise (23) and (25) give
\[
 \sum_{m\ge1}m |Z^{\mathrm{good},L}_{n,m}-t_{L,m}h(x)|
       \le O_d(h(x))+O_{d,L,E}
              \big(d^{n/2}(A+H)+(n+1)H\big).
\tag{27}
\]
The weighted difference with \(U\) in this argument gains factors bounded by \(M_d\) for its finite entries; the other differences are controlled by (25).

## 5. Taking the limits and the uniformity distinction

By (14) and (1), \(h(x)=d^{n-L}A+O_d(CA)\). Also \(\sum_m t_{L,m}\le d^L\), and \(\sum_m m t_{L,m}\le d^L\) because these are subsets of the full weighted fiber. Divide (26) and (27) by \(d^n A\), replacing \(t_{L,m}h(x)/(d^n A)\) by \(d^{-L}t_{L,m}\) using this bound on the sum. We obtain
\[
 \sum_{m\ge1}\left|\frac{Z_{n,m}}{d^n A}-d^{-L}t_{L,m}\right|
 \le O_d(d^{-L})+
     O_{d,L,E,C}\big(d^{-n/2}+(n+1)d^{-n}\big),
\tag{28}
\]
and for the weighted restricted distribution,
\[
 \sum_{m\ge1}m
     \left|\frac{Z^{\mathrm{good},L}_{n,m}}{d^n A}-d^{-L}t_{L,m}\right|
 \le O_d(d^{-L})+
     O_{d,L,E,C}\big(d^{-n/2}+(n+1)d^{-n}\big).
\tag{29}
\]
In conjunction with the geometric vector estimate (6), (28) proves the uniform convergence (7): choose L large in terms of the accuracy before taking \(n\to\infty\). The weighting m of the finite limiting vector does not harm (6), since \(m\le M_d\); thus (29) provides the stated finite-set-excluded uniform weighted approximation. Omitting a fixed set of rational residue characteristics affects the summed unweighted distribution by at most its fixed total logarithmic rational-prime weight divided by \(d^n A\), and \(A\ge1/C\), proving that assertion.

For (9), fix the map, target, field and start. For each fixed L the set \(\mathcal B_L\) is finite. Every one of its prime ideals is primitive at at most a single time by definition (2), regardless of its valuation. Consequently, for sufficiently large n depending on the actual input and this depth, all primitive primes lie outside \(\mathcal B_L\). In that range \(Z^{\mathrm{good},L}_{n,m}=Z_{n,m}\) exactly for every m. The scale (1) holds for some finite C for each fixed input since \(A>0\), so (29) applies. Choose L large and then such a large n, and use (6) for the finite coefficient vector. This proves the full weighted limit (9) at every fixed input. It does not yield uniformity of the all-primes *weighted* limit across varying families, because the last primitive time of a prime in \(\mathcal B_L\) and its contact order can vary. The proof deliberately makes no such assertion.

This completes the theorem.

## 6. Examples and references

For nonperiodic targets outside the forward critical orbit all backward points are simple, so the vector is concentrated at \(m=1\) with weight one. For targets of period p outside that orbit, all first-hit points are simple and the only nonzero limit coefficient is \(\sigma_1=1-d^{-p}\). These reproduce [S]. For ramified targets the new histogram can have other positive entries even when the valuation-one component vanishes.

For example \(f(z)=z^2-2\), \(\beta=2\). The target is fixed and has a simple nonperiodic child \(-2\), whose only preimage is the double critical point 0. Beyond 0 all first-hit descendants are simple at the new steps because no further critical value of \(f\) can lie in their nonperiodic first-hit levels: the only finite critical value is \(-2\) and infinity maps to itself. Thus \(t_{1,1}=1\), \(t_{2,2}=1\) and \(t_{L,2}=2^{L-2}\) for \(L\ge2\). All other large-depth components vanish. The limiting vector has \(\sigma_2=1/4\), \(\sigma_1=0\), and weighted sum \(1/2\), matching (8) because the fixed point 2 has local degree 1. Under the arithmetic assumptions the ordinary primitive logarithmic mass is positive but asymptotically all of it is carried by primes of valuation two, and the valuation-one primitive primes occur only at finitely many times for fixed data. This illustrates why a uniform existence theorem alone is not the same as a distribution theorem.

Another example \(f(z)=z^2,\ \beta=0\) is a totally ramified fixed point with only its own preimage. All nonperiodic first-hit levels are empty and the entire limiting vector vanishes. It also illustrates the exact exceptional-target criterion.

The result does not assert that the external moving-forms theorem, the conditional dynamical Lang result, or the earlier abc hypotheses have been established independently. It differs from [GNT], [G], [L] and [DP] by the full local-degree histogram, its finite exact rational coefficient algorithm and the uniform unweighted arithmetic mass law. The weighted limit over all primes is fixed-input only.

- [S] B. Stone, *Exact valuation-one primitive-prime mass for rational-map orbits*, January 1, 2027, companion manuscript: https://github.com/blakestone-x/math/blob/0373e0ff507233287acb389820f954d04cde2a9f/Number-Theory/GrattonNguyenTucker-Goel-GeneralRationalMaps-ExactValuationOnePrimitiveMass-UniformBackwardTreeCoefficient-20270101/paper.md . Theorem 1, §§2–7, contains the precise projective height estimates, uniform earlier-prime bound, unramified-target characterization, and discriminant counterexample.
- [O] OpenAI, *The abc conjecture*, December 11, 2026, family 383, Theorem B (Moving binary forms), exact primary immutable statement: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L188-L198 .
- [GNT] C. Gratton, K. Nguyen, T. Tucker, *ABC implies primitive prime divisors in arithmetic dynamics*, Bull. London Math. Soc. 45 (2013), 1194–1208, https://arxiv.org/abs/1208.2989 , DOI 10.1112/blms/bdt049, Theorems 1.1–1.2 and §5.
- [L] N. Looper, *The abc-Conjecture implies uniform bounds on dynamical Zsigmondy sets*, https://arxiv.org/abs/1711.01507 , DOI 10.1090/tran/8082.
- [G] D. Goel, *The Uniform Dynamical S-Unit Conjecture Holds with Linear Bounds; Dynamical Lang Captures Minimal Resultants*, Hexagon 2612.01670v1, December 13, 2026, https://hexagonmath.org/pdf/2612.01670v1 , Theorem 1.2 uniform ordinary primitive divisors for controlled-height targets.
- [DP] D. Ghioca, K. Nguyen, T. Tucker, *Squarefree doubly primitive divisors in dynamical sequences*, Math. Proc. Camb. Phil. Soc. 164 (2018), DOI 10.1017/S0305004117000500, https://arxiv.org/abs/1608.01361 , two-index admissible portrait existence.

## Reproducible finite diagnostic

The companion exact integer-polynomial replay computes homogeneous iterate forms, all root multiplicity classes via successive gcds with derivatives, removes earlier-hit factors by gcd, and handles the infinity multiplicity separately. It checks the entire vector recurrence, the total critical correction budget and the exact degree-weight identities in 22 explicit polynomial and rational-map examples (457 finite checks). In particular a cubic map with a chain of two distinct critical points yields simultaneous local degrees 1, 2 and 4, and a critical period-two cycle contributes injections with different degree weights. All checks pass. The diagnostic is a finite test of the geometric coefficients, not a verification of the conditional arithmetic input or a numerical estimate of the asymptotic prime masses. Files: `ExactPrimitiveValuationHistogramDiagnostic.js`, `ExactPrimitiveValuationHistogramDiagnostic-output.json`.
