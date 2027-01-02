# Finite L-primitive antichains: exact weighted optimum, Poisson–Dirichlet frontier and sharp stability

Blake Stone — January 2, 2027.

## Abstract

Lichtman's L-divisibility, the initial-prime-prefix relation with repeated prime factors permitted, is weaker than ordinary divisibility but has a particularly useful tree structure. For every finite cutoff we determine the exact maximum of \(\sum_{a\in A}a^{-s}\) over L-primitive subsets of \([1,N]\), for arbitrary real \(s\), and classify all maximizing frontiers, including ties. On the critical scale \(s=1-\lambda/\log N\), we determine the limiting weighted maximum and the entire joint distribution of logarithmic size and ranked prime factors in an optimal frontier. At \(\lambda=0\), the optimum is asymptotic to
\[
 \log N\ \mathbb E\log\frac{1+eV_1}{1+V_1},
\]
where \(V_1\) is the largest atom of a Poisson–Dirichlet partition of parameter one (the reciprocal Dickman variable). We prove that near-optimal arbitrary antichains are close to the exact frontier in normalized weighted symmetric difference, and obtain the sharp square-root stability coefficient. The mechanism is an exact monotone gain identity on the initial-divisor tree, followed by the classical Billingsley prime-factor theorem under harmonic sampling. This is a finite harmonic-weight problem and does not supersede Lichtman's theorem on the different infinite weight \(1/(a\log a)\), nor does it solve the ordinary primitive-set counterpart.

## 1. Framework and exact finite theorem

For \(a>1\), write \(P(a)\) for its largest prime factor. Put \(P(1)=2\) as a convention for the root. On positive integers, \(a\preceq_L b\) means \(a\mid b\) and every prime factor of \(b/a\) is at least \(P(a)\); the empty product is allowed, and 1 precedes every integer. This is exactly the inclusive L-divisibility relation in [L, Definition 1.7 and Eq. (1.5)] on integers greater than one. An antichain is a subset with no two distinct comparable elements. For each integer \(N\ge2\), each real \(s\), use positive weights \(w(a)=a^{-s}\), \(1\le a\le N\), and put
\[
 B_{N,s}(a)=\sum_{\substack{p\ {\rm prime}\\P(a)\le p\le N/a}}p^{-s},
 \quad
 M_{N,s}=\max_{A\subseteq[1,N]\ L\text{-primitive}}\sum_{a\in A}w(a).
\]
An empty sum is zero. Allowing 1 is convenient; for all sufficiently large \(N\) on the critical scale below the maximizing frontiers do not use it.

**Theorem 1.** For every \(N,s\) as above,
\[
 M_{N,s}=1+\sum_{a\le N}w(a)(B_{N,s}(a)-1)_+
       =\sum_{a\le N}w(a)\bigl(1-\min(1,B_{N,s}(a))\bigr).       \tag{1}
\]
Let \(\mathcal E_+=\{a:B_{N,s}(a)>1\}\). The canonical optimum \(A_*\) consists of each vertex not in \(\mathcal E_+\) whose parent lies in \(\mathcal E_+\), or the root alone if the root is not in \(\mathcal E_+\). Every maximizing antichain is a complete frontier with expansion set containing all vertices of strictly positive gain, excluding all vertices of strictly negative gain; zero-gain vertices may be expanded in any manner preserving ancestral closure. These conditions classify all exact maximizers.

**Proof.** Write the prime factors of any integer in nondecreasing order, repeating them according to multiplicity. The relation \(\preceq_L\) is precisely the prefix relation on these words: deleting the largest prime factor, once, gives the unique parent \(a/P(a)\), except for the root 1. Thus the integers up to \(N\) form a finite rooted tree whose children of \(a\) are exactly \(ap\) for primes \(P(a)\le p\le N/a\). This includes a repeated largest prime, and every vertex has its full prefix path in the tree.

A complete frontier is obtained from the root by replacing some vertices by all their children, never expanding a leaf. Its expanded vertices form an ancestrally closed set \(E\) of nonleaves. Conversely every such set gives a unique frontier. Any antichain can be extended to a complete frontier by adding a leaf on each as yet unhit root-to-leaf path (if necessary repeat); the tree is finite. Since weights are strictly positive, a maximizing antichain is complete.

