# From Hartley entropy to fractional Rényi entropy for permutation order: exact \(q\log n\) crossover

Blake Stone — January 1, 2027

## Abstract

The classical Erdős–Turán theorem counts distinct possible orders of permutations of \(n\) objects and gives the leading Hartley entropy \(2\pi\sqrt{n/\log n}/\sqrt6\). The recent analysis of fixed positive Rényi parameters has very different scales. We give the exact transition as \(q=q_n\ge0\) tends to zero with \(q_n\log n\to c\in[0,\infty)\):
\[
 H_{q_n}(\operatorname{ord}\pi_n)
   \sim 2\sqrt{2\,J(c)}\sqrt{n/\log n},
 \qquad
 J(c)=\int_0^\infty \log(1+e^{-c/2-x})\,dx
      =-\operatorname{Li}_2(-e^{-c/2}).
\]
This includes as a special case, rather than a novelty claim, the Erdős–Turán constant at \(c=0\). In this transition region the leading order information comes from prime cycles with primes above \(\sqrt n\), whose presence uniquely witnesses their prime factor. We bound the actual order probabilities by the exact cycle factorial moments, establish the prime-product free energy uniformly on the stated window, and match it with an independent Bernoulli prime-selection saddle completed by one residual cycle. The result is uniform when \(q_n\log n\) stays in any compact subset of \([0,\infty)\), and the proof uses only the prime number theorem and elementary exact cycle counting.

## 1. Statement and source

Let \(\pi_n\) be uniform in \(S_n\), and \(O_n=\operatorname{ord}(\pi_n)\), its permutation order (least common multiple of cycle lengths). Denote \(p_n(m)=\Pr(O_n=m)\). For \(0<q<1\) define
\[
 P_q(n)=\sum_{m:p_n(m)>0}p_n(m)^q,\qquad
 H_q(O_n)=\frac{\log P_q(n)}{1-q}.
 \tag{1}
\]
For \(q=0\) define \(P_0(n)=|\{m:p_n(m)>0\}|\) and \(H_0(O_n)=\log P_0(n)\); this is the Hartley entropy. We work with natural logarithms. Restricting the sum to attained orders is particularly useful at \(q=0\).

Pál Erdős and Pál Turán, *On some problems of a statistical group-theory. IV*, Acta Math. Acad. Sci. Hungar. 19 (1968), 413–435, actual Theorem I, Eq. (1.3), printed p.413, determines the number \(W(n)\) of possible order values, giving
\[
 \log W(n)\sim\frac{2\pi}{\sqrt6}\sqrt{\frac n{\log n}}.
 \tag{2}
\]
Their Lemma I, p.417, analyzes the generating product over distinct primes. We credit both as prior. Adrian Beker's recent entropy paper arXiv:2605.15063v1 (May 2026) concerns the full range \(1\le q\le\infty\); our preceding fixed-parameter companion determines the leading asymptotic for each fixed \(0<q<1\). Neither fixed-parameter assertion is a uniform assertion as \(q\to0\).

Define, for \(c\ge0\),
\[
 J(c)=\int_0^\infty\log(1+e^{-c/2-x})\,dx,\quad
 A(c)=2\sqrt{2J(c)},\quad
 s_n=\sqrt{n/\log n}.
 \tag{3}
\]
The integral is finite, positive, continuous and strictly decreasing in \(c\). It equals the stated dilogarithm by the usual power-series expansion (extended to \(c=0\) by dominated convergence). In particular \(J(0)=\pi^2/12\), so \(A(0)=2\pi/\sqrt6\).

**Theorem 1.** For every sequence \(q=q_n\ge0\) with \(q_n\log n\to c\in[0,\infty)\), one has
\[
 \boxed{\displaystyle \log P_{q_n}(n)\sim A(c)s_n,\qquad
                          H_{q_n}(O_n)\sim A(c)s_n.}
 \tag{4}
\]
Here \(q_n<1\) automatically for large \(n\). More generally, if \(q_n\log n\) stays bounded, then
\[
       H_{q_n}(O_n)=\bigl[A(q_n\log n)+o(1)\bigr]s_n,
 \tag{5}
\]
uniformly on every compact range of \(q_n\log n\). In particular (4) permits \(q_n=0\) identically or along an arbitrary subsequence. If \(q_n\log n\to0\), the Hartley constant persists; for every positive \(c\), the constant is strictly smaller.

