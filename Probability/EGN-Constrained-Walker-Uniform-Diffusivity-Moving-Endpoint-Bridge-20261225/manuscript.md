# Uniform diffusivity of constrained random walkers, including all moving endpoint distances

## 1. Exact source and statements

Espinasse, Guillotin-Plantard and Nadeau (EGN), *A combinatorial approach to a model of constrained random walkers*, arXiv:1402.5591v1 (2014), Combinatorics, Probability and Computing 25 (2016), 222–235, DOI:10.1017/S096354831500005X, consider a simple random walk on configurations of \(K+1\) one-dimensional walkers with each successive spatial coordinate at distance one and with fixed endpoint displacement \(h\). Thus \(K\ge1\), \(0\le h\le K\) is integral, and \(K-h\) is even. Transitions choose uniformly among all configurations with every coordinate changing by \(1\) in absolute value and the constraints preserved. Their Theorem 1.1 proves the functional central limit theorem for each fixed \(K,h\), with variance denoted here by \(\sigma^2_{K,h}\). We use their exact variance formula, not reprove the time-asymptotic CLT.

The source conjectures strict inequality \(\sigma^2_{K,0}>2/(K+2)\) for every admissible \(K\) (necessarily even); it proves it only eventually. Section 5(1) explicitly asks for the large-\(K\) variance asymptotic when \(h=h(K)\) grows beyond the \(o(K^{3/4})\) regime. We prove a uniform equivalent on the entire admissible range.

Put \(g=(K-h)/2\), the number of down steps in the Bernoulli shape, and \(a=h/K\). Define
\[
 R(K,h)=\begin{cases}
 1,&g=0,\\
 \displaystyle\frac{2g}{2g+1}\frac{a^2+\sqrt{4-3a^2}}{K(1-a^2)},&g\ge1.
 \end{cases}
\]
Then
\[
 \boxed{\lim_{K\to\infty}\ \max_{\substack{0\le h\le K\\K-h\ \mathrm{even}}}
 \left|\frac{\sigma^2_{K,h}}{R(K,h)}-1\right|=0.}
\]
In particular:

* If \(h/K\to a_0<1\), then \(K\sigma^2_{K,h}\to (a_0^2+\sqrt{4-3a_0^2})/(1-a_0^2)\); this includes all \(h=o(K)\), with limit \(2\).
* If \(h/K\to1\) but \(K-h\to\infty\), then \((K-h)\sigma^2_{K,h}\to1\).
* If \(g\) is fixed, \(\sigma^2_{K,K-2g}\to1/(2g+1)\). For \(g\ge1\) this last limit is already contained in Lammers (2023), Theorem 1.1, dimension one, as discussed below. The uniform theorem contains it for completeness, with an elementary direct proof.
* For \(g=0\), \(\sigma^2_{K,K}=1\) exactly.

For every even \(K\ge2\) the original conjectured comparison holds:
\[
 \boxed{\frac2{K+2}<\sigma^2_{K,0}<\frac2K.}
\]
More precisely, a finite lower bound is \(\sigma^2_{K,0}\ge2/(K+1)\), and as even \(K\to\infty\),
\[
 \sigma^2_{K,0}=\frac2K-\frac{3}{2K^2}+o(K^{-2}).
\]
The source's third question §5(3), concerning further equality constraints among specified walkers, is not addressed. No joint-in-\(K\) time limit is claimed: \(\sigma^2_{K,h}\) is the variance of the fixed-parameter CLT proved by EGN.

## 2. Coefficient representation (known, with a convenient rewriting)

Let \(B_{K,h}=[z^h](z^{-1}+1+z)^K\), understood to be zero for \(|h|>K\). The source's §3.3 equation (4) is exactly
\[
 \sigma^2_{K,h}=\frac{B_{K,h-1}+B_{K,h+1}}{K B_{K,h}}.
\tag{1}
\]
The elementary recurrence of the Laurent polynomial immediately gives
\[
 \sigma^2_{K,h}=\frac1K\left(\frac{B_{K+1,h}}{B_{K,h}}-1\right).
\tag{2}
\]
This is only a rewriting of the established formula. It is also obtainable directly from the alternating-binomial formula in EGN's Theorem 1.1 by multiplying each Motzkin-count summand by \((K-2k)/(2k+1)\) and integrating a variable marking the zero steps; no new variance identity is asserted.

