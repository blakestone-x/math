# Multiplicative-scale square-subset spacing: tight ratios, unbounded tails and an independent cofactor-successor law

## An unconditional extension of the Erdős–Graham–Granville–Selfridge problem (Erdős #841) from the almost-all-scale joint Dickman theorem

**Abstract.** For a positive integer \(n\), let \(t_n\) be the least nonnegative integer such that some subset of \(n+1,\ldots,n+t_n\), multiplied by \(n\), is a square; let \(P(n)\) be the greatest prime factor, with \(P(1)=1\). Granville–Selfridge's exact large-prime case and Bui–Pratt–Zaharescu's logarithmic-scale distribution theorem are prior. We prove unconditionally that \(t_n/P(n)\) is tight under uniform integer sampling, with an explicit logarithmic tail bound. Thus the known logarithmic agreement in distribution can be strengthened to an actual multiplicative-order assertion. Unconditionally, the tight family nonetheless has unbounded limiting support: for every fixed integer \(K\), a positive lower natural density of \(n\) satisfy \(t_n\ge (K+1)P(n)\), with an explicit exponential-scale lower bound. The proof also gives an exact joint law of the two largest prime factors of \(n\) and the largest prime factor of the successor of the cofactor obtained by removing the largest prime from \(n\). The latter normalized prime factor is asymptotically independent of the former two quantities. A precise positive-density obstruction to \(t_n<2P(n)\) follows from that law. The key is a new prime-weighted transfer of Tao–Teräväinen's 2019 joint Dickman result outside a logarithmic-density-zero scale set. Averaging over the removed prime eliminates the exceptional scales in the cofactor problem. The reported all-scale joint Dickman theorem of OpenAI (September 2026) gives a second route, but is unnecessary for the main results. We do not claim convergence of the entire multiplicative-ratio distribution or a new first solution of the historic problem.

## 1. Source and statements

The square-subset question is recorded as Erdős #841. The original density-zero question and exact large-prime results are already answered; see the historical source [1], Granville–Selfridge [2, Corollary 1], Guy [3, B30], and the modern formulation [4]. In particular Bui–Pratt–Zaharescu [5, Theorem 1.1] prove for every fixed \(0<c\le1\)
\[
 \lim_{X\to\infty}X^{-1}\#\{n\le X:t_n\le n^c\}
 =\lim_{X\to\infty}X^{-1}\#\{n\le X:P(n)\le n^c\}
 =\rho(1/c),                                                \tag{1}
\]
where \(\rho\) is the Dickman–de Bruijn function. Their Theorem 3.1 and Propositions 3.2–3.3 give much more precise fixed-threshold count comparisons. We use the actual preprint and published paper [5] and credit these results explicitly. The new question addressed here is the **multiplicative ratio** \(t_n/P(n)\), not a new demonstration of (1).

Write
\[
 R(n)=t_n/P(n),\qquad F(s)=\begin{cases}
 0,&s\le0,\\
 \rho(1/s),&0<s<1,\\
 1,&s\ge1.
 \end{cases}                                                \tag{2}
\]
The function \(F\) is continuous. All natural densities below refer to uniform counting of positive integers up to real \(X\) as \(X\to\infty\). We use \(\log_j\) for \(j\)-fold iterated natural logarithms when their arguments are large.

The extra published input for our main results is Tao–Teräväinen [8, Remark 3.3, Eq. (50), actual preprint pp. 36–37], which gives the joint Dickman law at almost all scales: for each fixed rational \(\alpha,\beta\in(0,1)\),
\[
 \frac1M\#\{2\le j\le M:P(j)<j^\alpha,\ P(j+1)<j^\beta\}
 \longrightarrow F(\alpha)F(\beta)                       \tag{TT}
\]
as integer \(M\to\infty\) outside an exceptional set \(E_{\mathbb N}\subset\mathbb N\), with \(\sum_{m\le T,\ m\in E_{\mathbb N}}1/m=o(\log T)\) (the definition in [8, p. 5]). We extend to real \(M\) by taking floors: the normalized average changes by \(O(1/M)\), and the exceptional set may be extended to \(E=\bigcup_{k\in E_{\mathbb N}}[k,k+1)\), satisfying \(\int_{1\le M\le T,\ M\in E}dM/M=o(\log T)\) by \(\log(1+1/k)\le1/k\). We do not infer an unweighted result at all scales from (TT). Instead, we prove in §3.1 that the exceptional scales have negligible reciprocal-prime sampling mass when \(M=X/(dp)\), with \(d\) fixed and \(p\) ranging over a macroscopic prime-power band. This is sufficient for the cofactor law and all ratio-tail conclusions.

