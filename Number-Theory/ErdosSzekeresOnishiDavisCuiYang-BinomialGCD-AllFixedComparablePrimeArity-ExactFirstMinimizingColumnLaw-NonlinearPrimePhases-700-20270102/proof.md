# The full first minimizing-column law for comparable prime products of every fixed arity

Blake Stone — January 2, 2027. Companion to the exact comparable-prime arity count theorem for Erdős–Szekeres problem 700.

## Abstract

For a uniformly sampled product \(n=p_1\cdots p_r\) of \(r\ge3\) distinct ordered comparable primes, the preceding companion determines the limiting normalized count of binomial coefficients whose gcd with n equals its least prime \(p_1\). Here we also determine, jointly with that count and all prime sizes, the exact limiting distribution of the first attaining column divided by \(p_2\cdots p_r\), for every fixed r. It is the first hit of an independent-uniform threshold box by a multidimensional rotation. Its high-frequency rotation coordinates are asymptotically independent uniform variables, whereas its final-layer coordinates are deterministic functions of the limiting prime ratios. The missing nonlinear prime-phase theorem follows from an explicitly checked Vaughan type-I/type-II decomposition and Heath-Brown's modern higher derivative estimate. The original unrestricted Erdős questions about upper-bound equality and worst-case logarithmic savings remain outside the claim.

## 1. Statements and dependencies

Fix \(r\ge3\), \(0<A<B<\infty\), and sample ordered distinct primes \(AX\le p_1<\cdots<p_r\le BX\) uniformly. Let
\[
 n=p_1\cdots p_r,\quad Q=p_2\cdots p_r,\quad D=(r-1)(r-2),
\]
and define \(W\) as the number of columns \(2\le k\le n/2\) with \(\gcd(n,\binom nk)=p_1\), and \(K\) as the least such k divided by Q (infinity if none). These are precisely the variables in our prior all-arity companion [A]. That paper proves polynomially high probability of \(f(n)=p_1\), the count law, and a polylogarithmic bound on K, but expressly leaves the complete first-index limit open at \(r>3\). The separate triple paper [T] already proves the exact first-index law at \(r=3\); we make no new claim for that arity.

Let \(a_1<\cdots<a_r\) be the order statistics of r independent uniforms on \([A,B]\). Write
\[
 \tau_j(\mathbf a)=\frac{\prod_i a_i}{a_j^r},\qquad
 L(\mathbf a)=\operatorname{Leb}\{u\in[0,1/2]:
          \{u\tau_j(\mathbf a)\}\le\{\tau_j(\mathbf a)\}\ \ (j\ge2)\},
\]
as in [A]. Here \(\{v\}=v-\lfloor v\rfloor\). Independently of these macroscopic coordinates take independent uniforms \(U_{j,h}\in[0,1]\) for \(2\le j\le r,1\le h\le r-2\), and independent uniforms \(V_{j,h}\in[0,1]\) for \(2\le j\le r,1\le h\le r-3\), all independent of the U's. The latter set is empty at \(r=3\). Define a D-dimensional rotation vector \(\omega\) by
\[
 \omega_{j,h}=
 \begin{cases}
 V_{j,h},&h\le r-3,\\
 \displaystyle \frac{\prod_{i\ge2}a_i}{a_j^{r-1}},&h=r-2 .
 \end{cases}                                                        \tag{1}
\]
Define
\[
             \mathcal K=\min\{\ell\ge1:
                    \{\ell\omega_{j,h}\}<U_{j,h}
                    \ \text{for all }j,h\}.                         \tag{2}
\]

**Theorem.** In the above sampling model, \(\mathcal K\) is finite almost surely and the full joint convergence holds:
\[
 \boxed{\left(p_1/X,\ldots,p_r/X,\ W/p_1,\ K\right)
    \ \Longrightarrow\
       \left(a_1,\ldots,a_r,\ L(\mathbf a)\prod_{j,h}U_{j,h},
                                                     \mathcal K\right).} \tag{3}
\]
In particular the first attaining-column multiplier is tight, not merely bounded by a growing polylogarithm with probability tending to one. All finite-index probabilities are specified by (1)–(2); they may, for example, be obtained by integrating the measure of the union of boxes
\[
    \bigcup_{1\le\ell\le M}
          \prod_{j,h}(\{\ell\omega_{j,h}\},1)
\]
in the threshold U-coordinates for the probability \(\mathcal K\le M\), followed by averaging over the independent V's and macroscopic variables. The count and index share the U's, so this is a *joint* law, not an independence claim.

