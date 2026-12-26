# Removing the precision term in several dimensions by propagating Hankel relations

Independent proposed argument, 26 December 2026. This is a continuation of the continuous polynomial LP and mask approximation note. It needs independent scrutiny. It addresses **prediction of moments** for arbitrary complex masses and positions. It requires no positivity or finite atomic representation of the computed list.

## Claim and method

For fixed \(k\), sufficiently large \(B_k\), and rational real and imaginary parts of all observed Fourier coefficients, the continuous-location algorithm of the preceding note can achieve
\[
 \|A_h(\widehat\nu-\widehat\mu)\|_{L^p}
 \le C_k^r(h/f)^{2r-1+k/p'}\|z\|_{L^p}
\]
simultaneously through \(H\), with no additive term. The bit cost remains polynomial in \(f,H,r\) and the input length at fixed \(k\). The same Parseval argument gives normalized RMS prediction. Here all definitions and the sliding count condition are as in the preceding note, with \(B_k\) increased by an absolute factor if needed. The global population regime \(r\le f<B_kr\) is already covered there.

The key observation is that a low Hankel kernel vector for nearly noiseless measurements gives a polynomial \(p\) for which \(p\mu\) has tiny low moments. It is still supported on a subset of the true sites. The **ordinary two-truth stability bound propagates these small moments to all polynomially many higher shifts**, with only a polynomial number of lost precision bits. Rationality then forces flatness of the observed matrix. To control the multiplicity of a joint spectral block it suffices to bound the maximal order of a nonzero mixed nilpotent product. A generic one-dimensional projection detects exactly this order using its univariate minimal polynomial.

## Stability facts independent of the exact algorithm

Write \(Z_j(x)=e(-x_j)\) and \(Z^a=\prod_j Z_j^{a_j}\). Let \(m=\lfloor f/4\rfloor\). Take \(f\ge B_k r\) with \(B_k\) large enough that both the chart construction at cutoff \(m\) and at cutoff \(f\) are applicable with slack. In particular the true support satisfies the original chart count condition at \(m\). Moment indices range over symmetric integer boxes \(Q_d=[-d,d]^k\cap\mathbb Z^k\).

For every complex measure \(\lambda\) supported on a subset of the true sites and each \(D\ge m\),
\[
 \max_{a\in Q_D}|\lambda(Z^a)|
 \le 2^k C_k^r(2D/m)^{2r-1}(2m+1)^k
                 \max_{a\in Q_m}|\lambda(Z^a)|.                    \tag{1}
\]
Use the continuous approximate result at cutoff \(m\), flat observations zero, noise the negative low image of \(\lambda\), and \(p=1\). Its answer at zero is zero, so there is no additive term. Read coefficients through \(D\) from the image at \(2D\), then sum absolute low coefficients. Equivalently this follows by direct contraction on the localized moments. In particular the number \(R\) of true sites is at most \(M=(2m+1)^k\). Indeed, more sites would admit a nonzero combination with zero low coefficients, hence zero coefficients of all orders by (1), which is impossible.

We will also need a version for a distribution \(\sigma\) supported on finitely many sites, with derivatives up to order \(d_x-1\) at site \(x\). Suppose the sum of the integers \(d_x\) in each chart at cutoff \(f\) is at most \(2r\). Then
\[
 \|A_h\sigma\|_{L^p}\le C_k^r(h/f)^{2r-1+k/p'}\|L\sigma\|_{L^p}
                  \quad(h\ge f) .                                  \tag{2}
\]
To prove this directly, take the smooth chart masks, weights, \(R_{\rm eq}\) with \(R_{\rm eq}L=S\), and low-pass contraction of the continuous note. Set \(M_i=\max_{|\alpha|\le 2r-1}|\sigma(g_{i,\alpha})|\). For a test \(\varphi\) on chart \(i\), integrate its Kergin polynomial at the list of sites repeated \(d_x\) times against \(\chi_i\sigma\). Multiplying the distribution by the mask preserves the upper orders. The interpolant has degree at most \(2r-1\), coefficient sum at most \(e^{2kr}\|\varphi\|_{2r-1,r}\), and agrees with the required jets. Indeed for \(C^{2r}\) tests the simplex remainder is a sum of products with \(d_x\) vanishing factors at \(x\), each times a bounded function. The remainder is therefore \(O(|y-x|^{d_x})\) and has zero lower derivatives there by Taylor's theorem. All tests used below have at least this regularity. Consequently
\[
 |(\chi_i\sigma)(\varphi)|\le e^{2kr} M_i\|\varphi\|_{2r-1,r}.
\]
Insert \(\sigma=R_{\rm eq}L\sigma+(I-S)\sigma\) into the local moments. The chart residual bound and summable weights absorb the second term after choosing \(b\) large enough independently of \(r\). Thus \(\|(M_i)\|_p\le C_k^r n^{-k/p'}\|L\sigma\|_p\), where \(n=\lfloor f/(br)\rfloor\). The cell and point estimates of the continuous note now give (2). Combining two site lists may use the sum of their multiplicities at coincident sites as an upper bound. Increase \(B_k\) so that any chart of side \(2/n\), enlarged by \(1/f\) in each direction, still fits strictly into a permitted cube unless the side condition already bounds the total population.

## Precision convention

Let \(y_a\) be the supplied moments after division by the specified gains. Let \(U\) dominate \(f,H,M\), the original input bit size, and \(100+k\), for example their sum. Put \(\epsilon=\max_{a\in Q_f}|y_a-\mu(Z^a)|\le(f+1)^k\|z\|_{L^1}\). Use \(\mathbb Q(i)\) for the computation. In the proof \(2^{\mathrm{poly}(U)}\) means an upper bound with an effective polynomial at fixed \(k\) independent of any separation or amplitudes. The only exact predictions needed are through \(H\). Fix \(D=4(f+H+M+1)\) for the auxiliary propagation estimates.

Rational matrices of polynomial dimensions and bit lengths have every nonzero minor bounded below by \(2^{-\mathrm{poly}(U)}\), and inverse minors and solutions in an independent column basis bounded by \(2^{\mathrm{poly}(U)}\). To see all exponents can be fixed in advance, clear a common denominator of all entries by the product of their real and imaginary denominators, then use the integer modulus bound and the determinant expansion. Each reduction or linear solve has polynomial bit length. Powers of a single or a fixed number of such matrices through polynomial degree still have polynomial bit length by using a common denominator and expanding paths. Only a fixed number of stages of these estimates are needed here. Any required threshold can therefore be imposed by taking \(\epsilon\le 2^{-P(U)}\) for a sufficiently large effective polynomial \(P\). The argument specifies in which order to choose the bounds.

## Exact flatness

Form the symmetric bilinear Hankel matrices
\[
        K_{a,b}=(y_{\ell+j})_{\ell\in Q_a,\,j\in Q_b},
                   \qquad a,b\in\{m,m+1\}.
\]
Their entries are measured because \(2m+2\le f\) in the present range. If a rational Laurent polynomial \(p\) on \(Q_{m+1}\) of polynomial bit length satisfies \(y(Z^\ell p)=0\) on \(Q_m\), then
\[
            |\mu(Z^\ell p)|\le 2^{\mathrm{poly}(U)}\epsilon
                          \quad\text{on }Q_D                         \tag{3}
\]
by (1) applied to the measure \(p\mu\). Here \(y\) denotes the linear extension of the supplied moment table. At the measured extra rows \(Q_{m+1}\) the rational numbers \(y(Z^\ell p)\) are therefore exactly zero, by the denominator bound. Apply this to a polynomial-bit rational basis of each kernel for \(p\) on \(Q_m\) and \(Q_{m+1}\), obtained by elimination. It follows that
\[
 \operatorname{rank}K_{m,m}
 =\operatorname{rank}K_{m+1,m}
 =\operatorname{rank}K_{m,m+1}
 =\operatorname{rank}K_{m+1,m+1}.                                    \tag{4}
\]
The middle equality is transposition. This step is important when true nodes are arbitrarily close and no lower bound on the true Vandermonde singular values is available.

Let \(\ell_0\) be this common rank. Select an independent set of columns indexed by \(B=\{b_1,\ldots,b_{\ell_0}\}\subset Q_m\). The principal matrix \(G=(y_{b_i+b_j})\) is invertible. Indeed the selected coordinate vectors span a complement to the radical of the symmetric form, and the form is nondegenerate on that complement. By (4) they also give a basis modulo the radical on the wider box. Put
\[
 T(p)=G^{-1}(y(Z^{b_i}p))_i,\qquad c=T(1),\qquad
 A_{\pm j}e_l=T(Z^{b_l\pm e_j}).
\]
Here the \(e_l\) on the left are basis vectors of the quotient space, and \(e_j\) in the exponents are lattice coordinate vectors. For every \(p\) in the wider box, \(p-\sum_i T(p)_i Z^{b_i}\) pairs to zero under \(y\) against the entire wider box. The matrices \(G A_{\pm j}\) are symmetric. For any signed coordinate directions \(v,w\),
\[
      (G A_v A_w)_{il}= y_{b_i+b_l+v+w}.
\]
This follows by pairing the two shifted monomials in the wider box and replacing them by their representatives. Thus the matrices commute and opposite directions give inverses. Write \(A^a\) for the resulting Laurent action. Multiplying any polynomial on \(Q_m\) by a single signed coordinate and reducing commutes with reduction followed by \(A_{\pm j}\), by testing its reduction error against \(Z^{b_i\pm e_j}\). Taking a path inside \(Q_m\) proves \(A^{b_l}c=e_l\).

The proposed continuation is
\[
                         Y_a=c^{\mathsf T}G A^a c.
\]
All transposes here are bilinear. For rank zero take \(Y_a=0\), and omit the matrix operations. The procedure checks (4) before constructing the candidate. It may reject a failed check.

## Crude error and exact agreement

Set \(V(a)=(\mu(Z^{a+b_i}))_i\). Applying (3) to the reduction errors for \(1\) and \(Z^{b_l\pm e_j}\) gives
\[
  V(a\pm e_j)=A_{\pm j}^{\mathsf T}V(a)+O(2^{\mathrm{poly}(U)}\epsilon),
 \qquad
  \mu(Z^a)=c^{\mathsf T}V(a)+O(2^{\mathrm{poly}(U)}\epsilon)
\]
for \(a\in Q_D\). Start with \(V(0)=Gc+O(\epsilon)\) and follow a coordinate path of at most \(kD\) steps. Since the matrix entries have polynomial bit size, the accumulated loss remains at most \(2^{\mathrm{poly}(U)}\). Commutativity therefore yields
\[
           |Y_a-\mu(Z^a)|\le2^{\mathrm{poly}(U)}\epsilon
                              \quad(a\in Q_D).                       \tag{5}
\]
In the rank-zero case use (3) for \(p=1\). For \(a\in Q_f\) both \(Y_a\) and \(y_a\) are rational of polynomial bit size, so (5) forces exact agreement for sufficiently small \(\epsilon\). In the rank-zero case this already permits (2) with zero continuation and the truth. The remaining discussion assumes positive rank.

## Projecting the annihilator without knowing the true sites

For any vector \(v\) of nonnegative integers of polynomial size define \(B_v=\sum_j v_j A_j\). Write \(z(x)=(Z_1(x),\ldots,Z_k(x))\) and let
\[
 P_v(t)=\prod_{x\in\operatorname{supp}\mu}(t-v\cdot z(x))
\]
be the unknown true monic polynomial of degree \(R\le M\). Its coefficients need not be algebraic. Nevertheless (5) implies
\[
                   \|P_v(B_v)\|_{\max}\le2^{\mathrm{poly}(U)}\epsilon .
\]
Indeed \(Y_{b_i+b_l+a}=e_i^{\mathsf T}G A^a e_l\) by \(G\)-symmetry and cyclicity. Thus each entry of \(G P_v(B_v)\) is the pairing under the continued moments of \(Z^{b_i+b_l}P_v(v\cdot Z)\), whose pairing under the truth is zero. The absolute coefficient sum is at most \((2k\|v\|_\infty+1)^R\) and the tested frequencies are inside \(Q_D\). Use the bounded inverse of \(G\).

It follows that there is an exact monic annihilator \(Q_v\) of \(B_v\), of degree \(R\), with coefficient error at most \(2^{\mathrm{poly}(U)}\epsilon\) from \(P_v\). To see this, flatten the matrices \(I,B_v,\ldots,B_v^{R-1}\) into columns, with right side \(-B_v^R\). If inconsistent, an enlarged nonzero rational minor, expanded in the residual column, gives a lower bound \(2^{-\mathrm{poly}(U)}\) on the error of every solution. Hence the system is consistent. Correct the given coefficients of \(P_v\) by solving for the residual using an independent column basis. This has the asserted cost and preserves monicity. If \(R=0\) the equation \(I\approx0\) is impossible at positive rank.

For a radius \(\gamma=2^{-P_1(U)}\) chosen below, take \(\epsilon\) small enough that the coefficient error times \((1+k\|v\|_\infty+2)^R(R+1)\) is less than \(\gamma^R\). The roots of \(P_v,Q_v\) then admit a matching within \(4R\gamma\), counting multiplicities. Apply Rouché's theorem on each component of the union of disks about the true roots with a common radius between \(\gamma\) and \(2\gamma\), avoiding tangencies. The product has modulus at least \(\gamma^R\) on the boundary. Each component contains the same number of roots of the two polynomials and has diameter at most \(4R\gamma\). Coincident roots may use a single disk.

## Unit moduli and local multiplicities

First choose \(v=e_j\). Every eigenvalue \(\lambda\) of \(A_j\) is within \(4R\gamma\) of the unit circle. In fact it lies on it. The number \(|\lambda|^2-1\) is an eigenvalue of \(A_j\otimes\overline{A_j}-I\), a polynomial-size rational complex matrix of polynomial bit length. Every nonzero root of its characteristic polynomial has modulus at least \(2^{-\mathrm{poly}(U)}\) by clearing denominators, removing powers of the variable, and applying the reciprocal root bound. Choose \(P_1\) large enough using only those bit bounds to force equality. Also require \(4R\gamma\ll1/f\). All these polynomial exponents depend only on the input sizes. The earlier choice of \(P\) can now be made larger to meet the Rouché and rational separation requirements.

Simultaneously decompose the commuting matrices into their joint generalized eigenspaces over \(\mathbb C\), for example by successively decomposing the invariant spaces for each coordinate. On a block with joint label \(\lambda=(\lambda_1,\ldots,\lambda_k)\), write \(A_j=\lambda_j I+N_j\). Let
\[
       d_\lambda=1+\max\{|\beta|:\prod_j N_j^{\beta_j}\ne0\}.
\]
The commuting nilpotents can be made simultaneously strictly upper triangular by taking a common kernel vector and inducting on the quotient. Thus \(d_\lambda\) does not exceed the size of the block. The order is one for a block with all \(N_j=0\).

Choose one integer vector \(v\) with coordinates in \(0,\ldots,20(M+1)^2\) such that

1. the \(v\cdot\lambda\) are distinct for distinct joint labels,
2. \((\sum_j v_j N_j)^{d_\lambda-1}\ne0\) on every block,
3. \(|v\cdot(\lambda-z(x))|\ge\|\lambda-z(x)\|_\infty/4\) for every pair of a label and a true site.

For existence, choose each coordinate uniformly. For a nonzero difference vector fix all but a coordinate of maximal modulus. At most one integer choice can violate the displayed quantitative inequality. Apply this also to pairs of distinct joint labels. For the second condition an entry of the indicated matrix polynomial is nonzero because its coefficients include a nonzero mixed product times a multinomial. Its vanishing probability is bounded by the degree divided by the number of choices per coordinate by the elementary polynomial zero count on a product set. Summing the pair and degree bounds proves existence. This choice is only used in the proof.

The minimal polynomial of \(B_v\) has the root \(v\cdot\lambda\) with multiplicity exactly \(d_\lambda\), so \(Q_v\) contains at least that many copies. The matching to the true polynomial \(P_v\) allocates to each joint label at least \(d_\lambda\) distinct true sites. These allocations are disjoint across labels, and by property 3 all allocated sites are within \(16R\gamma\) of their joint label in the coordinate chord metric. Since every coordinate now has unit modulus, this bounds the torus distances as well. The chart slack therefore guarantees \(\sum d_\lambda\le r\) in every output chart. This reasoning bounds the order of the block, which is what jet interpolation uses. It makes no assumption that every local algebra is generated by a single coordinate or has dimension equal to that order.

## The sharp estimate and a safe choice between the two predictions

On the block at \(\lambda\), the expansion
\[
 A^a=\lambda^a\sum_{|\beta|<d_\lambda}
                 \prod_j\binom{a_j}{\beta_j}\lambda_j^{-\beta_j}N_j^{\beta_j}
\]
holds for all integer exponents, including negative ones, by the finite nilpotent binomial series. Hence the scalar moments \(Y_a\) are those of a distribution supported at the corresponding torus sites, using derivatives up to \(d_\lambda-1\). Subtracting the truth gives a distribution with total local multiplicity at most \(2r\). Its low image equals the observation noise by exact agreement. Now (2) gives the desired sharp bound for \(Y\), whenever the small-error hypothesis holds. No eigenvalue or unknown support need be computed in the algorithm.

For arbitrary data, let \(\delta=2^{-P_2(U)}\) be so small that \(\|z\|_1\le\delta\) guarantees all preceding estimates, including the initial gain inversion. Increase \(P_2\) as needed below. Compute the continuous approximation \(V\) through \(2H\) at precision \(q\) making \(2^{-q}\|y\|_1\le\delta^3\). This is polynomial using the input length. Form \(Y\) by rational elimination if the rank test succeeds. Return \(Y\) through \(H\) only when
\[
                     \max_{a\in Q_H}|Y_a-V_a|\le\delta^2.
\]
Return \(V\) through \(H\) in all other cases.

If \(\|z\|_1\le\delta^3\), both the sharp estimate for \(Y\) and the approximate estimate for \(V\) at \(2H\), with \(p=1\), bound each frequency discrepancy by \(2^k C_k^r(2H/f)^{2r-1}\) times a constant times \(\delta^3\). Take \(P_2\) large enough that the comparison succeeds. Thus rejection guarantees \(\|z\|_1>\delta^3\), absorbing the additive approximation term in all norms, since on a probability space \(\|z\|_1\le\|z\|_p\). For acceptance with \(\|z\|_1\le\delta\) the sharp estimate for the exact branch applies. For acceptance with \(\|z\|_1>\delta\), the difference from \(V\) costs at most \((2H+1)^k\delta^2\le\delta\) in every target image norm. These cases give the stated bound uniformly, including zero noise. The proof uses only polynomially many matrix operations with polynomial bit length and the approximate polynomial LP. All root matchings and generic choices are analytic tools for the proof.