There is also the stronger reported theorem [6, Theorem 1.1, p. 2; fixed-threshold form in §11] by OpenAI dated September 24, 2026:
\[
 M^{-1}\#\{2\le j\le M:P(j)\le M^\alpha,\ P(j+1)\le M^\beta\}
 \longrightarrow F(\alpha)F(\beta) \quad (0<\alpha,\beta<1), \tag{JD}
\]
in ordinary natural density at **all** scales. We directly checked the statement in the source, not independently reconstructed its lengthy proof or replayed its Lean tree. This provides an alternative simpler route to §3 but is not required for the main results. Only the separate final corollary on the logarithmic spacing at **consecutive original integers** depends on (JD) for its all-scale conclusion; the corresponding almost-all-scale form follows unconditionally from (TT). We use no assumption of a joint law for three shifts, or of a conditional pair law in arithmetic progressions.

**Theorem A (unconditional multiplicative tightness).** The family of distributions of \(R(n)\), for \(n\) uniform up to \(X\), is asymptotically tight; moreover
\[
 \limsup_{X\to\infty}X^{-1}\#\{n\le X:R(n)>A\}
 \ll \frac{\log_3 A}{\log A}\qquad(A\to\infty).             \tag{3}
\]
Also \(R(n)\ge1\) off a set of natural density zero. In particular \(t_n=P(n)O_{\mathbb P}(1)\), and
\[
 \frac{\log(1+t_n)-\log P(n)}{\log n}\longrightarrow0
 \quad\hbox{in probability}.                              \tag{4}
\]

**Theorem B (unconditional exact marked cofactor law).** For \(n\ge2\), take \(p=P(n)\), \(m=n/p\), and put
\[
 U=\frac{\log p}{\log n},\quad W=\frac{\log P(m)}{\log m},
 \quad V=\frac{\log P(m+1)}{\log(m+1)},                     \tag{5}
\]
with \(W=0\) if \(m=1\). The triple \((U,W,V)\) has a limiting ordinary natural-density distribution. The random variable \(V\) is independent of \((U,W)\), with CDF \(F\). The joint law is specified exactly, for \(0<a<b<1,\ 0<w,v<1\), by
\[
 \lim_{X\to\infty}\frac{\#\{2\le n\le X:
 a\le U\le b,\ W\le w,\ V\le v\}}{X}
 =F(v)\int_a^b F\!\left(\min\!\left\{w,\frac{u}{1-u}\right\}\right)\frac{du}{u}.
                                                               \tag{6}
\]
The marginal law of \(U\) is the familiar \(F\), and the conditional distribution of \(W\) given \(U=u\) is \(F\) truncated at \(u/(1-u)\) if this threshold is below one. Equivalently the top two normalized largest prime factors, \((U,(1-U)W)\), are jointly independent of \(V\) in the limit. No result for all prime factors of the cofactor successor is implied.

**Theorem C (unconditional unbounded multiplicative tails).** For each integer \(K\ge1\), set
\[
 L_K=\operatorname{lcm}(1,2,\ldots,K),\qquad H_K=\sum_{i=1}^K1/i .
\]
Then
\[
 \liminf_{X\to\infty}X^{-1}\#\{n\le X:R(n)\ge K+1\}
 \ge\frac{1}{256L_K^3H_K^2}>0.                            \tag{7}
\]
As \(K\to\infty\), the right side is \(\exp(-(3+o(1))K)\) by the prime number theorem. For \(K=1\), an improved positive lower bound is
\[
 \liminf_{X\to\infty}X^{-1}\#\{n\le X:R(n)\ge2\}
 \ge C_0:=\int_1^\infty
          \frac{\rho(w)(1-\rho(w))}{w+1}\,dw>0.           \tag{8}
\]
In fact \(C_0\) is the exact natural density of the sufficient cofactor obstruction in §4, after deleting the negligible repeated-largest-prime exceptions. The Granville–Selfridge exact case gives
\[
 \liminf_{X\to\infty}X^{-1}\#\{n\le X:R(n)=1\}\ge\log2.    \tag{9}
\]
Thus the ratio cannot converge to one in probability, nor to any fixed finite constant. Every subsequential weak limit of the multiplicative ratios is supported in \([1,\infty)\), has an atom at one of mass at least \(\log2\), and has unbounded support. This is not a claim that the full ratio law converges, or that (7) is sharp.

As a further consequence of (TT), the pair \((\log(1+t_n)/\log n,\log(1+t_{n+1})/\log(n+1))\) converges jointly to two independent copies of \(F\) at all scales outside a set of logarithmic density zero. Assuming the reported stronger (JD), the same convergence holds at every scale. This separate corollary uses only (TT) or (JD) and (4).

## 2. The unconditional ratio bound

We use [5, Propositions 3.2–3.3, pp. 4–10 of arXiv:2211.12467v1, including Lemmas 3.4–3.5]. These actual propositions hold uniformly for all \(0<c\le1\); the restriction on \(c\) in the stated Theorem 3.1 is imposed for relative asymptotics, not for the estimates below. Set \(Y=X^c\). The one-sided count estimate of Proposition 3.3 is
\[
 \#\{n\le X:P(n)\le Y\}
 \le\#\{n\le X:t_n\le Y\}+O(X/\log Y).                    \tag{10}
\]
The other direction is elementary from their Lemmas 3.4–3.5: if \(P(n)^2\nmid n\), then \(t_n\ge P(n)\), and
\[
 \#\{2\le n\le X:P(n)^2\mid n\}
 \ll X\exp(-\sqrt{\log X}).                               \tag{11}
\]
Indeed, when \(P(n)\) divides \(n\) to exponent one, some selected positive offset must be a multiple of that prime, else the resulting exponent remains odd. Their published proof of Proposition 3.3 also gives (10) [5, published Proposition 3.3]. We only require its uniformity on any fixed \(Y\ge X^\epsilon\) for \(\epsilon>0\).

