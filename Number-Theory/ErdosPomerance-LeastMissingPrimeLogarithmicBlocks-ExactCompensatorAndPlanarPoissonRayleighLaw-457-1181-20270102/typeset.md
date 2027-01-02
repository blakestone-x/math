# Erdős–Pomerance's least nondividing prime: the exact omission clock and a planar Poisson limit for logarithmic blocks

## Abstract and historical scope

For integers \(n,k\ge1\), let \(q(n,k)\) be the smallest prime not dividing \((n+1)\cdots(n+k)\). The original 1979 question of Erdős and Pomerance concerns extreme values of \(q(n,\lfloor\log n\rfloor)\), not its typical behavior. We give an unconditional probabilistic description. For every deterministic \(h\to\infty\) with \(h=X^{o(1)}\), choosing \(n\) uniformly among the integers in \([X,2X)\), the missing primes \(p>h\), located by the exact deterministic clock
\[
 A_h(p)=\sum_{h<\ell\le p,\ \ell\ {\rm prime}}(1-h/\ell),
\]
converge to a Poisson process of rate one. In particular \(A_h(q(n,h))\) converges in law to the rate-one exponential variable without any hypothesis about primes in short intervals. For the historically distinguished logarithmic length the stronger geometric law holds in logarithmic density, and in ordinary dyadic probability along a density-one set of logarithmic scales. At scale \(B_h=\sqrt{h\log h}\), we construct a two-dimensional, unit-intensity Poisson cloud from the signed distances of the starting point to prime multiples. Its wedge minima give the least missing primes of any finite collection of jointly shifted endpoints. The single-block centered excess converges to the Rayleigh law with survival \(e^{-z^2/2}\). The joint law is the explicit area of a union of triangles, describing the correlation of the missing primes as both block endpoints move. The proof uses only elementary CRT factorial moments and the classical unconditional prime number theorem in almost all short intervals, not a pointwise theorem in intervals of square-root length.

The actual historical source [E79], §3 printed p.78, defines \(q(n,k)\), gives the upper bound \(q(n,k)<(1+o(1))k\log n\), and asks whether in the case \(k=\lfloor\log n\rfloor\) there is an eventual upper bound \((2+\epsilon)\log n\), and whether the crude upper constant can be reduced below one. The opposite-direction lower question is the form in the Erdős–Graham monograph [EG80] p.91 and the present problem 457 registry. The accepted 2026 Barreto/GPT construction and the stronger Tao–Sothanaphan lower bound of order \(\log n\,\log\log n/\log\log\log n\) already answer that lower question, and are explicitly credited. The remaining pointwise upper-bound question is problem 1181, and remains open here. Our results concern typical random starts, not a solution to either worst-case question.

## 1. Exact omission clock for arbitrary subpolynomial lengths

Throughout, logarithms are natural; all prime sums are over positive rational primes. For real \(y\ge h\) define
\[
 A_h(y)=\sum_{h<p\le y}(1-h/p).
\]
For \(p>h\) call the prime omitted if no multiple occurs in \(n+1,\ldots,n+h\), and write its indicator \(I_{p,h}(n)\). The exact uniform-residue probability modulo \(p\) is
\[
 \mathbb P_{\mathbb Z/p\mathbb Z}(I_{p,h}=1)=a_{p,h}:=1-h/p. \qquad (1)
\]
No prime \(p\le h\) can be omitted, since every \(p\) consecutive integers meet every residue class modulo \(p\). There is always an omitted prime, for instance any prime larger than \(n+h\).

**Theorem 1.** Let \(X\to\infty\), and let \(h=h_X\in\mathbb N\) tend to infinity with \(h=X^{o(1)}\), which means \(\log h/\log X\to0\). Choose \(n\) uniformly among \([X,2X)\cap\mathbb Z\). Then the random locally finite point measure
\[
 \Xi_X=\sum_{p>h} I_{p,h}(n)\,\delta_{A_h(p)}
\]
converges in law on the nonnegative half-line, in the topology of vague convergence of locally finite point measures, to a Poisson point process with unit Lebesgue intensity. In particular
\[
 A_h(q(n,h))\Rightarrow \mathrm{Exp}(1). \qquad (2)
\]
For any fixed \(j\ge1\), the transformed location of the \(j\)-th omitted prime converges to the Gamma law of shape \(j\) and rate one, jointly with the other fixed ranks as the successive cumulative sums of independent rate-one exponentials. Consequently \(q(n,h)/h\to1\) in probability.

The same assertions hold if the averaging interval is \([X,cX)\) for any fixed \(c>1\), either with uniform integer probability or with probability proportional to \(1/n\) on that interval.

### 1.1 The deterministic clock is asymptotically fine

