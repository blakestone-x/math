# Forced rough composite differences: exact typical counts and reciprocal mean

Blake Stone — January 2, 2027

## Abstract

Erdős and Graham's 1980 monograph asks whether, for large \(n\), the forced rough differences in their greedy construction need not all be prime. We prove a strong natural-density version for genuinely composite differences exceeding one: their reciprocal weight has exact normal order \(e^{-\gamma}\log\log n\), their full mean has an explicit constant-order correction, and their count in an arbitrary growing initial segment up to a specified cutoff has exact leading asymptotic \(e^{-\gamma}A/\log A\). The full composite count is moreover asymptotic to \(4\sqrt n/(\log n)^2\) in mean absolute deviation on dyads and in natural density, and the scaled least-prime-factor distribution is uniform on \([0,1]\). This combines our preceding exact rough reciprocal-sum theorem, with covariance and Bonferroni transfer as explicit imported ingredients, and a fixed-rectangle adaptation of Tong's prime cancellation and Fourier comparison method. The original pointwise existence question remains untouched.

## 1. Source and statement

In *Old and new problems and results in combinatorial number theory* (1980), the authors define \(a_1=1\) and successively take the least greater integer for which all prime factors of the positive difference \(n-a_k\) exceed \(a_k\). They ask whether for sufficiently large \(n\) not all these differences can be prime. Actual primary text https://mathweb.ucsd.edu/~ronspubs/80_11_number_theory.pdf , printed p.85, in the miscellaneous-questions section preceding the later two-subsums discussion of Problem 460: the source's condition is on \(n-a_k>0\) and explicitly asks about all-prime differences. The value \(n-a_k=1\) could vacuously pass the roughness test, so a literal reading including it would make non-primality trivial. We deliberately prove the meaningful stronger assertion about differences that are composite and strictly greater than one.

Let \(P^-(1)=+\infty\), and for \(1\le a<n\) put
\[
 I_a(n)=1_{\{P^-(n-a)>a\}},\qquad
 C(n)=\sum_{\substack{1\le a<n\\n-a>1\ {\rm composite}}} I_a(n)/a.
\]
For \(X\to\infty\), let \(N_X\) be a uniform integer in \([X,2X)\), and set \(A_X=\lfloor X^{1/(1000\log\log X)}\rfloor\). For a cutoff \(B\), let
\[
 K_B(n)=\#\{1\le a\le B:\ a<n,\ n-a>1\ {\rm composite},\ I_a(n)=1\}.
\]
Use the constants from our immediately preceding manuscript [P],
\[
 C_M=\lim_{t\to\infty}\left(\sum_{a\le t}V(a)/a-e^{-\gamma}\log\log t\right),
\quad C_\omega=\int_1^\infty(\omega(u)-e^{-\gamma})\,du/u,
\quad V(a)=\prod_{p\le a}(1-1/p).
\]

**Theorem.** We have
\[
 \mathbb E_X\left|\frac{C(N_X)}{e^{-\gamma}\log\log X}-1\right|\to0,
 \qquad
 \mathbb E_X C(N_X)=e^{-\gamma}\log\log X+C_M+C_\omega-1+o(1).
 \tag{1}
\]
For every deterministic sequence \(B_X\to\infty\) with \(B_X\le A_X\),
\[
 \mathbb E_X\left|\frac{K_{B_X}(N_X)}
                          {e^{-\gamma}B_X/\log B_X}-1\right|\to0.
 \tag{2}
\]
In particular, in natural density the full composite reciprocal sum has the normal order in (1), and
\[
 K_{A_n}(n)\sim e^{-\gamma}A_n/\log A_n .
 \tag{3}
\]
Every difference counted in these statements is genuinely composite, including the case of two or more prime factors counted with multiplicity. Thus there are many composite forced differences for almost every \(n\); no claim for every sufficiently large \(n\) is made. This result does not require any prime-tuple or short-interval prime hypothesis.

## 2. Removal of prime and unit differences

Write the full rough reciprocal sum \(F(n)=\sum_{a<n}I_a(n)/a\), as in [P]. The prime part is
\[
 R(n)=\sum_{\substack{1\le a<n\\ n-a\ {\rm prime},\ n-a>a}}1/a,
\]
and the unit part is exactly \(1/(n-1)\) for \(n\ge2\). Consequently
\[
              C(n)=F(n)-R(n)-1/(n-1).                         \tag{4}
\]
The standard prime counting upper bound shows \(\mathbb E_X R(N_X)\ll1\): for fixed \(a<2X\) there are at most \(\pi(2X)\ll X/\log X\) possible \(N_X\) with \(N_X-a\) prime, and summing \(1/a\) up to \(2X\) gives \(O(\log X)\).