Subtract the two counts defining the difference in (10); cancel their common part, and use (11) on the remaining reverse mismatch. This yields the actual set bound, not merely a signed difference:
\[
 \#\{n\le X:P(n)\le Y<t_n\}
 \ll X/\log Y+X\exp(-\sqrt{\log X})+1 .                    \tag{12}
\]
The harmless \(+1\) covers \(n=1\). No independence assumption enters (12).

Fix \(0<\epsilon<1\), \(A>1\). For the primes \(P(n)\ge X^\epsilon\), partition their possible values into multiplicative bands with upper endpoints \(Y_j=X^\epsilon A^j\), beginning at \(j=0\). End with \(Y_J=X\) if the next geometric endpoint would exceed \(X\). For every \(p=P(n)\) in such a band choose its upper endpoint \(Y_j\) with \(p\le Y_j\le A p\). If \(R(n)>A\), then \(t_n>A p\ge Y_j\), precisely one of the events in (12). Summing (12) at these thresholds yields
\[
 \begin{split}
 X^{-1}\#\{n\le X:P(n)\ge X^\epsilon,\ R(n)>A\}
 &\ll\sum_j \frac1{\log Y_j}
 +O\bigl((1+\log X/\log A)e^{-\sqrt{\log X}}\bigr)\\
 &\ll\frac1{\epsilon\log X}
 +\frac{\log(1/\epsilon)}{\log A}
 +o(1).
 \end{split}                                             \tag{13}
\]
The last estimate is just a Riemann integral for the decreasing function \(t\mapsto(\epsilon\log X+t\log A)^{-1}\), with the final shortened band contributing at most \(1/\log X\). The constants in (10) and (12) are absolute.

The omitted primes have limiting density \(F(\epsilon)=\rho(1/\epsilon)\) by the classical smooth-number theorem, so
\[
 \limsup_{X\to\infty}\Pr_X(R>A)
 \le \rho(1/\epsilon)+C\frac{\log(1/\epsilon)}{\log A}.
                                                               \tag{14}
\]
For \(A\) large take \(\epsilon=1/\log\log A\), fixing \(\epsilon\) before passing to the density limit. The elementary recurrence \(w\rho(w)=\int_{w-1}^w\rho(s)\,ds\) and monotonicity give \(\rho(w)\le \rho(w-1)/w\) for \(w>1\), hence \(\rho(w)\le1/\lfloor w\rfloor!\). At \(w=\log\log A\) this is at most \(1/\log A\) for all sufficiently large \(A\), by Stirling's formula. Then (14) proves (3). Equation (11) proves \(R\ge1\) off a negligible set. On any fixed \(1\le R\le A\), the difference in (4) is nonnegative and at most \(\log(A+1)/\log n\). Under uniform sampling, \(n\to\infty\) in probability. Send \(X\to\infty\), then \(A\to\infty\), using (3) and (11); this proves (4).

## 3. Unconditional prime-weighted transfer and cofactor mark

### 3.1. Eliminating the exceptional cofactor scales

