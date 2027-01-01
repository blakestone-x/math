# The complete typical density profile for the Chalk–Moser coprime rectangle

Blake Stone — January 1, 2027

## Abstract

Erdős's 1958 paper asks not only for the least side of a square window guaranteed to contain a coprime pair, but also for the side length at which the proportion of coprime pairs approaches \(6/\pi^2\), uniformly over the other starting coordinate \(y\ge x\). Our three earlier papers settle the normal order and finer fluctuations of the first function. We treat the distinct density question for a typical first coordinate. We prove an exact finite Chinese-remainder description of all attainable coprime-pair counts with prescribed small-prime residues, and a complete asymptotic interval of attainable densities. If \(k\sim c\log\log x\), the least attainable density is
\[
 F(c)=\mathbf E\left[\left(V-\frac1c\right)_+\right],\qquad
 V=\prod_p(1-1/p)^{B_p},
 \quad B_p\ {\rm independent},\quad \Pr(B_p=1)=1/p .
\]
The greatest attainable density tends to \(\mathbf EV=6/\pi^2\). The assertion for the minimum holds uniformly over every positive integer side length, including lengths that may depend on \(x\). The entire interval of densities is attained asymptotically for all \(k\ge\delta\log\log x\), for each fixed \(\delta>0\), simultaneously. In particular the original uniform-in-\(y\) density conclusion holds for typical \(x\) exactly when \(k/\log\log x\to\infty\) in probability. We also identify the near-onset profile and the leading deficit at large \(c\). The all-\(x\) worst-case threshold remains open.

## 1. Statement and historical scope

For positive integers \(x,a,b\) and \(y\ge x\), set
\[
 N_{a,b}(x,y)=\#\{(i,j):0\le i<a,\ 0\le j<b,\ \gcd(x+i,y+j)=1\},
 \quad \mathcal S_{a,b}(x)=\{N_{a,b}(x,y)/(ab):y\ge x,\ y\in\mathbb Z\}.
\tag{1}
\]
The set is finite and nonempty. Abbreviate \(\mathcal S_k=\mathcal S_{k,k}\), \(m_k=\min\mathcal S_k\), \(M_k=\max\mathcal S_k\).

The literal [primary rendered paper](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/AE51B28BC5E3C79E58C6C3ED7122395C/S0008439500050104a.pdf/on_an_elementary_problem_in_number_theory.pdf), printed pp.7–8, proves the uniform-in-\(y\) asymptotic \(N_{k,k}(x,y)\sim(6/\pi^2)k^2\) for every \(y>x>0\) when \(k/(\log x/\log\log x)\to\infty\). It notes that a necessary condition for the corresponding universal statement is \(k/\sqrt{\log x/\log\log x}\to\infty\), and leaves the exact growth rate difficult. Its earlier question (printed p.5) concerns the existence of even one coprime pair, not the density. Our earlier papers [2–4] settle the typical behavior of the existence function; the worst-case problem on pp.7–8 is not thereby settled. We establish its sharp *typical-first-coordinate* counterpart, leaving a possible exceptional set of \(x\) of natural density zero. Allowing \(y\) to be arbitrarily large as in the original is essential.

Let \(\mu=6/\pi^2\). Define \(F(0)=0\), \(F(c)=\mathbf E(V-c^{-1})_+\) for \(0<c<\infty\), and \(F(\infty)=\mu\). For compact nonempty subsets of the real line write \(d_H\) for the Hausdorff distance.

**Theorem 1.** For \(X\) sufficiently large, let \(L=\log\log X\), and sample \(x\) uniformly from \((X,2X]\cap\mathbb Z\). There is an exceptional set of probability \(O(L^{-1/4})\) outside which, simultaneously for all positive integral \(k\),
\[
 \sup_{k\ge1}|m_k(x)-F(k/L)|=O(1/\log L).
\tag{2}
\]
For each fixed \(\delta>0\), outside a set of the same order of exceptional probability (with constants allowed to depend on \(\delta\)),
\[
 \sup_{k\ge\delta L}d_H\big(\mathcal S_k(x),[F(k/L),\mu]\big)=O_\delta(1/\log L).
\tag{3}
\]
In particular \(M_k(x)=\mu+O_\delta(1/\log L)\) uniformly in the latter range. The upper end is independent of the ratio \(k/L\). All these assertions hold also in natural-density probability with \(L\) replaced by \(\log\log x\).

