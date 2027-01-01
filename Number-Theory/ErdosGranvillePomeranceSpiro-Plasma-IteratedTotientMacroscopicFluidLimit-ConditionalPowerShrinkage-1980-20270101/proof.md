# The macroscopic trajectory of iterated Euler totients: a queue representation, unconditional power-shrinkage scale, and conditional exact profile

## Abstract

In 1980 Erdős asked for the number of Euler-totient iterations needed for almost all n to fall below \(n^{1/2}\), and also posed the easier \(n/\log n\) threshold. The latter is of order \(\log_2 n/\log_3 n\) by the companion theorem. We prove that the former is of order \(\log n\), unconditionally and in fact uniformly for all starting integers. More generally we show a conditional deterministic limit for the entire logarithmic trajectory on the macroscopic time scale \(k=t\log n\). The limit is an explicit convergent series of truncated linear functions in t. Its coefficients are completely additive prime-node workloads, whose normal orders are deduced from the quantitative weighted shifted-prime estimate reported by Plasma AI (October 2026), based on new OpenAI arithmetic results. We state this estimate as an explicit input, not as an independently verified analytic theorem. A novel deterministic representation as an acyclic system of integer queues gives the link between those workloads and actual iteration times. It also furnishes sharp-order unconditional power-shrinkage bounds, a uniform tail estimate, and the exact conditional first-passage coefficient for every power threshold \(n^{1-b}\), \(0<b<1\).

## 1. Historical question and statements