For \(M\ge2\), define the ordinary moving-threshold count
\[
 D_M(s,t)=M^{-1}\#\{2\le j\le M:P(j)\le j^s,\ P(j+1)\le j^t\}.
\]
For fixed \(s,t\in(0,1)\), changing the strict inequalities in (TT) to nonstrict costs at most \(M^s+M^t\) integers: a prime at equality determines the integer \(j\) uniquely. Thus (TT) remains valid with \(D_M\) for fixed rational \(s,t\). It is vital that the event inside this average is a fixed sequence as \(M\) varies. If \(M'\ge M\ge 2\), its raw count changes by at most \(M'-M+1\), and
\[
 |D_{M'}(s,t)-D_M(s,t)|
 \le 2|\log(M'/M)|+1/M.                                \tag{A1}
\]
This follows by bounding the added count and the normalization difference, using \((M'-M)/M'\le\log(M'/M)\). The estimate is independent of \(s,t\).

We prove an exact weighted conclusion for every fixed integer \(d\ge1\), every \(0<a<b<1\), and every fixed \(S>1\):
\[
 \sum_{X^a\le p\le X^b}\frac1p
 \sup_{0\le s,t\le S}
 \left|D_{X/(dp)}(s,t)-F(s)F(t)\right|=o(1).              \tag{A2}
\]
The sum is over primes. First fix \(s,t\in(0,1)\) rational and a tolerance \(\varepsilon>0\). Divide the interval
\[
 [(1-b)\log X-\log d,\ (1-a)\log X-\log d]
\]
into bins in the \(\log M\) variable of width \(h=\min(\varepsilon/16,1/10)\), with at most two truncated end bins. We can use whole bins in a slightly larger fixed lattice of width \(h\). If a prime point \(M=X/(d p)\) in a bin has deviation greater than \(\varepsilon\), then (A1) shows that every scale in the corresponding whole bin has deviation greater than \(\varepsilon/2\) for large \(X\). The minimum scale in the enlarged interval tends to infinity, since \(b<1\). By (TT), the set of real scales having deviation greater than \(\varepsilon/2\) has logarithmic measure \(o(\log X)\) up to a constant multiple of \(X\). Therefore the number of bad whole bins is \(o(\log X)/h\). No assertion that the given exceptional set itself contains all prime sampling points or is Riemann integrable is needed: (A1) gives this neighborhood property of the actual deviation set.

Each bin corresponds in the prime variable to an interval \([P,e^hP]\) with \(P\gg_h X^a\). Its total reciprocal-prime mass is \(O_{a,h}(1/\log X)\), uniformly in the bin. For example, it is at most \(\pi(e^h P)/P\ll_h1/\log P\ll_{a,h}1/\log X\) by the elementary prime-count upper bound or prime number theorem. Thus all bad bins together contribute \(o(1)\) as \(X\to\infty\) for fixed \(\varepsilon,h\). Good bins contribute at most \(\varepsilon\sum_{X^a\le p\le X^b}1/p=O_{a,b}(\varepsilon)\), by Mertens. First take \(X\to\infty\), then \(\varepsilon\downarrow0\). This proves (A2) for a single rational pair. If either threshold equals zero the joint count is zero except for at most one integer, and endpoints with either threshold at least one use the ordinary one-variable Dickman law and the fact that \(P(j+1)>j\) can only occur for prime \(j+1\), a set of density zero. Thus all pairs on any fixed rational grid (including the endpoints 0 and 1) have the claimed weighted approximation. Choose a finite rational grid on \([0,S]\) with \(F\)-increments as small as desired. Monotonicity in both thresholds brackets any real pair by adjacent grid pairs, and bounds its error by the maximum finite-grid error plus the modulus of continuity of \(F\). Summing (the maximum bounded by the sum of the fixed finite number of errors), then refining the grid, proves (A2).

Now let
\[
 C_M(s,t)=M^{-1}\#\{j\le M:P(j)\le M^s,\ P(j+1)\le M^t\}
\]
be the version with fixed thresholds \(M^s,M^t\). The difference caused by \(j=1\) is \(O(1/M)\). For all \(j\ge M^{1-\theta}\), with a fixed \(0<\theta<1/2\),
\[
 j^s\le M^s\le j^{s/(1-\theta)},\qquad
 j^t\le M^t\le j^{t/(1-\theta)}.
\]
Hence
\[
 D_M(s,t)\le C_M(s,t)
 \le D_M(s/(1-\theta),t/(1-\theta))+O(M^{-\theta}+1/M).
\]
This comparison holds for all \(s,t\in[0,S]\) simultaneously. Applying (A2) on the larger compact threshold range and using the continuity of \(F\), we obtain
\[
 \boxed{\displaystyle
 \sum_{X^a\le p\le X^b}\frac1p
 \sup_{0\le s,t\le S}
 |C_{X/(dp)}(s,t)-F(s)F(t)|=o(1).}                       \tag{A3}
\]
In detail the weighted contributions of \(M^{-\theta}+1/M\) tend to zero uniformly since \(M\ge X^{1-b}/d\). The difference between \(F(s/(1-\theta))F(t/(1-\theta))\) and \(F(s)F(t)\) is bounded by a modulus of continuity tending to zero with \(\theta\); first take \(X\to\infty\), then \(\theta\downarrow0\). Classical one-variable marginal counts have uniform approximation on the same compact threshold ranges by the ordinary Dickman theorem.

Equations (A2)–(A3) are derived solely from the published almost-all-scale theorem (TT), elementary count continuity, and prime reciprocal counts. They are not an all-scale upgrading of (TT) on individual integers. They permit replacing, in the calculations below, ordinary conditional counts at \(M=X/(dp)\) by their limiting expressions after summing the errors against \(1/p\). The reported stronger theorem (JD) would immediately imply (A3) by a finite monotone grid without using the exceptional-set transfer.

### 3.2. The exact mark

Use first \(U_X=\log p/\log X\), where \(p=P(n)\), and fix \(a,b\) as in (6). For \(p\in[X^a,X^b]\), put \(M=X/p\), \(u=\log p/\log X\), \(\kappa=u/(1-u)=\log p/\log M\). The unique representation \(n=p m\) with \(p=P(n)\) is equivalent to \(p\) prime, \(m\le M\), \(P(m)\le p\); repeated \(p\)'s are permitted here. Since \(M\ge X^{1-b}\), the one-variable limits are uniform; for the pair counts use the precise prime-weighted error in (A3). Under this representation, define temporarily
\[
 W_X=\frac{\log P(m)}{\log M},\qquad V_X=\frac{\log P(m+1)}{\log M}.
\]
Their conditional count, for fixed \(p\), is exactly
\[
 \#\{m\le M:P(m)\le \min(p,M^w),\ P(m+1)\le M^v\}
 =M\bigl(F(\min(w,\kappa))F(v)+o(1)\bigr),                 \tag{15}
\]
where the errors, denoted here by \(o(1)\) inside the parentheses, are understood in the weighted sense \(\sum_p |o(1)|/p=o(1)\). This follows from (A3) with \(d=1\); since \(\kappa\) is in a fixed bounded interval, there is no issue of a diverging exponent. The inequality \(P(m)\le p\) must be included: this is how the largest-prime constraint is imposed, rather than by conditioning a shifted Dickman theorem on an unspecified event.

Summing the disjoint representations and dividing by \(X\) gives a weighted prime sum with factor \(1/p\). Mertens' theorem implies for any continuous function \(g\) on \([a,b]\)
\[
 \sum_{X^a\le p\le X^b}\frac{g(\log p/\log X)}p
 \longrightarrow \int_a^b g(u)\frac{du}{u}.               \tag{16}
\]
Indeed the assertion for subintervals is the prime reciprocal-sum asymptotic; approximate continuous \(g\) above and below by finite step functions. The endpoint primes contribute \(o(1)\). In particular the sum of the weighted errors in (15) is \(o(1)\) by (A3). Equations (15)–(16) prove (6) with the three temporary normalized variables.

It remains to verify substitution of the natural denominators. For any fixed \(\eta>0\), the number of \(m\le M^{1-\eta}\) in the sum is negligible:
\[
 \sum_{X^a\le p\le X^b} M^{1-\eta}
 \le X^{-\eta(1-b)} X\sum_{X^a\le p\le X^b}\frac1p=o(X).
\]
Thus \(\log m/\log M\to1\), and likewise \(\log(m+1)/\log M\to1\), in probability over the represented integers. Also uniform integer sampling gives \(\log n/\log X\to1\). The temporary and natural normalized variables differ by \(o_{\mathbb P}(1)\), and their boundaries in (6) have zero limiting measure because \(F\) and the integrands are continuous and the \(u\)-measure has a continuous density. Therefore (6) holds as stated.

Finally, \(U\) has CDF \(F\) by the classical Dickman theorem, so mass with \(u\) outside \([a,b]\) is made arbitrarily small as \(a\downarrow0,b\uparrow1\). This proves full weak convergence of the triple. The marginal \(u\)-density in (6) at \(w=1\) is \(F(u/(1-u))/u=\rho((1-u)/u)/u\), agreeing with \(F'(u)\) from the Dickman differential equation for \(0<u<1\). Division of the joint density by this positive marginal gives the asserted conditional distribution for \(W\). The factor \(F(v)\) proves independence of \(V\) from \((U,W)\). Since \((1-U)W\) equals \(\log P(m)/\log n\) exactly when \(m>1\), the statement about the two largest prime factors follows, including multiplicities. No assumption about distinct selected primes was used in this law, although repeated macroscopic largest primes are individually negligible by (11).

## 4. One-step obstruction and its exact density

First prove a deterministic obstruction. Let \(n=p m,\ p=P(n)\), where \(p^2\nmid n\). If \(P(m+1)=q>p\) and \(q^2\nmid m+1\), then
\[
 t_n\ge2p.                                                \tag{17}
\]
Indeed any square-producing subset with maximum offset \(<2p\) must include \(n+p=p(m+1)\), the only positive offset multiple of \(p\) in that range. But \(q\) divides this integer to exponent one. It does not divide \(n\) (indeed \(p=P(n)<q\)); no other offset in \([1,2p-1]\) has its value divisible by \(q\), since the nearest multiples to \(n+p\) have offsets \(p-q<0\) and \(p+q>2p\). Thus the exponent of \(q\) stays odd, a contradiction. The inequality is nonstrict at \(2p\), which is exactly the stated conclusion.

By Theorem B, the density of \(P(m+1)>p\) is given by (6) with \(w=1\) and the moving boundary \(v=u/(1-u)\). Indeed the event in natural variables is \(V>\log p/\log(m+1)\); by \(\log(m+1)=\log m+o(1)\) away from the negligible bounded-cofactor case, the latter threshold equals \(U/(1-U)+o_{\mathbb P}(1)\) on compact subsets of \(0<u<1\). The limit law in (6) is continuous at this variable boundary: conditional on \(U=u\), \(V\) has continuous CDF \(F\). One can also prove this matching directly by (15) with moving exponents. Thus the density is
\[
 \int_0^1 \frac{\rho((1-u)/u)}u
             \bigl[1-F(u/(1-u))\bigr]\,du
 =\int_0^{1/2} \frac{\rho((1-u)/u)(1-\rho((1-u)/u))}{u}\,du
 = C_0.                                                  \tag{18}
\]
The part \(u\ge1/2\) vanishes since \(F=1\); substitute \(w=1/u-1\). The integral is positive because \(0<\rho(w)<1\) for \(1<w<2\). It is finite since the marginal density in (6) integrates to one.

Deleting the repeated-prime exceptions does not change this density. The \(p^2\mid n\) exception is already \(o(X)\) by (11). For the \(q^2\mid m+1,\ q>p\) exception restrict \(p\in[X^a,X^b]\) with \(0<a<b<1\); summing elementary counts yields
\[
 \sum_{X^a\le p\le X^b}\ \sum_{p<q\le\sqrt{X/p+1}}
       \#\{m\le X/p:q^2\mid m+1\}
 \ll \sum_p \left(\frac{X}{p^2}+\sqrt{X/p+1}\right)
 \ll X^{1-a}+X^{(1+b)/2}=o(X).                           \tag{19}
\]
Here the inner count is at most \(X/(p q^2)+1\); replacing sums over primes by sums over all positive integers only enlarges the displayed bounds. Remove the compact \(p\)-range restriction by the limiting law of \(U\). This proves that the exact obstruction event in (17) has density \(C_0\), establishing (8), without asserting that all reasons for \(t_n\ge2p\) have been characterized.

Granville–Selfridge [2, Corollary 1] prove \(t_n=P(n)\) when \(P(n)>\sqrt{2n}+1\). By the classical largest-prime-factor law, the latter set has density \(1-F(1/2)=\log2\), proving (9) unconditionally.

## 5. Arbitrarily long multiplicative obstruction using only consecutive joint Dickman

Fix integer \(K\ge1\). All constants in this section may depend on this fixed \(K\); no growth of \(K\) with \(X\) is assumed. Write \(L=L_K\), \(H=H_K\), and use \(u=\log p/\log X\), \(w(u)=(1-u)/u\). We restrict \(p\in[X^a,X^b]\) for a compact interval \(0<a<b<1/2\) chosen below.

For a fixed such prime \(p\), put \(M=X/p\). Start with all \(m\le M\) divisible by \(L\) and \(P(m)\le p\). Because \(p>L\) for large \(X\), division by \(L\) preserves the smoothness condition. By the classical smooth-number theorem with a uniform compact grid (as in §3), their count is
\[
 \frac{M}{L}\bigl(\rho(w(u))+o(1)\bigr).                  \tag{20}
\]
The change from \(M\) to \(M/L\) replaces \(\log p/\log M\) by \(\log p/\log(M/L)\), an \(o(1)\) alteration of the compact exponent uniformly in \(p\); continuity of \(F\) justifies (20).

For each \(1\le i\le K\), discard those candidates with \(P(m+i)\le(K+1)p\). A crucial point is that \(L\) is divisible by \(i\), so these discarded candidates have \(m=i j\), \(m+i=i(j+1)\). Dropping the additional requirement \(L/i\mid j\), and retaining the two smoothness conditions, only enlarges their count. Since every prime factor of \(i\) is less than \(p\) for all large \(X\), the two retained conditions are precisely \(P(j)\le p\) and \(P(j+1)\le(K+1)p\). These are **consecutive** integers, to which (A3) applies with \(d=i\). The count in this enlarged set is
\[
 \#\{j\le M/i:P(j)\le p,\ P(j+1)\le(K+1)p\}
 =\frac{M}{i}\bigl(\rho(w(u))^2+o(1)\bigr).               \tag{21}
\]
Again both exponents relative to \(M/i\) are uniformly \(u/(1-u)+o(1)\); \(\log(K+1)\) is fixed. We did not assume any arithmetic-progression conditional law for (TT) or (JD). We used an unconditional count as an upper bound, after dropping the extra congruence. The cost of this simplification is the factor \(L H\) below, which will be absorbed by a sufficiently small positive Dickman probability.

A union bound on the \(K\) excluded sets in (21) leaves at least
\[
 M\left( \frac{\rho(w(u))}{L}-H\rho(w(u))^2+o(1)\right)  \tag{22}
\]
values \(m\le M\) such that \(P(m)\le p\) and \(P(m+i)>(K+1)p\) for every \(1\le i\le K\). The error from (20) is uniform for fixed \(K,a,b\); each error from (21) is in the weighted sense of (A3) with fixed \(d=i\). There are only finitely many such values, so summation of the absolute errors against \(1/p\) is \(o(1)\). Every such pair \((p,m)\) represents an integer \(n\le X\) with largest prime \(p\), and different primes give disjoint integer sets.

We choose the compact interval quantitatively. Let
\[
 \zeta=\frac1{4 L H}\le\frac14,
\]
and let \(w_0>1\) be such that \(\rho(w_0)=\zeta\); existence follows from continuity, strict decrease above one, and convergence to zero. On
\[
 I_w=[w_0,w_0+\zeta w_0/2]
\]
the Dickman differential equation gives \(|\rho'(w)|=\rho(w-1)/w\le1/w_0\), hence \(\zeta/2\le \rho(w)\le\zeta\). Map this interval by \(u=(w+1)^{-1}\) to a compact subinterval \([a,b]\subset(0,1/2)\). For every such \(u\), the main coefficient in (22) satisfies
\[
 \frac{\rho(w)}{L}-H\rho(w)^2
 \ge\frac{3\rho(w)}{4L}\ge\frac{3\zeta}{8L}.             \tag{23}
\]
Moreover its \(du/u\)-measure is
\[
 \int_{I_w}\frac{dw}{w+1}
 \ge\frac{\zeta w_0/2}{w_0+\zeta w_0/2+1}
 \ge\frac{\zeta}{5}.                                      \tag{24}
\]
Here \(w_0>1\), \(\zeta\le1/4\), so \(w_0+\zeta w_0/2+1\le(17/8)w_0\), which gives the final bound. Apply Mertens' theorem as in (16) to (22) and (23)–(24). The resulting set of represented integers has lower density at least \(3\zeta^2/(40L)\ge\zeta^2/(16L)=1/(256L^3H^2)\).

Before using these candidates we delete all \(p^2\mid n\), and those where any \(q=P(m+i)>(K+1)p\) occurs with multiplicity at least two in \(m+i\). The first deletion is bounded by (11), or directly by \(\sum_{p\ge X^a}X/p^2=o(X)\). For each \(i\) the second is bounded by the same computation as (19), replacing \(m+1\) by \(m+i\); since \(K\) is fixed, the rounding term \(\sqrt{X/p+K}\) adds at most \(O_K(X^b)\), also \(o(X)\). Thus the claimed positive lower density is unaffected.

Now each retained integer \(n=p m\) has \(p\) to exponent one, and for every \(i=1,\ldots,K\) the number \(n+i p=p(m+i)\) has a prime divisor \(q_i>(K+1)p\) to exponent exactly one. If \(t_n<(K+1)p\), a square-producing subset must contain at least one of \(n+p,\ldots,n+Kp\), since no other positive offset below \((K+1)p\) is divisible by \(p\). For that selected \(n+i p\), its prime \(q_i\) is larger than the entire offset window, so cannot divide any other integer in \(\{n,\ldots,n+t_n\}\). Indeed two distinct multiples would have difference at least \(q_i>(K+1)p>t_n\). It also does not divide \(n\) since \(q_i>p=P(n)\). Its valuation in the product therefore remains odd, impossible. This proves \(t_n\ge(K+1)p\), precisely (7).

Finally \(\log L_K=\psi(K)=(1+o(1))K\), the classical Chebyshev function asymptotic, and \(H_K=O(\log K)\). This gives the stated exponential-scale lower bound as \(K\) tends to infinity **after** the natural-density limit. Nothing here proves a uniform tail estimate with \(K\) depending on \(X\).

## 6. Consequences and scope

By (3), every sequence \(X_j\to\infty\) has a further subsequence along which the distributions of \(R(n)\) converge weakly to a probability measure on \([0,\infty)\). The exceptional lower tail below one has vanishing probability by (11), so any such limit is supported in \([1,\infty)\). The closed-set direction of the Portmanteau theorem applied to \(\{1\}\) and to \([K+1,\infty)\), together with (9) and (7), proves the stated atom and unbounded-support assertions. They do not require absence of any other atoms. This separates tightness from convergence to a fixed value, and unbounded support from failure of tightness.

The exact obstruction density (18), and the stronger bound (7), are both unconditional by (TT) and the prime-weighted transfer (A3). Their proof uses only the consecutive two-variable theorem at almost all cofactor scales through an elementary cofactor decomposition, not a conjectural joint law of \(K+1\) consecutive integers. The only use of arithmetic progressions in §5 is the integer substitution \(m=i j\), followed by dropping a congruence for the upper bound (21). The positive-density conclusion is a lower natural density of a full ratio-tail event, not an asymptotic count of that entire event.

For the joint logarithmic-spacing law at consecutive original integers, apply (4) to \(n\) and \(n+1\); shifting a density-zero error set by one preserves that property. The ordinary joint Dickman law at almost all scales (TT) and a finite rational grid give convergence of their largest-prime-factor pair outside a set of logarithmic density zero (the countable rational grid may be diagonalized as in [8, Remark 3.3]). Combining with (4) gives the stated **unconditional almost-all-scale** convergence. Assuming the reported stronger (JD), the same reasoning gives an all-scale convergence, but unlike the prime-cofactor law in Theorem B we do not prove this extra unstructured conclusion unconditionally. The ordinary logarithmic marginal law itself is already [5].

No assertion about the actual limiting multiplicative ratio distribution, exact full-tail density, or sharp asymptotic tail decay is made. The original Granville pointwise scale question and the separate conditional moving-abc strengthening in our earlier work are different; see [7]. These results expand estimates for the classical spacing quantity, not an original first solution of #841.

## References and prior gate

[1] P. T. Bateman, P. Erdős and J. L. Selfridge, *Getting a square deal*, problem 6655 solution, Amer. Math. Monthly **99** (1992), 791–794. Credited in [2] and [5, Introduction, reference 5]; the older paper's full interior was not separately retrieved.

[2] A. Granville and J. L. Selfridge, *Product of integers in an interval, modulo squares*, Electronic J. Combin. **8** (2001), Research Paper 5, 12 pp., Corollary 1. Exact large-prime theorem credited in [5, p. 1] and [4].

[3] R. K. Guy, *Unsolved Problems in Number Theory*, third edition, Springer, 2004, B30, pp. 128–129.

[4] T. F. Bloom, Erdős Problem #841, https://www.erdosproblems.com/841 ; current detailed source/status card https://erdosproblems.ai/wiki/problems/diophantine_problems/E0841 . The card labels the historic estimate solved, credits [2,5], and distinguishes all-n estimates from marginal density. Retrieved January 1, 2027.

[5] H. M. Bui, K. Pratt and A. Zaharescu, *A problem of Erdős–Graham–Granville–Selfridge on integral points on hyperelliptic curves*, Math. Proc. Cambridge Philos. Soc. **176** (2024), 309–323. Primary arXiv:2211.12467v1, https://arxiv.org/pdf/2211.12467 ; published primary https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/problem-of-erdosgrahamgranvilleselfridge-on-integral-points-on-hyperelliptic-curves/4B9D41CA5BF810F513A7A8DF4315EEE5 . Actual Theorem 1.1, Theorem 3.1, Propositions 3.2–3.3 and Lemmas 3.4–3.5 directly checked, preprint pp. 2–6 and subsequent proof. The fixed-threshold mismatch estimates and negligible square-factor bound are prior.

[6] OpenAI, *The joint Dickman law for consecutive integers*, September 24, 2026. Actual Theorem 1.1, p. 2, fixed-threshold result in §11. Primary https://github.com/openai/math/tree/main/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026 and direct PDF https://raw.githubusercontent.com/openai/math/main/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf . The precise consecutive-pair theorem and its ordinary all-real-\(X\) density formulation were read directly. It supplies an alternative route to Theorems B–C, and is used as a premise only for the optional all-scale consecutive-original-integer logarithmic-spacing corollary. The main theorems do not depend on it.

[7] Our separate earlier manuscript *Square subset spacing: moving abc and superlogarithmic pointwise law*, Number-Theory/BuiPrattZaharescu-SquareSubsetSpacing-MovingABC-SuperlogarithmicPointwiseLaw-20261231 in the same research repository. This concerns a conditional pointwise lower bound, not the multiplicative-order statistical results here.

[8] T. Tao and J. Teräväinen, *The structure of correlations of multiplicative functions at almost all scales, with applications to the Chowla and Elliott conjectures*, Algebra & Number Theory **13** (2019), 2103–2150, DOI 10.2140/ant.2019.13.2103. Actual Remark 3.3, Eq. (50), arXiv:1809.02518v2, pp. 36–37, https://arxiv.org/pdf/1809.02518 ; published primary https://msp.org/ant/2019/13-9/ant-v13-n9-p06-s.pdf . The exact ordinary-density consecutive joint Dickman law outside a logarithmic-density-zero scale set, for fixed rational moving thresholds, was directly read and is the unconditional input used in §3.1. No new claim of the original unweighted almost-all-scale theorem is made.

Current targeted queries for Bui–Pratt–Zaharescu, Erdős #841, square-subset spacing, multiplicative ratio, largest-prime cofactor successor and exact joint Dickman found only the known marginal and pointwise results, the original OpenAI consecutive-pair theorem, and adjacent sources. The independently current raw WRS index (14,045) and cached AIRR index (5,212) searches under those authors, problem number and square-subset spacing aliases gave no exact match. Our recent full own-tree snapshot (87,477 paths, January 1, 2027, checked at 17:48 UTC) returned only the separate [7] and unrelated prime-product-ratio and Dickman files. This is a scoped negative prior-art result, not a universal priority guarantee. Final independent mathematical review and fresh own-tree check requested.

## Final audit receipt (1 January 2027)

The conditional fallback (27,818 UTF-8 bytes) and the integrated unconditional manuscript (35,026 UTF-8 bytes before this receipt) were separately and independently reconstructed by the root and two peer reviewers. All three verified the unconditional prime-scale smoothing argument in Section 3.1, including the direct primary Tao–Teräväinen Remark 3.3 / Eq. (50) check, the weighted exceptional-scale removal, and the applications to (15) and (21). All mathematical checks passed. No mathematics was modified in adding this receipt. The fresh own-tree screen at commit 4158c116 (87,505 paths) returned only the earlier moving-ABC pointwise paper; no matching cofactor marks or multiplicative tightness were found. Main Theorems A–C are unconditional; only the optional all-scale adjacent-original-integer joint law imports the reported OpenAI result.