More generally, for any fixed \(0<\delta<C<\infty\), outside a probability \(O(L^{-1/4})\), simultaneously for \(\delta L\le a,b\le CL\),
\[
 d_H\big(\mathcal S_{a,b}(x),[F(b/L),\mu]\big)
          =O_{\delta,C}(1/\log L).
\tag{4}
\]
Thus in rectangles it is the second-coordinate width, not the first-coordinate height, that determines the leading worst-\(y\) profile, in this regime.

**Theorem 2.** The profile \(F\) vanishes exactly on \(0\le c\le1\), is continuous and strictly increasing for \(1<c<\infty\), and satisfies
\[
 F(c)\sim \frac{e^{-\gamma}(c-1)}{\log(1/(c-1))}\quad(c\downarrow1),
 \qquad
 F(c)=\frac6{\pi^2}-\frac1c+o(1/c)\quad(c\to\infty).
\tag{5}
\]
For every fixed \(0<\rho<\mu\), let \(h_\rho(x)\) be the least positive integer \(k\) for which \(N_{k,k}(x,y)\ge \rho k^2\) for every \(y\ge x\). Then
\[
 h_\rho(x)/\log\log x\longrightarrow c_\rho\quad\text{in natural density},
 \qquad F(c_\rho)=\rho,\quad c_\rho>1.
\tag{6}
\]
This is a density-level analogue of the 1958 existence function, not a statement of monotonicity of the normalized finite counts in \(k\).

We prove in Section 2 an exact finite formula independent of probability. Section 3 bounds its small-prime and medium-prime portions deterministically. Section 4 supplies the uniform arithmetic typicality, including arbitrarily large squares. Section 5 derives the profile and its inverse.

## 2. An exact finite optimization and the full attainable interval

Put \(q=\max(a,b)\), and let \(P_q=\prod_{p\le q}p\). Fix any residue \(r\bmod P_q\). For each row \(0\le i<a\), let
\[
 C_i(r)=\#\{0\le j<b:\ p\nmid r+j\ \text{for all primes }p\le q
                                               \text{ dividing }x+i\},
 \qquad D_i=\omega_{>q}(x+i).
\tag{7}
\]
Here \(\omega_{>q}\) counts distinct prime factors strictly greater than \(q\), including zero for the integer 1.

**Lemma 3 (exact conditional spectrum).** Among integers \(y\ge x\) with \(y\equiv r\bmod P_q\), the possible counts \(N_{a,b}(x,y)\) are precisely all the integers in the interval
\[
 \left[\sum_{i=0}^{a-1}(C_i(r)-D_i)_+,\quad
       \sum_{i=0}^{a-1}C_i(r)\right].
\tag{8}
\]
Each such count is attained periodically at arbitrarily large \(y\). Consequently the unconditional minimum and maximum are the minimum over \(r\) of the left endpoint and the maximum over \(r\) of the right endpoint, respectively.

**Proof.** The primes at most \(q\) have fixed residues and determine exactly the surviving cells of count \(C_i(r)\) in row \(i\). No assumption that their covers are disjoint is needed. Any prime \(p>q\) dividing a row divides no other row, since two distinct row numbers differ by less than \(a\le q\). For any choice of \(y\) it hits at most one column, since distinct columns differ by less than \(b\le q\). Thus its cover can delete at most one of the \(C_i(r)\) survivors in that row, so at most \(\min(C_i(r),D_i)\) survivors can disappear there.

Conversely choose arbitrarily an integer \(e_i\in[0,\min(C_i(r),D_i)]\) for each row. Select \(e_i\) distinct surviving columns \(j\) and assign each a different prime \(p>q\) dividing \(x+i\). Require \(y\equiv-j\bmod p\). For every unused prime \(p>q\) dividing any row require \(y\bmod p\) to be outside the \(b\) forbidden residues \(-j\), \(0\le j<b\). Such a residue exists because \(p>b\). Across different rows the primes are distinct, and they are also coprime to \(P_q\). The finite CRT now supplies a congruence class of \(y\) satisfying all assignments and the chosen small-prime residue. There is no upper restriction on \(y\), so choose representatives at least \(x\). Exactly the selected survivors are removed, and every integer between zero and the sum of the individual capacities is a possible sum of the \(e_i\)'s (sum of integer intervals). This proves (8), including periodic attainment. \(\square\)