Expansion at \(a\) changes weight by
\[
 \sum_{p}w(ap)-w(a)=w(a)(B_{N,s}(a)-1).
\]
If \(b\) is a child of \(a\), then \(P(b)\ge P(a)\) and \(N/b<N/a\), so the range of primes in \(B(b)\) is a subset of that in \(B(a)\). All terms are positive even if \(s<0\), hence \(B(b)\le B(a)\). Thus the positive-gain set is ancestrally closed, and expanding exactly its vertices is feasible. For every complete frontier \(A(E)\), telescoping yields the exact identity
\[
 \sum_{a\in A(E)}w(a)=1+\sum_{a\in E}w(a)(B(a)-1).              \tag{2}
\]
To maximize this one must include every strictly positive term and exclude every strictly negative one, proving the first equality and all tie rules. Every non-root vertex is a child exactly once, hence \(\sum_{a\le N}w(a)B(a)=\sum_{2\le a\le N}w(a)\). Substitute in (1) to obtain the second equality. ∎

For ordinary primitive sets the child ranges do not give a tree, and the theorem makes no assertion about them.

## 2. Critical moving weight: exact limiting value and full frontier law

Let \(L=\log N\) and suppose a bounded real sequence \(\lambda_N\to\lambda\). In the rest of the paper use
\[
 s_N=1-\lambda_N/L,\qquad w_N(a)=a^{-1}e^{\lambda_N\log a/L}.
\]
For \(a>1\), write \(p_1(a)\ge p_2(a)\ge\cdots\) for the prime factors, with multiplicities and padded by ones, and
\[
 u_N(a)=\log a/L,\qquad z(a)=(\log p_j(a)/\log a)_{j\ge1}.
\]
Thus \(z(a)\) is a ranked nonnegative mass-one vector in \(\ell^1\). Give the root an arbitrary mass-one mark; its weight divided by \(L\) vanishes. Let \(V=(V_1,V_2,\ldots)\sim PD(1)\) be the decreasing rearrangement of normalized stick-breaking with independent uniform breaks. Almost surely \(1>V_1\ge V_2>0\).

For \(0<u<1\), \(0<z\le1\), define
\[
 b_\lambda(u,z)=
 \begin{cases}
 \displaystyle\int_{uz}^{1-u}e^{\lambda t}\frac{dt}{t},&uz<1-u,\\
 0,&uz\ge1-u .
 \end{cases}                                                   \tag{3}
\]
For fixed \(z>0\), this is continuous, strictly decreasing from infinity to zero on \(0<u<1/(1+z)\), and remains zero thereafter. Write \(q_\lambda(z)\in(0,1/(1+z))\) for its unique root at level one. Define
\[
 I_\lambda(u,v)=
 {\bf1}\{b_\lambda(u,v_1)\le1<
 b_\lambda(u(1-v_1),v_2/(1-v_1))\} .                           \tag{4}
\]

**Theorem 2.** Under this moving-weight regime,
\[
 \frac{M_{N,s_N}}{L}\longrightarrow
 C(\lambda)=\int_0^1 e^{\lambda u}
             \mathbb E[(1-b_\lambda(u,V_1))_+]\,du.             \tag{5}
\]
For the canonical optimum, every bounded continuous function \(f\) on \([0,1]\times\ell^1\) satisfies
\[
 \frac1L\sum_{a\in A_*}w_N(a)f(u_N(a),z(a))
 \longrightarrow \int_0^1 e^{\lambda u}
                    \mathbb E[f(u,V) I_\lambda(u,V)]\,du.       \tag{6}
\]
Thus its entire ranked prime-factor profile, jointly with logarithmic size, has an explicit limiting finite measure, whose total mass is \(C(\lambda)\). The same law holds for arbitrary exact or asymptotically maximizing antichains by Theorem 3 below.

At \(\lambda=0\), formula (5) simplifies to the exact constant
\[
 C(0)=\mathbb E\log\frac{1+eV_1}{1+V_1}
      =\int_0^1 \frac{(e-1)(1-\rho(1/z))}{(1+ez)(1+z)}\,dz,   \tag{7}
\]
where \(\rho\) is the Dickman function. The support of (4) becomes the explicit interval in \(u\):
\[
 \frac1{1+eV_1}\le u<\frac1{1-V_1+eV_2},
 \qquad 0<u<1.                                                \tag{8}
\]
In (7) the denominator is positive and the integral is finite; in (8) the upper bound can exceed one, in which case the condition is automatic.