The theorem concerns all fixed arities, all fixed comparable ranges, and no growing-arity regime. We first state and prove the missing nonlinear prime sum estimate, then apply it to the rotation phases. The exact binomial reduction, slow digit conditions, generic larger-prime separation and the target-phase limit in [A] are explicitly imported. We restate their needed conclusions.

## 2. A nonlinear prime sum lemma with arbitrary linear term

We require an estimate on a fixed product-scale interval, uniform in coefficients arising from the other comparable prime factors.

**Lemma 1.** Fix the compact positive constants A,B, integers \(s_0\ge1\) and \(J\ge H_0\ge1\) with \(d_0=s_0-H_0\ge1\). Fix also an integer coefficient vector \((b_{H_0},\ldots,b_J)\) with \(b_{H_0}\ne0\). Let \(C\in\mathbb R\) be arbitrary and let \(P>0\) be any real number between fixed positive multiples of \(X^{s_0}\). Define
\[
             F(x)=Cx+P\sum_{h=H_0}^J b_h x^{-h}.                   \tag{4}
\]
There exists \(\eta>0\), depending on the fixed exponents and coefficient bounds but not on C or P, such that for every subinterval \(I\subset[AX,BX]\),
\[
              \sum_{p\in I,\ p\ {\rm prime}} e(F(p))
                  =O_{A,B,\mathbf b,s_0,J}(X^{1-\eta}/\log X).
                                                                      \tag{5}
\]
Here \(e(v)=\exp(2\pi i v)\). In particular no restriction of C modulo 1 or on its Diophantine approximation is needed.

### 2.1. The precise high-derivative theorem

We use the following modern estimate: Heath-Brown [HB, Theorem 1, arXiv:1601.04493v3, printed p.3], for a fixed integer \(k\ge3\), if \(g^{(k)}\) on an interval of length T has constant sign and
\[
               \lambda\le |g^{(k)}(u)|\le C_0\lambda,
\]
then for every fixed \(\varepsilon>0\)
\[
 \left|\sum_{m\text{ integer in the interval}}e(g(m))\right|
 \ll_{k,C_0,\varepsilon}
 T^{1+\varepsilon}
 \left(\lambda^{1/[k(k-1)]}+T^{-1/[k(k-1)]}
                    +(T^k\lambda)^{-2/[k^2(k-1)]}\right).          \tag{6}
\]
Translation of the stated interval \([0,T]\), complex conjugation in the negative derivative case, and adjustment of endpoints by at most two terms give the displayed form. The equality of the last term with \(T^{-2/[k(k-1)]}\lambda^{-2/[k^2(k-1)]}\) in the source is exact. Unlike a short-range derivative estimate sufficient only when \(T^k\lambda\) is large relative to a fixed high power of T, (6) saves a power whenever \(\lambda\) is polynomially small in X and \(T,T^k\lambda\) are polynomially large. This extra flexibility is useful for the Type II difference below. It is a published theorem, not a new exponential sum assumption.

Choose once and for all \(\delta=1/20\), \(U=V=\lfloor X^\delta\rfloor\), and a fixed integer \(k\ge3\) so large that
\[
                     \delta k/2 >d_0+2.                            \tag{7}
\]
For instance \(k=\lceil 4(d_0+3)/\delta\rceil\) suffices. Let \(\kappa=\delta/(8k)>0\). We will apply (6) only at lengths at least \(N X^{-\kappa}\) where N is the natural dyadic scale of the variable being summed. More precisely, we establish the following consequence and use it repeatedly.