This is a strengthening of the covering mechanism from the 1958 construction. It does not settle the computational complexity of optimization over the small-prime residues.

## 3. Deterministic small-prime reduction

For \(z\ge2\) let \(P_z=\prod_{p\le z}p\) and
\[
 v_z(n)=\prod_{\substack{p\le z\\p\mid n}}(1-1/p),\qquad
 V_z=\prod_{p\le z}(1-1/p)^{B_p},\qquad
 F_z(c)=\mathbf E(V_z-1/c)_+.
\tag{9}
\]
The independent \(B_p\)'s are as in the abstract. If a row \(n=x+i\) is sieved using only primes at most \(z\), the number \(C_i^{(z)}(r)\) of surviving columns obeys, for \(z\le q\),
\[
 |C_i^{(z)}(r)-b\,v_z(x+i)|\le P_z .
\tag{10}
\]
Indeed the survival indicator is periodic modulo \(P_z\), and its exact mean over a period is the indicated product by CRT for all \(r\). Whole periods contribute exactly, and the incomplete period error is at most one period. The same argument applies to the first-coordinate average: for any bounded \(G:[0,1]\to[0,1]\),
\[
 \left|\frac1a\sum_{i<a}G(v_z(x+i))-\mathbf E G(V_z)\right|\le P_z/a .
\tag{11}
\]
The distribution of the prime-divisibility indicators in a complete period is exactly independent with probabilities \(1/p\).

The medium primes \(z<p\le q\) can remove at most \((a/p+1)(b/p+1)\) cells in the whole rectangle per prime, independently of both starting coordinates. Therefore
\[
 \frac1{ab}\sum_{i<a}(C_i^{(z)}(r)-C_i(r))
 \le E_{a,b}(z):=\sum_{z<p\le q}p^{-2}
       +(a^{-1}+b^{-1})\sum_{p\le q}p^{-1}+\frac{\pi(q)}{ab}.
\tag{12}
\]
Each summand is nonnegative. This union bound only overcounts overlaps. In a square of side \(k\ge z\), using the elementary Mertens reciprocal estimate and \(\pi(k)\le k\),
\[
 E_{k,k}(z)\ll z^{-1}+\frac{\log\log(3k)}k.
\tag{13}
\]
In rectangles with \(\delta L\le a,b\le CL\) this is \(O_{\delta,C}(z^{-1}+\log\log(3L)/L)\).

Since \(\sum_p \mathbf E B_p/p=\sum_p p^{-2}<\infty\), almost surely \(\sum_p B_p/p<\infty\) and the random product defining \(V\) converges to a strictly positive value in \((0,1]\). The finite products decrease to \(V\), and
\[
 0\le\mathbf E(V_z-V)\le\sum_{p>z}p^{-2}\ll z^{-1},\quad
 \mathbf EV=\prod_p(1-p^{-2})=\mu.
\tag{14}
\]
For the first bound one uses \(1-\prod(1-u_p)\le\sum u_p\) before taking the limit; the second is the finite-product expectation and monotone convergence. In particular \(|F_z(c)-F(c)|\ll z^{-1}\) for all \(c>0\) by the 1-Lipschitz property of the positive part.