The \(q=0\) endpoint rederives (2); the new assertion is the full nonconstant entropy interpolation on the moving window. We do not claim a uniform expansion for unbounded \(q_n\log n\), nor a near-Shannon transition at \(q=1\).

## 2. Large prime profiles and the negligible small-prime entropy

Set \(a_n=\sqrt n\). For an attained order \(m\) write
\[
    S(m)=\{p>a_n:p\text{ prime and }p\mid m\}.
\]
Every such prime appears to exponent exactly one, since its square exceeds \(n\), and some actual permutation cycle length is divisible by it. Distinct primes greater than \(a_n\) cannot witness the same cycle, since their product exceeds \(n\). Thus for any realized profile their witnesses are distinct and
\[
                       \sum_{p\in S(m)}p\le n .
 \tag{6}
\]
The remaining prime-power profile of \(m\) (primes \(p\le\sqrt n\), with exponent zero permitted) has at most
\[
 N_{\rm small}(n)=
          \prod_{p\le\sqrt n}\left(1+\left\lfloor\frac{\log n}{\log p}\right\rfloor\right)
 \tag{7}
\]
possibilities, since any prime power in a permutation order is at most \(n\). We have
\[
      \log N_{\rm small}(n)=O(\sqrt n/\log n)=o(s_n).
 \tag{8}
\]
In fact for \(p\le n^{1/4}\) each logarithmic factor is at most \(O(\log\log n)\), and the number of these primes is \(O(n^{1/4}/\log n)\) by the prime counting estimate. For \(n^{1/4}<p\le\sqrt n\), each exponent bound is at most three, and the number of terms is \(O(\sqrt n/\log n)\). This proves (8). In particular it is not enough merely to count all integers below \(\sqrt n\) as possible prime factors; the prime counting bound and the split controlling exponents make the result negligible on the square-root entropy scale.

## 3. Prime-product asymptotic on the moving window

Fix \(B>0\), set \(Y=B\sqrt{n\log n}\), and suppose \(q_n\log n\to c<\infty\). We first establish
\[
 \sum_{\sqrt n<p\le n}\log(1+p^{-q_n}e^{-p/Y})
       \sim \frac{Y}{\log Y}J(c)
       \sim 2B J(c)s_n.
 \tag{9}
\]
More generally the same first asymptotic is obtained if the upper endpoint \(n\) is changed to \(n^\beta\) for any fixed \(1/2<\beta<1\).

On a compact interval \(b\le p/Y\le d\) with \(0<b<d<\infty\), one has \(\log p=\log Y+O_{b,d}(1)\), so \(p^{-q_n}\to e^{-c/2}\) uniformly, because \(\log Y/\log n\to1/2\). Both cutoffs contain that compact rescaled interval for all sufficiently large \(n\). The prime number theorem gives the Riemann-sum limit with normalization \(Y/\log Y\). For the small tail \(\sqrt n<p\le bY\), the summands are bounded by \(\log2\). For fixed \(b>0\) the prime counting upper bound gives at most \(C bY/\log Y\) primes there for large \(n\); the normalized small-tail contribution is \(O(b)\). For the large tail \(p\ge dY\), use \(\log(1+p^{-q_n}e^{-p/Y})\le e^{-p/Y}\) and split into unit bands \(jY\le p<(j+1)Y\). The crude prime counting upper bound \(C(j+1)Y/\log Y\) per band gives an exponentially summable normalized tail. Send \(b\downarrow0\) and \(d\uparrow\infty\). This proves the first estimate, and \(Y/\log Y\sim2B s_n\) gives the second. It applies also if \(q_n=0\).

For later use, with
\[
 a_p=p^{-q_n}e^{-p/Y},\qquad
 \lambda_p=a_p/(1+a_p),\qquad
 \mathcal P_n=\{p\text{ prime}:\sqrt n<p\le n^{3/4}\},
\]
the same rescaled-prime argument applied to \(x e^{-c/2-x}/(1+e^{-c/2-x})\) gives
\[
 \sum_{p\in\mathcal P_n}p\lambda_p
   \sim \frac{Y^2}{\log Y}
       \int_0^\infty \frac{x e^{-c/2-x}}{1+e^{-c/2-x}}\,dx
   =\frac{Y^2}{\log Y}J(c).
 \tag{10}
\]
The integral identity follows by integration by parts; the derivative of \(\log(1+e^{-c/2-x})\) is \(-e^{-c/2-x}/(1+e^{-c/2-x})\), and its product with \(x\) vanishes at zero and infinity. Also
\[
             \sum_{p\in\mathcal P_n}p^2\lambda_p
                         =O(Y^3/\log Y).
 \tag{11}
\]
For both weighted sums the compact convergence is as in (9); the small-tail bound has an additional bounded power of \(x\), and large tails are exponential since \(\lambda_p\le e^{-p/Y}\). This justifies the uniform estimates at the moving cutoffs.