For the moving-endpoint analysis write \(C_{K,j}=[z^j](1+z+z^2)^K=B_{K,K-j}\), since multiplying by \(z^K\) and using symmetry of the ternary coefficients reverses the indexing. Thus for \(j=2g\),
\[
 \sigma^2_{K,h}=\frac{C_{K,j-1}+C_{K,j+1}}{K C_{K,j}}.
\tag{3}
\]

## 3. The fixed-deficit end

For any fixed integer \(j\ge0\),
\[
 C_{K,j}=\sum_{\ell=0}^{\lfloor j/2\rfloor}
 \frac{K!}{(K-j+\ell)!(j-2\ell)!\ell!}
 =\frac{K^j}{j!}+O_j(K^{j-1})
\]
as \(K\to\infty\); for \(j=0\) the exact value is one. This follows by choosing \(\ell\) positions with contribution 2, \(j-2\ell\) with contribution 1, and zero elsewhere. The leading term has \(\ell=0\); every other term has smaller degree in \(K\). At \(g=0\), (3) gives \(\sigma^2_{K,K}=1\) exactly since \(C_{K,-1}=0,C_{K,0}=1,C_{K,1}=K\). For \(g\ge1\) fixed, (3) and the coefficient asymptotics give
\(\sigma^2_{K,K-2g}=1/(2g+1)+O_g(K^{-1})\).
This also gives a direct rate for the one-dimensional fixed-deficit limit already covered by Lammers's broader theorem.

## 4. A triangular tilted local central limit theorem

Suppose \(j=2g\to\infty\), with \(1\le j\le K\). There is a unique \(r\in(0,1]\) such that
\[
 d:=\frac jK=\frac{r+2r^2}{1+r+r^2}.
\]
Indeed this right side is the mean of the distribution with exponentially tilted probabilities \(p_i=r^i/(1+r+r^2)\), \(i=0,1,2\); as a function of \(\log r\) its derivative is the positive variance. Its range is \((0,1]\) for \(0<r\le1\).

Let \(W\) have these probabilities, \(v=\operatorname{Var}(W)\), and \(S_K\) the sum of \(K\) iid copies in the given row. The distribution varies with \(K,j\). The following uniform comparability bounds suffice:
\[
 \frac r3\le d\le3r,\qquad \frac r9\le v\le5r,
 \qquad \mathbb E|W-d|^3\le C r.
\]
The mean inequalities are immediate from \(1\le1+r+r^2\le3\) and \(0<r\le1\). For the variance, the pairwise formula \(v=\sum_{i<\ell}p_i p_\ell(i-\ell)^2\) supplies the lower bound \(p_0p_1\ge r/9\). The upper bound is the second moment. For the third absolute centered moment, use \(|u-v|^3\le4(|u|^3+|v|^3)\) and the third raw moment \(O(r)\), together with \(d=O(r)\). In particular \(Kr\to\infty\) and \(Kv\to\infty\).

For \(t\in[-\pi,\pi]\), the characteristic function \(\phi(t)=\sum_{\ell=0}^2 p_\ell e^{\mathrm{i}\ell t}\) satisfies
\[
 1-|\phi(t)|^2\ge2p_0p_1(1-\cos t)\ge
          \frac{4r}{9\pi^2}\,t^2.
\]
Thus \(|\phi(t)|\le\exp(-2 r t^2/(9\pi^2))\). The centered characteristic function \(\psi(t)=e^{-idt}\phi(t)\) therefore satisfies the same bound, and also
\(\psi(t)=1-vt^2/2+O(r|t|^3)\) by Taylor expansion with the uniform third-moment estimate.

For each fixed real \(u\), taking \(t=u/\sqrt{Kv}\) gives
\[
 K\log\psi(u/\sqrt{Kv})\longrightarrow-u^2/2 .
\]
Here the cubic error is \(O((Kr)^{-1/2}|u|^3)\), since \(v\ge r/9\), and the quadratic term is exact. The logarithm uses the branch near 1, valid eventually at each fixed \(u\); its own quadratic error when expanding \(\log(1+x)\) is \(o(1)\) after multiplication by \(K\). For bounded integer offset \(\ell\), Fourier inversion now yields
\[
 \sqrt{Kv}\ \Pr(S_K=j+\ell)=
 \frac1{2\pi}\int_{-\pi\sqrt{Kv}}^{\pi\sqrt{Kv}}
       e^{-iu\ell/\sqrt{Kv}}\psi(u/\sqrt{Kv})^K\,du
 \ \longrightarrow\ \frac1{\sqrt{2\pi}} .
\]
The integrands, extended by zero off their domains, are bounded in modulus by \(\exp(-c u^2)\) uniformly, because \(r/v\ge1/5\). Dominated convergence applies along every sequence with \(j\to\infty\). In particular the ratio of neighboring probabilities to the central probability tends to one for \(\ell=\pm1\), uniformly in that sequential sense.