Write \(A_r=\sum_i(C_i(r)-D_i)_+/(ab)\), \(B_r=\sum_i C_i(r)/(ab)\) for the conditional endpoint densities. Combining (10)–(14), for every real \(U>0\),
\[
 \begin{split}
 |A_r-F(b/U)|
 &\le P_z(1/a+1/b)+E_{a,b}(z)+O(z^{-1})
         +\frac1{ab}\sum_{i<a}|D_i-U|,\\
 |B_r-\mu|&\le P_z(1/a+1/b)+E_{a,b}(z)+O(z^{-1}).
 \end{split}
\tag{15}
\]
For the first bound, replace \(C_i(r)\) by \(b v_z(x+i)\) and \(D_i\) by \(U\) inside the positive part, and apply its Lipschitz inequality. Average the resulting terms by (11) with \(G(t)=(t-U/b)_+\), then use (14). The second is the same without a positive part. All bounds are uniform over the residue \(r\); in particular they are unaffected by optimizing \(r\) in (8). Notice that the complete conditional lattice interval of mesh \(1/(ab)\) in (8) lies in \(\mathcal S_{a,b}\). If both endpoints in (15) are within \(e\) of the asserted endpoints, every element of the union over \(r\) is within \(e\) of that interval, and even one fixed \(r\) supplies a point within \(e+1/(ab)\) of any point in the asserted interval. This proves the corresponding Hausdorff estimate.

## 4. A uniform arithmetic estimate on all lengths

Let \(L=\log\log X\) and \(X\to\infty\). All estimates concern integers in \((X,2X]\); floors and ceilings in interval lengths contribute only bounded endpoint errors. We first show
\[
 \sum_{1\le n\le 3X+3}|\omega(n)-L|\ll X\sqrt L.
\tag{16}
\]
For sufficiently large \(X\), put \(Y=X^{1/10}\), \(Z(n)=\sum_{p\le Y}1_{p\mid n}\), and \(\mu_Y=\sum_{p\le Y}1/p=L+O(1)\) by Mertens. Since \(n\le3X+3\), at most 11 distinct prime divisors exceed \(Y\), so \(|\omega(n)-Z(n)|\le11\). In the normalized mean over \(1\le n\le\lfloor3X+3\rfloor\), any product of indicators for distinct primes has expectation \(1/\prod p+O(1/X)\), uniformly in the product. Expand \((Z-\mu_Y)^2\), comparing to the independent Bernoulli model. There are at most \(Y^2\) ordered prime pairs and each expanded coefficient has magnitude at most one, so the error is \(O(Y^2/X)\). The independent variance is \(\sum_{p\le Y}p^{-1}(1-p^{-1})=O(L)\). Cauchy–Schwarz and the bounded difference above prove (16).

We use a finite one-sided maximal estimate in elementary form. For any nonnegative sequence \(w_n\) supported in \(1\le n\le3X+3\), and \(T>0\), the number of integers \(x\in(X,2X]\) for which some integer \(1\le a\le X\) has \(\sum_{i<a}w_{x+i}>Ta\) is at most \(T^{-1}\sum_n w_n\). In fact choose the smallest offending starting point, one witnessing interval starting there, and remove all offending points in this interval. Repeat on remaining points; the selected intervals are disjoint because each next point lies beyond its predecessor's right endpoint. Their total length covers the number of offending points and is less than the total mass of the sequence divided by \(T\). This argument is purely deterministic and needs no independence of neighboring integers.

Apply this to \(w_n=|\omega(n)-L|\) and \(T=L^{3/4}\). By (16), except for \(O(XL^{-1/4})\) first coordinates, the following bounds hold simultaneously for every positive integer \(a\le X\):
\[
 \frac1a\sum_{i<a}|\omega(x+i)-L|\le L^{3/4}.
\tag{17}
\]
For any threshold \(q\ge2\), elementary counting of multiples in the row interval gives
\[
 \frac1a\sum_{i<a}\omega_{\le q}(x+i)
       \le\sum_{p\le q}1/p+\pi(q)/a.
\tag{18}
\]
In particular for squares with \(q=a=b=k\le X\), taking \(D_i=\omega_{>k}(x+i)\), (17) and (18) imply
\[
 \frac1{k^2}\sum_{i<k}|D_i-L|
 \le \frac{L^{3/4}+O(\log\log(3k)+1)}{k}.
\tag{19}
\]
In the rectangle range of (4) the same argument has error
\(O_{\delta,C}(L^{-1/4}+\log\log(3L)/L)\) after division by \(ab\). These estimates are uniform for the stated lengths and do not rely on a union bound over lengths.