## 4. Upper bound for positive and zero parameters

Suppose first \(q_n>0\), abbreviated \(q=q_n\). Introduce an auxiliary exponential length tilt \(t=(qY)^{-1}>0\). For an attained order \(m\), each prime of its profile \(S=S(m)\) must have a distinct witness cycle of length a multiple of that prime. Counting ordered disjoint cycles in the actual uniform permutation gives
\[
 p_n(m)\le
 \sum_{\substack{\ell_p\ge1,\ p\mid\ell_p\\\sum_{p\in S}\ell_p\le n}}
             \prod_{p\in S}\frac1{\ell_p}
 \le e^{tn}\prod_{p\in S}
               \left(\sum_{j\ge1}\frac{e^{-tpj}}{pj}\right).
 \tag{12}
\]
For the first bound, the expected number of ordered choices of distinct cycles of prescribed lengths \(\ell_p\) is exactly \(\prod_p1/\ell_p\) when their total length is at most \(n\), and zero otherwise. This follows by selecting ordered disjoint vertex sets, cyclic orderings, and an arbitrary remaining permutation, then dividing by \(n!\); it holds even when lengths coincide. The probability of a witness assignment is bounded by its expected count; sum over the lengths. For the second bound insert \(e^{t(n-\sum\ell_p)}\ge1\) on the feasible region and drop the constraint. This is the same elementary witness principle as in the preceding fixed-\(q\) manuscript, but here all high-prime blocks are singleton because of the cutoff \(\sqrt n\).

The quantity in parentheses is \(w_p=p^{-1}g(tp)\), where \(g(x)=-\log(1-e^{-x})\). For \(p>\sqrt n\),
\[
 tp\ge \frac{\sqrt n}{qY}
       =\frac1{q B\sqrt{\log n}}\longrightarrow\infty ,
\]
since \(q\log n\) remains bounded. Uniformly for these primes, \(g(tp)=e^{-tp}(1+o(1))\). More explicitly \(\log(g(v)/e^{-v})=O(e^{-v})\) for large \(v\), hence
\[
          w_p^q=p^{-q}e^{-p/Y}(1+o(1))
 \tag{13}
\]
uniformly, even if \(q\) tends to zero much faster than \(1/\log n\). This bound does not rely on a nonzero limiting \(c\).

Raise (12) to the \(q\)-power, sum over attained orders, overcount their small profiles by (7), and overcount large profiles by all subsets of primes in \((\sqrt n,n]\). Then
\[
              P_q(n)\le N_{\rm small}(n) e^{qtn}
                        \prod_{\sqrt n<p\le n}(1+w_p^q).
 \tag{14}
\]
Replacing \(w_p^q\) by \(a_p=p^{-q}e^{-p/Y}\) changes the sum of logarithms by \(o(s_n)\). Indeed (13) with a uniform relative error \(e_n\to0\) gives a logarithm difference bounded by \(C e_n a_p\), because \(\log(1+x)\) is Lipschitz. The sum of \(a_p\) over the range is \(O(Y/\log Y)=O(s_n)\) by the same tail splitting as (9). Also \(qtn=n/Y\) exactly. Thus (8)–(9) and (14) imply
\[
 \limsup_{n\to\infty}\frac{\log P_{q_n}(n)}{s_n}
            \le B^{-1}+2BJ(c).
 \tag{15}
\]