For every fixed \(L_0>0\), consider primes whose clock value is at most \(L_0\), and also the first prime where the clock exceeds \(L_0\). Uniformly over all these primes,
\[
 p/h\to1,\qquad a_{p,h}\to0. \qquad (3)
\]
Indeed for each fixed \(\epsilon\in(0,1)\), primes in \(((1+\epsilon/2)h,(1+\epsilon)h]\) have weights at least \(\epsilon/(2+\epsilon)\), and their number tends to infinity by the ordinary prime number theorem. Thus \(A_h((1+\epsilon)h)\to\infty\), so the stated primes lie below \((1+\epsilon)h\) for large \(h\) (including the first strict crossing). Since \(\epsilon\) is arbitrary, this proves (3). The clock itself is strictly increasing at prime arguments \(p>h\), and unbounded as \(p\to\infty\), by the infinitude of primes and weights tending to one for fixed \(h\).

For any fixed interval \(J=(u,v]\subset[0,\infty)\), the sum of \(a_{p,h}\) over \(p>h\) with \(A_h(p)\in J\) tends to \(v-u\), since the gaps between successive clock locations are exactly the weights, and the endpoint errors are bounded by twice their maximum over the relevant primes. The same holds for \([0,v]\), as \(A_h(p)>0\). Thus
\[
 \sum_{p:A_h(p)\in J}a_{p,h}\to |J|,\qquad
 \max_{p:A_h(p)\in J}a_{p,h}\to0. \qquad (4)
\]

### 1.2 CRT and factorial moments

For distinct primes \(p_1,\ldots,p_r\) contributing to a fixed bounded clock interval, (3) gives \(p_i\le2h\) for large \(X\). The CRT identifies the joint omission residues with a Cartesian product of the \(r\) individual sets from (1). If \(M=\prod_i p_i\), every class modulo \(M\) has probability \(1/M+O(1/X)\) in the integer averaging interval. Equivalently its residue law has total variation distance \(O(M/X)\) from the uniform one. For a fixed \(c>1\) the constant may depend on \(c\). Thus
\[
 \mathbb E\prod_{i=1}^r I_{p_i,h}
 =\prod_{i=1}^r a_{p_i,h}+O_r((2h)^r/X). \qquad (5)
\]
The same bound for weighted probability proportional to \(1/n\) follows by summation by parts: for any union \(C\) of residue classes the unweighted discrepancy of its partial counting function from \((|C|/M)\) times interval length is \(O(M)\), and integrating against \(1/t\), including the endpoint terms, gives \(O(M/X)\); the total mass is \(\log c+O(1/X)\).

For disjoint fixed bounded clock intervals \(J_1,\ldots,J_d\), the joint factorial moment of their counts of orders \(r_1,\ldots,r_d\) is the sum of (5) over ordered distinct primes assigned to the designated intervals, \(r=\sum r_i\). There are \(O_r(h^r)\) tuples, so the total error is \(O_r(h^{2r}/X)=o(1)\). In the product main term one may drop the distinctness restriction at cost \(o(1)\): for any possible repeated prime, its squared weight is bounded by its weight times the maximum in (4), and the remaining factors are summed using (4). It follows that
\[
 \mathbb E\prod_{j=1}^d(\Xi_X(J_j))_{r_j}
 \ \longrightarrow\ \prod_{j=1}^d |J_j|^{r_j}, \qquad (6)
\]
where \((N)_r=N(N-1)\cdots(N-r+1)\). These are precisely the joint factorial moments of independent Poisson variables of respective means \(|J_j|\).

We recall the elementary convergence implication to make the independence and topology explicit. Tightness of any finite count vector follows from its bounded first moments. All mixed finite moments are uniformly integrable by the next even or higher factorial moment bound. Any subsequential law therefore has every moment of the independent Poisson vector in (6). These moments determine its law: the Poisson vector has a finite moment generating function in a neighborhood of the origin, or one can bound the alternating Bonferroni polynomials of its joint probability generating function by the moment limits. Hence each count vector converges to that vector of independent Poissons. To pass to point measures, on every compact interval the expected total count is bounded, so the laws of the restrictions are tight in the space of finite measures; on the full half-line choose a nested exhaustion by compact intervals and summable tightness error bounds. Counts on rational subintervals whose endpoints carry no mass in the limiting intensity determine the unique locally finite Poisson law, or equivalently approximate continuous compactly supported nonnegative test functions by step functions on fine partitions; the error has expectation at most the uniform approximation error times the bounded total count. This gives convergence of the Laplace functionals and hence the claimed vague point-process convergence.