Suppose \(N\gg_{A,B}X^\delta\), \(N\ll_{A,B}X\), \(u\asymp N\), and a phase \(g(u)\) has k-th derivative of one sign with
\[
       |g^{(k)}(u)|\asymp \frac{M_0}{N^k},\qquad
       X^\delta\ll M_0\ll X^{d_0}.                                \tag{8}
\]
Constants in these comparisons are fixed independently of the summation parameters. By (7), the derivative scale \(\lambda=M_0/N^k\ll X^{d_0-\delta k}\) is polynomially small (at most \(X^{-1}\) for sufficiently large X). If a subinterval has length \(T\ge NX^{-\kappa}\), then
\[
              T^k\lambda\gg M_0X^{-k\kappa}
                        \gg X^{7\delta/8},\qquad
              T\gg X^{\delta-\kappa}.
\]
With fixed k and sufficiently small positive \(\varepsilon\), each term in the bracket of (6) beats \(T^\varepsilon\) by a fixed power of X; hence the sum is \(O(T X^{-\xi})\) for some \(\xi>0\). If the subinterval is shorter, the trivial bound is \(O(N X^{-\kappa}+1)=O(N X^{-\xi_1})\) for some \(\xi_1>0\). Combining, for a fixed positive \(\xi_2\) the uniform bound on **every** subinterval of the natural scale interval is
\[
                         O(N X^{-\xi_2}).                          \tag{9}
\]
We have given the length treatment explicitly because shorter intervals in the Type II Cauchy expansion are intersections of two product ranges, not fixed full dyads. This proof permits the upper and lower comparison constants in (8) to depend on the fixed A,B, coefficient vector and k.

### 2.2. Exact Type I / Type II derivative bounds

Consider \(ab\in[AX,BX]\) with \(a\le UV\ll X^{2\delta}\), and variable b on the scale \(N=X/a\gg X^{1-2\delta}\). For \(g(u)=F(au)\) the k-th derivative annihilates the whole linear part. The smallest active inverse term \(P b_{H_0}a^{-H_0}u^{-H_0}\) has derivative magnitude
\[
      \asymp_{\mathbf b,k,H_0} P a^{-H_0}N^{-H_0-k}
                \asymp X^{d_0}/N^k.
\]
Each larger inverse term has derivative at most \(O_{k,\mathbf b,A,B}(1/X)\) relative to this leading term, since \(au\asymp X\). For large X the sum thus has fixed sign and comparable magnitude, uniformly in a and u. Equation (8) holds with \(M_0=X^{d_0}\) (and \(d_0\ge1>\delta\)). The bound (9) applies uniformly to every inner interval specified by the product restriction \(ab\in I\) and any extra b cutoff.

For Type II, let \(a_1\ne a_2\) be distinct integers on a dyadic scale M with \(a_i\ge U\), let b be on a scale N with \(b\ge V\), and suppose \(MN\asymp_{A,B}X\). This ensures
\[
       M,N\gg X^\delta,\qquad M,N\ll_{A,B}X^{1-\delta}.
\]
In an inner correlation phase \(g(u)=F(a_1u)-F(a_2u)\), again the linear part is annihilated by the k-th derivative. The leading inverse term is
\[
             P b_{H_0}(a_1^{-H_0}-a_2^{-H_0})u^{-H_0}.
\]
The mean value theorem gives
\[
           |a_1^{-h}-a_2^{-h}|\asymp_h
                             |a_1-a_2|M^{-h-1}\qquad(h\ge1),       \tag{10}
\]
with fixed comparison constants on the same dyadic scale. Hence the k-th derivative of the leading term has magnitude comparable to
\[
       P |a_1-a_2|M^{-H_0-1}N^{-H_0-k}
          \asymp \frac{X^{d_0}|a_1-a_2|/M}{N^k}.                 \tag{11}
\]
Every other inverse term has derivative smaller by \(O_{A,B,\mathbf b,k}(X^{-1})\) relative to it, using (10) for that h and the common factor \(|a_1-a_2|\). This remains true even for adjacent choices \(a_1,a_2\). Thus the full phase has one derivative sign with this magnitude. Its amplitude
\[
                   M_0=X^{d_0}|a_1-a_2|/M
\]
is \(\ll X^{d_0}\) and \(\gg_{A,B}X^{d_0-1+\delta}\ge c_1 X^\delta\), since \(|a_1-a_2|\ge1\) and \(M\ll X^{1-\delta}\). Therefore (8) holds and (9) applies to all inner correlation intervals, including the intersection of the two constraints \(a_i u\in I\). No estimate has been obtained by assuming derivative cancellation does not occur; (10) proves it cannot occur among the different inverse powers at comparable scale.

### 2.3. Vaughan decomposition and prime exponential sum

