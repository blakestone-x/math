# The sharp dimension-free trace modulus of Fisher–Bures information: a double logarithm

Blake Stone — January 1, 2027

## Abstract

For a fixed bounded Hermitian generator on a finite-dimensional quantum state space, the symmetric logarithmic derivative Fisher information is continuous in trace distance, with a known dimension-free square-root bound and sharp fixed-rank squared-logarithmic Lipschitz dependence. We prove the optimal uniform modulus when the dimension or rank is allowed to grow:
\[
     \varepsilon\bigl(1+\log\log(e^e/\varepsilon)\bigr)^2 .
\]
More precisely the optimal simultaneous rank and distance dependence is
\[
 \varepsilon\left(1+\min\{\log(k+1),\log\log(e^e/\varepsilon)\}\right)^2
\]
when one state has rank at most \(k\). The upper bound uses a one-sided cutoff in the logarithmic spectral-ratio multiplier for the optimal symmetric logarithmic derivative. Its operator norm is logarithmic in cutoff depth, whereas the removed rows have exponentially small state-weighted squared norm. Comparing two states through their common positive join and integrating along positive additions converts the cutoff depth into \(\log(1/\varepsilon)\). The matching lower bound uses a logarithmic discrete Hilbert-matrix example at dimension proportional to \(\log(1/\varepsilon)\), with a quantitative Sylvester-equation stability estimate. This resolves the uniform precision-scale interpolation not addressed by the preceding rank estimate. It gives a substantially stronger dimension-free state-approximation guarantee than the square-root bound, and proves that true dimension-free linear continuity remains impossible.

## 1. Exact problem, previous results, and theorem

For a density matrix \(\rho\) on \(\mathbb C^d\) and a Hermitian matrix \(A\), write
\[
 I(\rho;A)=2\sum_{i,j:\lambda_i+\lambda_j>0}
       \frac{(\lambda_i-\lambda_j)^2}{\lambda_i+\lambda_j}
       |A_{ij}|^2 ,
\tag{1}
\]
where \(\rho=\operatorname{diag}(\lambda_i)\) in the basis used for the entries of \(A\). This is the symmetric logarithmic derivative Fisher information for the unitary tangent with generator \(A\), with the same Fisher–Bures normalization as Minervini–Patel–Wilde [MPW], Eq. (24). We use the same scalar expression for positive semidefinite, not necessarily normalized matrices; it is homogeneous of degree one in its first argument.

The question in [MPW, Section VI, printed p. 10] concerns trace approximation of rank-\(k\) states by faithful Gibbs states in the same unitary circuit, asking for precise continuity estimates of their information matrices. The earlier companion [P] establishes the sharp finite-dimensional and rank-dependent Fisher–Bures Lipschitz orders, including lower examples from the discrete Hilbert transform, and distinguishes the Wigner–Yanase and Kubo–Mori cases. It credits the dimension-free Bures-distance continuity bound of Augusiak et al. [A], also Oszmaniec et al. [O], which gives the order \(\sqrt{\varepsilon}\) in trace norm. The weighted cutoff mechanism and matching precision-scale interpolation below are distinct. We do not claim a new first continuity theorem, nor a result for arbitrary state-dependent generator changes.

For \(0<\varepsilon\le1/2\) put \(L_\varepsilon=1+\log\log(e^e/\varepsilon)\), with all logarithms natural. Define the worst-case modulus
\[
 \omega_k(\varepsilon)=\sup\{|I(\rho;A)-I(\sigma;A)|:\ d\ge2,\ 
       \rho,\sigma\text{ density matrices on }\mathbb C^d,\ 
       \operatorname{rank}\rho\le k,\ 
       \|\rho-\sigma\|_1\le\varepsilon,\ \|A\|\le1,\ A=A^*\},
\tag{2}
\]
for integer \(k\ge1\). Omitting the rank restriction defines \(\omega_\infty(\varepsilon)\). The trace norm in (2) is the full Schatten 1 norm, not half that norm.