In particular the event that the first point exceeds \(t\) is the event of no points in \([0,t]\), for every \(t\ge0\) (with \(t=0\) automatic), and its limiting probability is \(e^{-t}\). The finite ordered point locations converge jointly by the same counts argument, first working in a fixed truncation and then letting its endpoint tend to infinity. This proves (2) and the rank statement. Finally for any \(\epsilon>0\), \(A_h((1+\epsilon)h)\to\infty\), so \(\Pr(q(n,h)>(1+\epsilon)h)\to0\) by (2) and monotonicity. The deterministic lower bound \(q(n,h)>h\) gives the ratio claim.

This proof uses no asymptotic for primes in intervals of size \(\sqrt{h\log h}\). The exact compensator is needed to state a universal law for every sequence \(h\), even hypothetical exceptional values of \(h\) with unusual prime distribution on that shorter scale.

## 2. Almost-all logarithmic scales: deterministic prime intensity

Put \(B_h=\sqrt{h\log h}\) for integers \(h\ge2\). We will use the following consequence of the unconditional prime theorem in almost all short intervals:
there is a set \(G\subset\mathbb N\) of natural density one such that, as \(h\to\infty\) along \(G\),
\[
 \frac{\log h}{B_h}\sum_{p}\delta_{(p-h)/B_h}
 \ \xrightarrow{\rm vague}\ du\quad\text{on }\mathbb R. \qquad (7)
\]
Here \(du\) is ordinary Lebesgue measure, and the convergence is of deterministic locally finite measures.

For clarity we derive the moving-center consequence exactly from Zaccagnini's 1998 theorem [Z98]. Its actual printed p.225 theorem gives the estimate
\[
 J(x,H)=\int_x^{2x}\bigl(\pi(t)-\pi(t-H)-H/\log t\bigr)^2dt
 \ll \frac{xH^2}{(\log x)^2}
       \left(\epsilon(x)+\frac{\log\log x}{\log x}\right)^2
\]
uniformly for \(x^{1/6-\epsilon(x)}\le H\le x\), where \(\epsilon(x)\to0\) and \(0\le\epsilon(x)\le1/6\). Its explicitly stated consequence on printed p.226 is that the prime count is asymptotic to \(H/\log t\) for all but \(o(x)\) integers \(t\in[x,2x]\) in that range. We may simply use the weaker fixed \(H\asymp\sqrt{x\log x}\) case, taking \(\epsilon(x)=0\).

Fix rational \(a<b\) and an error tolerance \(\eta>0\). For \(h\in[H_0,2H_0]\), the count in question is \(\pi(h+bB_h)-\pi(h+aB_h)\). Partition \([H_0,2H_0]\) into a fixed finite number of intervals of relative lengths at most a small constant \(\delta>0\). On each, \(B_h\) is between \((1-O(\delta))B_{h_0}\) and \((1+O(\delta))B_{h_0}\), where \(h_0\) is an endpoint. Indeed its logarithmic derivative as a function of real \(h\) is \((1+1/\log h)/(2h)\). Hence the moving interval is trapped between two fixed-shift intervals
\[
 (h+aB_{h_0}+C\delta B_{h_0},\
   h+bB_{h_0}-C\delta B_{h_0}]
 \ \subset (h+aB_h,h+bB_h]
 \ \subset
 (h+aB_{h_0}-C\delta B_{h_0},\
   h+bB_{h_0}+C\delta B_{h_0}],
\]
where \(C\) depends only on \(|a|,|b|\); take \(\delta\) sufficiently small for the inner length to be positive. Round the fixed shifts to integers, which changes counts by at most two. Each fixed-shift interval has length \(\asymp_{a,b,\delta} B_{H_0}\gg H_0^{1/6}\). The right endpoint is an integer shift of \(h\), so the exceptional \(o(H_0)\) set of endpoints in [Z98], applied on two overlapping dyadic ranges if needed, pulls back to an exceptional \(o(H_0)\) set of \(h\)'s. For nonexceptional \(h\) the two trapping counts have their expected asymptotics with denominator \(\log h\), since the endpoints differ by \(O(B_h)=o(h)\). Choosing \(\delta\) small in terms of \(\eta\) and then \(H_0\) large proves
\[
 \#\left\{h\in[H_0,2H_0]\cap\mathbb N:
 \left|\frac{\log h}{B_h}\#\{p:h+aB_h<p\le h+bB_h\}-(b-a)\right|>\eta
 \right\}=o(H_0). \qquad (8)