In fact the exact prime-part mean is
\[
                         \mathbb E_X R(N_X)\longrightarrow1.  \tag{5}
\]
Fix \(0<\epsilon<1/2\). For \(a\le X^{1-\epsilon}\) and all large \(X\), \(N_X-a>a\) throughout the dyad. The numbers of primes in the translated dyad are
\(\pi(2X-a)-\pi(X-a)+O(1)\); the absolute endpoint error covers the integer convention. The global prime number theorem gives this difference as \((1+o(1))X/\log X\), uniformly in \(a\le X^{1-\epsilon}\), because both endpoints lie between \(X/2\) and \(2X\), and their difference is exactly \(X\). Dividing by the dyad cardinality \(X+O(1)\) and summing the weights shows this portion has mean \(1-\epsilon+o(1)\). For \(X^{1-\epsilon}<a<2X\), the elementary upper bound above gives mean at most an absolute constant times \((\epsilon\log X+O(1))/\log X\). Thus as \(X\to\infty\), the lower and upper limits on the full mean lie between \(1-\epsilon\) and \(1-\epsilon+C\epsilon\) for an absolute \(C\). Sending \(\epsilon\downarrow0\) proves (5). This proof uses the ordinary global prime number theorem only.

The preceding paper [P] proves the exact mean-absolute-deviation normal order for \(F\) and its full mean
\[
 \mathbb E_X F(N_X)=e^{-\gamma}\log\log X+C_M+C_\omega+o(1).
\]
Combining this with (4),(5) and the vanishing unit term proves both parts of (1), by the triangle inequality for the mean absolute deviation. This is a direct consequence of [P]; the full centered fluctuation distribution is not asserted.

## 3. Exact typical counts in a growing initial segment

We now apply the precise covariance computation of [P, §2] with *unweighted* indicators rather than reciprocal weights. In its profinite model, independent uniform residues \(Z_p\bmod p\) define \(J_a=1_{\{Z_p\ne a\bmod p\ \forall p\le a\}}\), with mean \(V(a)\). The earlier exact identity is, for \(2\le a<b\),
\[
 \mathbb E(J_aJ_b)=V(a)V(b)C_a(b-a),\qquad
 \sup_{u<v}\left|\sum_{u<d\le v}(C_a(d)-1)\right|
                          \ll\log(2a).                         \tag{6}
\]
Here \(C_a(d)\) is the exact local sieve pair factor (including the parity obstruction) from [P, equation (5)]; its uniform partial-sum error is [P, equation (6)], proved there by expansion over odd squarefree divisors and exact complete-period mean. We do not repeat that already established calculation.

Mertens' estimate and integral comparison give
\[
 \mu_B^{\rm count}:=\sum_{a\le B}V(a)\sim e^{-\gamma}B/\log B.
 \tag{7}
\]
The sequence \(V(b)\) is nonincreasing. Therefore Abel summation using (6), uniformly in \(B>a\ge2\), gives
\[
 \left|\sum_{a<b\le B}V(b)(C_a(b-a)-1)\right|
                  \ll\log(2a)V(a+1)\ll1.                       \tag{8}
\]
The diagonal variance of \(J_a\) is bounded by \(V(a)\), and \(J_1=1\) is deterministic. Summing the covariance as ordered pairs and using (8) only *after* the inner summation gives
\[
                 \operatorname{Var}\Big(\sum_{a\le B}J_a\Big)
                              \ll B/\log B.                     \tag{9}
\]
In particular, no absolute summability of the individual unweighted covariances is assumed.

The elementary Bonferroni transfer in [P, §3, equation (9)] proves for every one or two indices \(a,b\le A_X\), uniformly, that the arithmetic dyad probabilities of the corresponding roughness events differ from their profinite probabilities by \(O((\log X)^{-100})\). This bound is absolute, includes parity-obstructed events, and was obtained with only the CRT and finite inclusion-exclusion. For any \(B\le A_X\), summing these errors over \(a\) or \((a,b)\) shows
\[
 \mathbb E_X\left(\sum_{a\le B}I_a(N_X)-\mu_B^{\rm count}\right)^2
        \ll B/\log B+B^2(\log X)^{-100}.                        \tag{10}
\]
The centered expansion introduces no larger error: \(\mu_B^{\rm count}\le B\). The bound for \(B\ge2\) follows from (9) and uniform transfer of the first and second moments. Since \(B_X\to\infty\) and \(\log B_X\le\log X\), (10) divided by \((B_X/\log B_X)^2\) tends to zero. In view of (7) and Cauchy–Schwarz, the count of *all* rough terms up to \(B_X\) has normalized mean-absolute-deviation limit one.

