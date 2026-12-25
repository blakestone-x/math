# Full phase diagram of Pemantle's d-ary min-plus tree: two transitions, exact finite laws and critical power tails

Private mathematical candidate, 25 December 2026, independent audits required. No external acceptance or Lean claim.

## 1. Source and theorem

Antonio Auffinger and Dylan Cable, *Pemantle's min-plus binary tree*, arXiv:1709.07849 (2017), https://arxiv.org/pdf/1709.07849, §5 final question (c), PDF p.33 (zero-index32), asks to study the same problem on a d-ary tree and asks whether there is a transition at p=1/d. Their Theorem2 and Proposition5 already prove finite nontrivial limiting law for binary p<1/2, with limiting mass at1 in Lemma16. Their binary critical result is a logarithmic square-root-depth limit; we explicitly do not claim novelty there. A recent source, J. R. G. Mendonça, *Finite-depth scaling and an exact Bernoulli-leaf identity for the min-plus process on the binary tree*, arXiv:2608.12295v1 §3.1 (2026), notes characterization of the positive subcritical limiting law is beyond scope and reports approximately geometric empirical decay.

Fix d≥2. At each node of an infinite full rooted d-ary tree independently put operator sum with probability p∈[0,1], otherwise min. At depth N put all leaf values1 and evaluate root X_N by summing or minimizing the d children as dictated by the labels. Use the same infinite iid environment for every N.

**Theorem 1 (phase diagram).** \(X_N\uparrow X_\infty\) almost surely, with extended positive integer limit. For d≥3, let \(q=P(X_\infty<\infty)\).
\[
\begin{cases}
q=1,&0\le p\le1/d,\\
0<q<1,&1/d<p<1-1/d,\\
q=0,&1-1/d\le p\le1.
\end{cases} \tag{1}
\]
In the middle interval q is the unique interior root of
\[
q=pq^d+(1-p)[1-(1-q)^d]. \tag{2}
\]
Thus the middle regime has both positive probability of a finite eventual root and positive probability of divergence. The second transition is exactly 1−1/d; the lower threshold is inclusive on the finite side. For d=2, q=1 for p<1/2 and q=0 for p≥1/2 (thresholds coincide). For all arities \(P(X_\infty=1)=r\), the unique positive root \(r=(1-p)[1-(1-r)^d]\) when \(p<1-1/d\), zero otherwise. At p=0 the limit is deterministically1. All finite values are 1 modulo d−1.

**Theorem 2 (critical heavy tail and linear expected growth).** For every d≥3 at p=1/d, X_\infty is finite a.s. but its mean is infinite. Let \(M=\min(X_\infty^{(1)},\ldots,X_\infty^{(d)})\) for independent copies. Then \(EM\in[1,\infty)\) is finite, and
\[
P(X_\infty\ge k)\sim\sqrt{2 E M/(d\pi)}\,k^{-1/2},\qquad
E X_N\sim (1-1/d)EM\,N. \tag{3}
\]
Its positive moments of exponent u are finite iff u<1/2. This is a tail equivalent, not a point-mass equivalent (values lie on the stated lattice). The binary critical case is explicitly different and not covered.

**Theorem 3 (exact finite law and exponential-power tail, including binary).** Suppose d≥2, \(0<p<1-1/d,\ p\ne1/d\), and let Y have the law of X_\infty conditional on finiteness. Put \(Z=(Y-1)/(d-1)\), a nonnegative integer. There exist finite R>1 and B>0 such that
\[
P(Z=k)\sim\frac{B}{2\sqrt\pi}R^{-k} k^{-3/2}. \tag{4}
\]
Exact R,B specified by convergent generating-function equations below. Conditional law of Z has all polynomial moments, exponential moments up to and including rate log R, none above. When q=1 these describe original limiting law, with X_N convergence in every positive finite moment by monotone domination. When q<1 same convergence holds conditionally on the infinite-tree event \(X_\infty<\infty\), not for unconditional moments. We give an exact coefficientwise recurrence for the entire finite conditional law also at d≥3,p=1/d.