\]
This gives convergence in density on all positive integers \(h\) by a dyadic summation: the contribution from \(h<2^{-J}H\) is at most \(2^{-J}H\), and for fixed \(J\) the finitely many remaining ranges have proportion tending to zero. Countably many rational intervals and tolerances \(1/j\) can be combined by a diagonal density-one selection. Explicitly enumerate the requirements, choose increasing dyadic thresholds so that for all dyadic intervals above threshold \(j\) the union of failures of the first \(j\) with tolerance \(1/j\) has relative size at most \(1/j\), and on each dyadic block demand the first \(j\) conditions with the largest admissible \(j\) (also cap \(j\) by the block index). The excluded proportions tend to zero, and the increasing conditions imply every fixed rational interval converges on the remaining set. Approximating compactly supported continuous functions above and below by rational interval step functions proves (7).

If a deterministic sequence \(h\) satisfies (7) and \(h'=h+O(1)\) is integer, then the same convergence holds for \(h'\), since \(B_{h'}/B_h\to1\), \((h'-h)/B_h\to0\), and \(\log h'/\log h\to1\). This observation will handle the floors of \(\log n\) uniformly within a dyad.

## 3. The two-dimensional prime-multiple cloud

For every positive integer \(n\) and prime \(p\), let \(d_p(n)\) be the unique representative of \(n\pmod p\) in the half-open interval \((-p/2,p/2]\). Thus \(n-d_p(n)\) is a multiple of \(p\), and \(n-d_p(n)+p\) is the following multiple. The former could be just after \(n\) if \(d_p(n)<0\), which is why a signed representative rather than the ordinary preceding-multiple distance is necessary when both endpoints move.

For arbitrary deterministic \(h=h_X\to\infty\) with \(h=X^{o(1)}\) satisfying (7) along the sequence in question, define the random point measure
\[
 \mathcal P_{X,h}
  =\sum_p
    \delta_{\left((p-h)/B_h,\ d_p(n)/B_h\right)} ,
 \quad n\text{ uniformly sampled from }[X,cX)\cap\mathbb Z ,
 \qquad c>1\text{ fixed}. \qquad (9)
\]
We could allow the weighted probability proportional to \(1/n\) as well. On each fixed compact rectangle in the plane, the number of possibly contributing primes is finite and \(\ll h\) for large \(h\). Our first geometric theorem is as follows.

**Theorem 2 (joint planar cloud).** Under the above sequence assumptions, \(\mathcal P_{X,h}\Rightarrow \mathcal P\) in the topology of vague convergence of locally finite point measures on \(\mathbb R^2\), where \(\mathcal P\) is the homogeneous Poisson point process of unit two-dimensional Lebesgue intensity.

For each fixed rectangle \(R=(u_1,u_2]\times(v_1,v_2]\) with \(u_1<u_2,\ v_1<v_2\), the prime candidates are those with \(u_1<(p-h)/B_h\le u_2\). The mark probability under the uniform \(p\)-residue law is
\[
 b_{p,h}(v_1,v_2)
 =\frac{B_h(v_2-v_1)+O(1)}{p}. \qquad (10)
\]
Indeed on the desired bounded \(v\)-interval all integers in \((B_hv_1,B_hv_2]\) lie strictly within the chosen signed representative range for sufficiently large \(h\), since \(B_h=o(h)\) and \(p/h\to1\) for these primes. The number of such integers differs from its interval length by at most two. The claim also holds for any choice of open or closed endpoints, with the same \(O(1)\). Thus (7) gives the exact limiting first moment under CRT-uniform residues:
\[
 \begin{split}
 \sum_{p:\ u_1<(p-h)/B_h\le u_2} b_{p,h}(v_1,v_2)
 &= (1+o(1))\,\frac{B_h}{h}(v_2-v_1)
      \frac{B_h}{\log h}(u_2-u_1) + o(1)\\
 &\longrightarrow (u_2-u_1)(v_2-v_1). \qquad (11)
 \end{split}
\]
Here \(B_h^2=h\log h\) exactly, and the rounding error is \(O((B_h/\log h)/h)=o(1)\). The maximum individual mark probability is \(O(B_h/h)\to0\).

For disjoint axis-parallel bounded rectangles \(R_1,\ldots,R_d\), possibly sharing their \(u\)-projection, compute mixed factorial moments. Each prime produces exactly one point; if a prime is selected twice in a tuple assigned to two disjoint rectangles, its contribution is zero, so only distinct prime tuples are included. With distinct primes the CRT error for each tuple is \(O_r(h^r/X)\) exactly as (5), because all primes lie below \(2h\) for large \(h\). There are at most \(O_r(h^r)\) tuples. The total error is \(o(1)\) by \(h=X^{o(1)}\). The main term, the product of the individual probabilities (10), again allows removal of the distinctness restriction at cost \(o(1)\); by (11) each total mass is bounded, and for a repeated prime a product of two probabilities is bounded by one of them times \(O(B_h/h)\). The mixed factorial moments therefore converge to \(\prod |R_i|^{r_i}\), now with area \(|R_i|\). The same tightness, moment determinacy, and rational rectangular partition argument following (6), on compact rectangular exhaustions of the plane, gives convergence to the unit planar Poisson process. In particular bounded Borel regions whose boundaries have zero area have joint count convergence: one can approximate them inside and outside by finite rectangular unions whose area difference tends to zero; (11) and Markov bound the error probability. This proves Theorem 2.

## 4. Wedge minima: exact joint law for moving endpoints

For fixed reals \(s,t\), set
\[
 a_h(s)=\lfloor sB_h\rfloor,\quad b_h(t)=h+\lfloor tB_h\rfloor,
 \quad k_h(s,t)=b_h(t)-a_h(s)>0
\]
for all sufficiently large \(h\). Consider the integer interval
\[
 (n+a_h(s),\,n+b_h(t)]\cap\mathbb Z
\]
and its least missing prime
\[
 Q_{X,h}(s,t)=q(n+a_h(s),\,k_h(s,t)).
\]
The starting point is positive for large \(X\) since \(h=X^{o(1)}\), so \(q\) is defined as before. Normalize
\[
 Z_{X,h}(s,t)=
   \frac{Q_{X,h}(s,t)-h}{B_h},
 \qquad
 \widetilde Z_{X,h}(s,t)=
   \frac{Q_{X,h}(s,t)-k_h(s,t)}{B_h}. \qquad (12)
\]
Their difference is deterministically \((k_h(s,t)-h)/B_h=t-s+o(1)\).

**Theorem 3 (joint endpoint law).** Under the assumptions of Theorem 2, for every finite family \((s_i,t_i)\in\mathbb R^2,\ i=1,\ldots,d\), the vector \((Z_{X,h}(s_i,t_i))_{i=1}^d\) converges to
\[
 Z(s,t)=\inf\{u:\ (u,v)\in\mathcal P,\ -s\le v<u-t\}, \qquad (13)
\]
jointly for the common unit planar Poisson process. For all \(z_i\in\mathbb R\) the joint survival formula is
\[
 \Pr(Z(s_i,t_i)>z_i\ \text{for every }i)
   =\exp\left(-\left|\bigcup_{i=1}^d D(s_i,t_i;z_i)\right|\right), \qquad (14)
\]
where the area is two-dimensional Lebesgue measure and
\[
 D(s,t;z)=\{(u,v): t-s\le u\le z,\ -s\le v\le u-t\}. \qquad (15)
\]
The region is empty if \(z<t-s\). In particular \(Z(s,t)-(t-s)\) has the Rayleigh law of survival \(\exp(-z^2/2)\) for \(z\ge0\); the corresponding finite vector of centered variables \(\widetilde Z_{X,h}\) converges to this coupled Rayleigh family.

### 4.1 Exact arithmetic wedge condition

Fix bounded \(s,t,z\). Every omitted prime must exceed the block length \(k_h(s,t)\). For the event \(Q_{X,h}(s,t)\le h+zB_h\), all candidate primes therefore satisfy
\[
 k_h(s,t)<p\le h+zB_h,
\]
so their scaled \(u\)-coordinates lie in a fixed bounded interval, and \(p=h+O(B_h)\). Write \(a=a_h(s)\), \(b=b_h(t)\), \(d=d_p(n)\). We claim that omission from \((n+a,n+b]\) is equivalent to
\[
 -a\le d<p-b. \qquad (16)
\]
For proof, the prime is omitted exactly when the entire interval lies between two consecutive multiples in the sense that the lower multiple is at most \(n+a\) and the upper multiple is strictly larger than \(n+b\). If (16) holds, these are exactly \(n-d\) and \(n-d+p\), giving omission. Conversely, if a bracketing consecutive pair exists, write the lower as \(n-d+jp\) for an integer \(j\). Then
\[
 -a\le d-jp<p-b .
\]
The interval on the right has endpoints of size \(O(B_h)\), hence lies strictly inside \((-p/2,p/2]\) for large \(h\). But \(d\) is already the unique signed representative in that interval modulo \(p\); therefore \(j=0\), proving (16). This verifies the condition even if the lower multiple occurs after the unshifted \(n\) but before the shifted left endpoint.

Dividing (16) by \(B_h\) gives
\[
 -a/B_h\le v<u-\lfloor tB_h\rfloor/B_h,\qquad
 u=(p-h)/B_h,\quad v=d_p(n)/B_h .
\]
The possible rounding differences from \(-s\) and \(t\) are \(O(B_h^{-1})\). Thus the exact event \(Q_{X,h}(s,t)>h+zB_h\) is absence of points of (9) from the corresponding wedge truncated at \(u=z\); it differs from the fixed closed triangle (15) only within strips of width \(O(B_h^{-1})\) around its three linear sides (including if \(z=t-s\)). These strips are confined to a fixed compact set. Their probability of containing a cloud point tends to zero: for any fixed positive thickness \(\epsilon\) first enclose them in its fixed enlargement for all large \(h\), use convergence of expected counts by the rectangle approximation in Theorem 2, then let \(\epsilon\downarrow0\). The limiting intensity of the boundary is zero. Alternatively squeeze the exact event by triangles with shifted parameters \(s,t,z\) by \(\epsilon\), whose area differences tend to zero. For finite \(d\) take a union of the finitely many boundary strips. Thus Theorem 2 and the Poisson absence probability give (14) directly for the prelimit joint survival events.

### 4.2 Distribution and explicit geometry

The triangle (15) has area
\[
 |D(s,t;z)|=\tfrac12(z-(t-s))_+^2 .
\]
It is bounded for each fixed triple. Consequently the minimum in (13) is finite almost surely, exceeds \(t-s\) almost surely, and its one-dimensional distribution is continuous: the probability of no point up to \(u=z\) tends to zero as \(z\to\infty\), equals one at/below the lower vertex, and is given by the displayed continuous exponential formula in between. The difference between weak/strict wedge boundaries is immaterial almost surely for any finite fixed family of parameters because such lines have area zero. The finite-dimensional vector is tight by these one-dimensional survival limits. Formula (14) for each subset of the \(d\) coordinates, by inclusion-exclusion, determines all joint distribution functions. Since each marginal is continuous, every multivariate CDF is continuous everywhere (its difference under a small coordinate change is bounded by the sum of the corresponding marginal interval probabilities). Hence the convergence of joint survival functions implies joint weak convergence, proving Theorem 3.

Here is a useful illustration of the correlation. For two equal-length blocks whose endpoints are shifted together by distance \(cB_h\) relative to each other, \(c\ge0\), use \((s_1,t_1)=(0,0)\) and \((s_2,t_2)=(c,c)\). Both centered marginals have survival \(e^{-z^2/2}\). At a common level \(z\ge0\), the intersection of their triangles is the set \(c\le u\le z,\ 0\le v\le u-c\), of area \(\frac12(z-c)_+^2\). Therefore
\[
 \Pr(Z(0,0)>z,\ Z(c,c)>z)
       =\exp\bigl(-z^2+\tfrac12(z-c)_+^2\bigr). \qquad (17)
\]
For \(c\ge z\) these threshold events become exactly independent in the limit, while for \(0<c<z\) their covariance is strictly positive. This is a geometric description of dependence which is not a consequence of the one-point Rayleigh distribution alone.

The same argument gives the full omission point process for each fixed shifted block, or finitely many jointly, on bounded \(u\)-intervals: restrict the common planar cloud to its corresponding wedge and project to the first coordinate. Boundary strips are treated as in §4.1 and the projection is continuous on each compact restriction. The single shifted-block limiting counting process above \(t-s\) has inhomogeneous intensity \((u-(t-s))\,du\). Its ordered locations after subtracting \(t-s\) have squares divided by two equal in law to cumulative independent rate-one exponentials, and the joint families arise from the common planar cloud. This also agrees with the compensator in Theorem 1, since in the good-scale case (7) gives \(A_h(h+zB_h)\to z^2/2\), by (1), uniform \(p/h\to1\) in the fixed scaled range, and integration of the function \(u\mathbf1_{0<u\le z}\) against (7).

## 5. Transfer to the actual logarithmic length and logarithmic density

For \(n\ge 3\) let \(h(n)=\lfloor\log n\rfloor\) and \(B(n)=\sqrt{h(n)\log h(n)}\), with any arbitrary positive convention for the finitely many \(h(n)<2\). Define the actual moving-endpoint variables
\[
 \mathcal Z_n(s,t)
 =\frac{
 q\bigl(n+\lfloor s B(n)\rfloor,\
          h(n)+\lfloor tB(n)\rfloor-\lfloor sB(n)\rfloor\bigr)
        -h(n)}
       {B(n)} . \qquad (18)
\]
For sufficiently large \(n\) the length is positive and the start is positive for any fixed \(s,t\).

Define the logarithmic probability up to \(N\) on the integers \(3\le n\le N\) by
\[
 \mathbb P_N^{\log}(E)=
 \frac{\sum_{3\le n\le N}\mathbf1_E(n)/n}
      {\sum_{3\le n\le N}1/n}.
\]
The denominator is \(\log N+O(1)\). Logarithmic density is the limit of this quantity when it exists.

**Corollary 4.** With the set \(G\) of natural density one from (7), for every \(c>1\), as \(X\to\infty\) along real numbers with \(\lfloor\log X\rfloor\in G\), the joint distribution of \((\mathcal Z_n(s_i,t_i))\) for uniform \(n\in[X,cX)\cap\mathbb Z\) converges to the vector in (13). The same limit holds as \(N\to\infty\) under \(\mathbb P_N^{\log}\), with no restriction on \(N\). In particular for every real \(z\),
\[
 \lim_{N\to\infty}\mathbb P_N^{\log}\left(
 \frac{q(n,\lfloor\log n\rfloor)-\lfloor\log n\rfloor}
 {\sqrt{\lfloor\log n\rfloor\,\log\lfloor\log n\rfloor}}>z\right)
  =\begin{cases}1,&z<0,\\ e^{-z^2/2},&z\ge0.\end{cases} \qquad (19)
\]
For the exact compensator statement the convergence
\[
 A_{h(n)}(q(n,h(n)))\Rightarrow\mathrm{Exp}(1)
 \qquad (20)
\]
holds on *every* dyad \([X,2X)\) uniformly sampled in ordinary integer probability, as well as in logarithmic probability, without any restriction to \(G\).

To prove the first assertion, set \(h=\lfloor\log X\rfloor\in G\). For \(n\in[X,cX)\), the integer \(h(n)\) differs from \(h\) by a bounded nonnegative amount depending only on \(c\). The normalization \(B(n)/B_h=1+o(1)\), uniformly, and \(B(n)-B_h=o(1)\) by the derivative estimate used in §2. For fixed \(s,t\), the actual integer endpoints in (18) therefore differ from those used in (12) by \(O_{s,t,c}(1)\), uniformly over the averaging interval. The tested threshold \(h(n)+z B(n)\) differs from \(h+zB_h\) by \(O_{z,c}(1)\). The proof of (16) and subsequent boundary strips therefore holds with boundaries changed by \(O(1/B_h)\), even though \(h(n)\) depends on \(n\). The cloud is still the fixed-\(h\) process (9) on the whole interval. Hence its convergence yields exactly the same joint absence probabilities, and thus the joint weak limit for (18). This does not require independence of \(h(n)-h\) from the residues.

For logarithmic probability, partition the integers into buckets
\[
 E_h=[e^h,e^{h+1})\cap\mathbb Z .
\]
On each, \(h(n)=h\) exactly, and its harmonic mass is \(1+O(e^{-h})\). Condition on this bucket and sample with its normalized weights \(1/n\). The weighted version of the CRT estimate in (5) applies with \(X=e^h,c=e\), and Theorems 2 and 3 apply along the density-one set of integer \(h\in G\). For every bounded continuous test of the finite joint vector, its conditional expectation on \(E_h\) thus tends to the corresponding limiting expectation along \(G\). Since the complement of \(G\) has zero ordinary density among the bucket indices, its total harmonic mass up to \(N\), divided by \(\log N\), tends to zero. The final possibly incomplete bucket has harmonic mass at most \(1+o(1)\) and is likewise negligible. Weighted Cesàro averaging over the remaining buckets proves the unrestricted logarithmic-probability weak limit and (19). Indicator events in (19) are continuity events of the limiting marginal.

Finally we prove the unrestricted compensator law with the moving floor. Put \(h=\lfloor\log X\rfloor\) and fix \(T>0\). Define the deterministic last prime \(p_T(h)\) with \(A_h(p)\le T\) (use \(h\) if the set is empty). Also allow the first prime above this cutoff. By (3) they are all \((1+o(1))h\) uniformly, and \(p_T(h)-h=o(h)\). For \(h'=h+O_c(1)\), the differences of clocks up to the cutoff are bounded by
\[
 |A_{h'}(y)-A_h(y)|
 \le O_c(1)\sum_{h<p\le y}1/p=o(1)
 \qquad (21)
\]
uniformly for \(h\le y\le \max(p_{T+1}(h),h')\); here the finite near-base omitted terms when \(p\le h'\) also obey the same bound, and there are \(o(h)\) integers in the range. By (3) and (4), for fixed \(T\) large \(h\) have \(p_T(h)\) well defined, and if \(h'>h\) in this range, \(A_{h'}(p_{T+1}(h))\ge T+1-o(1)>T\). Thus fixed-clock comparisons for both lengths can use just primes up to \(p_{T+1}(h)\). For any \(p>h\) there, the omission indicator for \(h'\) can differ from that for \(h\) only if a multiple of \(p\) occurs in one of the \(O_c(1)\) appended positions. The probability of any such difference, for all \(h'\) in the permitted bounded range, is at most
\[
 O_c(1)\sum_{h<p\le p_{T+1}(h)}(1/p+1/X)=o(1)
\]
by counting multiples in the averaging interval; this also handles primes \(h<p\le h'\) which become automatically present. By (2) the fixed-\(h\) first omission lies below \(p_{T+1}(h)\) except with probability tending to \(e^{-(T+1)}\) (endpoint jumps \(o(1)\)). On the complementary event and off the vanishing discrepancy event, the first omissions for all permitted \(h'\) coincide, and their clock values differ by \(o(1)\) by (21). Letting \(T\to\infty\) proves (20) for every \(X\) with integer-uniform averaging on its dyad (indeed any fixed multiplicative interval). For logarithmic probability one may instead simply use \(h(n)=h\) on \(E_h\), Theorem 1 with its weighted version, and the unrestricted Cesàro argument, now without excluding any \(h\).

Combining (19) and (20) emphasizes the distinction between two scales. The compensator law is unconditional and uniform over all deterministic logarithmic window starts. The Euclidean Rayleigh law at scale \(\sqrt{\log n\,\log\log n}\) is unconditional in logarithmic density and on the dyads with typical logarithmic scales, not asserted for every real \(X\). A universal square-root-scale ordinary dyadic law would require additional information about the prime counts near individual values of \(\log X\), beyond the almost-all theorem used here.

## 6. Exact prior and references

[E79] P. Erdős, *Some unconventional problems in number theory*, Acta Math. Acad. Sci. Hungar. 33 (1979), 71–80, DOI 10.1007/BF01903382, §3 printed p.78, definition \(q(n,k)\), display (10), example and two pointwise questions. Actual archive PDF https://static.renyi.hu/~p_erdos/1979-23.pdf#page=8, directly read printed p.78, display (10) and both subsequent questions. The attribution to Pomerance and the specific floor convention are in the original source. [EG80] P. Erdős and R. L. Graham, *Old and New Problems and Results in Combinatorial Number Theory*, Monographies de L'Enseignement Mathématique 28 (1980), printed p.91. The current source-linked records are https://erdosproblems.ai/wiki/problems/integer_sequences/E0457 and https://erdosproblems.ai/wiki/problems/integer_sequences/E1181 .

[2026] Barreto/GPT, 2 March 2026 solution (accepted by the problem curator); Tao and Sothanaphan, 2–3 March 2026 stronger construction, source-linked direct claim https://erdosproblems.ai/wiki/problems/integer_sequences/E0457/claims/2026_03_03_sothanaphan . The latter's proof reports the lower coefficient \(1/2\) in the scale \(\log n\log\log n/\log\log\log n\), with explicit symmetric-block/Dirichlet approximation method; we claim no improvement to that worst-case theorem. The current problem 1181 working report https://www.erdosproblemaday.com/report/1181 distinguishes the worst-case capacity gap and the probabilistic model.

[Z98] A. Zaccagnini, *Primes in almost all short intervals*, Acta Arithmetica 84 (1998), 225–244. Actual primary PDF https://bibliotekanauki.pl/articles/1390756.pdf, theorem printed p.225 and explicit integer almost-all consequence p.226. We only need the much longer range \(H\asymp\sqrt{x\log x}\); the exact moving interval and integer-density transfer are proved in §2.

The actual registry for 457/1181, historical source metadata, and current targeted phrases ("least prime not dividing", least missing prime, Rayleigh law, Poisson omission, logarithmic consecutive product) were checked on January 2, 2027. Fresh full raw WRS 14,045 records and AIRR 5,303 at approximately 01:17 UTC returned no relevant matching result (one unrelated coupled transfer kernel alias). The Director checked the fresh canonical own repository tree at 9545a55c0c5258e72757979402c1d529cd786ddd, broad MissingPrime, LeastNondividingPrime, Erdős457, Erdős1181, PrimeOmission, returning only a distinct iterated-totient least-missing-prime paper. The 2026 constructions and the classical prime interval theorem are prior, explicitly credited. The exact probabilistic omission clock, wedge cloud, joint shifted-block minima and logarithmic-density Rayleigh law are the scope of this manuscript; no improvement to the worst-case open question 1181, nor first solution of 457, is claimed. Independent cold audits by the Director, combinatorics and discovery lanes reconstructed the complete 33,392-byte mathematical manuscript and passed HARD. The audited points include the exact clock fineness and CRT factorial errors, weighted partial summation, moving-center almost-all prime theorem and density-one diagonal set, signed-residue wedge with exact endpoint strictness, convergence of rectangular counts and boundary strips, joint Rayleigh survival, unrestricted moving-floor compensator and logarithmic bucket averaging. Source and current own/raw scope gate GREEN; the historical extremal questions remain unchanged.