### 2.1 Harmonic Billingsley law

The classical Billingsley theorem [B], in its form for a uniform integer \(m\le X\), says the ranked relative log prime factors with denominator \(\log X\) converge in law to \(PD(1)\), in finite-dimensional distributions. The sum of these coordinates is \(\log m/\log X\to1\) in probability, since \(\Pr(m<X^{1-\epsilon})\le O(X^{-\epsilon})\). Hence replacing the denominator by \(\log m\) preserves finite-dimensional convergence. The normalized nonnegative vectors are mass one, as is the limit: finite-dimensional convergence upgrades to weak convergence in \(\ell^1\). Indeed the expected mass after coordinate \(j\) converges to the corresponding limiting expected tail for fixed \(j\), by bounded convergence of the finite marginal sums. For bounded Lipschitz functions in \(\ell^1\), truncating after \(j\) incurs a uniform limsup error bounded by this tail, which goes to zero. Bounded Lipschitz tests determine weak convergence on the separable metric space \(\ell^1\). The stronger metric coupling of Haddad and Koukoulopoulos [HK] is also an available input, but not required here.

For any bounded continuous \(g\) of the ranked mark,
\[
 \sum_{2\le a\le X}g(z(a))=X(\mathbb E g(V)+o(1)).
\]
Partial summation now gives the harmonic version
\[
 \sum_{2\le a\le X}a^{-1}g(z(a))
 =(\mathbb E g(V))\log X+o(\log X).
\]
For clarity the \(o(X)\) in the first formula, divided by \(X^2\) and integrated from 2 to \(X\), is \(o(\log X)\) by splitting at a fixed large threshold. Subtract this harmonic formula at \(X=N^\alpha,N^\beta\), with \(0\le\alpha<\beta\le1\), to obtain
\[
 \frac1L\sum_{N^\alpha<a\le N^\beta}a^{-1}g(z(a))
 \to(\beta-\alpha)\mathbb E g(V).
\]
The missing root and finite endpoints affect the normalized sum by \(o(1)\). By uniform approximation in the compact \(u\) coordinate (or tightness from the two marginal limits and product tests), these equations give the joint weak convergence
\[
 \frac1L\sum_{a\le N}a^{-1}\delta_{(u_N(a),z(a))}
 \Rightarrow du\otimes{\cal L}(V).
                                                                    \tag{9}
\]
One explicit justification of tightness is that the rank marginal already converges weakly by the harmonic formula and is therefore tight in \(\ell^1\); the other coordinate belongs to the compact interval. On products of compact subsets, finite sums of products of bounded continuous tests approximate any continuous test uniformly; subsequential limits then agree with the displayed product law. Multiplication by the bounded uniformly convergent \(e^{\lambda_N u}\) gives the corresponding finite-measure convergence with \(w_N(a)\).

### 2.2 Uniform prime-sum approximation

Mertens' prime harmonic theorem in the form
\[
 \sum_{p\le x}\frac1p=\log\log x+c_M+o(1)
\]
implies that for any fixed \(\epsilon>0\) and bounded \(\lambda_N\to\lambda\), uniformly for \(\epsilon\le l\le h\le1\),
\[
 \sum_{N^l\le p\le N^h} \frac{e^{\lambda_N\log p/L}}p
 =\int_l^h e^{\lambda t}\frac{dt}{t}+o(1).                    \tag{10}
\]
Indeed the cumulative prime reciprocal function at \(N^t\) differs from \(\log L+\log t+c_M\) by \(o(1)\) uniformly for \(t\ge\epsilon\); weighted Stieltjes summation uses the uniform bounded variation of \(e^{\lambda_Nt}\) and its uniform convergence. Closed endpoint discrepancies are at most \(O_\epsilon(N^{-\epsilon})\). If \(h<l\) the sum and its conventionally truncated integral are both zero.

