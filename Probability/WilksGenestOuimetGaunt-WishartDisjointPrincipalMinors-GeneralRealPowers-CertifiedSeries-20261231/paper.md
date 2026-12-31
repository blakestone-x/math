# A certified series for all real joint powers of disjoint Wishart principal minors

Blake Stone — 31 December 2026

## Abstract

Wilks' 1934 question on joint moments of disjoint Wishart principal minors has recently received exact two-block hypergeometric formulas and a finite recursion for arbitrary numbers of blocks at nonnegative integer powers. We give a convergent explicit series with certified geometric truncation error for arbitrary numbers of blocks and arbitrary real powers throughout their exact integrability domain, including negative and noninteger powers. The construction uses a common scalar-reference precision, a block-Cholesky factorization separating within-block Wishart variables from a block-correlation matrix, and a triangular extraction of all polynomial moments of the latter from ordinary Wishart entry moments. Real determinant powers shift independently the Bartlett degrees of freedom of the diagonal blocks; no fractional differential recurrence is required. The resulting series requires only finite polynomial arithmetic and ordinary gamma values for each coefficient. It makes no claim to a finite algebraic formula for arbitrary real powers or to resolving the related Wishart product inequality.

## 1. Problem, exact statement and antecedents

For a real positive-definite matrix $\Sigma$ of size $p$, and $\alpha>p-1$, let $W\sim W_p(\alpha,\Sigma)$ be the nonsingular real Wishart distribution with density
\[
 f_P(W)=\frac{(\det P)^{\alpha/2}}{2^{\alpha p/2}\Gamma_p(\alpha/2)}
       (\det W)^{(\alpha-p-1)/2}e^{-\operatorname{tr}(PW)/2},
 \quad P=\Sigma^{-1},\quad W\succ0. \tag{1}
\]
Lebesgue measure is on the independent upper-triangular entries. The multivariate gamma is
\[
 \Gamma_m(a)=\pi^{m(m-1)/4}\prod_{j=1}^m\Gamma(a-(j-1)/2),
 \qquad a>(m-1)/2.
\]
Partition the coordinates into $d$ nonempty disjoint blocks of sizes $p_1,\ldots,p_d$, with $p=\sum_i p_i$, writing $W_{ij}$ for the corresponding blocks. For arbitrary real $\nu_i$ put
\[
 J(P,\boldsymbol\nu)=\mathbb E_{P}\prod_{i=1}^d(\det W_{ii})^{\nu_i}.
\]
If the prescribed disjoint blocks do not cover every coordinate, first take the principal submatrix on their union. It has the same degrees of freedom and the corresponding marginal scale submatrix, by the standard Wishart marginal law (or its moment-generating function). Thus the displayed setting loses no generality.

**Theorem 1.** The joint moment is finite if and only if
\[
 \alpha+2\nu_i>p_i-1\quad\text{for every }i. \tag{2}
\]
Throughout this domain choose any $t\ge\lambda_{\max}(P)$, and put $H=(tI-P)/2\succeq0$,
\[
 \kappa_t(\boldsymbol\nu)
  =\prod_i(2/t)^{p_i\nu_i}
          \frac{\Gamma_{p_i}(\alpha/2+\nu_i)}{\Gamma_{p_i}(\alpha/2)},
 \qquad C_t=(\det P/t^p)^{\alpha/2}.
\]
There is a coefficient algorithm given below, involving only finite polynomial operations and ordinary gamma values for every coefficient, such that
\[
 J(P,\boldsymbol\nu)
 =C_t\kappa_t(\boldsymbol\nu)\sum_{k=0}^{\infty}\frac{a_k}{k!},
 \qquad a_k\ge0,\quad a_0=1. \tag{3}
\]
In particular no residual unknown multidimensional integrals occur in the coefficient algorithm. For any $\theta>1$ such that
\[
 P_\theta=tI-\theta(tI-P)\succ0,\qquad
 q=\lambda_{\min}(P_\theta)>0,
\]
the remainder after the term $K$ is explicitly bounded by
\[
 0\le J-C_t\kappa_t\sum_{k=0}^{K}a_k/k!
 \le \theta^{-(K+1)}C_t(t/q)^{\alpha p/2}\kappa_q(\boldsymbol\nu). \tag{4}
\]
Such $\theta$ always exists by strict positive definiteness of $P=P_1$. One may instead use any known positive lower bound $qI\preceq P_\theta$ in (4). Thus (3) is a certified geometric-convergence series, not a formal or merely asymptotic expansion.