Among these terms the unit difference cannot occur for large \(X\), since \(A_X=o(X)\). The prime differences have expected count at most \(C B_X/\log X\) by the ordinary prime counting upper bound, as in §2. This is \(o(B_X/\log B_X)\), because \(\log B_X/\log X\le1/(1000\log\log X)\to0\). Removing the prime terms therefore changes the normalized count by \(o(1)\) in \(L^1\). This proves (2).

## 4. Natural density and the moving cutoff

The reciprocal assertion follows by Markov's inequality on dyads and the usual backwards-dyad decomposition of \([1,T]\): first keep finitely many dyads and let \(T\to\infty\), then send their number to infinity to control the remaining initial fraction.

For the moving cutoff, \(A_n=\lfloor n^{1/(1000\log\log n)}\rfloor\). On \([X,2X)\) for large \(X\), the underlying unfloored expression increases, and
\[
 A_n/A_X=1+O(1/\log\log X)
\]
uniformly, by differentiating \(\log X/(1000\log\log X)\) as a function of \(\log X\); the floor error is negligible. Thus \(K_{A_X}(N_X)\le K_{A_{N_X}}(N_X)\le K_{A_{2X}}(N_X)\). We do not apply [P]'s Bonferroni bound beyond \(A_X\). Instead use its standard rough-count upper estimate \(\Phi(2X,a)\ll X/\log a\) to bound the expected number of extra rough terms in \(A_X<a\le A_{2X}\):
\[
 \ll (A_{2X}-A_X)/\log A_X
          =o(A_X/\log A_X).
\]
This is also an upper bound for the extra composite terms. The moving normalization differs relatively by \(o(1)\) throughout the dyad. Equation (2), the nonnegative difference and Markov therefore transfer the count to the moving cutoff \(A_n\). The same backwards-dyad decomposition gives (3) in natural density.

In particular, for all \(n\) outside a set of natural density zero the count tends to infinity (choose a diagonal tolerance in the natural-density convergence). This is stronger than asserting merely one composite forced difference for a density-one set, but it remains a density-one theorem, not the all-\(n\) question in the 1980 text.


## 5. Full composite count at the square-root scale

The prior results of Meng Tong [T], actual Hexagon:2611.01517v1, December 1, 2026, Theorem 1.1 and Corollary 1.2, show the existence of near-square semiprime witnesses for almost all \(n\), with a log-power saving on the exceptional sets. In particular they establish the sharp maximal excess \(F_{385}(n)-n\sim\sqrt n\), where \(F_{385}(n)=\max_{m<n,\ m\ {\rm composite}}(m+P^-(m))\). That is an existence/extremum result; the exact total number of genuine composite witnesses below is a different statistic. We obtain it by adapting Tong's explicit variance calculation to fixed rectangular factor/window parameters and controlling the deleted factor ranges in mean.

Write \(K(n)=K_{n-1}(n)\) for the full count.

**Theorem 2.**
\[
       \mathbb E_X\left|
          \frac{K(N_X)}{4\sqrt{N_X}/(\log N_X)^2}-1\right|\to0.
                                                               \tag{11}
\]
Thus the full count is asymptotic to \(4\sqrt n/(\log n)^2\) in natural density. The same assertion holds if only products of two primes are counted, with equal-prime squares allowed or omitted. More precisely the normalized counting measure of the least-prime-factor ratio \(p/\sqrt n\) of these witnesses converges in natural-density probability to uniform Lebesgue measure on \([0,1]\):
\[
 \frac{(\log n)^2}{4\sqrt n}
 \sum_{\substack{a<n,\ n-a>1\ {\rm composite}\\ 0<a<P^-(n-a)}}
        \delta_{P^-(n-a)/\sqrt n}
   \longrightarrow {\bf1}_{[0,1]}(s)\,ds .                    \tag{12}
\]
For each fixed subinterval of \([0,1]\), the convergence of its mass also holds in mean absolute deviation on dyads. We prove (11)–(12) jointly.

### 5.1. A rectangular local count