Write \(\varphi_0(n)=n,\ \varphi_{k+1}(n)=\varphi(\varphi_k(n))\), with \(\varphi(1)=1\). All logarithms are natural. In [E], printed p. 5 (physical page 3 of the author's original scan), Erdős asks for the smallest k such that \(\varphi_k(n)<n^{1/2}\) for almost all n; he also proposes the logarithmic threshold \(n/\log n\). The latter has the sharper scale proved in [L] and is not our subject here. The original terminal-time problem, now commonly numbered Problem 408, asks about the time to reach 1 instead. Plasma AI [P] reported a normal-order result for that terminal time; our new exact power-shrinkage trajectory concerns all the earlier macroscopic times, and does not claim first resolution of the terminal-time problem.

For \(b\in(0,1)\) define
\[
 T_b^{\mathrm{pow}}(n)=\min\{k\ge0:\ \varphi_k(n)<n^{1-b}\}.
 \tag{1}
\]
We first state an unconditional theorem.

**Theorem 1 (unconditional order).** For every fixed \(b\in(0,1)\), there are explicit constants \(0<c_b<C_b<\infty\) such that, for every sufficiently large integer n,
\[
 c_b\log n<T_b^{\mathrm{pow}}(n)\le
     \frac{b\log n}{\log2}+2\le C_b\log n.             \tag{2}
\]
For example choose an integer \(R\ge\max(3,1+4/(b\log2))\), put
\(D_R=\sum_{p\le R}\log(p/(p-1))\), and take \(c_b=b/(2D_R)\). Constants in this statement depend only on b; the inequalities hold simultaneously for all n. In particular the 1980 half-power question has the correct order \(\Theta(\log n)\) without any assumptions.

For the exact coefficient we use the following quantitative input from [P]. We specify it explicitly.

**Weighted shifted-prime input (W).** Put \(L=\log x,\ T=\log L,\ a=T^{-6},\ m=1/\lceil T^{20}\rceil\), and
\[
 J_j=(x^{a+jm},x^{a+(j+1)m}],\qquad
 N_1=\lfloor(1-2a)/m\rfloor,\quad N_2=\lfloor(1-3a)/m\rfloor.
\]
Define \(\mathcal R_1=\bigcup_{0\le j<N_1}J_j\) (primes only), and
\[
 \mathcal R_2=\bigcup_{i,j\ge0,\ i+j+2\le N_2}
 \{(q,r)\in J_i\times J_j:\ q,r\text{ prime},\ q\ne r\}.
\]
For \(d=1,2\) and every real coefficient \(w(\mathbf q)\) on \(\mathcal R_d\) with \(|w|\le1\), writing \(Q=\prod_{i=1}^d q_i\), suppose
\[
 \frac1{\pi(2x)-\pi(x)}
   \sum_{x<p\le2x}\ \sum_{\substack{\mathbf q\in\mathcal R_d\\Q\mid p-1}}w(\mathbf q)
 =\sum_{\mathbf q\in\mathcal R_d}\frac{w(\mathbf q)}Q
                               +O(T^{-7}),                 \tag{W}
\]
uniformly in such weights (which may depend on x but not on p). This is exactly the reported Proposition labelled \(\texttt{prop:weighted}\), equation \(\texttt{eq:weighted}\), in §3 of [P], immutable source commit \(4ea44bf\), with the displayed grid definitions immediately before it. It is deduced there from its quantitative rectangle theorem, which in turn is reported to use the OpenAI Dirichlet zero-free half-plane, Poisson–Dirichlet, and weighted dilation-graph results. We import (W) as a hypothesis and do not independently verify the deep analytic extraction of the rectangle estimate. Every assertion below that uses it is explicitly conditional on (W). The deterministic and unconditional results do not use (W).

For each prime p define a completely additive integer-valued function \(W_p\) on integers by \(W_p(1)=0\) and the recursion on prime arguments q
\[
             W_p(q)= {\bf1}_{q=p}+W_p(q-1).
 \tag{3}
\]
The definition is well-founded since q−1<q, and complete additivity determines arbitrary composite arguments. For q<p we get zero, for q=p we get one, and for q>p the recursion is homogeneous. We will prove the exact normal orders of these functions under (W), including the same variance rate as in [P].

**Theorem 2 (conditional macroscopic trajectory).** Under (W), there exist constants \(\alpha_p\ge0\), one for each prime, satisfying
\[
 \alpha_p=\lim_{x\to\infty}\frac1{\log x}
                  \sum_{q\le x}\frac{W_p(q)}q,\quad
 \sum_{p}\alpha_p\log\frac p{p-1}=1,\quad
 \frac1{\log3}\le\alpha_2\le\frac1{\log2},\quad
 \alpha_p\le\alpha_2 .
 \tag{4}
\]
Define the continuous increasing function
\[
                S(t)=\sum_p \log\frac p{p-1}\min(t,\alpha_p),
                       \qquad t\ge0.                       \tag{5}
\]
The series is uniformly convergent on the whole half-line, \(S(0)=0\), \(S(t)=1\) for all \(t\ge\alpha_2\), and \(S(t)\) is strictly increasing on \([0,\alpha_2]\). Then
\[
 \boxed{\quad
 \sup_{t\ge0}\left|
     \frac{\log(n/\varphi_{\lfloor t\log n\rfloor}(n))}{\log n}
                    -S(t)\right|\longrightarrow0
 \quad\text{in natural density}.\quad}                    \tag{6}
\]
Equivalently the displayed random sup tends to zero in probability for n uniform below X as \(X\to\infty\).

For each \(b\in(0,1)\) there is a unique \(\tau_b\in(0,\alpha_2)\) with \(S(\tau_b)=b\). Uniformly on every compact \(I\subset(0,1)\),
\[
       \sup_{b\in I}
       \left|\frac{T_b^{\mathrm{pow}}(n)}{\log n}-\tau_b\right|
                         \longrightarrow0
                 \quad\text{in natural density}.           \tag{7}
\]
In particular the historically asked coefficient at \(b=1/2\) is characterized by the exact convergent formula (5), conditional on (W). We do not give a numerical approximation or a closed elementary expression for \(\tau_b\). No assertion of a verified analytic proof of (W), or exact unconditional coefficient, is made.

## 2. An exact integer queue representation

For each prime p and integer time j≥0, let \(e_p(j)=v_p(\varphi_j(n))\) be its nonnegative exponent, and let \(I_p(j)={\bf1}_{e_p(j)>0}\). The elementary totient formula gives the exact system
\[
 e_p(j+1)=e_p(j)-I_p(j)+
                  \sum_{q>p}v_p(q-1)I_q(j).             \tag{8}
\]
Thus at each step each nonempty prime queue serves one unit, while the serviced units at larger primes produce deterministic nonnegative integer arrivals at their smaller prime divisors. Arrivals at time j become available at j+1. Each finite n involves only finitely many reachable primes, since all primes that ever occur lie in the descendant trees obtained by successive steps \(q\to p\mid q-1\) from the original prime divisors of n.

Every orbit reaches 1: the totient strictly decreases on integers greater than 1, since it is positive and omits at least the integer itself. Thus all queue counts and service totals
\[
                  w_p(n)=\sum_{j\ge0}I_p(j)
\]
are finite. Summing (8) over j telescopes the exponents to
\[
             w_p(n)=v_p(n)+\sum_{q>p}v_p(q-1)w_q(n).     \tag{9}
\]
In the finite descending graph this system has a unique solution by descending recursion. In particular, it is linear in the starting prime exponents, and hence completely additive in n. On a starting prime q, exactly one service occurs at q itself; at the next step the orbit is precisely q−1. Therefore \(w_p(q)={\bf1}_{q=p}+w_p(q-1)\). This identifies \(w_p(n)=W_p(n)\) as defined in (3). In particular (3) counts actual total active times, not the number of distinct p nodes in an unweighted tree.

Write \(\ell_p=\log(p/(p-1))\). Another exact consequence of the totient formula is
\[
 \log\frac n{\varphi_k(n)}
   =\sum_p\ell_p\sum_{j=0}^{k-1}I_p(j),\qquad
 \log n=\sum_p\ell_p W_p(n).                              \tag{10}
\]
The second identity follows by letting k reach the terminal iteration. All sums are finite for each n.

For p=2, every \(q-1\) for an odd prime \(q\) is even, so \(v_2(q-1)\ge1\); hence (9) gives
\[
             \sum_{q>2}W_q(n)\le W_2(n)
                    \le\log n/\log2.                    \tag{11}
\]
The last bound follows from (10) and nonnegativity. In particular \(0\le W_p(n)\le W_2(n)<2\log n\) for all p. Also every p odd satisfies the completely additive recurrence for the function F of [EGPS] and [P] when p=2: \(W_2(2)=1\), \(W_2(q)=W_2(q-1)\) for q>2. The elementary lower bound
\[
                         W_2(n)\ge\log n/\log3          \tag{12}
\]
follows by induction on primes and complete additivity. Indeed for an odd prime q write \(q-1=2m\); the induction gives \(W_2(q)=1+W_2(m)\ge1+\log m/\log3\ge\log q/\log3\), since \(3m\ge2m+1=q\). The prime 2 case is immediate.

A crucial uniform bound is the tail of the actual logarithmic workload:
\[
              \sum_{p>R}\ell_p W_p(n)
                 \le\frac{\log n}{(R-1)\log2},
                        \qquad R\ge3.                   \tag{13}
\]
Indeed \(\ell_p=\log(1+1/(p-1))\le1/(p-1)\le1/(R-1)\) and (11) bounds the sum of W_p for odd primes beyond R. This is stronger than mere finiteness for each n and costs nothing in the number of iterations.

To prove the unconditional upper and lower power-shrinkage orders, the first identity (10) and (13) yield for all n≥2 and k≥0
\[
 \frac1{\log n}\log\frac n{\varphi_k(n)}
       \le \frac{kD_R}{\log n}+\frac1{(R-1)\log2}.        \tag{14}
\]
Take R and c_b as in Theorem 1. For \(k\le c_b\log n\) the right side is at most \(b/2+b/4<b\), proving the strict lower bound in (2). For the upper bound, every totient of an integer >2 is even. After at most one initial step, the nonterminal orbit is even, and \(\varphi(m)\le m/2\) for even m. Therefore as long as the orbit has not reached 1,
\(\varphi_k(n)\le n/2^{k-1}\) for k≥1. If the orbit has already terminated, then the target \(n^{1-b}>1\) is met. Otherwise choose \(k=\lfloor b\log n/\log2\rfloor+2\) to get the strict inequality. This proves Theorem 1 unconditionally, with no summation over random n.

## 3. Time structure of the queues and a deterministic truncation estimate

The service totals alone are not enough to reconstruct an arbitrary queue network at intermediate times. Here the descending acyclic prime graph has a special exact property.

For fixed n let \(d_p\) be the greatest number of descending prime edges in any chain from a prime dividing n to the reachable prime p. The empty edge chain is allowed for an original prime. Let H(n) be the maximum of all these depths (zero for n=1). For any immediate reachable parent q with \(p\mid q-1\), we have \(d_q+1\le d_p\).

**Lemma 3 (late activity is contiguous).** The set of active times \(j\ge d_p\) of each reachable prime p is either empty or an initial integer interval
\[
                 \{d_p,d_p+1,\ldots,d_p+s_p-1\}
\]
for some positive \(s_p\).

Proof: induct in decreasing prime order on the finite reachable graph. For a prime with no reachable parents, the initial queue is simply drained at one unit per step, so the statement holds (its depth is zero). Otherwise, every parent q has by induction an initial activity interval after time \(d_q\), which may be empty. Restrict each to times \(j\ge d_p-1\). Because \(d_q\le d_p-1\), each restricted set is itself either empty or an integer interval starting at the common time \(d_p-1\). Their union is also empty or a single interval starting there. During this union equation (8) gives at least one integer arrival to p for the next time step; the edge multiplicity is a positive integer. Thus from time \(d_p\) until the last such arrival the queue is nonempty (unless the union was empty). Subsequently there are no arrivals, so it drains without a gap. If the union is empty, the queue at time \(d_p\) either is already zero and stays zero, or drains without ever restarting. This proves the lemma, including the case when p is simultaneously an original prime. \(\square\)

For any reachable p the set of active times \(j\ge H(n)\) is consequently an initial interval starting at H(n) if nonempty. Put
\[
              Q_p(k,n)=\sum_{0\le j<k}I_p(j).
\]
Since at most H(n) active times occur before H(n), the lemma gives, for every integer \(k\ge0\),
\[
           0\le\min(k,W_p(n))-Q_p(k,n)\le H(n).        \tag{15}
\]
For \(k\le H(n)\) the upper bound is immediate. If \(k>H(n)\), put \(r=Q_p(H(n),n)\le H(n)\); the exact formula is
\(Q_p(k,n)=r+\min(k-H(n),W_p(n)-r)\).
This differs from \(\min(k,W_p(n))\) by at most H(n) and never exceeds it. For unreachable primes both quantities vanish. In particular the interval approximation uses only the maximal depth, not its total number of nodes or multiplicity. Exponent chains of large length can persist late, but do not introduce new idle gaps after this fixed initial cutoff.

We next control H(n) for almost every n independently of (W). The longest prime chain height \(H_{\mathrm{FKL}}(q)\) for a prime q, as defined in [FKL], counts vertices along decreasing steps \(r\mid q-1\) (a change by one from our edge convention is immaterial). Ford, Konyagin and Luca prove that there exists an absolute \(\delta_0>0\) such that
\[
 H_{\mathrm{FKL}}(q)\le(\log q)^{1-\delta_0}
\quad\text{for almost all primes q}.                     \tag{16}
\]
Their actual result is unconditional and uses the ordinary prime-counting density. We only require this qualitative sublinearity in log q. The deterministic bound \(H_{\mathrm{FKL}}(q)\le1+\log q/\log2\) follows because each prime along a chain is at most half its predecessor (odd predecessors q have \(q-1\) even; a prime divisor r>2 of q−1 is at most \((q-1)/2\), and r=2 satisfies the same bound for q≥5, with the last q=3 to r=2 edge accounted for by an absolute additive constant). Thus, more precisely, \(H_{\mathrm{FKL}}(q)\le2+\log q/\log2\) suffices.

Here is the density conversion from primes to integers. For any fixed \(u>0\), all original prime divisors q≤\(X^u\) have height at most \(2+u\log X/\log2\). For q>\(X^u\), if (16) holds then their heights are \(o(\log X)\) uniformly. Exceptional primes in \((X^u,X]\) have reciprocal sum \(o(1)\). Indeed their counting function \(B(y)=o(y/\log y)\) uniformly for y≥\(X^u\) as \(X\to\infty\), and partial summation on this fixed-exponent interval bounds that reciprocal sum by
\(o(1)\big(1+\int_{X^u}^{X}dy/(y\log y)\big)=o(1)\).
The probability that n≤X is divisible by one of them is at most twice that sum. Thus, with probability \(1-o(1)\), every original prime divisor q>\(X^u\) has the sublinear height bound. First fix any target positive \(\epsilon\) and choose u sufficiently small, then let \(X\to\infty\), and conclude
\[
                          H(n)=o_{\mathbb P}(\log X).
\]
Restricting to \(n\ge\sqrt X\) yields
\[
                          H(n)/\log n\longrightarrow0
                             \quad\text{in natural density}.\tag{17}
\]
Only the established unconditional height estimate (16) is used. We do not require the still stronger conjectural height of order \(\log_2 q\).

From (10), (13), and (15) we obtain the key uniform deterministic approximation
\[
 \sup_{k\ge0}
 \left|\frac{\log(n/\varphi_k(n))}{\log n}
       -\sum_{p\le R}\ell_p
                 \min\left(\frac{k}{\log n},\frac{W_p(n)}{\log n}\right)
 \right|
 \le D_R\frac{H(n)}{\log n}+\frac1{(R-1)\log2}.
                                                         \tag{18}
\]
All terms are defined for n≥2. The first term controls the finitely many small-prime queues, the second controls the entire omitted large-prime contribution uniformly in k, including the terminal constant part. This estimate alone is unconditional and explains why the macroscopic shape is determined by the normalized total workloads.

## 4. Conditional normal orders for every prime workload

This section uses (W) explicitly. The needed consequence of [P] is robust under replacing its scalar \(F=W_2\) by any nonnegative completely additive function F satisfying \(F(n)\le C_0\log n\) for a fixed constant \(C_0\), and satisfying \(F(q)=F(q-1)\) for all sufficiently large primes q. We justify that generalization, rather than assuming the source's terminal theorem directly implies every new workload theorem.

**Lemma 4 (general recurrence normal order under (W)).** Under (W), for any such F, there is a constant \(\alpha\in[0,C_0]\) with
\[
 \sum_{q\le x}\frac{F(q)}q
       =\alpha\log x+O_F\big(\log x/(\log_2 x)^5\big),\quad
 \sum_{n\le x}(F(n)-\alpha\log n)^2
      \ll_F \frac{x(\log x)^2}{(\log_2 x)^5}.             \tag{19}
\]

Proof: the following argument is the one in [P, §§4–5], with its exact dependence on the features of F made explicit. We reproduce its main steps including the recurrence solve, to distinguish the imported analytic estimate (W) from the elementary transfer. Write \(a_q=F(q)\), \(L=\log x,\ T=\log L\), and \(A_i(x)=\sum_{q\le x}F(q)^i\) for i=1,2. Define
\[
 B(x)=\sum_{q\le x}\frac{a_q}{q},\quad
 C(x)=\sum_{q\le x}\frac{a_q^2}{q},\quad
 D(x)=\sum_{\substack{q\ne r\\qr\le x}}\frac{a_qa_r}{qr}.
\]
The last sum is over ordered pairs of primes. These quantities are nonnegative increasing. All implied constants below may depend on \(C_0\) and the finite recurrence threshold.

First (W) bounds the means of the first and second moments over primes \(x<p\le2x\):
\[
 \mathbb E_x F(p)=B(x)+O_F(LT^{-6}),\qquad
 \mathbb E_x F(p)^2=C(x)+D(x)+O_F(L^2T^{-6}).
                                                         \tag{20}
\]
Here \(\mathbb E_x\) denotes the normalized prime average over that dyad. We check why these conclusions are valid for the new F. Since \(F\) is nonnegative and additive and \(a_q\le C_0\log q\), expand \(F(p-1)\) over prime occurrences with multiplicity; its square is the sum over ordered pairs of occurrences including same-occurrence squares. Keeping one occurrence for q in \(\mathcal R_1\) and the distinct ordered pairs in \(\mathcal R_2\) selects nonnegative terms. Each omitted term in the first (respectively second) expansion is at most \(C_0\) (respectively \(C_0^2\)) times the corresponding omitted term in the \(\log(p-1)\) (respectively its square) expansion.

Apply (W) first with weights \((\log q)/L\), and then with \((\log q/L)^2\), \((\log q/L)(\log r/L)\). These have absolute value at most one on the regions. Mertens' estimate \(\sum_{q\le y}\log q/q=\log y+O(1)\), applied to the grid rectangles, gives for these harmonic sums first mass \(1+O(a)\) and combined second mass \(1+O(a)\), where \(a=T^{-6}\). For clarity, \((\log q/L)/q\) has cumulative mass \(t+O(1/L)\) for \(x^t\ge 2\). The one-prime first moment integrates constant one over \([a,1-a+O(m)]\); the one-prime second integrates t over the same interval, giving \(1/2+O(a)\). The distinct pair second sums correspond to area \(1/2+O(a)\) of the triangular region \(u,v\ge a,\ u+v\le 1-a+O(m)\). There are \(O(m^{-2})\) grid rectangles, each with error \(O(1/L)\), negligible compared to a; excluding repeated q at least \(x^a\) costs \(o(a)\) by the convergent prime reciprocal-square sum. The uniform (W) error \(O(T^{-7})\) is also smaller than a. Since \(\log(p-1)\le L+\log2\), the average deficits of the truncated logarithmic first and second moments are therefore \(O(La)\), \(O(L^2a)\), respectively. Positivity and the domination above give the same scale for truncating F.

Now apply (W) with weights \(a_q/(C_0L)\), \(a_q^2/(C_0^2L^2)\), \(a_qa_r/(C_0^2L^2)\) (the case \(C_0=0\) is trivial). The truncated weighted harmonic sums are precisely the restrictions of B, C, D to \(\mathcal R_1,\mathcal R_2\). Extending these to q≤x, qr≤x costs \(O_F(aL+1)\) for B and \(O_F(aL^2+L)\) for C and D, by the same logarithmic harmonic mass estimates on omitted boundary strips. Finally \(F(p)=F(p-1)\) for all primes in sufficiently large dyads. This proves (20), without using any lower bound on F.

Summing dyads and partial summation convert (20) into
\[
 A_1(x)=\pi(x)B(x)+O_F(xT^{-6}),\quad
 A_2(x)=\pi(x)(C(x)+D(x))+O_F(xLT^{-6}).                 \tag{21}
\]
Indeed, for \(\sqrt x\le y\le x\), Mertens' estimate and \(a_q\ll_F\log q\) give
\[
 B(x)-B(y)\ll_F1+\log(x/y),\qquad
 C(x)-C(y)+D(x)-D(y)\ll_F L(1+\log(x/y)).
\]
For D, sum the one-variable logarithmic harmonic estimate in one coordinate and then the other. On dyads \(y=x/2^j\), multiply these variations by \(O(y/\log y)\) and sum the convergent \(\sum(j+1)2^{-j}\). Errors in (20) similarly sum to (21), and primes below \(\sqrt x\) give negligible contributions by \(F(p)\ll_F L\). Finite initial nonhomogeneous primes do not change any error term.

For the renewal solve put \(B_k=B(2^k)\), \(h_k=\sum_{2^k<q\le2^{k+1}}1/q\). Mertens and partial summation give \(h_k=O(1/k)\),
\[
 \sum_{K\le j<M}h_j=\log(M/K)+O(1/K).
\]
Thus for any large fixed \(k_0\),
\[
 P_K:=\prod_{k_0\le j<K}(1+h_j)=\kappa K+O(1),\quad
 \sum_{k_0\le j<K}jh_j=K+O(\log K),\quad \kappa>0.
                                                         \tag{22}
\]
To justify the first equality expand \(\log(1+h_j)=h_j+O(h_j^2)\): the square-error series converges with tail \(O(1/K)\). The second follows by summation by parts from the displayed partial sums of h. On one dyad, (21) and \(B(t)-B(2^k)=O_F(1)\) show that the partial sums of \(F(q)-B_k\) from \(2^k<q\le t\le2^{k+1}\) have size \(O_F(2^k(\log k)^{-6}+2^k/k)\). Weight by \(1/q\) with partial summation to obtain
\[
 B_{k+1}=(1+h_k)B_k+e_k,\quad
 e_k=O_F((\log k)^{-6}+1/k).
\]
Divide by \(P_{k+1}\) and telescope. The series \(\sum e_k/P_{k+1}\) converges absolutely with tail \(O_F((\log K)^{-5})\); (22) yields \(B(x)=\alpha L+O_F(LT^{-5})\) for some \(\alpha\), including intermediate x by the bounded variation over a dyad. Positivity and the upper bound for F now give \(0\le\alpha\le C_0\). In [P] a positive lower bound on F is used only to locate its special constant α for \(F=W_2\); it was not used in this renewal deduction.

The harmonic convolution for D gives
\[
 D(e^y)=\int_{[0,y]}B(e^{y-u})\,d B(e^u)+O_F(1),
\]
where the \(O_F(1)\) removes the convergent diagonal sum \(\sum a_q^2/q^2\). Use the approximation \(B(e^u)=\alpha u+O_F(\sqrt y+u/(\log y)^5)\) uniformly for \(0\le u\le y\). The positive Stieltjes measure \(dB\) has mass \(O_F(y)\), so integration by parts gives
\(D(x)=\alpha^2 L^2/2+O_F(L^2T^{-5})\).
For C, set \(C_k=C(2^k), D_k=D(2^k)\). Partial summation of the second relation in (21) on the dyad, using \(C(t)-C_k=O_F(k)\) and \(D(t)-D_k=O_F(k+k^2/\log^5 k)\), gives
\[
 C_{k+1}=(1+h_k)C_k+D_k h_k+O_F(k/\log^5k).
\]
Now \(D_k=b_0 k^2+O_F(k^2/\log^5k)\), with \(b_0=\alpha^2(\log2)^2/2\). Divide by \(P_{k+1}\), use (22), and telescope: the resulting main term is \((b_0/\kappa)\sum kh_k\), with error \(O_F(\sum_{k\le K}((\log k)^{-5}+h_k))=O_F(K/\log^5 K)\). Thus \(C_K=b_0K^2+O_F(K^2/\log^5K)\), and as before this extends to real x. Consequently
\[
 C(x)+D(x)=\alpha^2L^2+O_F(L^2T^{-5}).
\]

Finally elementary integer moment expansion gives
\[
 \frac1x\sum_{n\le x}F(n)=B(x)+O_F(1),\qquad
 \frac1x\sum_{n\le x}F(n)^2=C(x)+D(x)+O_F(L).
\]
Indeed replace F by \(\sum_{q\mid n}a_q\); the mean absolute difference is \(O_F(\sum a_q/[q(q-1)])=O_F(1)\) by complete additivity and the upper bound, and the square error is \(O_F(L)\). Counting multiples of the primes and distinct prime pairs gives the displayed expressions: the first floor error \(O_F(x^{-1}\sum_{q\le x}\log q)\) is \(O_F(1)\), the diagonal second error is \(O_F(L)\), and
\(x^{-1}\sum_{qr\le x}\log q\log r=O(L)\)
by Chebyshev's bound and Mertens. These identities, the approximations for B,C,D, and \(\sum_{n\le x}(\log x-\log n)^2\le2x\) prove (19) upon expanding the square and using \((u+v)^2\le2u^2+2v^2\). This establishes the generalization using only (W), with no hidden use of the special lower bound for \(W_2\). \(\square\)

By (3), (11), each \(W_p\) is an admissible F, with \(C_0=2\) and homogeneous recurrence for primes q>p. Hence (19) gives a nonnegative constant \(\alpha_p\) as in (4), and
\[
              W_p(n)/\log n\longrightarrow\alpha_p
                       \quad\text{in natural density}.   \tag{23}
\]
This follows by restricting to \(n\ge\sqrt x\) and applying Chebyshev to the variance bound; each fixed finite collection also converges jointly by the finite union bound. We do not assert uniform convergence in all p from Chebyshev. That uniformity is supplied separately by the exact tail (13).

All constants satisfy \(\alpha_p\le\alpha_2\), by (11), and the bounds on \(\alpha_2\) follow from (11)–(12). From the second identity in (10), for each fixed R we have
\[
       1-\frac1{(R-1)\log2}\le
          \sum_{p\le R}\ell_p\frac{W_p(n)}{\log n}\le1.
\]
Taking the finite-dimensional limit (23) shows the same inequalities for \(\sum_{p\le R}\ell_p\alpha_p\). Let R→∞. This proves the mass identity and the explicit uniform tail for the limiting series in (4).

## 5. Uniform trajectory and inversion of the limit

The nonnegative series in (5) is uniformly convergent because its tail is bounded by \(\sum_{p>R}\ell_p\alpha_p\le1/((R-1)\log2)\), independently of t. Thus S is continuous and nondecreasing, with \(S(0)=0\) and \(S(\alpha_2)=1\), since \(\alpha_p\le\alpha_2\). It is constant one for t≥\(\alpha_2\). For \(0\le s<t\le\alpha_2\), the contribution at prime 2 alone gives
\[
                         S(t)-S(s)\ge(t-s)\log2.         \tag{24}
\]
Thus it is strictly increasing up to the terminal time, and its inverse on (0,1) is Lipschitz with constant \(1/\log2\).

For a fixed R, the right side of (18) is \(o_{\mathbb P}(1)+1/((R-1)\log2)\) by (17), independent of the chosen k. The map \(u\mapsto\min(t,u)\) has Lipschitz constant one uniformly in \(t\ge0\). Consequently (23) for finitely many primes gives
\[
 \sup_{t\ge0}\left|
  \sum_{p\le R}\ell_p\min(t,W_p(n)/\log n)
       -\sum_{p\le R}\ell_p\min(t,\alpha_p)\right|
                         \longrightarrow0
                       \quad\text{in probability}.       \tag{25}
\]
Taking \(k=\lfloor t\log n\rfloor\) changes each of the first arguments \(k/\log n\) by less than \(1/\log n\), so for fixed R its cumulative effect is \(O(D_R/\log n)\), uniformly over all t≥0. Combine (18), (25), and the explicit limiting tail, first taking \(n\to\infty\) in probability for fixed R and then \(R\to\infty\). This proves (6), literally with the supremum over the entire half-line, not merely over bounded times before the terminal regime. In particular no assertion of eventual full activity of every small prime is used: the minimum function encodes its possibly early extinction.

For (7), fix a compact \(I=[b_0,b_1]\subset(0,1)\). Its inverse values \(\tau_b\) range in a compact subinterval of \((0,\alpha_2)\). For any small fixed \(\eta>0\), both \(\tau_b-\eta,\tau_b+\eta\) lie in \([0,\alpha_2]\) uniformly for b in I. By (24) their S-values differ from b by at least \(\eta\log2\) in the corresponding directions. On an event of density tending to one, the supremum in (6) is less than \(\eta\log2/2\). On that event the actual cumulative logarithmic shrink divided by \(\log n\) is strictly below b at \(k=\lfloor(\tau_b-\eta)\log n\rfloor\), and strictly above b at \(k=\lfloor(\tau_b+\eta)\log n\rfloor\), for every b in I. The threshold (1) is exactly the strict condition that this shrink fraction exceeds b. Monotonicity and the floor error less than one therefore give (7) as \(\eta\downarrow0\). This completes Theorem 2 conditional on (W).

## 6. Further interpretation and limitations

Each \(\alpha_p\) is a normal-order coefficient for the number of iterations on which p is present, not merely for its eventual multiplicity in an iterated factorization. The coefficients satisfy a weighted mass identity (4), and the shape (5) is a concave, nondecreasing function, as a uniformly convergent positive sum of concave truncated linear functions. Thus the inverse \(\tau_b\) is convex on \((0,1)\). These shapes and coefficients are exact under the stated analytic hypothesis, without a stochastic assumption that queue arrivals are independent.

The elementary workload recursion is the coordinatewise version of the classical \(F_2\) and \(F_q\)-type additive functions in [EGPS] (see their Eq. (2.30) and proof of Theorem 4.6). We do not claim a first prime-node counting identity. The new mechanism is the deterministic initial-interval property in Lemma 3, its approximation (15), the entire path tail and all-time bound (18), and their combination with the generalized normal-order argument to obtain the macroscopic fluid profile and exact half-power coefficient. We also give the unconditional all-n power-shrinkage order (2). The use of the 2026 quantitative shifted-prime estimate is explicit and conditional, as its deep proof is not independently reconstructed here.

## References and scoped gate

[E] P. Erdős, *Problems and results in number theory and graph theory*, Congressus Numerantium XXVII (1980), 3–21, Part I printed p. 5, author's actual scan https://users.renyi.hu/~p_erdos/1980-30.pdf . Both the half-power and logarithmic-scale thresholds appear there.

[EGPS] P. Erdős, A. Granville, C. Pomerance, C. Spiro, *On the normal behavior of the iterates of some arithmetic functions*, in *Analytic Number Theory: Proceedings of a Conference in Honor of Paul T. Bateman*, 1990, 165–204, actual authors' scan https://math.dartmouth.edu/~carlp/iterate.pdf . Classical completely additive functions, conditional terminal normal order and pointwise prime-node counting machinery; Theorems 2.1–2.2 and 4.6.

[P] Plasma AI, *The normal order of the number of iterations of Euler's function*, October 14, 2026, immutable manuscript https://raw.githubusercontent.com/plasma-ai/erdos-408/4ea44bf/paper/totient_iterates.tex (commit abbreviated as in reported source), sections 2–5, Proposition labelled \(\texttt{prop:weighted}\) and exact \(\texttt{eq:weighted}\), Sections 4–5 moment and discrete renewal proof. Direct source read. It credits new OpenAI zero-free half-plane, Poisson–Dirichlet and weighted dilation-graph results. We use only the explicitly stated proposition (W) from its analytic part, conditionally, and reconstruct the elementary transfer of its moment argument to the general prime workloads. Its terminal-height result is a distinct prior theorem.

[FKL] K. Ford, S. V. Konyagin, F. Luca, *Prime chains and Pratt trees*, Geom. Funct. Anal. 20 (2010), 1231–1258, https://arxiv.org/abs/0904.0473 ; authors' PDF https://ford126.web.illinois.edu/wwwpapers/chains.pdf . Unconditional typical-prime sublinear height (16).

[L] *The time to shrink an integer by a power of its logarithm under iterated Euler totients*, companion, 2027; [immutable publication](https://github.com/blakestone-x/math/blob/b1f05bd7f528f77d59e80167d43becbe9e748636/Number-Theory/ErdosGranvillePomeranceSpiro-IteratedTotientLogarithmicShrinkage-ExactFirstPassageTime-1980-20270101/paper.pdf).

Current initial direct searches for the historical half-shrink threshold and iterated-totient trajectory found classical terminal-iteration and fixed-depth/short-depth results but no exact finite-power threshold order or macroscopic min-workload trajectory. The live WRS (14,045) and AIRR (5,284) broad totient/trajectory/first-passage aliases returned none in this scope; the related own Problem 408 largest-prime cap is distinct. Two independent cold mathematical reconstructions (comb, discovery) on the original 32,097-byte mathematical manuscript passed, explicitly including queue interval proof, FKL prime density transfer, general homogeneous additive renewal, both moments, integer floor errors and all-time strict inverse. Final own-repository verification and root cold review remain separate. No first-priority claim is made beyond the explicit mathematical theorem and stated source scope.