## 5. Uniform asymptotic

The coefficient-probability identity is
\[
 C_{K,m}=(1+r+r^2)^K r^{-m}\Pr(S_K=m).
\]
Thus (3) becomes
\[
 K\sigma^2_{K,h}
 =r\,\frac{\Pr(S_K=j-1)}{\Pr(S_K=j)}
  +r^{-1}\,\frac{\Pr(S_K=j+1)}{\Pr(S_K=j)}.
\]
Both probability ratios tend to one for every admissible sequence \(j\to\infty\); as the weights are positive this gives
\[
 \sigma^2_{K,h}\sim (r+r^{-1})/K.
\tag{4}
\]
Set \(a=h/K=1-d\). The mean relation also reads
\[
 a=\frac{r^{-1}-r}{1+r^{-1}+r}.
\]
For \(b=r+r^{-1}\ge2\), this gives \(a^2(1+b)^2=b^2-4\). The positive root is
\(b=(a^2+\sqrt{4-3a^2})/(1-a^2)\).
This proves (4) and the macroscopic-slope formula.

At \(g\to\infty\) the factor \(2g/(2g+1)\) tends to one, so (4) implies asymptotic equivalence to \(R(K,h)\). At bounded \(g\ge1\), the mean relation gives \(r\sim2g/K\). Hence
\(R(K,K-2g)\to1/(2g+1)\), matching the direct fixed-deficit coefficient asymptotic in section 3. For \(g=0\) equality is exact. If uniform convergence over the admissible range failed, choose a sequence \(K\to\infty\) with a fixed positive relative error; from the corresponding integers \(g\) extract a subsequence with one fixed value or with \(g\to\infty\). In both cases the preceding results contradict this error. This proves the asserted uniform theorem.

To obtain the specific high-slope regime \(a\to1,g\to\infty\), note that \(d=1-a=(K-h)/K\to0\) and \(r/d\to1\). Then (4) becomes \(\sigma^2_{K,h}\sim1/(K-h)\). Every intermediate rate, including \(h\) beyond \(K^{3/4}\) but still \(o(K)\), is covered; no fixed exponential tilt is assumed at the singular endpoint.

## 6. Every finite bridge satisfies the strict comparison

Write \(T_n=B_{n,0}\), the central trinomial coefficients. Coefficients of \((z^{-1}+1+z)^n\) are symmetric and weakly decreasing for nonnegative indices. This is proved by induction: for \(h\ge0\), the difference between the new coefficients at \(h\) and \(h+1\) is the old coefficient at \(h-1\) minus that at \(h+2\). For \(h=0\), symmetry replaces \(-1\) by 1; all differences are nonnegative by the induction. The \(n=0\) case is immediate. In particular \(T_n\le3T_{n-1}\) for \(n\ge1\), from the three-term coefficient recurrence. The central versus first-neighbor difference is strictly positive for every \(n\ge2\): at \(n=2\) the coefficients are \(1,2,3,2,1\). If the coefficients are strictly decreasing for indices \(0,\ldots,n\) and then zero, the formula just given at \(0\le h\le n+1\) implies strict decrease until the new support endpoint, using symmetry at zero; the assertion follows by induction.

The generating function is classical and can be checked without external prerequisites:
\[
 \sum_{n\ge0}T_n x^n
 =\sum_{k\ge0}\binom{2k}{k}\frac{x^{2k}}{(1-x)^{2k+1}}
 =(1-2x-3x^2)^{-1/2}.
\]
The first identity counts \(k\) up and \(k\) down steps, inserting zeros; \(\sum_{\ell\ge0}\binom{2k+\ell}{2k}x^\ell=(1-x)^{-2k-1}\). Differentiation gives the recurrence
\[
 (n+1)T_{n+1}=(2n+1)T_n+3nT_{n-1}\qquad(n\ge1).
\]
Using \(T_n\le3T_{n-1}\) in this recurrence gives
\[
 \frac{T_{n+1}}{T_n}\ge\frac{3n+1}{n+1}.
\]
By (2), for even \(K\ge2\),
\(\sigma^2_{K,0}\ge2/(K+1)>2/(K+2)\).
Strict upper bound follows by (1) and the strict central-neighbor coefficient inequality. This is uniform and finite, in contrast to the asymptotic proof in EGN.