For completeness we give the full extraction with coefficient bounds. The arithmetic identities are \(\log=1*\Lambda\) and \(\Lambda=\mu*\log\), where \(1(n)=1\) and * denotes Dirichlet convolution. Let \(\mu_{\le U}\) denote μ restricted to integers at most U and \(\mu_{>U}\) its remainder, and define \(\Lambda_{\le V}\), \(\Lambda_{>V}\) similarly. Split the latter identity and use
\(\mu_{>U}*1=\mathbf 1_{\{1\}}-\mu_{\le U}*1\),
obtaining exactly
\[
 \Lambda=\Lambda_{\le V}
       +\mu_{\le U}*\log-\mu_{\le U}*1*\Lambda_{\le V}
       +\mu_{>U}*1*\Lambda_{>V}.                                \tag{12}
\]
This is the ordinary Vaughan decomposition in the form needed here. Multiply by \(e(F(n)){\bf1}_{n\in I}\) and sum. The first term vanishes for large X since \(I\subset[AX,BX]\) and \(V=X^\delta+O(1)<AX\).

The second term is Type I with a≤U and b arbitrary, coefficient μ(a) and the inner weight \(\log b\). For each fixed a the uniform interval bound (9) is \(O((X/a)X^{-\xi_2})\); partial summation with \(\log b\) costs \(O(\log X)\), since all b are comparable to \(X/a\) and every prefix obeys (9). Summing a yields \(O(X^{1-\xi_2}(\log X)^2)\).

For the third term group the μ and Λ factors into one a≤UV, and write the remaining 1-factor as b. The coefficient of a is
\(\sum_{u v=a,u\le U,v\le V}\mu(u)\Lambda(v)\), whose absolute value is at most \(\sum_{v\mid a}\Lambda(v)=\log a\) (or the usual divisor bound). The exact inner sum has no \(\log b\) weight, and the same Type I argument gives \(O(X^{1-\xi_2}(\log X)^2)\) after summing a≤UV. This handles all prefixes with no assumption of fixed interval length.

For the final term group \(\mu_{>U}*1\) into the first variable a and keep \(\Lambda_{>V}\) as the second variable b. The coefficients satisfy
\[
       |A_a|\le \tau(a),\quad a>U,\qquad
       |B_b|\le\log b,\quad b>V.
\]
For every fixed \(\nu>0\) they are \(O_\nu(X^\nu)\) on the support, by the elementary divisor bound \(\tau(a)=O_\nu(a^\nu)\). Partition a,b into dyadic ranges, cutting at the lower thresholds if needed; there are \(O((\log X)^2)\) pairs of ranges, and any nonempty one has natural sizes \(M,N\) as in §2.2.

On one such dyadic block write
\[
       S=\sum_b B_b\sum_a A_a e(F(ab)){\bf1}_{ab\in I},
\]
where both indices also obey their clipped dyadic bounds. Cauchy–Schwarz in b gives
\[
 |S|^2\le \left(\sum_b|B_b|^2\right)
   \sum_{a_1,a_2} A_{a_1}\overline{A_{a_2}}
         \sum_{\substack{b\ {\rm in\ block}\\a_1b,a_2b\in I}}
                         e(F(a_1b)-F(a_2b)).
\]
The expanded second factor is real nonnegative by its origin; bound it by the sum of absolute values of the terms. The diagonal contributes \(O(M N X^{2\nu})\). Off diagonal, the inner admissible b-range is a single interval (the intersection of the dyadic block and both product conditions), and the exact Type II bound (9)–(11) gives \(O(N X^{-\xi_2})\) for every distinct pair. Since the first factor is \(O(N X^{2\nu})\), this yields
\[
                  |S|^2\ll X^{4\nu} M^2N^2
                                    (1/M+X^{-\xi_2}).
\]
Here \(M\gg X^\delta\) and \(MN\asymp X\). Choose \(\nu>0\) sufficiently small relative to \(\delta,\xi_2\); then the square root gives a fixed power saving in X on each block. Sum the \(O((\log X)^2)\) blocks and absorb logarithms into a smaller positive exponent. Combining all terms of (12), we have
\[
           \sum_{n\in I}\Lambda(n)e(F(n))
                            =O(X^{1-\eta_1})
\]
for a fixed positive \(\eta_1\), uniformly in the parameters of the lemma and every I. Remove higher prime powers at cost \(O(\sqrt X(\log X)^2)\), and apply partial summation with \(1/\log v\) to the uniform prefix estimate on \([AX,BX]\). This proves (5), with perhaps a smaller fixed \(\eta\). Lemma 1 is proved. \(\square\)

## 3. Joint law of rotation directions and target digit phases