For squares with \(k>X\), we need no typicality. For \(x\le2X\) one has \(x+k\le3k\), and
\[
 \frac1{k^2}\sum_{i<k}|D_i-L|
 \le \frac1{k^2}\sum_{n\le3k}\omega(n)+L/k
 \ll \frac{\log\log(3k)+L}{k}.
\tag{20}
\]
The estimate follows by counting multiples of each prime, then using Mertens. The last quantity tends to zero uniformly for \(k>X\) as \(X\to\infty\), since \(\log\log(3k)/k\) is eventually decreasing. Equations (19) and (20) are why there is no upper restriction on the square length in (2)–(3).

There is a small-square issue for the minimum, which is handled by an exact zero. For \(k_0=\lfloor L/2\rfloor\), except with probability \(O(1/L)\), every row \(x+i\) with \(0\le i<k_0\) has at least \(k_0\) distinct prime divisors greater than \(k_0\). Here is a direct moment justification rather than a supposition of independence. For a fixed such shift truncate at \(Y=X^{1/10}\) as above, center by \(\mu_Y\), and compare fourth moments over the dyadic interval of \(x\) to independent Bernoulli indicators. The error is \(O(Y^4/X)=o(1)\), since expanding each ordered tuple of four primes into at most 16 indicator monomials gives the exact CRT expectation up to \(O(1/X)\), including repeated primes. The independent fourth moment is \(O(L^2)\): terms with a singleton vanish, terms with one index contribute \(O(L)\), and two paired indices contribute \(O(L^2)\). The discarded primes still contribute at most 11, and removing primes at most \(k_0\) loses at most \(\pi(k_0)=o(L)\) by the prime number theorem (the classical elementary Chebyshev upper bound \(\pi(t)\ll t/\log t\) suffices). Consequently the probability of \(\omega_{>k_0}(x+i)<k_0\) is \(O(L^{-2})\), uniformly in the shift, by Markov. A union bound gives \(O(L^{-1})\). The lower endpoint in (8), where \(C_i(r)\le k_0\), is then zero. Thus \(m_{k_0}(x)=0\); using a witness \(y\) for that square, every smaller initial square also contains zero coprime pairs, so \(m_k(x)=0\) for all \(k\le k_0\). No monotonicity of the positive normalized counts is being asserted.

Choose \(z=c_0\log L\) for a sufficiently small absolute \(c_0>0\). Chebyshev's bound \(\sum_{p\le z}\log p\ll z\) gives \(P_z\le L^{1/4}\) for all sufficiently large \(X\). For all \(k\ge\delta L\), \(z<k\) and the deterministic errors in (15) by (13) are \(O_\delta(1/\log L)\) uniformly over \(k\), since \(\log\log(3k)/k\) decreases eventually. The errors (19)–(20) with \(U=L\) are \(O_\delta(L^{-1/4}+\log\log(3L)/L)\), smaller than \(1/\log L\). Here the same holds when \(k>X\), using \(L/k\le L/X\). The conclusion after (15) proves (3), and the minimum bound for \(k\ge k_0\) using for example \(\delta=1/3\). For \(k<k_0\) both the actual minimum and \(F(k/L)\) vanish. This proves (2). The identical choice of \(z\), (12), and (17)–(18) prove (4).

Finally, \(\log\log x=L+O(1/\log X)\) on \((X,2X]\). Uniformly for \(k\ge1\), the two profiles \(F(k/L)\) and \(F(k/\log\log x)\) differ by at most \(|L-\log\log x|/k\), the positive-part Lipschitz bound applied before averaging. The lower cutoff \(k\ge\delta\log\log x\) in (3) is contained in \(k\ge(\delta/2)L\) eventually. Thus the same simultaneous results hold with the individual \(x\)-scale on dyadic blocks. Their natural-density form follows by partitioning \((1,T]\) into descending dyadic blocks, absorbing a bounded initial segment, and summing a common arbitrarily small error fraction for the sufficiently large blocks. This concludes Theorem 1.

## 5. The exact profile and its inversion