For each compact range where \(u,z_1\) are bounded away from zero, apply (10) with \(l=uz_1\), \(h=1-u\) when \(h\ge l\). This gives uniform approximation of \(B_{N,s_N}(a)\) by \(b_\lambda(u,z_1)\). By (9) the discarded region \(u z_1<\epsilon\) has arbitrarily small normalized weighted mass as \(\epsilon\downarrow0\), since \(U V_1>0\) almost surely for \(U\sim\mathrm{Unif}[0,1]\) independent of \(V\). Using the bounded continuous function \(x\mapsto(1-x)_+\) on \(x\ge0\), the exact identity (1) and (9) give (5).

For the parent \(a/p_1(a)>1\), the logarithmic size is \(u(1-z_1)\) and its largest prime fraction is \(z_2/(1-z_1)\). Hence the parent lower prime endpoint in units of \(L\) is \(uz_2\) and the upper endpoint is \(1-u+uz_1\). On \(uz_2\ge\epsilon\), (10) applies uniformly to both the child and parent. Integers with only one prime factor, including the root, can be ignored by (9) and \(V_2>0\) almost surely. For each fixed ranked \(v\) with \(v_1<1,v_2>0\), the two functions in (4) each cross level one at most once in \(u\), because the relevant lower endpoint increases and upper endpoint decreases strictly with \(u\) while the integral is positive. Thus the boundary levels have zero probability under the product law (9). The exact canonical frontier condition from Theorem 1 converges in weighted tests to (4), by first excluding a small neighborhood of either level and then letting it shrink. This proves (6).

### 2.3 Harmonic simplification

At \(\lambda=0\),
\[
 b_0(u,z)=\left(\log\frac{1-u}{uz}\right)_+ .
\]
For fixed \(z\), use layer cake:
\[
 \int_0^1(1-b_0(u,z))_+du
 =\int_0^1|\{u:b_0(u,z)<t\}|dt
 =\int_0^1\frac{e^t z}{1+e^t z}dt
 =\log\frac{1+ez}{1+z}.
\]
The first equality holds for all nonnegative \(b_0\), and the level \(t=0\) has no effect. Dickman's law is \(\Pr(V_1\le z)=\rho(1/z)\) for \(0<z\le1\); integrating the bounded differentiable increasing function \(F(z)=\log((1+ez)/(1+z))\), with \(F(0)=0\), yields \(EF(V_1)=\int_0^1F'(z)(1-\rho(1/z))\,dz\). This proves (7). The two inequalities in (4) reduce exactly to \(u\ge(1+ez_1)^{-1}\) and \(u<(1-z_1+ez_2)^{-1}\), proving (8).

The constant is strictly positive and strictly below one, since \(V_1\in(0,1)\) a.s. and \(0<\log((1+e)/(2))<1\).

## 3. Sharp stability of the finite optimum

For any antichain \(A\subseteq[1,N]\), let
\[
 D_N(A)=\frac{M_{N,s_N}-\sum_{a\in A}w_N(a)}L,\qquad
 d_N(A)=\frac1L\sum_{a\in A\triangle A_*}w_N(a).
\]
Define
\[
 \kappa_\lambda
 =\mathbb E\frac{e^{\lambda q_\lambda(V_1)}}
 {\,e^{\lambda(1-q_\lambda(V_1))}/(1-q_\lambda(V_1))
   +e^{\lambda q_\lambda(V_1)V_1}/q_\lambda(V_1)\,}.
                                                                    \tag{11}
\]
This is a finite strictly positive number. In particular
\(\kappa_0=\mathbb E[q_0(V_1)(1-q_0(V_1))]\), with \(q_0(z)=1/(1+ez)\).

**Theorem 3.** If \(D_N(A_N)\to0\), then \(d_N(A_N)\to0\). More sharply,
\[
 \limsup_{\delta\downarrow0}\delta^{-1/2}
       \limsup_{N\to\infty}\sup_{\{A:D_N(A)\le\delta\}}d_N(A)
 =4\sqrt{\kappa_\lambda}.                                      \tag{12}
\]
The same value results if the inner limsup is replaced by liminf. All limits are for the stated bounded sequence \(\lambda_N\to\lambda\); the root convention is immaterial.

### 3.1 Exact deficit and difference