In the notation of [A], the actual rotation vector is
\[
             \alpha_{j,h}=Q/p_j^{h+1},
             \qquad T_{j,h}=\{p_1\alpha_{j,h}\}.                    \tag{13}
\]
The slow ratios for the top middling digits are \(\tau_j(\mathbf p/X)=n/p_j^r\).

We claim the following joint convergence, taking the high rotation phases modulo 1:
\[
 \left(\mathbf p/X,\ 
       (\{\alpha_{j,h}\})_{h\le r-3},\
       (\alpha_{j,r-2})_{j\ge2},\
       (T_{j,h})_{j,h}\right)
  \ \Longrightarrow\
 \left(\mathbf a,\ (V_{j,h})_{h\le r-3},\
       (\omega_{j,r-2})_{j\ge2},\
       (U_{j,h})_{j,h}\right).                                  \tag{14}
\]
In particular the independent high-frequency torus directions V are now proven, rather than presumed from the earlier generic nonresonance of the rotation over longer intervals.

The last-layer unwrapped rotation coordinates satisfy exactly
\[
        \alpha_{j,r-2}
          =\frac{Q}{p_j^{r-1}}
          =\frac{\prod_{i\ge2}(p_i/X)}
                         {(p_j/X)^{r-1}},
\]
so their claimed convergence follows once the macroscopic coordinates are included. It suffices to prove convergence for the scale vector and the two collections of torus phases in (14).

Take fixed interval boxes for the macroscopic coordinates and fixed Fourier characters \(\mathbf b\) on the high rotation phases \(h\le r-3\) and \(\mathbf c\) on the entire target phase vector T. If \(\mathbf c\ne0\), sum first in \(p_1\) while fixing the larger primes. The contribution of the high rotation character is independent of \(p_1\) and bounded by one in modulus. The already proved generic separation in [A, Lemma 2] and conditional linear prime estimate [A, eq.(22)] give a uniform positive power saving in this p1 sum for every good larger-prime tuple, for the fixed target character \(\mathbf c\). The fraction of non-good tuples is polynomially small even after restricting to macroscopic boxes. Hence this normalized joint character integral vanishes.

If \(\mathbf c=0\) and \(\mathbf b\ne0\), select a row j containing some nonzero coefficient \(b_{j,h}\) and let \(H_0\le r-3\) be its smallest active h. Keep \(p_1\) and all larger primes other than \(p_j=x\) fixed. The argument of the rotation character is exactly
\[
          \sum_{i\ge2}\sum_{h\le r-3}b_{i,h}\alpha_{i,h}
             =Cx+P\sum_{h=H_0}^{r-3}b_{j,h}x^{-h},               \tag{15}
\]
where \(P=\prod_{i\ge2,i\ne j}p_i\asymp X^{r-2}\), and C depends on the other primes. The degree condition of Lemma 1 holds with \(s_0=r-2\), since \(s_0-H_0\ge1\). The coefficient vector is fixed. The restriction \(p_1<\cdots<p_r\) and the macroscopic boxes restrict x to a subinterval of \([AX,BX]\); endpoints and any strict inequalities remove at most two terms. The uniform nonlinear prime estimate (5) therefore applies directly. Summing over the \(O_r((X/\log X)^{r-1})\) other primes and dividing by the full tuple count \( \asymp (X/\log X)^r\) yields \(o(1)\). This proves vanishing for every nonzero high-phase character.

For both characters zero, the prime number theorem gives convergence of the ordered scaled coordinates exactly as in [A]. Thus all nonconstant torus Fourier characters in the two coordinate collections have vanishing limiting integrals separately and jointly on every fixed macroscopic box. Approximate continuous torus test functions by trigonometric polynomials and continuous macroscopic functions by step functions on fixed rectangles. The negligible order boundaries and the uniform source estimates ensure that the approximations converge. We conclude the independent uniforms and joint convergence (14). The torus variables can also be represented in \([0,1)\) because their limiting uniform distributions have no boundary atoms.

This proof establishes the high-frequency rotation phases at the *actual larger-prime distribution*, not by counting integer pairs and silently dividing a fixed-density error by prime counting factors. The nonlinear prime estimate is exactly what is needed to upgrade qualitative generic Fourier separation to the fixed-first-hit distribution.

## 4. First index law and joint convergence with the count