For \(V\) defined above, \(0<V\le1\) almost surely. Let \(W=1-V\). We show
\[
 \Pr(W<s)\sim \frac{e^{-\gamma}}{\log(1/s)}\quad(s\downarrow0).
\tag{21}
\]
For the upper bound, the event \(W<s\) requires \(B_p=0\) at each prime \(p\le1/s\): if any is marked, \(V\le1-1/p\) and \(W\ge1/p\ge s\). For the lower bound, condition on exactly this absence of small marks. The remaining indicators are still independent with their original probabilities, so
\[
 \mathbf E[W\mid B_p=0\ (p\le1/s)]
 \le\sum_{p>1/s}p^{-2}
 \ll\frac{s}{\log(1/s)}.
\tag{22}
\]
The last estimate follows by splitting the range into dyadic intervals and using the elementary prime upper bound \(\pi(t)\ll t/\log t\). Markov shows that conditionally \(W<s\) has probability \(1-O(1/\log(1/s))\). Multiplying both bounds by the probability \(\prod_{p\le1/s}(1-1/p)\) and applying the classical full Mertens product asymptotic proves (21).

If \(c>1\), put \(s=1-1/c\). Then \(F(c)=\mathbf E(s-W)_+=\int_0^s\Pr(W<t)\,dt\), with strict versus non-strict inequalities at atoms immaterial to integration. Equation (21) and the elementary asymptotic \(\int_0^s [\log(1/t)]^{-1}dt\sim s/\log(1/s)\) give the first part of (5). The integral asymptotic follows, for instance, from the substitution \(t=su\) and dominated convergence after multiplying by \(\log(1/s)/s\). Since \(s\sim c-1\), the stated form follows. In particular the function is strictly positive for \(c>1\). More generally \(\Pr(V>u)>0\) for every \(u<1\), by (21); this proves strict monotonicity on \((1,\infty)\) by comparing the positive-part integrands on their common positive set. Continuity follows by dominated convergence; \(F(c)=0\) for \(c\le1\) because \(V\le1\). At infinity,
\[
 F(c)=\mu-1/c+\mathbf E(1/c-V)_+
       =\mu-1/c+o(1/c)
\]
as \(V>0\) almost surely and \(0\le c(1/c-V)_+\le 1_{V<1/c}\). This proves (5).

For \(0<\rho<\mu\), the intermediate value theorem and strict monotonicity identify the unique \(c_\rho>1\). Each \(h_\rho(x)\) is finite: for fixed \(x\), (10)–(13) with a fixed \(z\) show that for large \(k\) the maximum possible small-prime survivor density tends to \(\mu\), uniformly in the small-prime residues after subsequently sending \(z\to\infty\). The worst loss from primes greater than \(k\) is at most \(k^{-2}\sum_{n\le x+k}\omega(n)=o(1)\) as \(k\to\infty\). Therefore \(m_k(x)\to\mu>\rho\) for each fixed \(x\). On the simultaneous good set from (2), for any fixed sufficiently small \(\epsilon>0\), all \(k\le(c_\rho-\epsilon)L\) have \(m_k<\rho\) eventually, since their \(F\)-values are bounded above by \(F(c_\rho-\epsilon)<\rho\). At \(k=\lceil(c_\rho+\epsilon)L\rceil\), \(m_k>\rho\) eventually by the positive margin \(F(c_\rho+\epsilon)-\rho\). This bounds the least witnessing length from both sides and proves (6), using the natural-density transfer already justified. No monotonicity assumption is needed.

For a final formulation of the typical version of the original question, let \(k=k(x)\) be an arbitrary positive-integer choice and interpret convergence in natural density. Then
\[
 \sup_{y\ge x}|N_{k,k}(x,y)/k^2-\mu|\longrightarrow0
 \quad\Longleftrightarrow\quad
 k(x)/\log\log x\longrightarrow\infty.
\tag{23}
\]
Indeed if the right side holds, use (3) for \(\delta=1/2\) and \(F(c)\to\mu\); rare events can be discarded. Conversely if the left side holds then \(m_k\to\mu\). The uniform profile (2) gives \(F(k/\log\log x)\to\mu\), and the strict inequality \(F(C)<\mu\) for every finite \(C\) forces the ratio to tend to infinity in density. The statement allows the choice to depend on \(x\) because the estimates in Theorem 1 were simultaneous in \(k\). It does not improve the original all-\(x\) sufficient/necessary exponents.

## 6. Sources, previous work and scope