First suppose \(A=A(E)\) is a complete frontier, and set \(T=E\triangle\mathcal E_+\). From (2),
\[
 D_N(A)=\frac1L\sum_{a\in T}w_N(a)|B(a)-1|.                    \tag{13}
\]
For every vertex, its frontier indicator equals the parent-expansion indicator minus its own expansion indicator (take the formal parent of the root to be always expanded). Thus the weighted symmetric difference is bounded by
\[
 d_N(A)\le \frac1L\sum_{a\in T}w_N(a)(1+B(a))
           \le 2m_N+D_N(A),\qquad
 m_N=\frac1L\sum_{a\in T}w_N(a).                              \tag{14}
\]
The first inequality uses the triangle inequality and exact child weights, and the second uses \(1+B\le2+|B-1|\) for \(B\ge0\). No incomparability of \(T\) is required. For arbitrary antichain \(A\), extend it to a complete frontier \(A'\supseteq A\). Then \(D_N(A')\le D_N(A)\), the added weighted mass divided by \(L\) is \(D_N(A)-D_N(A')\), and \(d_N(A)\le d_N(A')+D_N(A)-D_N(A')\). Hence (14) also bounds an incomplete frontier by \(2m_N+D_N(A)\) for its completion.

### 3.2 Near-zero gain density

Let
\[
 H_N(t)=\frac1L\sum_{a\le N}w_N(a){\bf1}_{\{|B(a)-1|\le t\}}.
\]
For each fixed \(0<t<1\), (9) and (10) imply
\[
 H_N(t)\to H(t)=
 \int_0^1e^{\lambda u}\Pr(|b_\lambda(u,V_1)-1|\le t)\,du .
\]
Here levels \(1\pm t>0\) have zero product-law mass by the strictly decreasing root property. As \(t\downarrow0\),
\[
 H(t)=2\kappa_\lambda t+o(t).                                 \tag{15}
\]
Indeed for fixed \(z>0\) the derivative on the positive branch is
\[
 \partial_u b_\lambda(u,z)=
 -\frac{e^{\lambda(1-u)}}{1-u}
 -\frac{e^{\lambda uz}}u .
\]
Its negative has a lower bound \(2e^{-|\lambda|}\), uniformly. The inverse-function substitution near level one gives the derivative of weighted interval mass at level one exactly as the integrand of (11). The uniform lower derivative bound and \(\sup_{u\in[0,1]}e^{\lambda u}<\infty\) give a uniform bound on weighted band mass divided by \(t\), so dominated convergence proves (15). In particular \(\kappa_\lambda>0\) and finite. The same argument with the extra restriction \(z_1\ge\zeta>0\) (take any continuity threshold of \(V_1\)) yields \(H_\zeta(t)=2\kappa_{\lambda,\zeta}t+o(t)\), where the expectation (11) is restricted to \(V_1\ge\zeta\); these coefficients increase to \(\kappa_\lambda\) as \(\zeta\downarrow0\).

### 3.3 Upper bound and asymptotic uniqueness

By layer cake (13) gives for every fixed \(t_0>0\),
\[
 D_N(A)\ge\int_0^{t_0}(m_N-H_N(t))_+\,dt                 \tag{16}
\]
for complete frontiers. Suppose \(D_N(A)\le\delta\), complete if necessary. Along any subsequence with \(m_N\to m\) (bounded because total normalized weight tends to \(\int_0^1e^{\lambda u}du\)), pass to the limit in (16) by dominated convergence for \(t_0<1\); pointwise convergence holds for \(t>0\). Thus \(\delta\ge\int_0^{t_0}(m-H(t))_+dt\). First this forces \(m\to0\) as \(\delta\to0\), since \(H(t)\to0\). Given \(\varepsilon>0\), choose fixed \(t_0\) small enough that \(H(t)\le(2\kappa_\lambda+\varepsilon)t\) for \(0<t\le t_0\). For small \(\delta\), \(m/(2\kappa_\lambda+\varepsilon)<t_0\), so integration gives
\[
 \delta\ge\frac{m^2}{2(2\kappa_\lambda+\varepsilon)}.
\]
Using (14) and then \(\varepsilon\downarrow0\) yields the upper constant in (12). In particular for any sequence \(\delta_N\to0\), the preceding subsequence argument implies \(d_N(A_N)\to0\) whenever \(D_N(A_N)\le\delta_N\). This also proves (6) for every asymptotically maximizing antichain, since bounded tests change by at most \(\|f\|_\infty d_N\).

### 3.4 Matching lower bound: independent near-tie switches

Fix \(\zeta>0\) with \(\Pr(V_1=\zeta)=0\), and consider the band
\[
 T_{N,t,\zeta}=\{a\ge2:|B(a)-1|\le t,\ z_1(a)\ge\zeta\}.
\]
For all sufficiently small fixed \(t>0\) and sufficiently large \(N\), each such vertex has its parent in \(\mathcal E_+\) and all its children outside \(\mathcal E_+\). Moreover these vertices are mutually incomparable. Here are exact uniform bounds to justify this important point.

For all sufficiently large \(N\) the \(\lambda_N\) are bounded by a fixed \(K>0\); every prime weight is between \(e^{-K}/p\) and \(e^K/p\). Choose \(c>0\) so small that \(e^{-K}\log((1-c)/c)>3\). If \(u_N(a)\le c\), then \(P(a)\le N^c\) and \(N/a\ge N^{1-c}\); the subrange \([N^c,N^{1-c}]\) and Mertens give \(B(a)>2\) uniformly for large \(N\). Thus the band with \(t<1/2\) has \(u>c\), and \(P(a)\ge N^{c\zeta}\). Since \(B(a)\ge1/2\), in particular it has positive prime range, so \(P(a)\le N/a\) and \(u<1\). Let \(\eta=c\zeta/4>0\).

Write \(h=1-u\), \(l=\log P(a)/L=uz_1\ge4\eta\). By (10) for the fixed bound \(K\), the band has \(b_{\lambda_N}(u,z_1)=B(a)+o(1)\ge1/2+o(1)\) uniformly on \(l\ge4\eta\). Since the integral on an interval of length \(x\) at lower endpoint \(l\ge4\eta\) is at most \(e^K x/(4\eta)\), it follows that \(h-l\ge \eta e^{-K}\) for all sufficiently large \(N\). Put \(\eta'=\eta e^{-K}/2\). In particular \(h-\eta'\ge l\), and \(l\ge4\eta\ge\eta'\).

Any child \(b=ap\le N\) has upper endpoint \(\log(N/b)/L\le h-l\le h-4\eta\). Thus it loses every prime in \([N^{h-\eta'},N^h]\) from the parent's allowed range, apart from any common endpoint (the strict length margin ensures none at the child's upper endpoint). By (10) or the unweighted prime harmonic theorem, the weight of these primes is at least \(e^{-K}\int_{h-\eta'}^h dt/t+o(1)\ge e^{-K}\eta'+o(1)\), uniformly, since their logarithmic endpoints are at least \(4\eta\). Hence for all sufficiently large \(N\),
\[
 B(b)\le B(a)-e^{-K}\eta'/2
\]
for every child.

For the parent \(a/P(a)\), its largest-prime lower endpoint is at most \(l\) (including root convention for sufficiently large \(N\)). Its upper endpoint is \(h+l\), at most one. It gains every prime in \((N^h,N^{h+\eta'}]\), because \(l\ge4\eta>\eta'\); these were absent from the allowed range of \(a\). Their weight is at least \(e^{-K}\eta'+o(1)\) by the same uniform estimate. So the parent has \(B\ge B(a)+e^{-K}\eta'/2\). Choose \(t<e^{-K}\eta'/4\). Then the parent is a strict positive-gain vertex and every child is a strict negative-gain vertex. Monotonicity along ancestry ensures no two band vertices are comparable, since a child is already below \(1-t\) and its descendants can only decrease.

Consequently every band vertex can be switched independently from its canonical expansion status: if \(B>1\) in the band, it is expanded in the canonical frontier, all children are frontier members, and we can replace those children by the vertex; if \(B\le1\), it itself is a frontier member, and we can replace it by its children. Zero ties are harmless, and no leaf can have \(B\ge1/2\). Switch all these band vertices. Their affected stars are disjoint by incomparability, and the new set \(A_t\) is a complete frontier. Exact equalities give
\[
 D_N(A_t)=\frac1L\sum_{T_{N,t,\zeta}} w_N(a)|B(a)-1|,
 \quad
 d_N(A_t)=\frac1L\sum_{T_{N,t,\zeta}} w_N(a)(1+B(a)).            \tag{17}
\]
Pass \(N\to\infty\) for fixed sufficiently small \(t\), using the same convergence and boundary arguments as in (15), also for the bounded integrands on the band in (17). Then let \(t\downarrow0\). The inverse-function substitution from (15), with the \(z\ge\zeta\) restriction and the continuous factors, gives
\[
 D_N(A_t)\longrightarrow D_\zeta(t)=\kappa_{\lambda,\zeta}t^2+o(t^2),
 \qquad
 d_N(A_t)\longrightarrow d_\zeta(t)=4\kappa_{\lambda,\zeta}t+o(t).
                                                                    \tag{18}
\]
For any sufficiently small deficit budget \(\delta>0\) and fixed \(0<\epsilon<1\), choose \(t=(1-\epsilon)\sqrt{\delta/\kappa_{\lambda,\zeta}}\) when the restricted coefficient is positive. From (18), for all small \(\delta\) its limiting deficit is strictly smaller than \(\delta\); for all sufficiently large \(N\), \(A_t\) is feasible. The ratio of its limiting distance to \(\sqrt\delta\) tends to \(4(1-\epsilon)\sqrt{\kappa_{\lambda,\zeta}}\). Let \(\epsilon\downarrow0\), then let continuity thresholds \(\zeta\downarrow0\). This proves the lower constant in (12), even for the inner liminf. ∎

## 4. Scope and antecedents

[L] Jared Duker Lichtman, *A proof of the Erdős primitive set conjecture*, Forum of Mathematics, Pi 11 (2023), arXiv:2202.02384, https://arxiv.org/html/2202.02384 . Actual Definition 1.7 and Eq. (1.5) define the inclusive L-prefix comparison. Proposition 5.3 determines an infinite weighted extremum for \(f(A)=\sum_{a\in A}1/(a\log a)\) over L-primitive sets and its tail; Theorem 1.10 is the distinct L-chain lower theorem. Both are explicitly credited. The initial-divisor description is also in the Discrete Analysis editorial *A generalization of primitive sets and a conjecture of Erdős*, https://discreteanalysisjournal.com/article/17290-a-generalization-of-primitive-sets-and-a-conjecture-of-erdos . We make no novelty claim for the initial-divisor tree itself or the elementary gain-telescoping identity.

[B] Patrick Billingsley, *On the distribution of large prime divisors*, Periodica Mathematica Hungarica 2 (1972), 283–289. A direct modern primary proof is Richard Arratia and Fred Kochman, *A simple direct proof of Billingsley's theorem*, arXiv:1401.1553, https://arxiv.org/abs/1401.1553 . The classical Dickman largest-factor law is the first marginal. The harmonic product sampling law (9) here is an elementary partial-summation consequence, not a new prime-factor distribution theorem.

[HK] Tony Haddad and Dimitris Koukoulopoulos, *On Arratia's coupling and the Dirichlet law for the factors of a random integer*, Journal de l'École polytechnique — Mathématiques, DOI 10.5802/jep.317, arXiv:2406.09360, https://arxiv.org/abs/2406.09360 . Stronger metric prime-factor coupling, cited as an optional antecedent.

The theorem is about the finite L-divisibility antichain problem, arbitrary cutoff and real exponent, its critical moving powers, and normalized weighted stability. Earlier companion results on power-rough divisibility compare using the distinct condition \(P^-(b/a)>a^\gamma\), \(\gamma\ge1\), and yield a different finite cutoff law. The nonlinear density-to-L-chain theorem concerns infinite chain counts, not this finite antichain maximum. No assertion about ordinary primitive sets, ordinary divisibility, or first L-prefix model is made.

Current direct prior searches of L-primitive finite harmonic weights, initial-divisor antichain sums and topic-only reciprocal extremal prefix sets found the established [L] infinite \(1/(a\log a)\) extremum, the initial-divisor description, and unrelated ordinary primitive results; no matching exact finite harmonic theorem or moving-weight frontier/stability result surfaced. A fresh title/abstract registry gate 09:24 UTC January 2, 2027 (WRS 14,045 / AIRR 5,368 records) found no relevant exact finite scope; own-tree gate at a8304ab likewise clear. Root, comb, and discovery independently cold-reconstructed the full mathematical proof (25,261-byte pre-editorial freeze) and reported HARD: finite monotone gain and ties, harmonic Billingsley product convergence, marked frontier, and matching sharp stability by disjoint star switches. Final scope frozen; not external peer review.