For p>1/d unconditional mean obeys \(E X_N\ge(dp)^N\) even in the mixed finite/infinite phase, by its elementary expectation recurrence. For p<1/d it converges to a finite value. The theorem does not give the exact exponential growth rate or limiting rescaling in diverging regimes, nor binary critical scaling.

## 2. Monotone coupling and finite certificates

At every vertex v, X_0(v)=1; use its fixed label on child values at depth n to get X_{n+1}(v). Both operations coordinatewise nondecreasing, outputs≥1, hence by induction X_{n+1}(v)≥X_n(v) simultaneously. Extended limits exist, finite ones eventually attained because integers; sum and min of finitely many monotone extended positive sequences commute with this limit, giving stationary recursion at every vertex. Child environments independent of each other and parent operator. By induction modulo d−1, each finite-depth value has residue1 (sum of d such values has residue d, min selects one), hence all finite limits do too.

A depth-n value is1 iff there is a descending path of n edges whose n internal nodes are all min. Indeed sum never outputs1. Thus mass-one event L(v) is an infinite min-only path by König's lemma. Its probability r is survival of offspring d with probability1−p, zero with probability p; equivalently downward iteration of \(r_{n+1}=(1-p)[1-(1-r_n)^d]\), r_0=1, gives largest fixed root. By strict concavity, slope at0=d(1−p), positive root iff p<1−1/d, unique there. Endpoints p=0,1 immediate. Binary formula r=(1−2p)/(1−p) is prior AC Lemma16.

When r=0, suppose finite root mass positive and choose smallest integer m with positive probability. Child values a.s.≥m (or infinite), so sum cannot produce m. Min equals m iff at least one child does. Thus positive mass at m obeys same fixed root equation as r, impossible. Therefore q=0 above upper threshold, without making assumptions on which fixed point of (2) to choose.

For r>0 define F_0(v)=L(v); F_{j+1}(v) occurs if v is sum and all children in F_j, or v is min and at least one child in F_j. Since a mass-one vertex is min with a mass-one child, F_0⊂F_1 pointwise; induction gives nested events. Every F_j implies finite limit by stationary recursion.