The historical motivation and current scope are important. In C. Genest, F. Ouimet, and D. Richards, *On Wilks' joint moment formulas for embedded principal minors of Wishart random matrices*, arXiv:2403.06330, published in *Stat* (2024), DOI [10.1002/sta4.706](https://doi.org/10.1002/sta4.706), §5 expressly asks for a general formula for joint moments of disjoint principal minors, tracing the problem to Wilks in 1934. The same source's Lemma 1 gives the ordinary principal-minor moment and independence for block-diagonal scale. Genest, Ouimet and Richards, *An explicit Wishart moment formula for the product of two disjoint principal minors*, [arXiv:2409.14512](https://arxiv.org/abs/2409.14512), Theorem 3.1, provides a two-block real-power hypergeometric formula. These are exact antecedents for two blocks.

The newest relevant integer-power result is R. E. Gaunt and F. Ouimet, *On Wilks' problem: Exact recursive formulas via Stein's method for the joint moments of disjoint principal minors of Wishart random matrices*, [arXiv:2607.03984v1](https://arxiv.org/abs/2607.03984), July 4, 2026. Its Theorem 3.1 gives a terminating recurrence for all nonnegative integer powers and any number of blocks, real $\alpha>p-1$ and arbitrary positive-definite scale. Actual Remark 3.2 explicitly notes that for arbitrary real powers its derivatives introduce inverse blocks and the degree-lowering polynomial procedure no longer terminates. The authors also discuss prior series expressions for Gaussian absolute moments in three or more dimensions (Nabeya 1952 and Ogasawara 2021); we make no first claim for scalar-block Gaussian absolute moments or for series evaluation as a general methodology. Our result is the explicit all-real, matrix-block coefficient algorithm and certified remainder on the full moment domain, not a terminating recurrence at arbitrary real powers. In particular the integer-power problem is already solved by the cited 2026 paper and is not claimed as new here.

## 2. Exact block-Cholesky separation under scalar reference scale

Take first the reference Wishart law with precision $tI$ (scale $t^{-1}I$); denote its expectation by $\mathbb E_t$. For each diagonal block write $S_i=W_{ii}=B_iB_i^\top$, where $B_i$ is its lower-triangular Cholesky factor with strictly positive diagonal, and set $B=\operatorname{diag}(B_1,\ldots,B_d)$. Define the block-correlation matrix
\[
 R=B^{-1}WB^{-\top}.
\]
Then $R$ is symmetric positive definite with diagonal blocks $I_{p_i}$, and for $i\ne j$,
\[
 W_{ij}=B_iR_{ij}B_j^\top. \tag{5}
\]
Conversely any positive-definite blocks $S_i$ and any positive-definite $R$ with these diagonal blocks give a unique positive-definite $W$ through (5). These are smooth coordinates on the open positive-definite cone.

To compute their Jacobian, keep all the diagonal-block entries as the variables $S_i$ first. For fixed $S_i$, each free off-diagonal block $R_{ij}$, $i<j$, is mapped linearly by $R_{ij}\mapsto B_iR_{ij}B_j^\top$. Its determinant on the space of $p_i\times p_j$ real matrices has absolute value $(\det B_i)^{p_j}(\det B_j)^{p_i}$, as follows either by vectorization or triangular factors. The total Jacobian of $(S,R_{\rm off})\mapsto W$ is block triangular in these coordinates and equals
\[
 \prod_i(\det S_i)^{(p-p_i)/2}. \tag{6}
\]
We also have $\det W=(\det R)\prod_i\det S_i$ and $\operatorname{tr}W=\sum_i\operatorname{tr}S_i$. Substitution in (1) with $P=tI$ yields a product of the factors
\[
 \prod_i (\det S_i)^{(\alpha-p_i-1)/2}e^{-t\operatorname{tr}S_i/2}
 \quad\text{and}\quad
 (\det R)^{(\alpha-p-1)/2}1_{\mathcal R}(R_{\rm off}), \tag{7}
\]
where $\mathcal R$ is the positive-definite domain with fixed diagonal identity blocks. All factors are nonnegative and the product integrates to a finite positive number because (1) is normalized. Each $S_i$ factor is the unnormalized $W_{p_i}(\alpha,t^{-1}I)$ law, whose integral is finite and positive. It follows by Tonelli that the $R$ factor has a finite positive normalizing integral as well.

Hence the $S_i$ are independent Wishart blocks, the Cholesky factors $B_i$ are independent, and they are independent of $R$. Moreover the distribution of $R$ depends on $\alpha$ and the partition, but not on $t$. This constructive separation is all we need; no explicit value of the $R$ normalizing integral is required. In particular, it is valid for noninteger degrees of freedom $\alpha>p-1$ directly from the density, not by an analytic continuation from integer Gaussian embeddings.

For a scalar-reference Wishart block of dimension $m$ and degrees of freedom $a>m-1$, its Bartlett factor $B$ has mutually independent lower-triangular entries: strictly subdiagonal entries are $N(0,t^{-1})$, and diagonal entries are positive with
\[
 t B_{jj}^2\sim\chi^2_{a-j+1} .
\]
For completeness, this follows by the usual Cholesky Jacobian: with lower triangular $B$ and positive diagonal, $dS=2^m\prod_j B_{jj}^{m+1-j}\,dB$. This formula follows by induction on $m$ using $S_{11}=B_{11}^2$, the first column entries $S_{i1}=B_{i1}B_{11}$, and the lower-right Schur complement (the derivative is triangular when these coordinates are ordered first). The Wishart determinant equals $\prod_j B_{jj}^2$, while $\operatorname{tr}S=\sum_{i\ge j}B_{ij}^2$. Thus the resulting factors are independent normal densities and positive square-root gamma densities, establishing the claimed Bartlett formula in the stated real-$a$ domain.

Every nonnegative integer moment of an entry is explicit. For $e\ge0$ integer,
\[
 \mathbb E B_{jj}^e=(2/t)^{e/2}
   \frac{\Gamma((a-j+1+e)/2)}{\Gamma((a-j+1)/2)}.
 \tag{8}
\]
For a strictly subdiagonal entry the odd moments vanish, and the $2l$th moment is $t^{-l}(2l-1)!!$, with the zeroth moment one. Independence gives every joint polynomial moment of all the $B_i$ entries. Their arbitrary real degrees of freedom $a$ used below satisfy the same condition.

## 3. A finite triangular recursion for all block-correlation moments

We now show that every polynomial moment of $R$ in (7) is exactly computable without any integrals of that density. We use only the scalar-reference law at $t=1$, which gives exactly this same $R$ distribution. For each off-diagonal block with $i<j$ and entry indices $1\le a\le p_i$, $1\le b\le p_j$, equation (5) reads
\[
 (W_{ij})_{ab}
 =\sum_{c\le a,\ e\le b}(B_i)_{ac}(B_j)_{be}(R_{ij})_{ce}. \tag{9}
\]
The term with $(c,e)=(a,b)$ is unique and has coefficient $(B_i)_{aa}(B_j)_{bb}$; every other term has $c+e<a+b$.

Fix a monomial $R^\eta$ of total degree $m$ in the free entries of $R_{ij}$, $i<j$. To avoid notation conflict with the Wishart exponent vector, $\eta$ is a nonnegative integer vector indexed by $(i,j,a,b)$ with $i<j$. Define its index height by
\[
 h(\eta)=\sum_{i<j,a,b} (a+b)\eta_{ijab}.
\]
Form the corresponding monomial $W^\eta$ in the free off-diagonal-block entries of $W$. Expanding (9) in this product gives a finite polynomial in $B$ and $R$ that has exactly one term of maximal $R$ index height:
\[
 W^\eta=D_\eta(B)R^\eta+
      \sum_{\xi:\ |\xi|=m,\ h(\xi)<h(\eta)} D_{\eta,\xi}(B)R^\xi,
 \qquad
 D_\eta(B)=\prod_{i<j,a,b}\bigl((B_i)_{aa}(B_j)_{bb}\bigr)^{\eta_{ijab}} .
 \tag{10}
\]
The coefficients $D_{\eta,\xi}$ are polynomials obtained by finite ordinary multiplication; terms with identical $R$ monomials are collected. Indeed selecting the leading choice in every factor gives the displayed leading term; selecting any nonleading choice strictly reduces $h$, and can never increase height elsewhere. This remains true with repetitions or zero monomial expectations. Crucially each diagonal entry of a Bartlett factor is positive almost surely, so
$\mathbb E_1 D_\eta(B)>0$. All coefficient expectations are explicit by (8).

Every $R_{ij}$ entry has absolute value at most one, since $R$ is positive definite with all scalar diagonal entries one. Thus its polynomial moments are finite. Independence in (7) now turns (10) into the exact finite recurrence
\[
 \boxed{\quad
 M_\eta:=\mathbb E R^\eta
  =\frac{\mathbb E_1 W^\eta-
              \sum_{\xi:\ |\xi|=m,\ h(\xi)<h(\eta)}
                    \mathbb E_1 D_{\eta,\xi}(B)M_\xi}
          {\mathbb E_1 D_\eta(B)} .
 \quad} \tag{11}
\]
The ordinary entry moment $\mathbb E_1 W^\eta$ is known explicitly from its moment-generating function:
\[
 \mathbb E_1 e^{\operatorname{tr}(TW)}
      =\det(I-2T)^{-\alpha/2}
\]
near the symmetric zero matrix. For a free off-diagonal scalar entry $(W_{ij})_{ab}=W_{rs}$ with $r\ne s$, insert the variable $z_{rs}/2$ in both positions $T_{rs}$ and $T_{sr}$, with zeros elsewhere as needed. Then $\operatorname{tr}(TW)$ contains precisely $z_{rs}W_{rs}$. The coefficient of $z^\eta$ in this analytic function times $\prod_\ell\eta_\ell!$ is the desired moment. This coefficient is computable by finite polynomial arithmetic: write $\det(I-2T)=1-L(z)$ with $L(0)=0$, and truncate the binomial series of $(1-L)^{-\alpha/2}$ at degree $m$. The resulting coefficient is an explicit polynomial in the degrees parameter (and the fixed numerical factors). This MGF follows from the density by replacing precision $I$ with $I-2T$ in the normalizing integral, and is valid in the full real degrees domain.

For fixed degree $m$, there are finitely many monomials in all free entries of $R$. Order them by $h$, resolving ties arbitrarily. At minimum height the sum in (11) is empty. Its right-hand side uses only already computed moments at strictly lower heights. Therefore the recurrence computes all degree-$m$ moments in finitely many steps. Set $M_0=1$ for degree zero. This completes a universal finite algorithm for all moments needed of the fixed block-correlation law. It uses ordinary matrix-entry moments, not the very fractional principal-minor moments we seek. There is no unknown initial tensor, no symbolic square-root integration, and no recurrence dependent on the noninteger powers $\nu_i$. The number of monomials may be large; we make no polynomial-time complexity claim in all dimensions and degrees.

## 4. Exact domain and constructive real-power series

For the scalar-reference law the determinant weight
\[
 D(W)=\prod_{i=1}^d(\det W_{ii})^{\nu_i}
\]
depends only on its independent diagonal blocks. By the Bartlett factorization or the multivariate gamma normalization,
\[
 \mathbb E_t D(W)=\kappa_t(\boldsymbol\nu)
\]
if (2) holds. The individual factor is infinite if $\alpha+2\nu_i\le p_i-1$: in Bartlett coordinates the last positive diagonal power integral then has exponent at or below its integrability boundary at zero. Other factors are strictly positive, so the full product integral is infinite if at least one factor diverges. This proves the exact scalar-reference criterion, including negative and mixed powers.

For arbitrary $P\succ0$, compare its trace exponential to scalar-reference exponentials with precisions $\lambda_{\min}(P)$ and $\lambda_{\max}(P)$. For every $W\succ0$,
\[
 \lambda_{\min}(P)\operatorname{tr} W
 \le\operatorname{tr}(PW)\le
 \lambda_{\max}(P)\operatorname{tr} W .
\]
This follows from testing the semidefinite ordering against $W$. By (1), the density $f_P$ lies between positive constant multiples of the two respective reference densities (larger precision below, smaller precision above). Multiplying by the strictly positive function $D(W)$ and integrating transfers both the finite and infinite parts of the scalar criterion. This proves (2), for real powers of either sign.

Assume henceforth (2). In the scalar-reference probability tilted by $D(W)/\kappa_t$, identity (7) shows that the law of $R$ is unchanged and remains independent of all the $B_i$. The diagonal blocks instead become mutually independent $W_{p_i}(\alpha+2\nu_i,t^{-1}I)$ laws: their determinant exponents are shifted by $\nu_i$ and their trace exponential factors are unchanged. These are valid nonsingular Wishart laws precisely by (2). Denote expectation in this tilted reference law by $\mathbb E_*$, and construct an equivalent matrix from its independent Bartlett factors and the same block-correlation law as $W_*=BRB^\top$. By (1) the original density ratio is
\[
 \frac{f_P(W)}{f_{tI}(W)}
 =C_te^{\operatorname{tr}(HW)},\qquad H=(tI-P)/2.
\]
Consequently
\[
 J=C_t\kappa_t\mathbb E_* e^{\operatorname{tr}(H W_*)}. \tag{12}
\]
Because $H\succeq0$ and $W_*\succ0$, the scalar trace in this exponential is nonnegative for every sample. Taking the increasing nonnegative Taylor partial sums in (12), monotone convergence gives (3) with
\[
 a_k=\mathbb E_*[\operatorname{tr}(H B R B^\top)^k]. \tag{13}
\]
These coefficients are finite: the $R$ entries are bounded and all nonnegative integer moments of the shifted Bartlett entries are finite by (8). Formula (13) is now an entirely explicit finite coefficient algorithm. Define the ordinary polynomial in the free Bartlett and $R$ entries
\[
 Q(B,R)=\operatorname{tr}(H B R B^\top),
\]
treating diagonal blocks of $R$ as the respective identity matrices and using $R_{ji}=R_{ij}^\top$. Expand $Q^k$, collect terms in Bartlett-entry powers and the monomials $R^\eta$, and evaluate each term using the independent normal/gamma moments (8) with $a=\alpha+2\nu_i$ for each block $i$, and the already specified recursion (11) with the original $\alpha$ for the common $R$ law. By the independence established above their products are exactly the desired joint moments. Each coefficient therefore uses only finite polynomial operations and gamma evaluations, even if the determinant exponents themselves are arbitrary reals. Although an expanded coefficient may have cancellations, its exact value is nonnegative by (13) and the semidefinite trace property. The sole infinite summation is the one in (3).

The simple reference case $H=0$ has $a_k=0$ for all $k>0$ and recovers the diagonal-independent gamma product immediately; it is not necessary to exploit termination in other cases.

## 5. Certified remainder

Choose $\theta>1$ with $P_\theta=tI-\theta(tI-P)\succ0$, and take $0<q\le\lambda_{\min}(P_\theta)$. Such a $\theta$ can be given explicitly: if $p_0=\lambda_{\min}(P)>0$, $t\ge\lambda_{\max}(P)$, and $t>p_0$, then $\theta=1+p_0/[2(t-p_0)]$ gives $P_\theta\succeq(p_0/2)I$. If $t=p_0$, then $P=tI$ and every $\theta>1$ works. The bound may also use conservative scale eigenvalue estimates.

For a nonnegative real number $s$, each term in the exponential tail satisfies
\[
 \sum_{k>K}\frac{s^k}{k!}\le
 \theta^{-(K+1)}e^{\theta s}.
\]
Apply this with $s=\operatorname{tr}(H W_*)\ge0$ in (12). To bound the tilted exponential moment, return to the un-tilted reference:
\[
 \kappa_t\mathbb E_*e^{\theta\operatorname{tr}(H W_*)}
 =\mathbb E_t[D(W)e^{\theta\operatorname{tr}(HW)}]
 \le (t/q)^{\alpha p/2}\,\mathbb E_qD(W)
 =(t/q)^{\alpha p/2}\kappa_q . \tag{14}
\]
Indeed the density on the left before multiplying by $D(W)$ has the scalar-reference normalization factor $t^{\alpha p/2}$ and trace exponential $\exp(-\operatorname{tr}(P_\theta W)/2)$. Since $P_\theta\succeq qI$, it is pointwise at most $(t/q)^{\alpha p/2}$ times the normalized scalar-reference density with precision $qI$. The determinant factor in the Wishart density is unchanged; the positive function $D(W)$ causes no issue with negative powers. The right side of (14) is finite by (2). Combining the two inequalities yields exactly (4). The partial sums increase to the joint moment and the tail bound can be driven below any target positive accuracy. No uniform rate as the parameters approach singular covariance or the moment boundary is claimed.

## 6. Scope

This is a constructive explicit series resolving the real-power evaluation question for disjoint Wishart principal minors, with arbitrary number and sizes of blocks and a mathematical truncation certificate. It includes all admissible negative exponents as well as the nonnegative ones posed in the earlier source. The argument is not a claim of a finite terminating exact expression for generic real powers, a closed classical multivariate hypergeometric function, or improved asymptotic computational complexity. For the established integer-power problem one may use the earlier terminating Stein formulas; for two blocks the earlier hypergeometric formulas remain preferable. No assertion is made about the conjectured product lower bound comparing $J$ with the product of its separate marginal moments. In particular the positivity of the coefficients in our expansion about scalar reference precision is not that conjectured marginal-factor comparison.

## References

1. C. Genest, F. Ouimet, and D. Richards, *On Wilks' joint moment formulas for embedded principal minors of Wishart random matrices*, arXiv:2403.06330, Stat (2024), DOI 10.1002/sta4.706, especially Lemma 1 and §5.
2. C. Genest, F. Ouimet, and D. Richards, *An explicit Wishart moment formula for the product of two disjoint principal minors*, arXiv:2409.14512, Theorem 3.1.
3. R. E. Gaunt and F. Ouimet, *On Wilks' problem: Exact recursive formulas via Stein's method for the joint moments of disjoint principal minors of Wishart random matrices*, arXiv:2607.03984v1 (July 4, 2026), Theorem 3.1 and Remark 3.2. Actual text makes integer-power scope and real-power obstruction explicit.
4. A. K. Gupta and D. K. Nagar, *Matrix Variate Distributions*, Chapman & Hall/CRC, 2000, classical Wishart density, multivariate gamma and Bartlett factorization.

## Appendix. A two-block diagnostic at noninteger powers

This diagnostic checks independently the block-correlation recursion and the new series against the already known two-block hypergeometric formula; it is not a new two-block theorem.

Take $p_1=p_2=1$, write $a=\alpha/2$ and $R_{12}=r$, and use scalar-reference precision one. The ordinary entry moment needed in (11) is obtained from
\[
 \mathbb E_1 e^{zW_{12}}=(1-z^2)^{-a}.
\]
For these scalar blocks, $W_{12}=B_1B_2r$ is already its leading triangular term. Since $\mathbb E_1 B_i^{2j}=2^j(a)_j$, the MGF gives
\[
 \mathbb E r^{2j}=\frac{(2j)!(a)_j/j!}{2^{2j}(a)^2_j}
 =\frac{(1/2)_j}{(a)_j},\qquad
 \mathbb E r^{2j+1}=0,
\]
where $(a)_j=a(a+1)\cdots(a+j-1)$ and $(a)_0=1$. This also follows directly from (7) on the interval $-1<r<1$. For example, $\alpha=4$ gives $\mathbb E r^2=1/4$ and $\mathbb E r^4=1/8$.

For a numerical mixed-sign, noninteger check take $\alpha=4$, $\nu_1=-1/2,\nu_2=1/2$, $t=1$, and
\[
 P=\begin{pmatrix}0.8&-0.1\\-0.1&0.8\end{pmatrix}.
\]
Here $(tI-P)/2$ is positive definite. The tilted diagonal variables $S_i=B_i^2$ have independent gamma laws of shapes $a+\nu_i=1.5,2.5$ and scale $2$. The trace in (13) equals $0.1S_1+0.1S_2+0.1\sqrt{S_1S_2}\,r$. Hence its coefficient $a_k/k!$ is the exact finite sum over $i+j+2l=k$ with nonnegative integers $i,j,l$ of
\[
 \frac{0.1^{i+j+2l}}{i!j!(2l)!}
  2^{i+l}(1.5)_{i+l}\,2^{j+l}(2.5)_{j+l}
  \frac{(1/2)_l}{(2)_l}.
\]
The prefactor in (3) is $0.63^2\,3\pi/8$. The two-block hypergeometric formula of Genest–Ouimet–Richards reduces here to
\[
 \frac{3\pi}{8}\ {}_2F_1(1/2,-1/2;2;1/64).
\]
A direct double-precision summation of both series through total degree 60 returned respectively $1.1757917577349852$ and $1.1757917577349850$ (difference $2.22\cdot10^{-16}$). The decimal comparison is only a numerical diagnostic. The exact formulas above and the rigorous remainder bound (4) are independent of that numerical precision: for this example one may choose $\theta=2$, $P_\theta\succeq0.4I$ and the displayed explicit bound in (4).