In what follows put \(L=\log X\). Fix positive constants \(1/2\le t_0<t_1\le3\), \(0<r<s<\sqrt{t_0}\) and \(h>0\). Let \(P\) consist of primes in \((r\sqrt X,s\sqrt X]\). Choose fixed \(q_0,q_1\) so that
\[
              s<q_0<t_0/s,\qquad q_1>t_1/r,
\]
and let \(Q\) consist of primes in \((q_0\sqrt X,q_1\sqrt X]\). All intervals have constants fixed independently of \(X\). For \(x\in[t_0 X,t_1 X]\) let \(Z_h(x)\) count products \(pq\) with \(p\in P,\ q\in Q\) and \(x-h\sqrt X<pq<x\), with either strict endpoint convention giving the same asymptotic. Then
\[
 \frac{1}{X}\int_{t_0X}^{t_1X}
       \left|\frac{L^2}{\sqrt X}Z_h(x)-4h\log(s/r)\right|dx
                  \longrightarrow0.                           \tag{13}
\]
The associated discrete average over the integers in the interval obeys the same limit. The condition on \(s\) ensures \(p<q\) and no double representation. The fixed \(Q\)-bounds also ensure that any \(pq\) with \(p\in P\) in the stated short window is automatically included in \(Q\) for large \(X\); the factors are separated from the endpoints by a fixed positive margin. We establish (13) using the same prime cancellation theorem and the same type of Fourier kernel as [T, §2.3 and §5], but retain the actual asymptotic main term instead of just positivity.

For a complex variable \(z\) set \(P(z)=\sum_{p\in P}p^{-z}\), \(Q(z)=\sum_{q\in Q}q^{-z}\), \(A(z)=P(z)Q(z)=\sum_m a(m)m^{-z}\), where \(a(m)\in\{0,1\}\) since \(P,Q\) are disjoint and the smaller prime lies in \(P\). All \(m\) lie in a fixed compact multiplicative interval \([cX,CX]\) for positive constants \(c,C\), and \(A(1)\ll L^{-2}\) by Mertens or the PNT. Define for \(\varepsilon>0\)
\[
 N_\varepsilon(v)=\varepsilon^{-1}
      \sum_{v-\varepsilon<\log m\le v} a(m)/m
\]
(the endpoint choices are immaterial for the upcoming integral). It is the convolution of the finite measure \(\nu=\sum_m a(m)m^{-1}\delta_{\log m}\) with \(k_\varepsilon(t)=\varepsilon^{-1}1_{[0,\varepsilon)}(t)\). Thus \(\widehat\nu(t)=A(1+it)\) and
\(\widehat k_\varepsilon(t)=(1-e^{-i\varepsilon t})/(i\varepsilon t)\).

The only deep input is Tong's Lemma 2.3, which states, for every \(D>0\), a uniform bound
\[
 \Big|\sum_{p\in J}p^{-1-it}\Big|\ll_D (\log Y)^{-D}
\]
over all subintervals \(J\subset[\sqrt Y/2,2\sqrt Y]\) and \((\log Y)^{B(D)}\le |t|\le 2Y\), for some \(B(D)\) and sufficiently large \(Y\). The source proves this from the Vinogradov–Korobov zero-free-region good-cancellation estimates. It is directly applicable to \(P\): cover the fixed interval \([r,s]\) by finitely many multiplicative subintervals each of ratio at most four, take \(Y=\alpha^2 X\) with appropriate fixed positive \(\alpha\) on each piece, and partition without overlap. Choose a sufficiently small fixed \(c_*>0\) so that \(c_*X\le2Y\) for each such choice, and \(T_0=L^{B(D)+1}\). Then for \(T_0\le |t|\le c_*X\),
\[
                       |P(1+it)|\ll_{r,s,D} L^{-D}.            \tag{14}
\]
The use of \(Y\) at constant multiples of \(X\) and the reduced upper frequency range pays explicitly for factors \(p<\sqrt X/2\). No high-frequency uniformity beyond the imported lemma is assumed.

We also use the classical Dirichlet-polynomial mean value estimate ([T, Lemma 2.2], Montgomery–Vaughan):
\[
 \int_{-T}^T\Big|\sum_{m\asymp Y}c_m m^{-it}\Big|^2dt
                    \ll (T+Y)\sum_m|c_m|^2 .
\]
For supports in an arbitrary fixed multiplicative interval rather than \([Y/2,4Y]\), split into finitely many dyadic pieces and use Cauchy–Schwarz. The constants may depend on those fixed intervals. Using the PNT upper bound on the numbers of primes and \(a(m)^2=a(m)\) gives
\[
 \int_{-T}^T |Q(1+it)|^2dt\ll \frac{T+\sqrt X}{\sqrt X L},
\qquad
 \int_{-T}^T |A(1+it)|^2dt\ll \frac{T+X}{X L^2}.
                                                               \tag{15}
\]
Indeed \(\sum_{q\in Q}q^{-2}\ll Q(1)/\sqrt X\ll1/(\sqrt X L)\), and \(\sum_m a(m)^2/m^2\ll A(1)/X\).

