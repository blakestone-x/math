# Strong Fredholm determinant corrections for infinite-band operator-valued Kac–Murdock–Szegő matrices

January 2, 2027. Mathematical manuscript.

## 1. Theorem and precise antecedent

This extends the finite-band operator-valued strong Fredholm determinant theorem in our earlier SP-58 paper, immutable repository https://github.com/blakestone-x/math/blob/927191237fa2046885f4444a69f9ea2f01c2e6bc/Numerical-Analysis/SerraCapizzano-BourgetAlvarezLoyaMcMillen-OperatorValuedLocallyToeplitz-StrongFredholmDeterminantExactCorrection-SP58-20270102/proof.md . That paper answers the exact finite-band editorial formulation SP-58 of Open Problems in Numerical Linear Algebra, in the broader operator-valued GLT program RP 5 of Serra-Capizzano. The earlier theorem requires bounded Fourier bandwidth and assumes the positive lower bound both for finite sections and the Laurent symbols. We remove the bandwidth assumption under weighted Fourier summability, retain the exact ordered noncommutative path formula with an \(O(n^{-1})\) error independent of internal dimension, and show that the positive lower bound for the finite sections follows automatically from that of the symbol. This is a stronger determinant theorem for a genuine infinite-band class, not a claim to solve the entire broader operator-valued GLT program. Classical scalar Kac–Murdock–Szegő strong limit theorems and stationary operator-valued Szegő–Widom theorems are explicitly credited.

Let \(\mathcal H\) be any separable complex Hilbert space. For each \(h\in\mathbb Z\), take \(F_h:[0,1]\to\mathfrak S_1(\mathcal H)\) twice continuously differentiable in trace norm, with
\[
 M_4=\sum_{h\in\mathbb Z}(1+|h|)^4
           \sum_{j=0}^2\sup_{x\in[0,1]}
                     \|F_h^{(j)}(x)\|_1 <\infty .                 \tag{1}
\]
Here \(\mathfrak S_1\) denotes the trace class. Define
\[
 F(x,\theta)=\sum_{h\in\mathbb Z}F_h(x)e^{ih\theta},\qquad
 (K_n)_{ij}=F_{i-j}((i+j)/(2n)),\quad 0\le i,j<n .                \tag{2}
\]
Suppose \(I+F(x,\theta)\ge\delta I\) for all \(x,\theta\), for some fixed \(\delta>0\). This means the symbol is Hermitian; its Fourier coefficients then satisfy \(F_{-h}(x)=F_h(x)^*\). In particular each \(K_n\) is Hermitian. All symbol series and their first two derivatives converge uniformly in trace norm. The finite section \(K_n\) is trace class on \(\mathcal H^n\).

**Theorem 1.** Under (1)–(2):

(a) For all sufficiently large n, \(I+K_n\ge(\delta-C_0 n^{-2/3})I\). In particular the real logarithm of its Fredholm determinant is eventually well-defined without a separate positivity hypothesis on finite sections.

(b) Choose a scalar \(C>1\) greater than a common operator upper bound for \(I+K_n\) and \(I+F(x,\theta)\), where the finitely many possibly nonpositive sections are ignored. Put
\[
 r=1-C^{-1},\qquad T_h(x)=r\mathbf1_{h=0}I-C^{-1} F_h(x).
\]
For a closed integer path \(s_0=s_m=0\) of length \(m\), with **unrestricted integer steps**, set
\[
 u_s=\min_l s_l,\quad v_s=\max_l s_l,\quad
 h_l=s_l-s_{l+1},\quad d_l=(s_l+s_{l+1})/2.
\]
Define
\[
\begin{split}
 f_s(x)&=\operatorname{Tr}\left(\prod_{l=0}^{m-1}T_{h_l}(x)
                     -\mathbf1_{\{s=0\}}r^m I\right),\\
 g_s(x)&=\sum_{l=0}^{m-1}d_l\operatorname{Tr}
    \left(T_{h_0}(x)\cdots T_{h_{l-1}}(x)T'_{h_l}(x)
                    T_{h_{l+1}}(x)\cdots T_{h_{m-1}}(x)\right),\\
 B_m&=\sum_{s}\left[
           (1/2+u_s) f_s(0)-(1/2+v_s) f_s(1)
                     +\int_0^1g_s(x)\,dx\right].
\end{split}                                                       \tag{3}
\]
For every fixed m the path sum in (3) converges absolutely. The all-zero path is interpreted exactly as written, never by splitting the trace of the identity. Then the exact strong correction is
\[
 \log\det_F(I+K_n)-\frac{n}{2\pi}\int_0^1\int_{-\pi}^{\pi}
                       \log\det_F(I+F(x,\theta))\,d\theta\,dx
        =-\sum_{m=1}^\infty\frac{B_m}{m}+O(n^{-1}).                \tag{4}
\]
There are constants \(C_1<\infty\), \(D<\infty\), and \(0<\rho<1\), depending only on \(M_4,\delta,C\), such that
\[
 |B_m|\le C_1(1+m)^D\rho^m .                                      \tag{5}
\]
The big-O constant in (4) depends on the same parameters, not the dimension of \(\mathcal H\). Thus the series of aggregated \(B_m/m\) is absolutely convergent and its value does not depend on C.

The proof's main change is to replace finite-band locality by polynomial off-diagonal bounds on **contractive powers**. Only a bounded number of intermediate block positions are summed in any error estimate, not the exponentially many individual paths. This distinction is what makes the entire trace-log series summable regardless of the sizes of the Wiener norms of the coefficients.

## 2. Automatic finite-section positivity

We provide an elementary localization argument, in the spirit of discrete Gårding estimates; no new priority is claimed for the general localization principle.