For indices \(n\) where \(q_n=0\), use (6) directly. There are at most \(N_{\rm small}\) possible small profiles per large profile, and each feasible large prime subset has total prime weight at most \(n\). Thus
\[
 P_0(n)\le N_{\rm small}\sum_{\substack{S\subseteq\{p:\sqrt n<p\le n\}\\
                                      \sum_{p\in S}p\le n}}1
        \le N_{\rm small} e^{n/Y}\prod_{\sqrt n<p\le n}(1+e^{-p/Y}).
 \tag{16}
\]
The second step is again the elementary exponential length tilt. Equations (8)–(9) give (15) at \(c=0\). Any sequence with infinitely many zero indices necessarily has \(c=0\); thus (15) holds for the original sequence with possible zero indices as well.

Minimizing the right side over \(B>0\) yields
\[
 B_0(c)=[2J(c)]^{-1/2},\qquad
 \inf_{B>0}\{B^{-1}+2BJ(c)\}=2\sqrt{2J(c)}=A(c).
 \tag{17}
\]

## 5. Matching lower saddle and exact residual cycle completion

Fix \(0<\delta<1/4\). Put
\[
      B=B_\delta=\sqrt{(1-\delta)/(2J(c))},\qquad
      Y=B_\delta\sqrt{n\log n},
\]
and use \(\mathcal P_n,a_p,\lambda_p\) defined in Section 3. Independently select each \(p\in\mathcal P_n\) with probability \(\lambda_p=a_p/(1+a_p)\). Let \(S\) be the selected set and \(T=\sum_{p\in S}p\). Under this auxiliary model
\[
 \Pr(S)=Z^{-1}\prod_{p\in S}a_p,\qquad
 Z=\prod_{p\in\mathcal P_n}(1+a_p).
 \tag{18}
\]
Equations (10)–(11) show
\[
 ET\sim2B_\delta^2J(c)n=(1-\delta)n,\qquad
 \operatorname{Var}T\le O(Y^3/\log Y)=O(nY)=o(n^2).
\]
The variance identity uses independence of the Bernoulli selections. Therefore Chebyshev gives
\[
       \Pr\left((1-2\delta)n\le T\le(1-\delta/2)n\right)\longrightarrow1 .
 \tag{19}
\]

For a deterministic prime subset \(S\subseteq\mathcal P_n\) whose sum is in this window, consider the actual cycle type formed by **one cycle of length \(p\)** for each \(p\in S\) and one residual cycle of length \(\ell=n-\sum_{p\in S}p\). The residual satisfies \(\delta n/2\le\ell\le2\delta n\), so it is much larger than every prime in the list (\(p\le n^{3/4}\)). Thus all lengths are distinct, and this cycle type is valid, with uniform permutation probability
\[
                b_S=\frac1{\ell\prod_{p\in S}p}.
 \tag{20}
\]
Different \(S\)'s give distinct cycle types because the unique macroscopic residual is identifiable by size and all remaining cycles are exactly the selected primes. Their orders may nevertheless collide.

For an order \(m\), its prime set \(U(m)=\{p\in\mathcal P_n:p\mid m\}\) from this construction contains the original \(S\) and at most one extra prime, since the residual cycle length \(\ell\le n\) cannot be divisible by two primes larger than \(\sqrt n\). Hence at most \(|U(m)|+1\le n+1\) different \(S\)'s from the construction have that order. Let \(q=q_n\in(0,1)\). For each attained order \(m\), the sum of the \(b_S\)'s over these disjoint cycle types is at most \(p_n(m)\), and by concavity
\[
 \sum_{S:\text{constructed order }m} b_S^q
          \le(n+1)^{1-q}p_n(m)^q.
\]
Summing over orders yields
\[
            P_q(n)\ge(n+1)^{q-1}
                       \sum_{S:\sum p\text{ in window}}b_S^q .
 \tag{21}
\]
For \(q=0\), the identical inequality holds when \(b_S^0=1\): it is simply the order count at least the number of constructed cycle types divided by \(n+1\). No \(0^0\) ambiguity is present, since all these cycle types and corresponding orders are attained.