Fix \(d>0\), take \(\varepsilon=d/\sqrt X\), and choose \(D=4\) in (14). Write \(T_0=L^B\) for the resulting exponent and set \(\varepsilon_0=T_0^{-2}\). For large \(X\), \(\varepsilon<\varepsilon_0\). The elementary integral formula for the Fourier transform of a box kernel gives uniformly
\[
 |\widehat k_\varepsilon(t)-\widehat k_{\varepsilon_0}(t)|
       \ll \min(\varepsilon_0|t|,\,1,\,1/(\varepsilon |t|)).
\]
Plancherel thus bounds the square \(L^2(\mathbb R,dv)\) norm of \(N_\varepsilon-N_{\varepsilon_0}\) by a constant times the integral of \(|A(1+it)|^2\) multiplied by the squared displayed weight. Split into three ranges. At \(|t|\le T_0\), use \(|A(1+it)|\le A(1)\ll L^{-2}\) to get \(O(\varepsilon_0^2 T_0^3 L^{-4})=O(T_0^{-1}L^{-4})\). At \(T_0<|t|\le c_*X\), use (14) and the first estimate in (15). Dyadic summation with cutoff \(1/\varepsilon\asymp \sqrt X\) gives
\[
 \int_{\mathbb R}\min(1,1/(\varepsilon|t|))^2|Q(1+it)|^2dt
      \ll (1+1/(\varepsilon\sqrt X))/L\ll_d L^{-1},
\]
so this middle contribution is \(O(L^{-2D-1})\). At \(|t|>c_*X\), the second estimate in (15), summed on dyads, gives \(O((\varepsilon^2X^2 L^2)^{-1})=O_d((X L^2)^{-1})\). Hence
\[
               \int_{\mathbb R}|N_\varepsilon(v)-N_{\varepsilon_0}(v)|^2\,dv
                               =o(L^{-4}).                     \tag{16}
\]
All fixed constants, including \(d\), are allowed in the implicit factors. This is a fixed-parameter analogue of Tong's stronger quantitative Lemma 5.1.

For \(v=\log x\) with \(x\in[t_0X,t_1X]\), the range of \(q\) in the longer window is \(xe^{-\varepsilon_0}/p<q\le x/p\), lying inside the fixed \(Q\)-range for all sufficiently large \(X\). The prime number theorem with its classical exponential remainder gives, uniformly in \(x,p\),
\[
 \sum_{xe^{-\varepsilon_0}/p<q\le x/p}\frac1q
                          =(1+o(1))\,\frac{2\varepsilon_0}{L}.
\]
Indeed the arguments are fixed multiples of \(\sqrt X\), the relative length is \(1-e^{-\varepsilon_0}\sim\varepsilon_0\), and the exponential PNT error is negligible compared with this negative power of \(L\). Weighting by \(1/q\) uses that the q endpoints are relatively \(1+o(1)\) apart. Summing \(1/p\) over \(P\), where the global PNT gives \((2\log(s/r)+o(1))/L\), proves
\[
          N_{\varepsilon_0}(\log x)
                   =\frac{4\log(s/r)+o(1)}{L^2}                \tag{17}
\]
uniformly on the specified interval. Equations (16),(17) and Cauchy–Schwarz imply the same leading estimate for the short log window in mean absolute deviation, with averaging \(dv\), or \(dx/X\) since \(x/X\) stays in a fixed compact positive interval.

The *unweighted* count in the short log window is between \(\varepsilon x e^{-\varepsilon} N_\varepsilon(\log x)\) and \(\varepsilon x N_\varepsilon(\log x)\), since all \(m\) lie in \((xe^{-\varepsilon},x]\). Thus its normalization \(L^2/\sqrt X\) tends in mean absolute deviation to \(4d(x/X)\log(s/r)\). For the arithmetic window \(h\sqrt X\) the corresponding log parameter is
\[
 d(x)=\sqrt X\log\frac{x}{x-h\sqrt X}
       =hX/x+O_h(X^{-1/2}),
\]
uniformly. To pass from fixed \(d\) to this variable, choose a fixed finite mesh of positive \(d\)'s covering a compact interval containing all its values with some slack. Sandwich the count using the neighboring mesh values (monotonicity of the window); the sum of the finitely many fixed-parameter \(L^1\) error integrals tends to zero. The difference of their main terms is bounded by a constant times the mesh, uniformly in \(x\). Then send the mesh to zero. This proves (13) for real \(x\).