The earlier all-arity uniform count formula [A, eq.(21)] states, for all good larger-prime tuples,
\[
             W/p_1=L(\mathbf p/X)\prod_{j,h}T_{j,h}
                                      +O(X^{-\epsilon_r}),        \tag{16}
\]
for some fixed \(\epsilon_r>0\), uniformly in p1 and with polynomially negligible exceptional tuples. Together with (14), this gives the claimed count variable jointly with all rotation and target phases, since \(L\) is continuous away from the finitely many macroscopic integer seams \(\tau_j\in\mathbb Z\), which have limiting measure zero.

Fix a positive integer cutoff M for \(\ell\). We use the exact Lucas reduction from [A, §2], not the asymptotic count to infer individual early witnesses. Every potentially attaining k is \(Q\ell\), and the condition is simultaneous digit domination in base \(p_j\) of \(\ell Q/p_j\) by \(p_1Q/p_j\) for \(2\le j\le r\). All most significant digits are automatically ordered for \(\ell\le p_1/2\). For \(h=1,\ldots,r-2\), the digit divided by \(p_j\) differs from the corresponding fractional expression \(\{\ell\alpha_{j,h}\}\) or \(T_{j,h}\) by at most \(1/p_j\); this follows from the exact floor formula [A, eq.(8)]. Thus the comparison can differ from
\[
                        \{\ell\alpha_{j,h}\}<T_{j,h}              \tag{17}
\]
only when the two sides differ by at most \(1/p_j\). The last slow digit comparison is automatically satisfied simultaneously for every fixed \(\ell\le M\), except on an event of probability tending to zero. Indeed its lower fraction is \(\{\tau_j \ell/p_1\}\le O_{A,B,r,M}(X^{-1})\) for large X (before the first wrap), while the target fraction is \(\{\tau_j\}\). If that fraction is larger than a fixed suitable constant times \(1/X\), the same exact rounding formula ensures domination. The failing target event is contained in progressively shrinking neighborhoods of the finitely many integer seams of \(\tau_j\); by macroscopic convergence and their zero limiting measure, its probability vanishes. The constraints \(1\le\ell\le p_1/2\) are automatic for fixed M and large X.

By (14) the limiting target thresholds \(U_{j,h}\) are independent continuous uniforms. Therefore equality between \(\{\ell\omega_{j,h}\}\) and \(U_{j,h}\) has probability zero for every fixed \(\ell,j,h\). The fractional-part functions at the rotation coordinates are continuous at the limit except where \(\ell\omega_{j,h}\) is an integer. For high coordinates \(\omega=V\), these are finitely many uniform-variable atoms with probability zero. For final-layer coordinates, varying \(a_j\) while holding all the other larger coordinates fixed gives
\(\omega_{j,r-2}=\widetilde P/a_j^{r-2}\) with \(\widetilde P>0\); every specified value has at most one solution in \(a_j>0\). Hence these exceptional sets also have zero limiting measure. Consequently (14) implies, for fixed M, convergence of the joint indicators of (17), for all \(\ell\le M\), to the threshold indicators in (2), jointly with the other continuous statistics. The exact digit error neighborhoods shrink to the zero-probability comparison boundaries, so they are negligible as stated. This proves convergence of the capped first-index variable and the count jointly for every fixed cap.

It remains to justify that the cap can be removed. We show that almost every \(\omega\) in (1) is totally irrational modulo 1: for every nonzero integer vector \(\mathbf b\in\mathbb Z^D\), \(\sum b_{j,h}\omega_{j,h}\notin\mathbb Z\) almost surely. If one high-coordinate coefficient is nonzero, condition on all other coordinates; that one independent uniform V has a continuous law, so the probability of any specified integer value is zero. Otherwise only final-layer coefficients \(b_j\) are active. Choose a row j with \(b_j\ne0\) and fix the other larger macroscopic coordinates. Varying \(x=a_j\) in its allowed interval gives the exact function
\[
    \sum_{i\ge2} b_i\omega_{i,r-2}
                   =C_2 x+P_2 b_j x^{-(r-2)},\quad P_2>0.
\]
Its second derivative is nonzero everywhere on that interval because \(r-2\ge1\) and \(b_j\ne0\). Thus each integer level has at most two solutions and measure zero. Fubini on the absolutely continuous ordered sample proves the assertion, and a countable union over integer characters completes total irrationality.