Fix a real \(C^1\) function \(\phi\) supported in \([-1,1]\), normalized by \(\int_{\mathbb R}\phi^2=1\). For a length scale \(L\ge1\) define the real scalar multiplier
\[
 \phi_t(i)=L^{-1/2}\phi((i-t)/L),\qquad t\in\mathbb R .
\]
For every site i, \(\int_{\mathbb R}\phi_t(i)^2dt=1\). Let
\(\eta(s)=\int\phi(v)\phi(v+s)\,dv\). Then
\[
 1-\eta(s)=\tfrac12\|\phi-\phi(\cdot+s)\|_2^2
                  \le\tfrac12 s^2\|\phi'\|_2^2 .                 \tag{6}
\]
For \(\xi\in\mathcal H^n\), integrate the quadratic form of \(I+K_n\) against the localized vectors \(\phi_t\xi\). This replaces its \((i,j)\)-block by that block times \(\eta((i-j)/L)\), by a change of variables. The identity blocks are unchanged. The norm of the difference is at most \(C L^{-2}\sum_h h^2\sup_x\|F_h(x)\|_1\), by (6) and the simple block Schur test: if blocks are bounded by \(a_{i-j}\) in norm with \(a\in\ell^1(\mathbb Z)\), the operator norm is at most \(\sum_h a_h\), by scalar Young's inequality on the norms of vector coordinates. Hence
\[
 \langle\xi,(I+K_n)\xi\rangle
 \ge \int\langle\phi_t\xi,(I+K_n)\phi_t\xi\rangle\,dt
                                  -C L^{-2}\|\xi\|^2 .            \tag{7}
\]
All these integrations can be performed on the finite spatial section; the estimates hold for the entire \(\mathcal H\).