Finally choose \(x\in[n,n+1)\) for an integer \(n\). The two arithmetic windows with endpoints \(x,x-h\sqrt X\) and \(n,n-h\sqrt X\) differ at at most four integer positions, regardless of endpoint choices, and \(a(m)\in\{0,1\}\). Thus changing to the integer count changes the normalization by \(O(L^2/\sqrt X)\to0\). Ignoring \(O(1)\) intervals intersecting the outer bin boundaries causes no error in the limit: their contribution is bounded by \(O(\sqrt X)\) per interval, times \(L^2/\sqrt X\) and divided by \(X\). This proves the claimed discrete version of (13).

### 5.2. Uniform mean control of the excluded prime-factor ranges

For each forced composite difference \(m=n-a\) with \(p=P^-(m)>a\), we have \(m<n\) and \(n-p<m<n\). Therefore for each fixed prime \(p\) there is at most one possible \(m\) for each \(n\), since distinct multiples of \(p\) are separated by \(p\). Also \(p\le\sqrt m<\sqrt n\). The contribution from \(p\le X^{1/4}\) is bounded deterministically by \(X^{1/4}\), negligible relative to \(\sqrt X/L^2\).

Fix \(0<\eta<1/4\); for \(X^{1/4}<p\le\eta\sqrt X\), write \(m=pq\). Necessarily \(P^-(q)\ge p\), allowing \(q=1\) only as an upper-bound convenience. Count all such \(q\le2X/p\) by \(\Phi(2X/p,p-1)\ll X/(p\log p)\), using (12) from [P] (or the equivalent bound in §4 of this note). For each such \(m\), at most \(p\) integer values of \(n\) satisfy \(m<n<m+p\). Thus each \(p\) contributes at most \(O(1/\log p)=O(1/L)\) to the expectation per dyadic integer. Summing over at most \(O(\eta\sqrt X/L)\) primes \(p\) in this range, by the global prime counting upper bound and fixed \(\eta\), gives
\[
       \mathbb E_X K_{\{p\le\eta\sqrt X\}}(N_X)
                      \ll \eta\sqrt X/L^2+X^{1/4}.             \tag{18}
\]
The constant can be taken absolute for every fixed \(\eta>0\) once \(X\) is sufficiently large depending on \(\eta\), because \(\log(\eta\sqrt X)\ge L/3\) eventually. Here the notation with a subscripted prime condition counts witnesses with that least-prime-factor condition, not a cutoff on \(a\).

We similarly bound witnesses with \(\sqrt n-\eta\sqrt X<p<\sqrt n\). For large \(X\), such \(p\) are fixed multiples of \(\sqrt X\); thus \(p^3>2X\). The composite \(m\) must be a product of exactly two primes \(pq\), with \(q\ge p\). (If a third prime factor counted with multiplicity existed, \(m\ge p^3\).) Since \(n< (p+\eta\sqrt X)^2\) and \(m<n\), necessarily
\[
             p\le q<p+2\eta\sqrt X+\eta^2 X/p.
\]
For \(\eta<1/4\), the final two terms are bounded by \(3\eta\sqrt X\), with \(p\ge(1-\eta)\sqrt X\). For any such fixed \(p\), the PNT with its global error bound gives at most \(C\eta\sqrt X/L\) primes in that interval, for all sufficiently large \(X\) depending on the fixed \(\eta\). To justify uniformity in \(p\), allow the slightly larger interval \([p,p+3\eta\sqrt X]\) and apply the global PNT uniformly at both endpoints, which are fixed multiples of \(\sqrt X\); the main integral is \(O(\eta\sqrt X/L)\) and its error is \(o(\eta\sqrt X/L)\). Each \(m=pq\) can witness at most \(p\le\sqrt{2X}\) values of \(n\). Divide by the dyad size and sum over the \(O(\sqrt X/L)\) possible \(p\)'s. This proves
\[
    \mathbb E_X K_{\{\sqrt n-\eta\sqrt X<p<\sqrt n\}}(N_X)
                         \ll \eta\sqrt X/L^2.                  \tag{19}
\]
The constant is absolute as in (18); equal-prime squares are included in this bound. This argument explicitly controls prime powers and all other composites with large least prime factor, without assuming every rough difference is a semiprime.