For each selected type in the window and either \(q>0\) or \(q=0\), (20) gives
\[
 b_S^q
  \ge n^{-q}\prod_{p\in S}p^{-q}
  \ge n^{-q}e^{(1-2\delta)n/Y}\prod_{p\in S}a_p .
 \tag{22}
\]
The last inequality follows from \(\prod a_p=\prod p^{-q}\,e^{-\sum p/Y}\) and the lower endpoint of the window. For \(q=0\) it correctly reads \(1\ge e^{((1-2\delta)n-\sum p)/Y}\). Insert (22) into (21), and use (18)–(19):
\[
 P_q(n)\ge(n+1)^{q-1}n^{-q}
             e^{(1-2\delta)n/Y}Z\,
       \Pr\left((1-2\delta)n\le T\le(1-\delta/2)n\right).
 \tag{23}
\]
The polynomial factor contributes only \(O(\log n)=o(s_n)\) to the logarithm, uniformly even at \(q=0\), and the last probability tends to one. By (9) for the truncated prime set,
\[
 \liminf_{n\to\infty}\frac{\log P_{q_n}(n)}{s_n}
   \ge (1-2\delta)/B_\delta+2B_\delta J(c).
\]
Now let \(\delta\downarrow0\). Then \(B_\delta\to B_0(c)\) from (17), giving the matching lower limit \(A(c)\). Equation (4) follows because \(q_n\to0\) and hence \(1/(1-q_n)\to1\).

## 6. Uniformity and the classical endpoint

The proof applies to every sequence with \(q_n\log n\to c\in[0,\infty)\), including mixed zero and positive parameters. On a compact interval \([0,C]\), continuity of \(A\) and a subsequence compactness argument give (5): if there were a sequence of parameters in that interval and failing a uniform asymptotic, pass to a subsequence of their products \(q_n\log n\) converging to some \(c\), contradicting (4) and continuity. Because \(A>0\) on the compact interval, the conclusion is also a uniform relative error.

At \(c=0\), integrate the absolutely summable exponential series for each positive lower endpoint and send it to zero using dominated convergence, or use the classical alternating reciprocal-square sum:
\[
 J(0)=\int_0^\infty\log(1+e^{-x})dx
      =\sum_{h\ge1}\frac{(-1)^{h-1}}{h^2}
      =\frac{\pi^2}{12}.
\]
This reproduces precisely the support constant in Erdős–Turán Part IV (1968), not a new Hartley theorem. For positive \(c\) the constant strictly decreases, since the integrand in (3) decreases strictly at every \(x>0\). The theorem therefore quantifies the entire boundary layer \(q\asymp1/\log n\) between the known Hartley endpoint and the fixed-positive-parameter regime. The fixed-\(q\) constant derived in our preceding manuscript uses nontrivial cofactors; in the present moving window the high-prime witness weights reduce to \(p^{-q}e^{-p/Y}\), so prime-only cycles suffice for the matching constant. This distinction explains why a separate analysis is necessary.

## References and scope

- P. Erdős and P. Turán, *On some problems of a statistical group-theory. IV*, Acta Math. Acad. Sci. Hungar. 19 (1968), 413–435, https://users.renyi.hu/~p_erdos/1968-11.pdf. Actual Theorem I and Eq. (1.3), printed p.413, give the number \(W(n)\) of distinct orders; their prime-product Lemma I p.417 is the correct historical antecedent at \(q=0\). We explicitly credit both and do not claim a first proof of the support asymptotic.
- Adrian Beker, *The Rényi entropy of the order of a random permutation*, arXiv:2605.15063v1 (May 2026), https://arxiv.org/pdf/2605.15063v1. Actual abstract p.1 states the range \(1\le q\le\infty\); its stated asymptotics do not include the moving window below one.
- Blake Stone, *The Rényi entropy of permutation order below one: exact asymptotic and a prime-cofactor saddle*, January 1, 2027. [Immutable manuscript](https://github.com/blakestone-x/math/blob/1d661126090e92289529113f08fdde4653c91c29/Probability/Beker-PermutationOrder-RenyiBelowOne-ExactPrimeCofactorSaddleAsymptotic-20270101/paper.md). This preceding manuscript determines all fixed \(0<q<1\) and credits the above historical work. The present proof uses a different cutoff and parameter-dependent tilt and gives a true moving-parameter result; it does not assume the fixed-\(q\) estimates are uniform as \(q\downarrow0\).
- Classical prime number theorem and elementary permutation factorial moments (proved in the body).

Broad own-repository searches for the Beker/Hartley crossover, permutation order Hartley transition, and the Rényi critical window found no exact match. The previously published profinite collision work concerns \(q>1\). External targeted searches returned the historical Erdős–Turán support theorem and Beker's fixed-parameter results, as credited, not the moving \(q\log n\) law. Independent current/raw/own review found no exact moving-window result; the historical Hartley endpoint is explicitly credited.