For any such \(\omega\), Weyl's criterion via the geometric sum shows the positive integer orbit \(\ell\omega\bmod1\) is equidistributed on the full D-torus. Since every \(U_{j,h}>0\) almost surely, its positive-volume open threshold box is hit by some finite \(\ell\). Thus \(\mathcal K<\infty\) almost surely. The fixed-cap convergence proves \(\Pr(K>M)\to\Pr(\mathcal K>M)\) for every fixed positive integer M. Letting M tend to infinity gives tightness and permits removal of the cap, jointly with the bounded scaled variables and count by testing bounded continuous functions and controlling the negligible tails. This proves (3) and all the stated first-index probabilities. \(\square\)

## 5. Source scope

[A] Blake Stone, *Typical minimal binomial gcds for every fixed number of comparable prime factors*, January 2, 2027 immediate companion (immutable main/review b69a74827ba241da466a7d278223ab2ed3bf7907, https://github.com/blakestone-x/math/blob/b69a74827ba241da466a7d278223ab2ed3bf7907/Number-Theory/ErdosSzekeresOnishiDavisCuiYang-BinomialGCD-AllFixedComparablePrimeArity-ExactMinimizingColumnMassLaw-700-20270102/proof.md). Its Sections 2–4 establish the exact Lucas reduction and target digit conditions, polynomial generic separation for all fixed arities, uniform count identity (21) and conditional linear-prime estimate (22). We use those theorems directly and do not claim the count law or generic separation as new here. This manuscript proves the new high-rotation-prime-phase independence and the resulting exact first-index law beyond arity three.

[T] Blake Stone, *Typical sharp minima and exact minimizing-column laws for comparable three-prime binomial rows*, immutable https://github.com/blakestone-x/math/blob/4357e0072ee1a81e8c1c68c0d3fa21db1cf8c356/Number-Theory/ErdosSzekeresOnishiCuiYang-BinomialGCD-MinimalValueAndJointMinimizingColumnLaws-ComparablePrimeTriples-700-20270102/proof.md . The first-index rotation hitting law at \(r=3\) is already proved there. We explicitly credit it. The new issue is that genuinely high rotation frequencies occur at larger arity and require a nonlinear *prime* sum bound, not just linear or elementary quadratic sublevel estimates.

[HB] D. R. Heath-Brown, *A New k-th Derivative Estimate for Exponential Sums via Vinogradov's Mean Value*, Proc. Steklov Inst. Math. 296 (2017), 88–103, actual arXiv:1601.04493v3 https://arxiv.org/pdf/1601.04493v3 , printed p.3 Theorem 1 directly read. The improved derivative estimate (6) is used exactly in its stated regime. The Vaughan identity is classical; the direct formula (12) is derived above. We claim no new general prime exponential sum theory or first use of Heath-Brown/Vaughan methods.

The original [ES] Erdős–Szekeres 1978 pp.98–99 (https://static.renyi.hu/~p_erdos/1978-46.pdf) asks for upper-bound equality and uniform savings, not the scoped sampled-comparable first minimum law. The direct prior distinctions in [A,T] include the Price/Tresmontant solution of #700(b), Onishi's upper-equality digit criterion and fixed-cofactor asymptotics, Cui–Yang arXiv:2611.25794 fixed-gcd counts (including fixed number of prime factors and prime exponential sums), and Davis's separate conditioned simultaneous-index/Laurent separation for many divisors of a much larger integer, actual https://itsdavis.com/solved-conjectures/results/erdos-700-binomial-gcd/digits/ lines38–97. Those results are not a novelty claim of this companion. The present work determines precisely the typical location of the first p1-gcd column at every fixed comparable arity, including its dependence with the count already studied in [A].

Fresh current targeted prior queries and full raw WRS 14,045/AIRR 5,340 at 04:11 UTC found only the cited antecedents, WRS-P008139 (different central-binomial gcd excess three), and unrelated convex Erdős–Szekeres and Pascal-window records, not this all-arity first-index law. Director and combinatorics reviewer reconstructed the complete 27,048-byte mathematical proof HARD, with exact Heath-Brown Theorem 1 verified in primary PDF. The broadened canonical own-tree gate found no parallel matching packet apart from the explicitly pinned triple and all-arity count parents. The manuscript is frozen after two independent complete cold reconstructions; any later review does not change its mathematical scope. No assertion for growing arity, unconstrained prime sizes, or the original pointwise #700(a),(c).