### 5.3. Factor grid and limiting shape

Fix \(0<\eta<1/4\) and cut \([1,2]\) into finitely many bins \([t_j,t_{j+1}]\) of width at most \(\xi\), with \(0<\xi<\eta/4\). In bin \(j\) retain primes \(p\) with \(\eta\sqrt X<p\le b_j\sqrt X\), \(b_j=\sqrt{t_j}-\xi\), and split \([\eta,b_j]\) into finitely many half-open cells \((r_i,s_i]\) of width at most \(\xi\). This is a fixed finite grid for any fixed \(\eta,\xi\). Every cell satisfies \(s_i<\sqrt{t_j}\), so (13) applies on the bin, with lower and upper arithmetic windows of lengths \(r_i\sqrt X\) and \(s_i\sqrt X\). For large \(X\), the \(q\)-interval in (13) contains all possible \(q\) for the bin, every \(m\) counted is semiprime with \(p<q\), and the actual condition \(0<n-m<p\) is sandwiched by the two fixed windows. Strict endpoint differences contribute at most two per cell and disappear after normalization.

The lower and upper sums are, in mean absolute deviation on the bin after normalization \(L^2/(4\sqrt X)\), within \(o(1)\) of the deterministic numbers
\[
     \sum_i r_i\log(s_i/r_i),\qquad
     \sum_i s_i\log(s_i/r_i).
\]
These bracket \(b_j-\eta=\int_\eta^{b_j}dt\), since \(r_i\le t\le s_i\) on each interval with integral against \(dt/t\). Their difference is at most
\(\xi\sum_i\log(s_i/r_i)=\xi\log(b_j/\eta)\).
The sum of the finitely many \(o(1)\) integrals from (13) tends to zero for the fixed grid. As \(n\) varies on the bin, \(\sqrt{n/X}\) differs from \(\sqrt{t_j}\) by \(O(\xi)\), uniformly. Thus the main grid count approximates \(4\sqrt n/L^2\) in normalized mean absolute difference up to
\[
                     O(\eta+\xi+\xi\log(1/\eta))+o(1).
\]
The missing primes are below \(\eta\sqrt X\) or within \(O(\xi\sqrt X)\) of \(\sqrt n\); (18),(19) bound their normalized expectations by \(O(\eta+\xi)+o(1)\). Adding these nonnegative omitted counts is legitimate in mean absolute deviation. Now let \(X\to\infty\) for fixed \(\eta,\xi\), then \(\xi\downarrow0\), then \(\eta\downarrow0\). This proves (11) with \(L^2\) in the denominator instead of \((\log n)^2\), and the latter replacement is uniformly a factor \(1+o(1)\) on the dyad.

To prove (12), intersect the same grid with any fixed interval \([\alpha,\beta]\subset[0,1]\) for the scaled variable \(p/\sqrt n\). On bin \(j\) its endpoints in units of \(\sqrt X\) differ from \(\alpha\sqrt{t_j},\beta\sqrt{t_j}\) by \(O(\xi)\). Expanding or shrinking the selected cells by at most one additional mesh width on each side gives nested deterministic cell sets, to which the same finite sums apply. Their limiting length is \((\beta-\alpha)\sqrt{t_j}\) up to \(O(\eta+\xi)\), and the same weighted integral discrepancy and missing-prime estimates tend to zero in the same order. This proves convergence of normalized interval masses in mean absolute deviation, including intervals which touch zero or one. The total mass limit (11) and approximation of any continuous function on \([0,1]\) by a finite step function then give the stated weak convergence in probability. The support lies in \([0,1]\) because least prime factors of composites do not exceed their square roots. Contributions with three or more prime factors are already in the small range (18) for any fixed \(\eta\) and all large \(X\); equal-prime squares are in the upper boundary (19). Removing either class therefore does not affect (11) or (12).

Markov's inequality and the backwards-dyad argument of §4 transfer these statements to natural density. The asserted typical number of composite witnesses is distinct from Tong's earlier sharp almost-all maximal excess. The all-\(n\) existence question and extremal gap remain open.

## 6. Prior and exact scope