For a given t put \(x_t=\min(1,\max(0,t/n))\) and let \(\mathscr F_{x_t}\) be the Laurent operator with \((i,j)\)-entry \(F_{i-j}(x_t)\) on \(\ell^2(\mathbb Z;\mathcal H)\). Under Fourier transformation it is multiplication by \(F(x_t,\theta)\), and \(I+\mathscr F_{x_t}\ge\delta I\). On the support of \(\phi_t\) within the finite section, both i and j are within L of t, so \(|(i+j)/(2n)-x_t|\le L/n\); the clamp cannot increase the distance to a point in \([0,1]\). The difference of the compressed frozen Laurent and true matrix on this support therefore has operator norm at most \((L/n)\sum_h\sup_x\|F_h'(x)\|_1\), again by the block Schur test. Consequently
\[
 \langle\phi_t\xi,(I+K_n)\phi_t\xi\rangle
       \ge(\delta-C L/n)\|\phi_t\xi\|^2 .
\]
Integrating and using (7) gives \(I+K_n\ge(\delta-C(L/n+L^{-2}))I\). Choose \(L=n^{1/3}\) for conclusion (a). This argument uses only the weighted second moment of the coefficients and their summable first derivatives. A common upper operator bound follows directly from the same Schur test, and the trace norm of \(K_n\) is at most \(n\sum_h\sup_x\|F_h(x)\|_1\).

## 3. Padded operators and uniform off-diagonal estimates

All subsequent operators act on \(\mathcal K=\ell^2(\mathbb Z;\mathcal H)\). Write \(P_p\) for the projection to its p-th copy of \(\mathcal H\), identifying a block \(P_p A P_q\) with an operator on \(\mathcal H\). For any integer interval or half-line S, let \(P_S\) be its support projection, and for any Laurent operator \(B_x\) with blocks \(T_{p-q}(x)\), define the padded compression
\[
 B_{x,S}=rI+P_S(B_x-rI)P_S .
\]
It acts as the compressed Laurent on S and \(rI\) on the complement. Analogously, for a section based at i, with \(0\le i<n\), set
\[
 S=[-i,n-1-i]\cap\mathbb Z,\quad x=i/n,
\quad A_{n,i}=rI+P_S(A_{n,i}-rI)P_S,
\quad (A_{n,i})_{pq}=T_{p-q}\bigl(x+(p+q)/(2n)\bigr)
                  \quad(p,q\in S).                              \tag{8}
\]
The last equation specifies the nontrivial block in (8); outside S the operator is the scalar \(rI\), with all cross entries zero. It is simply the translated finite section \(I-(I+K_n)/C\), extended by \(rI\), so (a) gives \(\|A_{n,i}\|\le\rho\) for all large n and all i. Similarly the full Laurent, every padded compression, their reflections and \(rI\) have norms at most a fixed \(\rho<1\). We may increase \(\rho\) slightly to ensure \(0<\rho<1\) throughout.

Let \(U_\vartheta\) be the diagonal unitary with entry \(e^{ip\vartheta} I\) at site p. For each of the above operators \(A\), the conjugated operator \(A(\vartheta)=U_\vartheta A U_\vartheta^{-1}\) is \(C^4\) in operator norm: its k-th derivative has blocks \((i(p-q))^k e^{i(p-q)\vartheta} A_{pq}\). This follows by summing the Fourier band decomposition in operator norm, using the block Schur test and (1); the scalar identity band causes no issue at k≥1. All derivatives of order 1 through 4 have norm bounded by a common constant independent of n,i,S,x. For all \(\vartheta\), \(\|A(\vartheta)\|\le\rho\).

For any \(l\ge0\), the k-th derivative of \(A(\vartheta)^l\), \(0\le k\le4\), follows the usual ordered product rule. Each term differentiates at most k factors and leaves the other factors bounded by \(\rho\). There are at most \(C_k(1+l)^k\) terms (expand the k successive product rules), so
\[
 \left\|\frac{d^k}{d\vartheta^k}A(\vartheta)^l\right\|
       \le C_2(1+l)^4 \rho^{l}
                \qquad(0\le k\le4),                            \tag{9}
\]
absorbing the fixed powers \(\rho^{-4}\) in \(C_2\). This includes l=0, with all positive derivatives zero. The \((p,q)\)-block of the derivative of order four is \((i(p-q))^4 e^{i(p-q)\vartheta}(A^l)_{pq}\). Combining k=0 and k=4 proves
\[
 \|(A^l)_{pq}\|\le C_3(1+l)^4\rho^l w(p-q),\qquad
                w(h)=(1+|h|)^{-4}.                             \tag{10}
\]
This argument avoids all questions about domains of an unbounded position operator. It shows the same bound for every padded domain, including left/right half-lines, with constants independent of its size and position.

We use one more kernel sequence
\[
 c_h=C^{-1}\sum_{j=0}^2\sup_x\|F_h^{(j)}(x)\|_1 ,
\]
where increasing one common constant in estimates is always permitted. Thus \(\|T_h-r\mathbf1_{h=0}I\|_1,\|T'_h\|_1,\|T''_h\|_1\le c_h\), and \(\sum_h(1+|h|)^4c_h<\infty\). In particular both sequences \(w,c\) belong to the weighted \(\ell^1\) space with weight \((1+|h|)^2\).

## 4. A bounded-insertion summation rule

We formalize the estimate used repeatedly below. A diagonal block at 0 of a product consisting of at most \(k_0\) power segments \(A_1^{l_1},\ldots,A_k^{l_k}\), separated by at most \(k_0\) special insertions, can be expanded in the intervening block indices. Here \(k_0\) is an absolute constant, not depending on the total power m. Each \(A_j\) is a contraction from §3. Every insertion is a kernel with trace-norm block bound of the form
\[
 \|\Delta_{pq}\|_1\le K\,c_{p-q}(1+|p|+|q|)^b
\]
possibly restricted by a support mask, with b a nonnegative integer, and a scalar coefficient such as \(K=1/n\). The product may include several such insertions; we will use total b at most 2, including extra weights due to sums over i. For clarity, operators with polynomial position factors may be unbounded globally; their **diagonal insertion expressions** are defined by the absolutely convergent block expansion, not as global unbounded products. Whenever the operators are bounded, this block expansion agrees with the usual compressed product, as follows by finite coordinate projections converging strongly and by the absolute trace-norm bound.

Let the successive intermediate sites start and end at 0, their differences be \(h_1,\ldots,h_s\), and put \(\mathcal L=\sum_{\nu=1}^s|h_\nu|\). Each site offset has modulus at most \(\mathcal L\). Use the operator-norm bound (10) for each contraction-power block, and the trace norm for one special insertion (all other insertions can be bounded in operator norm by the same trace bound). This gives a trace norm bound of a polynomial in \(1+m\) times
\(\rho^{\sum l_j}\prod K\) times a summand
\[
 (1+\mathcal L)^b\prod_{\nu=1}^s a_\nu(h_\nu),
                 \qquad a_\nu\in\{w,c\}.
\]
Integer shifts may be zero. The sum over all such block paths with \(\sum h_\nu=0\) is bounded by
\[
 \sum_{h_1,\ldots,h_s\in\mathbb Z}
   (1+\mathcal L)^2\prod_{\nu=1}^s a_\nu(h_\nu)
 \le \prod_{\nu=1}^s\sum_{h\in\mathbb Z}(1+|h|)^2 a_\nu(h)
 <\infty,                                                       \tag{11}
\]
for \(b\le2\), since \(1+\sum |h_\nu|\le\prod(1+|h_\nu|)\). The number s is bounded by \(2k_0\); hence the product of Wiener norms in (11) is a fixed constant, not a constant raised to m. All the expressions used below contain at least one trace-class insertion. In them \(\sum l_j\ge m-k_0\); consequently the bound is of the form
\[
 \operatorname{poly}(1+m)\rho^m\prod K .
\]
There may be a polynomial number of such expressions, indexed by telescoping indices. Increasing the polynomial absorbs that count.

The same estimate remains true when we sum over finite-section base sites i, provided the support masks give an appropriate bound on their number. Specifically, a left-boundary insertion is supported only when at least one of its two sites is \(<-i\), and a right-boundary insertion only when at least one is \(>n-1-i\). For a fixed list of intermediate offsets, the number of base sites \(0\le i<n\) permitting either such mask is at most \(2\mathcal L\) (it is zero if the list is all zero). In a left-only sum over \(i\ge0\), \(\sum i\,\mathbf1_{\{\text{left-outside at some site}\}}\le\mathcal L^2\); in a right-only sum, using j equal to distance of i from the right edge, the analogous weight \(j+1\) has sum at most \(C(1+\mathcal L)^2\). If both left and right masks occur for a single base i, then the list contains two sites separated by at least n, so \(\mathcal L\ge n\). Thus for the sum over i, the simultaneous-masks contribution can be bounded by
\[
 2\mathcal L\,\mathbf1_{\mathcal L\ge n}
                      \le 2\mathcal L^2/n .                     \tag{12}
\]
For the tail of a one-sided defect sum over \(i\ge n\), its number of possible i is also at most \(\mathcal L\mathbf1_{\{\mathcal L\ge n\}}\le\mathcal L^2/n\). All of these estimates preserve (11): the number, weight, or tail indicator replaces the available factor \((1+\mathcal L)^b\), and in each use below the total power does not exceed two.

This rule will always operate on actual blocks of only a few large powers and a few insertions. It is not a uniform estimate on the individual absolute values of the original length-m walk coefficients in (3).

## 5. Bulk Taylor expansion on the same padded section

Write \(x=i/n\) and \(S=[-i,n-1-i]\). In this subsection put \(A=A_{n,i}\) and \(B=B_{x,S}\). Define the first-order insertion
\[
 (E_x)_{pq}=(p+q)T'_{p-q}(x)/2,\quad
 E_{x,S}=P_SE_xP_S.
\]
The first kernel need not be bounded globally; the second is bounded since S is finite, and all its blocks are trace class. The true difference \(\Delta=A-B\) is supported on \(S\times S\). For \(p,q\in S\), Taylor's theorem in trace norm gives
\[
 \|\Delta_{pq}\|_1\le c_{p-q}\frac{|p|+|q|}{2n},\qquad
 \|(\Delta-E_{x,S}/n)_{pq}\|_1
                 \le c_{p-q}\frac{(|p|+|q|)^2}{8n^2}.            \tag{13}
\]
All relevant segment arguments remain in \([0,1]\), so no boundary extension of the symbol is used.

The exact telescoping identity for bounded operators,
\[
 A^m-B^m=\sum_{l=0}^{m-1}A^l\Delta B^{m-1-l},
\]
and another telescoping of \(A^l-B^l\) yield
\[
 A^m-B^m=\sum_{l=0}^{m-1}B^l\Delta B^{m-1-l}
       +\sum_{l=1}^{m-1}\sum_{j=0}^{l-1}
              A^j\Delta B^{l-1-j}\Delta B^{m-1-l}.
\]
Replace \(\Delta\) in the first sum by \(E_{x,S}/n\). In the difference use the second bound of (13); in the double sum use the first bound twice. Each resulting diagonal term is of the form §4 with at most two insertions and three power segments, total position weight at most two, and scalar \(n^{-2}\). Thus, uniformly in n,i,m,
\[
 \left|\operatorname{Tr}(A^m-B^m)_{00}
    -\frac1n\operatorname{Tr}
       \left[\sum_{l=0}^{m-1} B^l E_{x,S}B^{m-1-l}\right]_{00}
 \right|\le \frac{P(m)\rho^m}{n^2}.                              \tag{14}
\]
Hereafter P denotes a fixed polynomial with nonnegative coefficients, allowed to increase by a finite number of fixed sums/products of such polynomials. No dependence on n or \(\dim\mathcal H\) is hidden in P.

Let \(B_x\) now denote the full Laurent and define the absolutely convergent diagonal expression
\[
 g_m(x)=\operatorname{Tr}
          \left[\sum_{l=0}^{m-1}B_x^l E_x B_x^{m-1-l}\right]_{00}. \tag{15}
\]
To replace the truncated insertion in (14) by (15), telescope each power \(B_{x,S}^l-B_x^l\), inserting \(B_{x,S}-B_x\), which has block bound \(c_{p-q}\) with at least one site outside S. The same mask holds for \(E_{x,S}-E_x\), whose block bound is \(c_{p-q}(|p|+|q|)/2\). The difference of the two linear expressions is exactly the sum of the terms changing one of the left power, the E insertion, or the right power, using successive replacement. Each such term has one boundary mask and one position weight from E, possibly both on the same insertion. Every remaining segment is a full or padded contractive power. Summing the absolute trace over i gives an additional weight at most \(2\mathcal L\) as in §4. Hence the total power of \((1+\mathcal L)\) is at most two, and (11) yields
\[
 \sum_{i=0}^{n-1}\left|\operatorname{Tr}
      \left[\sum_l B_{x,S}^l E_{x,S}B_{x,S}^{m-1-l}\right]_{00}
                        -g_m(x)\right|\le P(m)\rho^m.            \tag{16}
\]
Combining (14)–(16) and summing i establishes the exact bulk first-order replacement
\[
 \sum_{i=0}^{n-1}\operatorname{Tr}(A_{n,i}^m-B_{x_i,S_i}^m)_{00}
       =\frac1n\sum_{i=0}^{n-1}g_m(x_i)
                            +O(P(m)\rho^m/n).                   \tag{17}
\]
The function \(g_m\) is \(C^1\) and
\(\sup_x(|g_m(x)|+|g_m'(x)|)\le P(m)\rho^m\). Indeed differentiate the trace-block expressions (15) term by term: each differentiated power is a sum with one additional insertion \(B_x'\), with block bound \(c_{p-q}\); differentiation of E introduces \(T''\), carrying the same single position weight. These block expansions and their derivative expansions converge uniformly by §4, since the coefficient bounds are uniform on the compact x interval. Termwise differentiation is therefore legitimate. The left Riemann sum in (17) differs from \(\int_0^1g_m\) by at most \(P(m)\rho^m/n\).

## 6. Frozen boundary defects without a finite band

Write \(B=B_x\), \(B_L=B_{x,[-i,\infty)}\), \(B_R=B_{x,(-\infty,n-1-i]}\), \(B_{LR}=B_{x,S}\), all padded. Define the absolutely convergent diagonal trace differences of their powers. Let
\[
 d_{L,m}(i,x)=\operatorname{Tr}(B_L^m-B^m)_{00},\quad
 d_{R,m}(j,x)=\operatorname{Tr}(B_{x,(-\infty,j]}^m-B^m)_{00},
             \qquad i,j\ge0 .
\]
Padding and subtracting the scalar baseline imply that a block of \(B_L-B\) equals \(-\bar T_{p-q}(x)\) when p or q is \(<-i\), and zero otherwise, where \(\bar T_h=T_h-r\mathbf1_{h=0}I\). The same holds on the right with threshold \(>n-1-i\). In addition, \(B_{LR}-B_L\) is supported only when at least one site is outside right, while \(B_{LR}-B_R\) is supported only when at least one site is outside left, with both having trace block bound c. The inclusion-exclusion difference
\[
 B_{LR}-B_L-B_R+B
\]
has \(\bar T_{p-q}\) on the support where at least one site is outside left **and** at least one site outside right; zero otherwise. This is exact because block membership in S requires both endpoints to lie in both half-lines.

We claim
\[
 \sum_{i=0}^{n-1}\left|
  \operatorname{Tr}(B_{LR}^m-B_L^m-B_R^m+B^m)_{00}
                     \right|\le P(m)\rho^m/n,                   \tag{18}
\]
with \(x=x_i\) allowed to vary. To verify the algebra in this claim let \(A=B_{LR},\,C'=B_L,\,D'=B_R,\,E'=B\). Write
\[
 A^m-(C')^m-(D')^m+(E')^m
  =\sum_l \left[A^l(A-C')(C')^{m-1-l}
                       -(D')^l(D'-E')(E')^{m-1-l}\right].
\]
For each l put \(k=m-1-l\), and expand its difference as
\[
 (A^l-(D')^l)(A-C')(C')^k
 +(D')^l(A-C'-D'+E')(C')^k
 +(D')^l(D'-E')((C')^k-(E')^k).
\]
Telescope the power differences in the first and third terms. Each resulting product contains either two insertions, one requiring a left mask and the other requiring a right mask, or a single inclusion-exclusion insertion requiring both simultaneously. The remaining factors are contraction powers. Apply (12) and then (11), with no other position weights in this case. The number of terms is polynomial in m, and the total original power lengths are m minus the bounded number of insertions. This proves (18).

The left boundary sum can be replaced by its frozen endpoint x=0, then extended to all \(i\ge0\):
\[
 \sum_{i=0}^{n-1} d_{L,m}(i,x_i)
     =\sum_{i=0}^\infty d_{L,m}(i,0)+O(P(m)\rho^m/n).            \tag{19}
\]
For the first replacement, differentiate the exact telescoping formula
\(B_L^m-B^m=\sum_l B_L^l(B_L-B)B^{m-1-l}\) in x. The boundary insertion or its derivative retains its boundary mask and trace norm bound c. Differentiating another power introduces a \(B_L'\) or \(B'\) insertion, also with block bound c; the total insertion count stays bounded. Multiply the derivative bound termwise by \(x_i=i/n\) and sum over i. The weighted left-mask count \(\le\mathcal L^2/n\) from §4 gives the desired error by (11), uniformly over the x between 0 and \(x_i\). Uniform differentiation follows as in §5 by uniform convergence of these trace-block expansions. For the second replacement, use the same undifferentiated telescoping with its left mask and the tail bound in §4, giving \(P(m)\rho^m/n\). These arguments also show the absolute convergence of \(\sum_{i\ge0}d_{L,m}(i,0)\) and its absolute value bound \(P(m)\rho^m\). The right endpoint satisfies
\[
 \sum_{i=0}^{n-1}d_{R,m}(n-1-i,x_i)
     =\sum_{j=0}^\infty d_{R,m}(j,1)+O(P(m)\rho^m/n),            \tag{20}
\]
by the same reasoning with \(1-x_i=(j+1)/n\); the weighted count for \(j+1\) was included in §4. No reflection or transpose of the block factors is made, so these formulas do not impose commutativity.

For each fixed m, expanded original closed paths give
\[
 \sum_{i\ge0}d_{L,m}(i,x)=\sum_s u_s f_s(x),\qquad
 \sum_{j\ge0}d_{R,m}(j,x)=-\sum_s v_s f_s(x).                    \tag{21}
\]
Indeed the \((0,0)\)-block of a padded power (with 0 inside the padded domain's retained part) contains precisely the paths staying inside that domain, since any crossing block is zero. Relative to the full Laurent, the negative correction for a path is therefore counted exactly \(-u_s\) times on the left and \(v_s\) times on the right. The all-zero path is never missing. Absolute convergence of this fixed-m expansion with the extra path length weight follows from the weighted \(\ell^1\) coefficient bound in (1), using \(\|T_h\|\le r\mathbf1_{h=0}+c_h\), and placing a trace norm on a nonzero step. Since m is fixed here, an exponential in m is harmless. The actual summed boundary defect has the much stronger bound from (19)–(20) and §4. In particular we have not asserted absolute convergence of the individual length-m path terms across all m.

Combining (18)–(21) proves the entire frozen boundary comparison
\[
 \sum_{i=0}^{n-1}\operatorname{Tr}(B_{x_i,S_i}^m-B_{x_i}^m)_{00}
      =\sum_s[u_s f_s(0)-v_s f_s(1)]
                         +O(P(m)\rho^m/n).                      \tag{22}
\]

## 7. Trace-log summation and exact constant

Define
\[
 P_{n,m}=\operatorname{Tr}_{\mathcal H^n}(T_n^m-r^m I),\quad
 a_m(x)=\frac{1}{2\pi}\int_{-\pi}^{\pi}
     \operatorname{Tr}_{\mathcal H}(T(x,\theta)^m-r^m I)\,d\theta,
 \qquad R_{n,m}=P_{n,m}-n\int_0^1 a_m(x)\,dx
\]
with \(T_n=I-(I+K_n)/C,\ T(x,\theta)=I-(I+F(x,\theta))/C\). A telescoping estimate against the baseline gives
\(\|T_n^m-r^mI\|_1\le m\rho^{m-1}\|T_n-rI\|_1\), and the analogous trace-norm bound for the symbol. These expressions are trace class and their series after division by m converge absolutely for each n. Exactly as in the finite-band parent, the convergent trace-log series gives the left side of (4) equal to \(-\sum_{m\ge1}R_{n,m}/m\).

By the block definitions, \(P_{n,m}\) is the sum over \(i=0,\ldots,n-1\) of the diagonal trace of \(A_{n,i}^m-r^m I\), and \(a_m(x)\) is the analogously baseline-subtracted diagonal block trace of the full Laurent. This follows from Fourier transformation and absolute trace-norm convergence for each fixed m. The diagonal differences in (17), (22) have exact trace-class meanings from their absolutely convergent insertion expansions. Thus adding those equations yields
\[
 P_{n,m}=\sum_{i=0}^{n-1}a_m(i/n)
       +\int_0^1g_m(x)\,dx+\sum_s[u_sf_s(0)-v_sf_s(1)]
                                 +O(P(m)\rho^m/n).              \tag{23}
\]
The symbol trace functions satisfy
\(\|a_m'\|_\infty+\|a_m''\|_\infty\le P(m)\rho^m\), by differentiating products on the Fourier symbol side. Each derivative insertion is trace class; for a term with two insertions one uses trace norm for one and operator norm for the other. All remaining factors are contractive with norm \(\le\rho\); the number of insertions and differentiated factors is at most two, hence the bound. The same estimate for \(|a_m|\) follows by baseline telescoping. The left Riemann sum with endpoint correction, by integrating the Taylor expansion or the elementary trapezoidal error, gives
\[
 \sum_{i=0}^{n-1}a_m(i/n)
     =n\int_0^1a_m(x)\,dx+\tfrac12a_m(0)-\tfrac12a_m(1)
                                  +O(P(m)\rho^m/n).              \tag{24}
\]
For every fixed m the absolutely convergent full original path expansion gives \(a_m(x)=\sum_s f_s(x)\), \(g_m(x)=\sum_s g_s(x)\). The second identity follows from (15) by expanding each contraction power: the derivative insertion along the path has its prescribed midpoint \(d_l\). Absolute convergence with this one position weight is again immediate from (1) for fixed m. The all-zero baseline-subtracted path is handled separately and exactly, as in (3).

Consequently (23)–(24) show
\[
 |R_{n,m}-B_m|\le P(m)\rho^m/n .                                  \tag{25}
\]
By §5 and §6 the aggregated bulk and boundary coefficients and the endpoint traces each satisfy \(P(m)\rho^m\) bounds, giving (5) with a suitably larger polynomial. The series of the right sides of (25) divided by m is bounded by a constant times \(n^{-1}\). Summing the trace-log identity proves (4). This completes the proof of the infinite-band extension, with genuine infinite-dimensional trace-class estimates throughout.

## 8. Scope and prior distinctions

The original finite-band result is the cited immutable SP-58 parent. Its primary broader context is Stefano Serra-Capizzano, *Spectral theory of matrix-sequences: perspectives of the GLT analysis and beyond*, arXiv:2509.19544v1, https://arxiv.org/html/2509.19544v1, §3 RP 5, on operator-valued generalized locally Toeplitz sequences; the exact strong correction in that paper is the editorial NLA problem SP-58, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/eigenvalues-and-inverse-problems/SP-58/README.md , and no general RP 5 resolution is claimed here. Classical Kac–Murdock–Szegő matrices with scalar smooth coefficients and their strong determinant formula were studied by Kac, Mejlbo–Schmidt, Ehrhardt and others; in particular Alain Bourget, Allen Alvarez Loya and Tyler McMillen, *Spectral asymptotics for Kac-Murdock-Szegő matrices*, arXiv:1610.00084v1, https://arxiv.org/html/1610.00084v1, §3 including classical scalar strong trace/determinant and §3.3 variable-coefficient discussion, supply important antecedents. We credit T. Ehrhardt and B. Shao, *Asymptotic behavior of variable-coefficient Toeplitz determinants*, J. Fourier Anal. Appl. (2001), and B. Shao, *A trace formula for a class of variable-coefficient block Toeplitz matrices*, Integral Equations Operator Theory 45 (2003), 359–374, for variable-coefficient finite-block trace formulas, and the classical stationary (x-independent) scalar/matrix and operator-valued Szegő–Widom setting. We do not claim first stationary operator-valued formula, first finite-dimensional varying trace formula, or first general discrete localization inequality. The distinctive conclusion is the nonstationary midpoint operator-valued trace-class strong correction, quantitative uniform \(O(n^{-1})\), with unrestricted Fourier bandwidth and automatic strict positivity of the finite sections under (1)–(2).

The fourth moment assumption is a clean sufficient condition and is not asserted to be sharp. In particular no claim is made for arbitrary rough Fourier symbols, nonsmooth x-dependence, singular symbols, or unbounded internal operators. The earlier absolutely continuous/Rajchman x-dependence companion is a separate finite-band theorem, not silently extended by this manuscript. Current exact gate and independent proof audits pending. No Lean or external peer-review claim.
## 9. Exact analytic infinite-band and noncommuting test case

The theorem applies to genuine infinite-band symbols. Here is an independent exact determinant calculation with varying coefficients and noncommuting Fourier blocks. It is only a test case, not a substitute for the proof.

Choose linearly independent nonorthogonal vectors \(u,v\in\mathbb C^2\), put \(P=uu^*,Q=vv^*\) and \(V=[u\ v]\in GL_2(\mathbb C)\). Their rank-one matrices do not commute (if they commuted, their distinct ranges would be orthogonal). Take real \(a\) and \(0<\gamma<1\). Let
\[
   I+F(x,\theta)=e^{2ax}\left[Q+
                  \frac{1-\gamma^2}{1-2\gamma\cos\theta+\gamma^2}P\right].
\]
This is uniformly strictly positive because the bracket equals \(V\,\operatorname{diag}((1-\gamma^2)/(1-2\gamma\cos\theta+\gamma^2),1)V^*\) with positive bounded diagonal entries. Its Fourier coefficients decay geometrically after subtracting \(I\) in the zero band, so (1) holds with all finite Fourier moments. The zero-band coefficient \(e^{2ax}(P+Q)-I\) does not commute with any nonzero-band coefficient \(e^{2ax}\gamma^{|h|}P\). Thus the example is not a diagonal symbol in one fixed unitary basis.

Let \(R_n\) be the scalar correlation matrix \((\gamma^{|i-j|})_{0\le i,j<n}\), and \(D_n=\operatorname{diag}(e^{ai/n})_{0\le i<n}\). The midpoint section has exactly
\[
 I+K_n=(D_n\otimes I_2)(R_n\otimes P+I_n\otimes Q)(D_n\otimes I_2).
\]
Congruence of the middle term by the fixed block \(I_n\otimes V\) identifies its determinant with \(|\det V|^{2n}\det R_n\). Subtracting from each row i, in descending order \(i=n-1,\ldots,1\), \(\gamma\) times its preceding row, makes \(R_n\) upper triangular with diagonal \(1,1-\gamma^2,\ldots,1-\gamma^2\). Therefore
\[
 \log\det(I+K_n)=2a(n-1)+2n\log|\det V|+(n-1)\log(1-\gamma^2).
\]
The symbol determinant is
\[
 e^{4ax}|\det V|^2\frac{1-\gamma^2}{1-2\gamma\cos\theta+\gamma^2}.
\]
Since the mean Fourier logarithm of \(1-2\gamma\cos\theta+\gamma^2\) is zero (expand \(\log(1-\gamma e^{i\theta})\) in its absolutely convergent power series), the leading term in (4) is \(n[2a+2\log|\det V|+\log(1-\gamma^2)]\). Thus the entire strong correction for this example equals
\[
                 -2a-\log(1-\gamma^2)
\]
for every n, independently of the auxiliary C. This uses no bandwidth truncation or limit in the internal matrix dimension; it supplies an exact independent consistency check for the varying infinite-band theorem.

## 10. Closed resolvent formula for the noncommutative bulk correction

The bulk part of (4), i.e.
\[
 {\cal B}(H)=-\sum_{m\ge1}\frac1m\int_0^1g_m(x)\,dx,\quad
 H(x,\theta)=I+F(x,\theta),
\]
has a direct formula independent of the auxiliary C. Write \(R_s=(H+sI)^{-1}\), \(s\ge0\), and \(H_x,H_\theta\) for the partial derivatives of the symbol. Then
\[
 \boxed{\displaystyle
 {\cal B}(H)=-\frac{i}{2}\int_0^1\int_{-\pi}^{\pi}\int_0^\infty
       \operatorname{Tr}\left[
 H_\theta R_s H_x R_s^2-H_\theta R_s^2 H_x R_s\right]
                     \,ds\,\frac{d\theta}{2\pi}\,dx .}            \tag{26}
\]
This separates the potentially noncommutative bulk effect from the two classical frozen-boundary terms and the left-grid endpoint correction. In particular the bulk term vanishes for a scalar symbol or if the symbol and derivatives commute pointwise. We prove (26) directly from the ordered path formula, without a factorization convention.

In any fixed closed path \(s_l=-\sum_{j<l}h_j\), so
\(d_l=-\sum_{j<l}h_j-h_l/2\). A factor \(h_j\) in the zero Fourier coefficient can be replaced by \((1/i)\partial_\theta\) acting on the j-th factor. Denote \(T=T(x,\theta)=I-H/C\) and use the normalized integral \(\langle\cdot\rangle_\theta\). In the first sum in d_l put \(k=l-j-1\); by cyclic permutation within the trace there are \(m-k-1\) identical terms for that k. The second term of d_l differentiates the \(T_x\) insertion itself, independent of its location after cycling. This gives
\[
 \frac{g_m(x)}{i}
 =\sum_{k=0}^{m-2}(m-k-1)
       \big\langle\operatorname{Tr}
          (T_\theta T^k T_x T^{m-2-k})\big\rangle_\theta
 +\frac m2\big\langle\operatorname{Tr}(T_{x\theta}T^{m-1})
                    \big\rangle_\theta .
\]
These manipulations are valid for each fixed m by absolute convergence of the weighted Fourier expansions; all traces contain the trace-class derivative. The sign is due to \(-h=i(ih)\). Periodic integration by parts in \(\theta\), using the ordered derivative of \(T^{m-1}\), gives
\[
 \big\langle\operatorname{Tr}(T_{x\theta}T^{m-1})\big\rangle_\theta
 =-\sum_{k=0}^{m-2}\big\langle
          \operatorname{Tr}(T_\theta T^k T_x T^{m-2-k})
                                  \big\rangle_\theta .
\]
Here the sum over k is reversed when cycling the \(T_\theta\) to the first position. Thus
\[
 g_m(x)=i\sum_{k=0}^{m-2}(m/2-k-1)\big\langle
          \operatorname{Tr}(T_\theta T^k T_x T^{m-2-k})
                                  \big\rangle_\theta .           \tag{27}
\]
The m=1 term is zero (the zero path has \(d_0=0\)). All differentiations and integrations by parts are valid in trace norm by (1).

Put \(u=k,\ v=m-2-k\). Then the coefficient of the trace in \(-g_m/m\) is \(-i(v-u)/(2(u+v+2))\). Insert
\((u+v+2)^{-1}=\int_0^1 t^{u+v+1}dt\), and let \(S_t=(I-tT)^{-1}\). The two sums weighted by u and v respectively are differentiated geometric series:
\[
 \sum_{j\ge0}t^j T^j=S_t,\qquad
 \sum_{j\ge0}j t^j T^j=tT S_t^2=S_t^2-S_t .
\]
Therefore summation of (27), including the t integral, gives
\[
 {\cal B}(H)=-\frac i2\int_0^1\int_{-\pi}^{\pi}\int_0^1
 t\,\operatorname{Tr}\left[
 T_\theta S_t T_x S_t^2
               -T_\theta S_t^2 T_x S_t\right]
                   dt\,\frac{d\theta}{2\pi}\,dx .
\]
All series are absolutely convergent after taking traces, since \(\|T\|\le\rho<1\), the derivative trace norms are bounded, and the factor \(|v-u|\) grows at most linearly in \(u+v\). Finally \(T_\theta=-H_\theta/C,\ T_x=-H_x/C\). Change variable \(s=C(1-t)/t\), so \(S_t=(C/t)(H+sI)^{-1}\), \(ds=-C\,dt/t^2\). The scalar multiplier of the transformed trace is \(t(C/t)^3/C^2=C/t^2\); hence it cancels exactly with the Jacobian, with interval limits reversed. This gives (26). The final integral is absolutely convergent since \(\|R_s\|\le(\delta+s)^{-1}\) and \(\|H_\theta\|_1,\|H_x\|\) are uniformly bounded. The two trace terms have conjugate values by taking adjoints and cyclically permuting, so (26) is real, as it must be. No external trace formula beyond the already proved strong expansion is needed.


## 11. Quantized geometric bulk correction for two-band isospectral symbols

Let the internal Hilbert space be finite dimensional, let \(P(x,\theta)\) be a smooth orthogonal projection on the two-torus (the \(x\) period is 1), and assume that \(P(0,\theta)=P(1,\theta)=P_*\) is independent of \(\theta\). Let
\[
 H(x,\theta)=aP(x,\theta)+b(I-P(x,\theta)),\qquad a,b>0.
\]
The signed first Chern number convention used here is
\[
 c_1(P)=\frac{1}{2\pi i}\int_0^1\int_{-\pi}^{\pi}
 \operatorname{Tr}\big(P[P_x,P_\theta]\big)\,d\theta\,dx\in\mathbb Z .
\]
The integrality is the classical projection formula for the first Chern class, with the stated orientation. Smoothness gives the weighted Fourier hypotheses of Theorem 1.

**Corollary.** For the positive finite midpoint sections \(I+K_n\) of \(H\) in Theorem 1,
\[
 \log\det(I+K_n) =
 n\big(\operatorname{rank}P\log a+\operatorname{rank}(I-P)\log b\big)
 +\left(\frac{a^2-b^2}{2ab}-\log\frac ab\right)c_1(P)+O(n^{-1}).
 \tag{27}
\]
In particular the order-one term is not determined by the eigenvalues of the symbol, even together with the full endpoint matrices. Every integer multiple in (27) occurs with two-dimensional internal space and a finite Fourier band.

**Proof.** Write \(Q=I-P\), \(r_a=(a+s)^{-1}\), \(r_b=(b+s)^{-1}\), so \(R_s=r_aP+r_bQ\). The differentiated projection identity gives \(PP_jP=QP_jQ=0\) for \(j=x,\theta\). The two terms in (26), decomposed into their two diagonal trace blocks, therefore satisfy
\[
\begin{aligned}
 &\operatorname{Tr}(H_\theta R_sH_xR_s^2-H_\theta R_s^2H_xR_s)\\
 &=(a-b)^2(r_b r_a^2-r_b^2r_a)
 \big(\operatorname{Tr}(PP_\theta QP_xP)-\operatorname{Tr}(QP_\theta PP_xQ)\big)\\
 &=-\frac{(a-b)^3}{(a+s)^2(b+s)^2}
 \operatorname{Tr}\big(P[P_\theta,P_x]\big).
\end{aligned}
\]
In the second trace use cyclicity to put \(P_x\) first after \(P\). The normalized integral of the final commutator is \(-i c_1(P)\). The endpoint frozen defect terms vanish: every closed walk with a nonzero step has a zero endpoint Fourier factor, and the zero-step walk has zero excursions. The remaining endpoint term is zero because the endpoint symbols coincide. Thus (26) equals
\[
 \frac{(a-b)^3}{2}c_1(P)
 \int_0^\infty\frac{ds}{(a+s)^2(b+s)^2}.
\]
For \(a\ne b\), differentiate the scalar resolvent integral
\(\int_0^\infty((a+s)(b+s))^{-1}ds=\log(b/a)/(b-a)\) once in each variable. The last integral is
\[
 \frac{1/a+1/b}{(b-a)^2}
 -\frac{2\log(b/a)}{(b-a)^3}.
\]
This proves (27); for \(a=b\) the symbol is constant and both terms vanish directly.

To realize any \(k\in\mathbb Z\), use the Pauli matrices and \(P=(I+\mathbf n\cdot\boldsymbol{\sigma})/2\). On \(0\le x\le1/2\) choose a smooth polar angle \(f\) increasing from \(0\) to \(\pi\), constant near both ends, and put
\[
 \mathbf n=(\sin f\cos(k\theta),\sin f\sin(k\theta),\cos f).
\]
On the second half return smoothly from \(f=\pi\) to \(f=0\), constant near the seams, with azimuth zero. This gives a smooth torus map with constant endpoint projection. The Pauli multiplication identity yields
\[
 c_1(P)=\frac{1}{4\pi}\int\mathbf n\cdot(\mathbf n_x\times\mathbf n_\theta)\,dx\,d\theta=k.
\]
Indeed the first half contributes \(2\pi k\int f'\sin f\,dx/(4\pi)=k\), and the second half has \(\mathbf n_\theta=0\). Only Fourier modes \(0,\pm k\) occur. This also supplies finite-band examples for the previously published parent theorem. Neither the Chern-Weil identity nor the general relation between Berry curvature and semiclassical trace corrections is claimed new here; the conclusion is the exact coefficient for finite midpoint locally Toeplitz determinants with their endpoints held fixed.

A closely related classical framework is the operator-valued Weyl semiclassical trace and transport calculus, including H.-M. Stiepan and S. Teufel, *Semiclassical approximations for Hamiltonians with operator-valued symbols*, arXiv:1201.4608, especially the first-order Berry-curvature corrections to equilibrium expectations. That antecedent is acknowledged; (27) is the explicit strong determinant limit for discrete finite midpoint sections and constant matching endpoints, not a claim of priority for the underlying geometric corrections.

Independent numerical sign check (not part of the proof): for a=2, b=1, k=1, use the quintic smoothstep constrained to the first and last interior subintervals [1/16,7/16] and [9/16,15/16], giving C² plateau joins and Fourier modes 0,±1. Each nontrivial coupling forms a disjoint two-coordinate block, whose determinant is its two diagonal factors minus the squared off-diagonal entry. Summing their logarithms and subtracting n log 2 gives .0540942711, .0554707978, .0561614505, .0565070893, .0566799486, .0567663832 at n=64,128,256,512,1024,2048 respectively, consistent in sign and O(1/n) rate with the exact limit .05685281944.

## 12. Verification and novelty scope

Independent mathematical audits: director, combinatorics and prior-art lanes each reconstructed the infinite-band localization and summed trace-log proof and the full ordered-path to bulk-resolvent and Chern corollaries (HARD). The independent director and combinatorics reviews also checked the analytic noncommuting determinant example. Fresh broad current WRS 14,045 and AIRR 5,377 records at 11:23 UTC on January 2, 2027 yielded no exact operator-valued infinite-band locally Toeplitz strong Fredholm correction. Focused present literature searches of KMS, strong Toeplitz determinants, semiclassical trace/Berry/Chern correction combinations yielded classical adjacent stationary Szegő–Widom and adiabatic operator-symbol results, not an exact finite midpoint theorem or its explicit Chern coefficient. The finite-band theorem is expressly credited as the immutable prior result; this paper extends it, not a second solution of its original source question. No Lean verification or external peer review is claimed.