**Theorem.** There are absolute constants \(c,C>0\) such that for all \(0<\varepsilon\le1/2\) and \(k\ge1\),
\[
 c\varepsilon\bigl(1+\min\{\log(k+1),\log\log(e^e/\varepsilon)\}\bigr)^2
 \le\omega_k(\varepsilon)\le
 C\varepsilon\bigl(1+\min\{\log(k+1),\log\log(e^e/\varepsilon)\}\bigr)^2 .
\tag{3}
\]
The unrestricted version satisfies
\[
                  c\varepsilon L_\varepsilon^2
      \le\omega_\infty(\varepsilon)
      \le C\varepsilon L_\varepsilon^2 .
\tag{4}
\]
The lower order remains valid even if \(\sigma\) is required to be faithful and \(\rho\) rank deficient in its ambient space. Since every faithful density matrix is Gibbs for the Hermitian Hamiltonian \(-\log \sigma\) at inverse temperature one, this applies directly to the general faithful-input formulation of [MPW]. No additional locality, conditioning or energy norm bound on that Hamiltonian is imposed.

The constants in (3) are not asserted numerically optimal. The exact two-parameter *order* and dimension-free scale are optimal. The new upper result is stronger than the square-root bound and combines with [P]'s optimal rank bound; the lower proof below makes the dependence simultaneous instead of taking the state difference to zero after artificially fixing a dimension.

## 2. SLD and differentiated variational formula

For \(\tau>0\) (not necessarily trace one), the Hermitian symmetric logarithmic derivative \(L=L_\tau\) is the unique solution
\[
             \tau L+L\tau=2i[\tau,A].
\tag{5}
\]
Thus in a spectral basis for \(\tau\) with positive eigenvalues \(p_i\),
\[
    (L_\tau)_{ij}
      =2i\frac{p_i-p_j}{p_i+p_j}A_{ij}
      =2i\tanh\!\left(\frac{\log p_i-\log p_j}{2}\right)A_{ij}.
\tag{6}
\]
The variational formula (in the normalization (1)) is
\[
 I(\tau;A)=\max_{L=L^*}\operatorname{Tr}\tau(2i[A,L]-L^2),
 \qquad
 G_\tau=2i[A,L_\tau]-L_\tau^2 .
\tag{7}
\]
Indeed differentiating the quadratic expression in \(L\) gives (5), and the difference between its maximum and its value at any other Hermitian \(L\) is \(\operatorname{Tr}\tau(L-L_\tau)^2\). Substitution of (6) gives (1). All these formulas are classical and used here as in [P]. Since the Sylvester operator \(\tau X+X\tau\) is invertible when \(\tau>0\), \(L_\tau\) depends smoothly on \(\tau\) there. For any differentiable positive definite path \(\tau_t\), differentiation of (7) at its maximizing argument, whose \(L\)-derivative vanishes, gives
\[
              \frac{d}{dt}I(\tau_t;A)=\operatorname{Tr}\dot\tau_t G_{\tau_t}.
\tag{8}
\]

For use with rank-deficient matrices, if \(\tau\) is supported on a projection \(P\), put \(Q=I-P\) and \(A_P=PAP|_{P\mathbb C^d}\). Directly from (1),
\[
 I(\tau;A)=I(\tau|_P;A_P)+4\operatorname{Tr}\tau PAQAP .
\tag{9}
\]
The first term includes any kernel inside \(P\). The second is linear in \(\tau\), and \(0\le PAQAP\le\|A\|^2 P\). This exact compression identity is also in [P]. We will use a fixed support projection containing all states on the comparison path, so the compression contribution is always bounded by \(4\|A\|^2\) times the trace norm of their difference. Continuity at a fixed-dimensional singular endpoint follows either from [P]'s dimension estimate or directly from the continuous coefficient in (1): along any sequence of states, compactness of the unitary diagonalizing bases and continuity in the nonnegative eigenvalues (the ratio at two zeros is set to zero) give the same limiting expression.

## 3. A one-sided cutoff with logarithmic multiplier bound