Conversely, every finite integer limit m has such a finite certificate. Strong induction on m, pointwise at all vertices. m=1 is F_0. At a vertex of value m>1, if min, follow first child with the same value m (exists). Continue along min vertices as long as encountered. Cannot continue infinitely: infinite min-only path forces initial value1, contradiction. Thus after finite chain meets sum vertex with value m. Its d children have finite positive values strictly below m because their sum equals m and d≥2. Each has a finite certificate by induction; take maximum depths (nested F_j's), and propagate through sum then up finite min chain. If starting at sum, initial chain empty. Hence exactly \(\{X_\infty(v)<\infty\}=\bigcup_j F_j(v)\).

Set q_j=P(F_j(root)), f_p(x)=p x^d+(1−p)[1−(1−x)^d]. Independence gives q_0=r, q_{j+1}=f_p(q_j). Thus actual q is least fixed point of increasing f_p in [r,1]. It is not justified simply to choose largest root of (2); the finite certificate resolves the ambiguity. For 0<p<1−1/d, r∈(0,1) and \(f_p(r)=r+p r^d>r\).

## 3. Fixed-point classification and derivative sign

For 0<x<1,
\[
f_p(x)-x=(1-p)A(x)-p C(x),\
A=(1-x)[1-(1-x)^{d-1}],\quad C=x(1-x^{d-1}).
\]
Both A,C positive. Factor x(1−x) to get
\[
A/C=\frac{\sum_{i=0}^{d-2}(1-x)^i}{\sum_{i=0}^{d-2}x^i}.
\]
For d≥3 this strictly decreases from d−1 to1/(d−1) with strictly negative interior derivative. Thus p_*(x)=A/(A+C) decreases strictly from1−1/d at x↓0 to1/d at x↑1, and sign f_p(x)−x equals sign p_*(x)−p. If p≤1/d, sign strictly positive interior, so only root≥r is1. If 1/d<p<1−1/d, unique interior root q*, positive sign below, negative above; f_p(r)>r implies r<q*, so least root≥r is q*. For p≥1−1/d use r=0 argument above. For d=2 ratio identically1 and f_p(x)−x positive interior for p<1/2, otherwise r=0. This proves (1)–(2), all endpoints.

For 0<p<1−1/d, p≠1/d, attained q satisfies
\[
f_p'(q)=dpq^{d-1}+d(1-p)(1-q)^{d-1}<1. \tag{5}
\]
If q=1, derivative dp<1. If interior q, derivative of f_p(x)−x=(A+C)(p_*(x)−p) at root strictly negative. At d≥3,p=1/d, q=1 and derivative1; handled below.

## 4. Conditional finite law and exact coefficient recursion

Condition stationary recursion on finite root (q>0,p>0). In sum branch all d children finite, giving conditional weight A_0=p q^{d−1}. In min exactly j≥1 finite children, weight \(b_j=(1-p)\binom dj q^{j-1}(1-q)^{d-j}\). Given specified finite subset, its values iid conditional finite law Y, others infinite irrelevant. Weights sum1 by (2). Min with j=1 is identity on distributions; remove it from stationary equation and renormalize
\[
P=\frac{A_0}{1-b_1},\qquad w_j=\frac{b_j}{1-b_1}\quad(2\le j\le d).
\]
Denominator positive because A_0>0, \(P>0,\sum w_j=1-P>0\) since b_d>0. By (5), away critical \(dP<1\) equivalent \(d A_0+b_1=f_p'(q)<1\). At d≥3,p=1/d, q=1,b_1=0,P=p,w_d=1-p. Transformed Z=(Y−1)/(d−1) then obeys
\[
Z\stackrel d=\begin{cases}
1+Z_1+\cdots+Z_d&\text{with prob. }P,\\
\min(Z_1,\ldots,Z_j)&\text{with prob. }w_j,\ 2\le j\le d.
\end{cases} \tag{7}
\]
Independent copies. All masses a_k=P(Z=k)>0: \(a_0=r/q>0\), \(a_1\ge P a_0^d>0\), and for k≥2 sum branch with exactly one child k−1 and all others zero yields \(a_k\ge Pd a_0^{d-1}a_{k-1}\). Thus full support in transformed lattice and geometric lower bound.

Entire conditional law computable recursively. For k≥1 let \(T_k=1-\sum_{i<k}a_i\) and \(G_{<k}(z)=\sum_{i<k}a_i z^i\). Equation (7) gives
\[
a_k=P[z^{k-1}]G_{<k}(z)^d+
\sum_{j=2}^d w_j[T_k^j-(T_k-a_k)^j]. \tag{8}
\]
It has unique root for a_k∈[0,T_k]. Existence from actual law. For uniqueness \(\ell(x)=\sum_{j=2}^d w_j[1-(1-x)^j]\) strictly concave, \(\ell(0)=0,\ell(a_0)=a_0\) by zero mass equation, 0<a_0<1 (a_1>0), hence \(\ell'(a_0)<1\). Derivative of \(x-\sum_j w_j[T_k^j-(T_k-x)^j]\) is \(1-\sum_j j w_j(T_k-x)^{j-1}\ge1-\ell'(a_0)>0\) for x∈[0,T_k] as \(T_k\le1-a_0\). Thus no ambiguous polynomial root. This works also critical q=1,d≥3. It is an exact finite recursion for each mass, not closed elementary formula.

## 5. Exponential moments and exact square-root singularity off critical

Assume \(dP<1\). Prove finite exponential moment without prior moments. Let \(M_L(z)=E z^{\min(Z,L)}\) continuous polynomial for z≥1, M_L(1)=1. For j≥2, survival t_k=P(Z≥k) gives min-j survival t_k^j. Choose ε>0 with \(dP+(1-P)\epsilon<1\), then choose K with t_k≤ε for k>K because conditional Z finite a.s. Telescoping powers gives, for any z≥1,L≥1,
\[
E z^{\min(Z_1,\ldots,Z_j,L)}
=1+(z-1)\sum_{k=1}^L t_k^j z^{k-1}
\le z^K+\epsilon(M_L(z)-1).
\]
Sum branch satisfies \(\min(1+\sum Z_i,L)\le1+\sum\min(Z_i,L)\), thus
\[
M_L(z)\le P z M_L(z)^d+(1-P)[z^K+\epsilon(M_L(z)-1)]. \tag{9}
\]
At z=1 RHS as function of M equals1 at M=1 with derivative <1. Choose fixed m_0>1 close enough that RHS(m_0,1)<m_0, then z_0>1 close enough that inequality still strict for 1≤z≤z_0. If M_L(z) reached m_0 in this interval, continuity from M_L(1)=1 gives a crossing contradicting (9). Thus M_L(z_0)<m_0 uniformly L, monotone convergence yields E z_0^Z≤m_0. This continuous barrier is necessary: merely writing an inequality for an unknown infinite MGF would not prove finiteness.

Set \(G(z)=E z^Z\), \(H(z)=\sum_{j=2}^d w_j E z^{\min(Z_1,\ldots,Z_j)}\). Radius R of G strictly >1 by (9) and finite by geometric lower probability recurrence above. For 1<s<R, \(t_k\le G(s)s^{-k}\) and min-j tail ≤G(s)^j s^{-jk}. Hence H analytic on |z|<R². Stationary identity on |z|<R:
\[
G=PzG^d+H. \tag{10}
\]
For real 1≤z<R derivative yields
\([1-dPzG^{d-1}]G'=P G^d+H'>0\).
Since G'>0 (a_1>0), bracket positive and \(G(z)<(dPz)^{-1/(d-1)}\). Nonnegative coefficients imply finite \(g_*=G(R)=\lim_{z\uparrow R}G(z)\). Identity continues at R. Pringsheim's theorem (positive finite radius singularity on real positive axis for nonnegative coefficients) implies bracket vanishes there, else analytic implicit function theorem would extend G through R. Therefore
\[
 dP R g_*^{d-1}=1,\qquad H(R)=(1-1/d)g_*. \tag{11}
\]
R determined uniquely by \(H(R)=(1-1/d)(dP R)^{-1/(d-1)}\), left strictly increasing, right strictly decreasing on positive analytic range, equality exists at R. Exact computable law coefficients (8) and well-defined analytic equations characterize constants.

All masses a_k>0 incl a_0,a_1 and absolute convergence at R imply G continuous on closed disk and \(|G(z)|<g_*\) for |z|=R,z≠R by strict triangle inequality (first two terms differing phase; equality in sum of absolute values would require common phase). Therefore at these boundary points the derivative \(1-dP z G^{d-1}\ne0\) by (11). H analytic there; identity by continuity and implicit theorem supplies local analytic continuation agreeing inside disk by local uniqueness and continuity. No other boundary singularity.

At (R,g_*) put \(\Phi(z,y)=y-P z y^d-H(z)\). Here Φ=Φ_y=0 and
\[
\Phi_z=-P g_*^d-H'(R)<0,\quad
\Phi_{yy}=-d(d-1)P R g_*^{d-2}<0.
\]
Solve z=z(y) by implicit theorem; its first derivative zero, second \(-\Phi_{yy}/\Phi_z<0\). Thus \(1-z(y)/R=(y-g_*)^2 h(y)\) analytic h with h(g_*)>0. Take local analytic positive square root h and invert \(s=(g_*-y)\sqrt{h(y)}\) by its nonzero derivative, yielding analytic y in s, with \(s=\sqrt{1-z/R}>0\) branch for z real below R, since G(z)<g_*. Expansion:
\[
G(z)=g_*-B\sqrt{1-z/R}+C_2(1-z/R)+O((1-z/R)^{3/2}),
\quad B=\sqrt{\frac{2(P g_*^d+H'(R))}{d(d-1)P g_*^{d-2}}}>0. \tag{12}
\]
Coefficient follows from \(-R\Phi_z+\Phi_{yy}B^2/2=0\). This is a slit-neighborhood analytic Puiseux expansion. Compactness away from R and local analytic continuations at all other boundary points supply common Δ-domain for transfer (|z|<R+δ, |\arg(z-R)|>φ with some 0<φ<π/2), with branches agreeing by identity inside disk. No periodic dominant singularities because we use Z, not original residue-class Y.

Standard square-root transfer (Flajolet–Sedgewick, *Analytic Combinatorics*, Cambridge 2009, Ch.VI, Γ(-1/2)=-2√π) yields \(a_k\sim B R^{-k}k^{-3/2}/(2\sqrt\pi)\); polynomial terms in (12) contribute zero for sufficiently large k, remainder lower order. This proves exact conditional mass equivalent (4). Series finite at R, divergent above R, so exponential-moment boundary for Z is log R inclusive, for Y=(d−1)Z+1 it is log R/(d−1) inclusive. All polynomial moments finite. Monotone X_N≤X∞ gives all finite positive moment convergence when q=1, and conditional on X∞ finite when q<1. Binary specialization d=2,p<1/2 has q=1,P=p,w_2=1-p,Z=X∞−1, giving the exact binary subcritical mass equivalent (shift by1), distinct from already-proved existence of finite limiting law.

## 6. Critical boundary d≥3, p=1/d: power tail and linear mean

Here q=1 by Theorem1; X=X∞ finite a.s., M=min of d iid X. Define real \(G_X(z)=E z^X,\ H_X(z)=E z^M,\ D(z)=1-G_X(z),\ E_0(z)=1-H_X(z)\) for 0<z<1. Do not assume any moments. Both D,E_0→0 as z↑1 by bounded convergence. Exact stationary relation \(G_X=pG_X^d+(1-p)H_X\) implies at p=1/d,
\[
(1-p)E_0=D+p[(1-D)^d-1]=\frac{d-1}{2}D^2+O(D^3),
\quad D(z)^2\sim(2/d)E_0(z). \tag{13}
\]
Linear term cancels exactly. To use this for sharp Tauberian tail we must first prove EM finite.

Let \(t_k=P(X\ge k)\downarrow0,\ t_1=1,\ U_n=\sum_{k=1}^n t_k^d\). Cesàro gives U_n/n→0. Telescoping powers (nonnegative sums) yields
\(D(z)=(1-z)\sum_{k\ge1}t_k z^{k-1},\
E_0(z)=(1-z)\sum_{k\ge1}t_k^d z^{k-1}\).
For \(z_n=e^{-1/n}\), \(D(z_n)\ge(1-e^{-1})t_n\) because 1−z_n^X≥1−e^-1 on X≥n. Bound E_0(z_n) by \((1-z_n)U_n+t_n^d z_n^n\le 2U_n/n\), since t_k decreasing, t_n^d≤U_n/n. Relation (13) thus gives \(t_n^2\le C U_n/n\) all sufficiently large n, constant finite.

Put \(a=d/2>1,\alpha=a-1>0\). Then
\(U_n-U_{n-1}=t_n^d\le C'(U_{n-1}/n)^a\),
using \(U_n\le U_{n-1}+1\le2U_{n-1}\) (t_1=1). Apply integral derivative of u^-alpha on [U_{n-1},U_n]:
\[
0\le U_{n-1}^{-\alpha}-U_n^{-\alpha}
\le\alpha(U_n-U_{n-1})U_{n-1}^{-\alpha-1}
\le C''n^{-a}.
\]
As \(U_N/N\to0\), choose N so large that \(U_N^{-\alpha}>2 C_1 N^{-\alpha}\) where \(C_1\) bounds \(C''\sum_{n>N}n^{-a}\le C_1 N^{-\alpha}\). Telescoping for m≥N then gives \(U_m^{-\alpha}\ge U_N^{-\alpha}/2>0\). Thus U_m bounded and \(EM=\sum t_k^d=U_\infty\in[1,\infty)\) is finite. This nonlinear cumulative argument uses α>0, i.e. d≥3; no binary extension at critical claimed.

Now E_0(z)/(1−z)→EM by monotone convergence and (13) gives
\[
\sum_{k\ge1} t_k z^{k-1}\sim\sqrt{2 EM/d}\,(1-z)^{-1/2}.
\]
Karamata Tauberian theorem for nonnegative power-series coefficients gives \(\sum_{k\le n}t_k\sim\sqrt{2EM/d}\,n^{1/2}/\Gamma(3/2)\). Monotone density theorem for nonincreasing survival sequence gives \(t_n\sim\sqrt{2EM/d}\,n^{-1/2}/\Gamma(1/2)=\sqrt{2EM/(d\pi)}n^{-1/2}\). References Bingham–Goldie–Teugels, *Regular Variation*, Cambridge 1987, Ch.1. Original lattice periodicity irrelevant for monotone survival, and no local pmf Tauberian step asserted. Tail summation shows positive moments finite precisely u<1/2, divergent including boundary1/2. Root finite a.s. yet infinite mean.

Finite-depth recurrence exactly \(E X_{N+1}=dp E X_N+(1-p)E\min(X_N^{(1)},...,X_N^{(d)})\). At p=1/d, first multiplier1. Monotone coupling gives last min expectation→EM finite by monotone convergence. Sum increments and use Cesàro to obtain \(E X_N/N\to(1-1/d)EM\), proving exact critical linear mean growth in (3). EM determined from exact mass recurrence (8), no elementary closed evaluation claimed.

## 7. Prior gates and scope

Primary AC arXiv1709.07849 §5.1 Theorem2/Proposition5/Lemma16 and final question(c) directly verified. Binary finite distribution existence/mass at1 and critical scaling are prior. Our d-ary classification identifies two thresholds, exact interior finite mass, finite conditional law and critical heavy-tail/linear mean. Mendonça primary arXiv2608.12295v1 §3.1 explicitly notes binary positive subcritical limit characterization beyond scope; his Lemma1 mass at1 credited. Chen–Derrida–Duquesne–Shi 2025 binary slightly supercritical graph distance growth is distinct; no new binary supercritical growth exponent asserted. Recent Mendonça arXiv2612.25142 symmetry classes near maximal value in finite d-ary evaluation trees is also distinct.

Direct WRS 12,447 works: exact1709.07849, title phrases Pemantle min plus d ary tree and min plus tree arity phase transition finite mass, fulltext Auffinger Cable d ary min plus phase transition and min plus d ary tree finite infinite mass zero. Mendonça source2608.12295 returns He WRS-P003880-v1 Dec5, https://worldresearchstate.com/research/papers/WRS-P003880/v/1/, *Critical windows for min-plus trees with biased vertices or sparse leaves*, which solves binary near-critical bias and sparse Bernoulli leaf windows, not all-arity fixed-p phases or stationary fixed subcritical tail. Targeted title phrases min plus process subcritical limiting tail and min plus subcritical stationary distribution square root tail, fulltext min plus subcritical stationary tail generating function zero among 12,635 PDF versions. Indexed exact author/model/d-ary searches found original and adjacent cited sources, not matching classification. Priority provisional only. Standard Galton–Watson survival, Pringsheim, analytic implicit function and transfer, Karamata monotone Tauberian theorem credited. No arbitrary leaf distribution, random arity, full scaling of diverging mass, physical material claim or binary critical scaling novelty asserted.