[1] P. Erdős, *On an elementary problem in number theory*, Canadian Mathematical Bulletin 1(1) (1958), 5–8, [DOI 10.4153/CMB-1958-002-9](https://doi.org/10.4153/CMB-1958-002-9), [author archival PDF](https://www.renyi.hu/~p_erdos/1958-06.pdf), [publisher rendered PDF](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/AE51B28BC5E3C79E58C6C3ED7122395C/S0008439500050104a.pdf/on_an_elementary_problem_in_number_theory.pdf). The existence question on p.5 and CRT strategy pp.5–6 are credited; the distinct uniform density theorem and growth threshold discussion are actually on pp.7–8. Its two-dimensional small/medium/large-prime sieve partition is an explicit antecedent. We refine the last part on a density-one set of first coordinates via row-specific prime capacity and complete CRT attainability, not by improving the worst-case order.

[2] B. Stone, *The exact normal order of the Chalk–Moser coprime-rectangle function*, Jan.1, 2027, [immutable source](https://github.com/blakestone-x/math/blob/1a2d83afd979a2fa6e1d37e4fafeaf7ea01f6809/Number-Theory/ErdosChalkMoser-CoprimeRectangle-ExactNormalOrder-Correction1958-20270101/paper.md). This earlier work corrects the printed limit zero for \(f(x)/\log\log x\), proves normal order one and a concentration window, and provides an even-moment prime occupancy comparison. Our short fourth-moment estimate and maximal argument are included in full for the distinct density problem.

[3] B. Stone, *The sharp second-order normal law for the Chalk–Moser coprime-rectangle function*, Jan.1, 2027, [source](https://github.com/blakestone-x/math/blob/main/Number-Theory/ErdosChalkMoser-CoprimeRectangle-SharpSecondOrderNormalLaw-MultishiftPrimeOccupancy-20270101/paper.md). Explicit second-order term for existence function.

[4] B. Stone, *The full Gumbel law for the Chalk–Moser coprime-rectangle function*, Jan.1, 2027, [source](https://github.com/blakestone-x/math/blob/main/Number-Theory/ErdosChalkMoser-CoprimeRectangle-FullReversedGumbelLaw-ExactThirdOrderCentering-20270101/paper.md). Third-order centering and limiting existence fluctuations. We inspected the actual three prior manuscript texts before pursuing the density profile; none is claimed anew here. The present result does not rederive the sharper existence fluctuations, which concern the narrower near-onset scale.

The classical arithmetic inputs are the Chinese remainder theorem, Mertens's reciprocal and product estimates, Chebyshev's upper bound for primes and the Euler product for \(\zeta(2)\); the elementary moment and maximal estimates are proved directly. The random Euler product \(V\) is the standard limiting model for \(\varphi(n)/n\); we make no first-distribution claim for it. The contribution is its positive-part profile for the adversarially chosen other coordinate and the exact spectrum/finite optimization.

Current exact-prior searches on Jan.1 for the original DOI, Chalk–Moser/Erdős coprime rectangles, adversarial/universal second coordinate, minimum coprime-pair density and primitive-lattice-point window threshold returned the original paper and adjacent unrelated coprime-run and visible-lattice problems. The three own existence manuscripts were independently opened and scope-checked as above. This is a typical-coordinate theorem, not a determination of the remaining all-\(x\) worst-case threshold.

Fresh prior receipt (23:21 UTC): live WRS full index 14,045 records and AIRR live search index 5,298 records were scanned for Chalk–Moser, coprime rectangle, primitive lattice window/density and related two-coordinate density aliases. No matching entry; AIRR returned only four unrelated transportation polytopes, finite-field coprime, and cycle-power graph records. Canonical own recursive tree at 2d5e320981cea7a233320d1b56a6443b7aceac37 checked by root for new density-profile aliases, no exact matching packet; own existence trilogy expressly credited. The actual historical publisher rendered pp.5–8 and all three own manuscript texts were read. Root and first independent comb reviewer reconstructed the complete 24,622-byte mathematical draft without finding a gap.
Independent discovery reviewer also cold-reconstructed the exact 24,622-byte mathematical draft (finite CRT, uniform maximal and fourth moment, arbitrary length, profile onset and inverse) without a gap. Final mathematical audit: root, comb and discovery HARD. Frozen.