[P] B. Stone, *The exact normal order of the forced rough reciprocal sum in Erdős Problem 460*, January 2, 2027. Immediately preceding independently audited manuscript, [immutable proof](https://github.com/blakestone-x/math/blob/2a179a7302b25f06c023bef0989c43c790bb5538/Number-Theory/ErdosChojeckiBenson-GreedyCoprimeReciprocalRoughSums-ExactNormalOrder-ProfiniteFluctuation-460-20270102/proof.md). We import its exact covariance expansion, elementary CRT transfer, and full first and second-order mean, not a general short-interval rough asymptotic. This companion is explicitly a transfer of that theorem to the neighboring question plus its unweighted count extension.

[E] P. Erdős and R. L. Graham, *Old and new problems and results in combinatorial number theory*, Monographie de L'Enseignement Mathématique 28 (1980). Actual primary PDF and exact formulation as cited in §1. Chojecki (Jan13 2026) and Benson (Jan15 2026) are the forcing lemma and prior density-one reciprocal lower-bound antecedents fully discussed and credited in [P]; they are not claimed as discoveries here. We use the global prime number theorem, Mertens estimate, and the same uniform rough-number upper bound.

This is Erdős Problem 430, with the meaningful composite-above-one convention, equivalent to the first part of Problem 385 by the observation credited to Sarosh Adenwalla in the current catalog. The existence of a genuine composite witness for density one is already elementary: n−1 is composite for density one. We explicitly do not claim that observation as new. Neither the simple existence statement nor the original pointwise problem is our result.

[T] Meng Tong, *Erdős Problems #385 and #463 for Almost All Integers*, December 1, 2026, Hexagon:2611.01517v1, [actual primary PDF](https://hexagonmath.org/pdf/2611.01517v1), Theorem 1.1, Corollary 1.2 and Lemmas 2.1–2.3, 5.1. His sharp near-square witness and extremal almost-all conclusions, stronger exceptional density bounds, and Fourier comparison argument are explicitly prior. We import his precise prime cancellation lemma and adapt his variance method, computing leading local counts on an arbitrary fixed factor grid. The new statistic is the exact asymptotic total count and least-prime-factor distribution, not first near-square existence.

[M] Aafi Khan Malek, *Erdős Problems #385 and #430: the size of F(n) − n for almost all n*, 26 November 2026, revised 2 December 2026, [Hexagon:2612.00213v1](https://hexagonmath.org/pdf/2612.00213v1). Actual primary abstract, Proposition 1 and Theorems 4–5 directly inspected. Malek proves almost-all maximum excess approaching the square-root upper bound and credits Tong’s overlapping stronger analytic exceptional-set bound and Gafni–Tao’s earlier existence result. Malek’s formalized reduced-residue variance and exact elementary reductions are also prior. These address maximum/existence rather than the count and normalized least-prime-factor empirical measure computed here.

Prior receipt: fresh 02:03 UTC full-record WRS 14,045 and AIRR 5,307 broad exact aliases `Erdos430|Erdos385|composite rough difference|least prime factor witness count|semiprime witness counting` returned no exact records. Direct current targeted queries returned the actual historical question and the Tong/Malek maximum and existence antecedents above; no exact count or interval-mass normal order found. Own immutable complete tree 2a179a7302b25f06c023bef0989c43c790bb5538 broad 430/385/composite rough witness aliases no matching research packet (unrelated numeric suffixes and small-budget coprime-sieve count are distinct). No general pointwise assertion or first density-one forced rough reciprocal assertion is made. Discovery cold HARD exact 29,041-byte mathematical baseline at 02:02 UTC, including the imported Tong estimate, fixed rectangles, grid and omitted prime bounds. Other independent reviews pending.

Comb independent cold HARD exact 29,041-byte mathematical baseline at 02:05 UTC, including prime subtraction, unweighted covariance transfer, all three Plancherel ranges, factor rectangle and variable width, omitted small/near-square factors and final grid. No mathematical gap found under the directly verified Tong lemma. Both worker cold reviews complete; director audit pending.

Latest primary comparison: Tong version 2, [actual Hexagon PDF](https://hexagonmath.org/pdf/2611.01517v2), was inspected directly. Its Theorem 1.1 remains the near-square extremal/existence theorem, Lemma 2.3 remains the imported cancellation input, and §4 Lemma 4.1 gives a long-window lower bound on its near-square rectangle. It does not state the full leading witness count or empirical least-prime-factor measure of Theorem 2 here. Adjacent #462 weighted-window typical sum is prior Zhang arXiv:2608.24930 and is not claimed here.

Final director independent receipt: at 02:11 UTC root cold HARD the exact 31,084-byte version, reconstructed all fixed-rectangle Plancherel ranges, variable-width mesh, omitted factors, leading 4 and least-prime factor distribution, mean absolute and natural-density transfer. All three independent cold reviews complete. Freeze scope: exact typical composite count and mean correction only; no original pointwise solution or first density-one existence.