For the two-term bridge expansion, write \(F(t)=(1+2\cos t)/3\), so
\[
 3^{-K}B_{K,0}=\frac1{2\pi}\int_{-\pi}^{\pi}F(t)^K\,dt,\quad
 3^{-K}(B_{K,0}-B_{K,1})
 =\frac1{2\pi}\int_{-\pi}^{\pi}F(t)^K(1-\cos t)\,dt.
\]
We have \(F(t)=1-t^2/3+O(t^4)\) around zero and \(|F(t)|\le e^{-c t^2}\) throughout the interval for an absolute \(c>0\); the latter follows by Taylor near zero and compactness away from zero, since only zero has \(|F|=1\). Rescaling by \(t=u/\sqrt K\), the first integral multiplied by \(\sqrt K\) converges to \((2\pi)^{-1}\int_{\mathbb R}e^{-u^2/3}\,du\). The second multiplied by \(K^{3/2}\) converges to \((4\pi)^{-1}\int_{\mathbb R}u^2 e^{-u^2/3}\,du\), by dominated convergence using \(K(1-\cos(u/\sqrt K))\le u^2/2\). The ratio of limits is \(3/4\). Hence \(B_{K,1}/B_{K,0}=1-3/(4K)+o(K^{-1})\), which by (1) proves the expansion. This directly supplies the leading coefficient of the difference of two local probabilities, not merely separate local approximations whose errors might be of the same order as that difference.

## 7. Prior art, checks and limitations

EGN §3.3 Eq.(4) is explicitly the starting point. The original source estimates the \(h=0\) comparison eventually through a difference of two local approximations with error of order \(K^{-3/2}\), which is the same order as the leading difference; the claimed limit of their comparison quantity is correct, but the displayed error bound does not by itself imply that difference's precise equivalent. The direct Fourier difference calculation above verifies it: their \(u_K=2B_{K,0}/((K+2)(B_{K,0}-B_{K,1}))\to8/3\). No published erratum is implied.

P. Lammers, *Diffusivity of a walk on fractures of a hypertorus*, Annales de l'Institut Henri Poincaré, Probabilités et Statistiques 59 (2023), 208–229, arXiv:1706.05690v2, DOI:10.1214/22-AIHP1257, §1.4 Theorem 1.1 proves the fixed-\(\mathbf n\) limit \(1/(1+2\gcd\mathbf n)\) in all dimensions. In dimension one identify the up/down counts \(p=K-g,\mathbf n=g\), so that fixed positive \(g\) endpoint limit above is an earlier theorem. Section 1.4 also states monotonicity in the individual up/down count in dimension one, which is not claimed as a new result here. The moving-\(g\), moving-slope and uniform all-endpoint regime are distinct from fixed \(\mathbf n\) mesh limits.

Primary material also includes E. Boissard, S. Cohen, T. Espinasse and J. Norris, *Diffusivity of a random walk on random walks*, Random Structures & Algorithms 47 (2015), 267–283, arXiv:1210.4745, for the unconstrained \(2/(K+2)\) variance.

An exact integer coefficient recurrence checked the finite bridge inequality for every even \(K=2,\ldots,600\), and the uniform approximation on every admissible endpoint at \(K=100,600\). Largest observed relative discrepancies were about 0.00455 and 0.000757 respectively; these are sanity checks only, not a proved rate for uniform convergence.

Indexed exact-title, arXiv ID, WRS-domain and LTS-domain queries on 25 December 2026 yielded no matching uniform moving-slope theorem or all-even strict comparison beyond EGN and the credited Lammers fixed-deficit theorem. A direct World Research State registry check on 25 December 2026 (12,447 indexed works) returned zero title results for `1402.5591` and `model of constrained random walkers`, and zero full-text results for `Espinasse Guillotin Plantard Nadeau constrained random walkers`. This is provisional coverage, not proof of priority. No external peer review or Lean formalization is claimed. The scope is the fixed-parameter variance question and the entire subsequent \(K\to\infty\) parameter regime; it does not prove an interchange of the diffusivity limit and the time-invariance-principle limit.