The essential observation is that matrix entries on the small-eigenvalue *row* side can be ignored with a small error in a weighted norm, even when their unweighted operator norm is large.

Let \(R\ge2\), and fix a \(C^\infty\) function \(\chi:\mathbb R\to[0,1]\) that equals zero on \((-\infty,-1]\), one on \([0,\infty)\), with bounded first two derivatives. Set
\[
 \begin{split}
 h_R(x)&=\chi(x+R)\bigl(\tanh(x/2)-1\bigr),\\
 g_R(x)&=1+h_R(x),\qquad
 e_R(x)=\tanh(x/2)-g_R(x).
 \end{split}
\tag{10}
\]
Then \(e_R(x)=0\) for \(x\ge-R\) and \(|e_R(x)|\le2\) everywhere. In particular it is a **one-sided** error: it concerns eigenvalue ratios with row eigenvalue much smaller than column eigenvalue. No symmetry or Hermiticity of the cutoff matrix itself is required.

We give the precise scalar Fourier estimate:
\[
                  \|\widehat h_R\|_{L^1(\mathbb R)}
                      \le C_0(1+\log R).
\tag{11}
\]
Use the transform \(\widehat h_R(\xi)=\int h_R(x)e^{-i\xi x}dx\). Since \(\tanh(x/2)-1\) is bounded by 2 and decays exponentially as \(x\to+\infty\), and the left cutoff is zero beyond \(-R-1\), we have \(\|h_R\|_1\le C(1+R)\). The derivative and second derivative of \(\tanh(x/2)\) are integrable on \(\mathbb R\). The additional terms from differentiating the cutoff are supported in the fixed-width interval \([-R-1,-R]\) with uniformly bounded derivatives. Thus \(\|h_R'\|_1+\|h_R''\|_1\le C\). Integration by parts (the function and its first derivative vanish at both infinities) gives
\[
 |\widehat h_R(\xi)|\le C\min(1+R,|\xi|^{-1},|\xi|^{-2}).
\]
Integrating over \(0\le|\xi|\le1/R\), \(1/R\le|\xi|\le1\), and \(|\xi|\ge1\) yields (11). Both function and transform are integrable, so Fourier inversion holds.

For positive \(\tau\) define the matrix \(\widetilde L=\widetilde L_{\tau,R}\) with entries \(2i g_R(\log p_i-\log p_j)A_{ij}\). Fourier inversion writes it as
\[
 \widetilde L=2i A+\frac{2i}{2\pi}\int_{\mathbb R}
            \widehat h_R(\xi)\,\tau^{i\xi}A\tau^{-i\xi}\,d\xi .
\tag{12}
\]
The matrices \(\tau^{i\xi}\) are unitary, and the integral is absolutely convergent in operator norm. Equation (11) proves the dimension-free estimate
\[
                     \|\widetilde L\|\le C_1(1+\log R)\|A\|.
\tag{13}
\]
The original \(L_\tau\) is Hermitian; \(\widetilde L\) generally is not, which causes no difficulty in the Hilbert–Schmidt estimates below.

Let \(E=L_\tau-\widetilde L\). If \(E_{ij}\ne0\) then \(p_i<e^{-R}p_j\) by (10), and \(|E_{ij}|\le4|A_{ij}|\). It follows that
\[
 \begin{split}
 \|\tau^{1/2}E\|_{\rm HS}^2
 &=\sum_{i,j}p_i|E_{ij}|^2\\
 &\le16e^{-R}\sum_{i,j}p_j |A_{ij}|^2
 \le16e^{-R}(\operatorname{Tr}\tau)\|A\|^2 .
 \end{split}
\tag{14}
\]
This weighted error is the advantage of choosing a cutoff that returns to the positive limiting value at very negative logarithmic ratio. A symmetric cutoff of large ratios would discard important large-eigenvalue rows and would not give (14). The compensation for the asymmetry is simply that we estimate a left-weighted norm of a possibly non-Hermitian approximation; no variational admissibility of \(\widetilde L\) is claimed or needed.

## 4. Positive additions and the universal double-log modulus

Suppose \(B\ge0\), \(\operatorname{Tr}B=b\in(0,1/2]\), \(\rho\ge0\) is a density matrix, and \(\tau_t=\rho+tB\), \(0\le t\le1\). Let \(P\) support \(\rho+B\). For every \(t>0\) the compression \(\tau_t|_P\) is strictly positive, and \(B\) is supported on \(P\). The generator compression has norm at most \(\|A\|\); in this section all SLDs and estimates refer to that compression. The additional term of (9) is linear and is accounted for at the end. In particular
\[
       B\le t^{-1}\tau_t,\qquad \operatorname{Tr}\tau_t=1+tb\le 3/2 .
\tag{15}
\]

For the SLD at \(\tau_t\), use (13) and (14) with any \(R\ge2\). The positive-order inequality in (15) applies to the positive matrix \(EE^*\), so
\[
 \begin{split}
 \|B^{1/2}L_{\tau_t}\|_{\rm HS}
 &\le \|B^{1/2}\widetilde L\|_{\rm HS}
                   +\|B^{1/2}E\|_{\rm HS}\\
 &\le C_2\|A\|\bigl(\sqrt b(1+\log R)+t^{-1/2}e^{-R/2}\bigr).
 \end{split}
\tag{16}
\]
For the first part, \(\operatorname{Tr}B\widetilde L\widetilde L^*\le b\|\widetilde L\|^2\); for the second, \(\operatorname{Tr}BEE^*\le t^{-1}\operatorname{Tr}\tau_t EE^*\). Choose
\[
                         R=R(t,b)=\log(e^2/(bt)).
\tag{17}
\]
Because \(b\le1/2\) and \(t\le1\), this is bigger than two. The error term in (16) is \(e^{-1}\sqrt b\). Hence
\[
                 \|B^{1/2}L_{\tau_t}\|_{\rm HS}
                   \le C_3\sqrt b(1+\log R(t,b))\|A\|.
\tag{18}
\]

The derivative (8) with \(\dot\tau_t=B\) obeys
\[
 \begin{split}
 \left|\frac{d}{dt}I(\tau_t;A_P)\right|
 &\le 4\|B^{1/2}A_P\|_{\rm HS}\|B^{1/2}L_{\tau_t}\|_{\rm HS}
                         +\|B^{1/2}L_{\tau_t}\|_{\rm HS}^2\\
 &\le C_4\,b(1+\log R(t,b))^2\|A\|^2 .
 \end{split}
\tag{19}
\]
The first line follows by applying Hilbert–Schmidt Cauchy–Schwarz to both terms of the commutator trace in (7), using Hermiticity of \(A_P\) and the original \(L_{\tau_t}\). For example \(\operatorname{Tr}B A_P L_{\tau_t}=\operatorname{Tr}[(A_P B^{1/2})^*(L_{\tau_t}B^{1/2})]\), so its magnitude is bounded by the displayed product; the other ordering is its complex conjugate. The negative quadratic term has absolute value \(\operatorname{Tr}B L_{\tau_t}^2=\|B^{1/2}L_{\tau_t}\|_{\rm HS}^2\). No commutation between \(B\) and \(\tau_t\) is assumed.

Writing \(M=\log(e^2/b)\ge2\) and \(u=\log(1/t)\), one has \(R=M+u\) and
\[
 1+\log R\le1+\log M+u/M .
\]
Since \(dt=e^{-u}du\) in the integral over \(t\in(0,1]\), and \(\int_0^\infty (1+u)^2 e^{-u}du<\infty\), we have
\[
            \int_0^1 (1+\log R(t,b))^2dt
                \le C_5(1+\log\log(e^2/b))^2 .
\tag{20}
\]
In particular (19) is integrable at zero although the path may acquire new support there. Integrate (19) from a positive lower limit, then take that limit to zero by the fixed-dimensional continuity following (9). Adding (9)'s compression term proves
\[
            |I(\rho+B;A)-I(\rho;A)|
               \le C_6 b(1+\log\log(e^2/b))^2\|A\|^2 .
\tag{21}
\]
This bound is uniform over dimension, over rank, and over the spectral condition numbers of both positive matrices. The normalization of \(\rho+B\) is not used; homogeneity (1) and (7) for positive matrices justify all intermediate calculations.

Now let \(\rho,\sigma\) be arbitrary density matrices. If \(\rho=\sigma\) the claimed bound is trivial. Otherwise let \(\sigma-\rho=B_+-B_-\) be the positive/negative spectral decomposition, with
\(B_\pm\ge0\) and \(\operatorname{Tr}B_+=\operatorname{Tr}B_-=\|\rho-\sigma\|_1/2=b\).
Their *common positive join* is the matrix \(\zeta=\rho+B_+=\sigma+B_-\) (we do not assert a lattice least upper bound). Apply (21) to both additions, and the triangle inequality. This gives
\[
 |I(\rho;A)-I(\sigma;A)|
 \le C_7 \varepsilon (1+\log\log(e^e/\varepsilon))^2\|A\|^2,
 \qquad \varepsilon=\|\rho-\sigma\|_1\le1/2 .
\tag{22}
\]
We used that changing constants inside the first logarithm changes the factor by at most a universal multiplicative constant on this range. The function \(\varepsilon(1+\log\log(e^e/\varepsilon))^2\) is increasing there (differentiate, or use \(u=\log(e^e/\varepsilon)\ge e\)); consequently (22) also bounds all pairs at distance at most a specified tolerance. This proves the upper assertion in (4).

The exact earlier rank result [P, rank companion] gives
\[
    |I(\rho;A)-I(\sigma;A)|
       \le C_8 \varepsilon (1+\log(k+1))^2\|A\|^2
       \qquad (\operatorname{rank}\rho\le k).
\tag{23}
\]
Combining (22) and (23) proves the upper half of (3). This use of [P]'s rank theorem is explicit; the new dimension-free upper proof (10)–(22) is standalone. In Section 5 we match *both* scales simultaneously using its finite-dimensional lower mechanism with a quantitative distance choice.

## 5. Matching lower bound with a growing but controlled spectral size

We reproduce and quantify the relevant Hilbert-matrix construction from [P] rather than claim a new lower-example mechanism.

### 5.1 Large derivative in dimension m

For an integer \(m\ge2\), let
\[
  \rho_m=\operatorname{diag}(p_1,\ldots,p_m),\qquad
       p_j=\frac{e^{-j}}{\sum_{\ell=1}^m e^{-\ell}},
 \qquad
 (A_m)_{ij}=\begin{cases}\dfrac{i}{\pi(i-j)},&i\ne j,\\0,&i=j.\end{cases}
\tag{24}
\]
In (24) the italic \(i\) in the numerator denotes the imaginary unit; the \(i,j\) in the denominator are indices. This Hermitian matrix has norm at most one: it is a finite Fourier compression of multiplication by the real sawtooth \((\theta-\pi)/\pi\) on \(0<\theta<2\pi\), whose nonzero Fourier coefficients are the indicated imaginary \(1/(\pi(i-j))\) (equivalently the negative sign gives the same norm). The symbol has essential supremum one. This elementary bound is also in [P].

By (6), choosing the sign convention in (24) consistently, the SLD for \(\rho_m\) has real nonnegative off-diagonal entries
\[
             (L_m)_{ij}=\frac{2\tanh(|i-j|/2)}{\pi |i-j|}
                   \quad (i\ne j)
\tag{25}
\]
and diagonal zero. With the opposite overall convention all entries change sign, without changing the subsequent eigenvalue-squared estimates. The normalized all-ones vector yields the lower bound
\[
       \lambda_{\max}(L_m)\ge
       \frac{4}{\pi}\sum_{r=1}^{m-1}(1-r/m)\frac{\tanh(r/2)}r
       \ge c_0\log(m+1)
\tag{26}
\]
for an absolute \(c_0>0\), by restricting to \(1\le r\le m/2\) and using \(\tanh(r/2)\ge\tanh(1/2)>0\). Also \(\|L_m\|\le C_0\log(m+1)\) by the row sum of (25), and
\(\operatorname{Tr}L_m^2\le4\operatorname{Tr}A_m^2\le4m\) by (6).

Let \(v_m\) be a real unit eigenvector of \(L_m\) for its maximal eigenvalue \(\ell_m\), and put
\[
     H_m=m^{-1}I-v_mv_m^*,\qquad
     G_m=2i[A_m,L_m]-L_m^2 .
\]
Then \(\operatorname{Tr}H_m=0,\ \|H_m\|\le1,\ \|H_m\|_1\le2\). An eigenvector of \(L_m\) has zero expectation of its commutator with \(A_m\), and the full trace of a commutator is zero. Consequently
\[
 \operatorname{Tr}H_m G_m
 =-\operatorname{Tr}L_m^2/m+\ell_m^2
 \ge\ell_m^2-4 .
\tag{27}
\]
By (26) this is at least \(c_1\log^2(m+1)\) for all \(m\ge m_0\), where \(m_0\) is an absolute sufficiently large integer. Equation (27) is a large *directional derivative*, not yet a finite-distance claim.

### 5.2 Quantitative stability of that derivative

Let \(0\le u\le s\) and \(\tau_u=\rho_m+uH_m\). The smallest eigenvalue of \(\rho_m\) is at least \(c_2e^{-m}\), for a universal \(c_2>0\) (indeed the normalizing sum in (24) is bounded above by \(1/(e-1)\)). Suppose
\[
                    s\le (c_2/2)e^{-m}.
\tag{28}
\]
Then every \(\tau_u\) is positive definite and has smallest eigenvalue at least \((c_2/2)e^{-m}\), because \(\|uH_m\|\le s\). The SLD difference solves, by subtracting (5),
\[
 \tau_u(L_{\tau_u}-L_m)+(L_{\tau_u}-L_m)\tau_u
   =2i u[H_m,A_m]-u(H_mL_m+L_mH_m).
\tag{29}
\]
In the Frobenius/Hilbert–Schmidt norm the inverse Sylvester operator has norm at most \(1/(2\lambda_{\min}(\tau_u))\): in its spectral basis each matrix entry is divided by the sum of its two eigenvalues. Also \(\|H_m\|_{\rm HS}\le\|H_m\|_1\le2\). With \(\|A_m\|\le1\) and \(\|L_m\|\le C_0\log(m+1)\), (29) gives
\[
       \|L_{\tau_u}-L_m\|\le
       \|L_{\tau_u}-L_m\|_{\rm HS}
        \le C_9 u e^m(1+\log(m+1)).
\tag{30}
\]
As long as \(s e^m\le1\), the same estimate implies \(\|L_{\tau_u}\|\le C_{10}(1+\log(m+1))\). Therefore, expanding the difference of the commutators and squares in (7),
\[
 \begin{split}
   \|G_{\tau_u}-G_m\|
   &\le (4\|A_m\|+\|L_{\tau_u}\|+\|L_m\|)
                            \|L_{\tau_u}-L_m\|\\
   &\le C_{11} u e^m(1+\log(m+1))^2 .
 \end{split}
\tag{31}
\]
These direct estimates handle the potentially highly ill-conditioned spectrum without taking the limits in an unjustified order. Combining (8),(27),(31) and \(\|H_m\|_1\le2\), for \(m\ge m_0\) and \(s e^m\) sufficiently small by an absolute constant, the entire interval \(0\le u\le s\) has
\[
        \frac{d}{du}I(\tau_u;A_m)
          =\operatorname{Tr}H_m G_{\tau_u}
          \ge c_3\log^2(m+1).
\]
Integrating,
\[
             I(\rho_m+sH_m;A_m)-I(\rho_m;A_m)
                     \ge c_3 s\log^2(m+1),
\tag{32}
\]
whenever \(m\ge m_0\) and the preceding smallness condition on \(s e^m\) holds. The perturbed matrix stays normalized because \(H_m\) has trace zero, and \(\|\rho_m+sH_m-\rho_m\|_1\le2s\).

### 5.3 Choosing dimension at the precision scale and rank

For sufficiently small \(\varepsilon>0\), take \(s=\varepsilon/4\) and
\[
 m=\min\{k,\lfloor\tfrac12\log(1/\varepsilon)\rfloor\}
            \quad\text{or}\quad
 m=\lfloor\tfrac12\log(1/\varepsilon)\rfloor
           \text{ when the rank is unrestricted}.
\tag{33}
\]
If \(m\ge m_0\), then \(s e^m\le\sqrt{\varepsilon}/4\), so (28) and the absolute smallness condition used in (32) hold once \(\varepsilon\) is below a universal constant. Thus (32) gives a difference at least \(c_4\varepsilon\log^2(m+1)\) at distance no more than \(\varepsilon/2\). By (33),
\(\log(m+1)\) is comparable up to absolute constants to
\(\min(\log(k+1),\log\log(e^e/\varepsilon))\) on this range when \(m\ge m_0\). For example if the second term in the minimum selects the floor in (33), \(m+1\ge\tfrac12\log(1/\varepsilon)\); if the first selects \(k\), the desired logarithm is just \(\log(k+1)\). The added ones in (3) are harmless for \(m\ge m_0\).

For bounded \(m<m_0\), or for \(\varepsilon\) above the fixed smallness threshold, the proposed logarithmic factor in (3) is bounded above by an absolute constant. A rank-one two-dimensional example supplies the required linear order: take \(\rho=|0\rangle\langle0|\), \(\sigma=(1-t)|0\rangle\langle0|+t|1\rangle\langle1|\), \(t=\varepsilon/2\), and generator \(A=\left(\begin{smallmatrix}0&1\\1&0\end{smallmatrix}\right)\). Formula (1) gives \(I(\rho;A)=4\), \(I(\sigma;A)=4(1-2t)^2\) and their difference \(16t(1-t)\ge6\varepsilon\) for the stated range \(t\le1/4\). Therefore reducing the universal constant if necessary proves all remaining lower bounds, including \(k=1\). This establishes (3) and (4) over the entire stated tolerance range.

Finally, in the growing-dimensional examples embed \(\rho_m\) in ambient dimension \(m+1\) with zero additional eigenvalue, and put
\[
 \sigma=(1-u_*)\,(\rho_m+sH_m)\oplus[u_*],
                   \qquad A=A_m\oplus[0] ,
 \qquad u_*=\varepsilon^2/16>0 .
\]
The second state is faithful by (28), the first is rank \(m\le k\), and their trace difference is at most \(2s+2u_*<\varepsilon\) for \(0<\varepsilon\le1/2\). By homogeneity (1), the second state's Fisher information is \((1-u_*) I(\rho_m+sH_m;A_m)\), and the loss compared to (32) is at most \(4u_*\), since \(I(\tau;A)\le4\operatorname{Tr}\tau\|A\|^2\) directly from (1). This is negligible relative to the lower bound for small \(\varepsilon\). The elementary two-dimensional linear example already has rank one and faithful second state. Thus the lower order holds in the rank-deficient/faithful formulation of the source as claimed.

## 6. Information matrices and scope

For a fixed list of Hermitian generators \(A_1,\ldots,A_r\) and their Fisher–Bures information matrix \(\mathcal I_\rho\), one has for real directions \(v\) the quadratic form identity \(v^\mathsf T\mathcal I_\rho v=I(\rho;\sum_\ell v_\ell A_\ell)\). Hence the above estimates apply to matrix entries by homogeneous polarization and to the full operator norm:
\[
 \|\mathcal I_\rho-\mathcal I_\sigma\|_{2\to2}
 \le C\varepsilon
       \bigl(1+\min\{\log(k+1),\log\log(e^e/\varepsilon)\}\bigr)^2
          \sup_{\|v\|_2=1}\left\|\sum_\ell v_\ell A_\ell\right\|^2
\]
when \(\operatorname{rank}\rho\le k\), and with the double-log factor alone without this rank assumption. This treats the same fixed circuit tangents for the two states, exactly the setting in [MPW]. No numerical tomography estimator, hardware claim, or assertion for state-dependent changes of the generator family is made.

The proof uses neither a bound on the Hamiltonian generating a faithful input's Gibbs representation nor the smallest nonzero eigenvalue of arbitrary states. The precision-dependent lower family has exponentially spaced eigenvalues only to demonstrate the optimal worst-case scale; its quantitative stability ensures an actual trace-distance example, not merely a derivative at a fixed dimension. In particular the known dimension-free \(\sqrt\varepsilon\) bound is not the optimal small-distance order, while a dimension-free \(O(\varepsilon)\) bound is impossible. The preceding companion's Wigner–Yanase and Kubo–Mori conclusions are independent and are not re-claimed.

## References and exact priority scope

[MPW] Michele Minervini, Dhrumil Patel, Mark M. Wilde, *Quantum natural gradient with thermal-state initialization*, arXiv:2502.19487v2, https://arxiv.org/pdf/2502.19487 , Phys. Rev. A DOI 10.1103/49b1-fbc3. Section VI printed p.10 asks the trace-proximity information-matrix question, and Eq. (24) gives the Fisher–Bures coefficient.

[P] Blake Stone, *Minervini–Patel–Wilde quantum information metric trace continuity low rank sharp*, December 26, 2026, immutable prior https://github.com/blakestone-x/math/tree/42ac3a553908c81be426c11d3f0f26eb0b83d95b/Mathematical-Physics/Minervini-Patel-Wilde-Quantum-Information-Metric-Trace-Continuity-Low-Rank-Sharp-20261226 , main.md and rank.md. Establishes the sharp ambient or rank-dependent log-squared linear bound and the discrete Hilbert derivative lower mechanism, and credits the existing dimension-free square-root estimate. We use its rank upper theorem directly and explicitly quantify its lower example for the simultaneous precision-scale result.

[A] R. Augusiak, J. Kołodyński, A. Streltsov, M. N. Bera, A. Acín, M. Lewenstein, *Asymptotic role of entanglement in quantum metrology*, Phys. Rev. A **94**, 012339 (2016). The dimension-free Bures-distance bound for fixed Hermitian generator is prior.

[O] M. Oszmaniec et al., *Random bosonic states for robust quantum metrology*, Phys. Rev. X **6**, 041044 (2016), arXiv:1602.05407, Appendix A Eq. (A17), recording that Bures-distance Lipschitz estimate and crediting [A]. Standard fidelity/trace inequalities give its \(O(\sqrt\varepsilon)\) consequence.

The SLD variational formula, spectral Sylvester equation, Fourier inversion and unitary conjugation multiplier estimates are classical ingredients; the new mechanism is the one-sided cutoff balancing the logarithmic operator bound with exponential row-weight error and positive-addition comparison. [H] Zixuan He, *Low-rank circuit information: sharp continuity, support boundaries and exact unbiased estimation*, WRS-P004158 v1, December 7, 2026, https://worldresearchstate.com/research/papers/WRS-P004158/v/1/paper.pdf. The actual paper states the bound min(C_D ε,64√ε), establishes the optimal spectrum-free linear coefficient of order (1+log D)^2, and obtains a linear commuting-state estimate. It does not state the precision-dependent double-logarithmic dimension-free modulus. Its fixed-dimensional linear result and the preceding companion [P] are both antecedents, not novelty claims here. A separately indexed same-source paper WRS-P004159 concerns thermal natural-gradient exponents, a different question.

Current historical and exact raw WRS/AIRR source screening, including the full WRS-P004158 body, found no matching dimension-free double-log modulus; no first general QFI continuity or first finite-dimensional derivative-example claim is made.
