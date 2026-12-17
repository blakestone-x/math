# A fixed-weight test for sharp sum–difference exponents, and all Gaussian–lattice optimizers

**Abstract.** We give a necessary and sufficient entropy inequality for sharpness of the equilateral three-slope bounds and the balanced four-slope bound \(\log_{10}50\). It has fixed coefficients and no maximum over projections. One can test the same inequality on finite abelian groups, or on smooth densities on the real plane, even allowing a uniform additive error. We prove the inequality on the entire Gaussian–lattice class in arbitrary dimension, allowing correlated coordinates and arbitrary finite-index sublattices, and classify equality in that class. This does **not** establish the unrestricted inequality or determine the exact exponents.

## 1. The configurations

For a finite nonempty graph \(E\subset\mathbb Q^2\) let the test sizes be the cardinalities of its projections by \(L_i\). Write \(\operatorname{SD}\) for the least exponent \(c\) for which the output size under \(D\) is at most the largest test size to the power \(c\), for every such \(E\). Allowing real coordinates makes no difference: on the rational span of the finitely many coordinates choose a rational linear functional to \(\mathbb Q\) that separates all distinct output values, avoiding finitely many proper hyperplanes. Tests cannot grow. All entropies use natural logarithms.

Use coordinates \(S,T\) and write \(P=S+T,\ N=S-T\). In either configuration below put
\[
 \delta=1-\gamma,\qquad r=1+\gamma.
\]

* **Three tests.** Test \(S,T,P\), and take \(D=bS+aT\) with coprime integers \(a,b\), \(ab(a-b)\ne0\). Put
\[
 m=a^2-ab+b^2,\qquad
 \gamma=\frac{\log m}{\log(4m/3)},\qquad
 (w_S,w_T,w_P)=\tfrac{2\gamma}{3}(1,1,1)
 +\tfrac{\delta}{m}\big(b(b-a),a(a-b),ab\big).
\]
For \(D=S-T\) the weights are \(2/3,2/3,\gamma-1/3\) and \(r=1+\log3/\log4\).
* **Four tests.** Test \(S,T,P,N\), take \(D=S-2T\), and put
\[
 \gamma=\log_{10}5,\qquad
 (w_S,w_T,w_P,w_N)
 =\tfrac{\gamma}{2}(1,1,1,1)+\tfrac{\delta}{5}(1,4,-2,2).
\]
Here \(r=\log_{10}50\). Writing \(X=S-T,\ Y=T\) recovers the tests \(X,Y,X+Y,X+2Y\) and output \(X-Y\).

The two ordinary examples are the [3b][B] and [3c][C] problems. Weighted entropy inequalities are already used there for upper bounds. Here the issue is that one specific inequality is **necessary** as well as sufficient to reach the indicated lower bound. The transfer tool is [Pohoata–Zakharov, Theorem 1, (2) and (4)][PZ], in the equivalent ratio formulation proved by an affine slice in [§2 of the three-slope note][P]. Our output is their \(Y\); choose a complementary coordinate as their \(X\) and rescale each test to \(X+r_iY\). The discrete mixed-norm form in (2) below belongs to the framework of [Zhang, Lemma 3.2, (13)][Z]: in integer unimodular coordinates with first row \(D\), his outer exponent is \(1+\gamma\), his inner exponent \((1+\gamma)/\gamma\), and his input powers \(w_i/(1+\gamma)\). Neither the general homogeneous transfer nor the mixed-norm framework is claimed as new. No unrestricted upper bound at \(r\) is assumed.

In both cases all weights are positive and sum to \(r\). For a finitely supported pair in an abelian group write
\[
 J=H(S,T),\qquad U=H(D),\qquad h_i=H(L_i),\qquad M=\max_i h_i .
\]
Define the linear defect and the score
\[
 \mathcal D=\sum_i w_i h_i-\gamma J-\delta U,\qquad
 \mathcal R=\frac{2U-J}{M+U-J}
 \quad\text{when }M+U-J>0 .
\]
The same notation applies to vectors of real numbers \((J,U,(h_i)_i)\), called profiles. Note that
\[
 (M+U-J)(r-\mathcal R)
 =\mathcal D+\sum_i w_i(M-h_i).
 \tag{1}
\]
For integer-valued pairs, the supremum of \(\mathcal R\) is exactly \(\operatorname{SD}\) by [the conditional-entropy formula][P], since \(J-U=H(S,T\mid D)\). Clearing common denominators in a rational pair preserves its profile.

**Theorem 1.** In either configuration \(\operatorname{SD}\ge r\). The following are equivalent.

1. \(\operatorname{SD}=r\).
2. \(\mathcal D\ge0\) for all finitely supported pairs in \(\mathbb Z\).
3. \(\mathcal D\ge0\) for all laws on pairs in every finite abelian group.
4. \(\mathcal D\ge0\) with differential entropies for every smooth compactly supported probability density on \(\mathbb R^2\).
5. For every choice of finitely supported probability masses \(f_i\) on \(\mathbb Z\),
\[
 \boxed{\displaystyle
 \sum_{d\in\mathbb Z}
 \left(\sum_{\substack{s,t\in\mathbb Z\\D(s,t)=d}}
       \prod_i f_i(L_i(s,t))^{w_i/\gamma}
 \right)^\gamma\le1 .}
 \tag{2}
\]

In 2–4 it suffices that \(\mathcal D\) have any uniform finite lower bound, and in 5 that the left side have any uniform finite upper bound. In 3 it even suffices to prove a uniform lower bound over prime cyclic groups.

**Theorem 2.** Let \(d\ge1\), let \((S,T)\) be a nonsingular jointly Gaussian pair of \(d\)-vectors, and let \(\Gamma\) be any finite-index subgroup of \(\mathbb Z^d\times\mathbb Z^d\). Use the profile
\[
 J=h(S,T)-\log[\mathbb Z^{2d}:\Gamma],\qquad
 h_L=h(L(S,T))-\log[\mathbb Z^d:L(\Gamma)],
 \tag{3}
\]
where \(h\) denotes differential entropy and \(h_D=U\). Then \(\mathcal D\ge0\), so \(\mathcal R\le r\) when defined. The complete list of profiles attaining \(\mathcal R=r\) is as follows. Means are arbitrary. In the display, \(K\) is any positive definite \(d\times d\) matrix and \(A\) is any finite-index subgroup of \(\mathbb Z^d\).

* Three tests: covariance \(\left(\begin{smallmatrix}K&-K/2\\-K/2&K\end{smallmatrix}\right)\), and \(\Gamma=A\times A\).
* Four tests: covariance \(\left(\begin{smallmatrix}K&0\\0&K\end{smallmatrix}\right)\), and
\[
 \Gamma=\{(s,t)\in A^2:s+t\in B\},
 \qquad 2A\subseteq B\subseteq A,\qquad [A:B]=2^{d/2}.
 \tag{4}
\]
In particular \(d\) must be even in the latter case. Modulo \(2A\), (4) is a parity constraint of codimension \(d/2\).

The defect is additive, so mixing any of the profiles in Theorem 2 with nonnegative weights cannot give an improvement either. These are model bounds, not a claim that arbitrary optimizing sequences must resemble this class.

## 2. A cone of profiles and the exact fixed weights

Adding a multiple of \(e=(2,1,1,\ldots,1)\) to a profile changes neither the defect nor the numerator or denominator of the score. Work modulo this vector. The closure of the nonnegative cone generated by finite integer-law profiles has the following property: any point of this cone or its closure with positive score denominator gives \(\operatorname{SD}\ge\mathcal R\). In fact independent concatenation adds profiles. Finitely many integer digits can be encoded by a common sufficiently large base so that the input coordinates and all the forms are each encoded injectively as words. This realizes every integer sum; common scaling does not affect the score, so rational mixtures and then limits give the assertion.

The cone contains the profile \(G(Q)\) of differential entropies for any positive definite planar Gaussian covariance \(Q\). To see this first take a smooth compactly supported plane density \(f\) and integer pairs with masses proportional to \(f(i/n,j/n)\). Joint entropy is \(2\log n+h(f)+o(1)\); for each row \(L\), projection entropy is \(\log n+h(L)+o(1)\), with \(h(L)\) denoting its differential entropy under \(f\). Indeed each row is primitive and can be completed to an integer unimodular change of basis. Marginal Riemann sums then converge uniformly after multiplication of the masses by \(n\). Use continuity of \(-x\log x\) at zero as well as on positive bounded intervals. Smooth compact cutoffs increasing to one, followed by normalization, approximate the Gaussian in all these entropy integrals: the densities and their marginals are eventually dominated by twice the corresponding Gaussian densities, and \(|x\log x|\ll\sqrt x\) on bounded intervals.

We record also a residue version. For any finite abelian group \(F\) expressed as a product of \(d\) cyclic groups of orders \(q_j\), let \(V\) be the entropy profile of an arbitrary pair in \(F\). Then
\[
 dG(Q)+V
 \tag{5}
\]
lies in the closed cone modulo \(e\). More precisely, it is a limit of single finite integer-law profiles modulo \(e\). Use \(d\) independent copies of the preceding compact grid pair, independent of the residue pair. In coordinate \(j\) multiply both grid digits by \(q_j\) and add the corresponding residue digits represented in \([0,q_j)\). The joint entropy adds exactly. Under any row \(L\), reduction modulo \(q_j\) recovers the projected residue. After conditioning on that entire residue vector and dividing out the moduli after subtracting its representatives, the law is a mixture of bounded integer translates of the product projected grid law. The translates come from the carries of the original residue digits and are bounded independently of \(n\). Every such mixture has the same entropy up to \(o(1)\) as the product projected grid law: the rescaled masses converge uniformly to the same continuous compactly supported product density, since the shifts divided by \(n\) tend to zero. Thus projected entropy adds up to \(o(1)\) as well. Encode the \(d\) words as before and then take smooth cutoffs tending to the Gaussian. This proves (5).

In the four-test case let \(W\) denote the profile of the uniform binary pair \(S=T\) modulo two, minus \(e\log2\). Thus in the order \(J,U,h_S,h_T,h_P,h_N\),
\[
 W=(-\log2,0,0,0,-\log2,-\log2).
\]
By (5) and convexity all \(G(Q)+pW,\ 0\le p\le1\), are available. Call these \(G_*(Q,p)\); in the three-test case use simply \(G_*(Q)=G(Q)\).

Use the base parameters
\[
 Q_0=\begin{pmatrix}1&-1/2\\-1/2&1\end{pmatrix}
 \quad\text{for three tests},\qquad
 Q_0=I,\quad p_0=1/2
 \quad\text{for four}.
\]
The base tests have equal entropies. The base denominator \(M+U-J\) equals \(\tfrac12\log(4m/3)\) and \(\tfrac12\log10\), respectively. Direct substitution gives \(\mathcal D=0\) and hence \(\mathcal R=r\). Indeed the Gaussian entropies for an output row \(L\) are \(\frac12\log(2\pi e_{\rm nat})+\frac12\log(L Q L^{\mathsf T})\), with \(e_{\rm nat}=\exp(1)\), and the joint entropy is twice the common constant plus \(\frac12\log\det Q\). For four tests the parity correction itself has zero defect since \(w_P+w_N=\gamma\). In particular \(\mathcal D(G(Q_0))=0\) in both configurations.

We will also need stationarity of the defect at the base. Let \(v_i\) be the unit vector in the direction \(Q_0^{1/2}L_i^{\mathsf T}\), and \(u\) the analogous unit output vector. Then
\[
 \sum_i w_i v_i v_i^{\mathsf T}=\gamma I+\delta uu^{\mathsf T}.
 \tag{6}
\]
For three tests \(v_S\cdot v_T=-1/2,\ v_P=v_S+v_T\); their three outer products sum to \(3I/2\), and \(u=(b v_S+a v_T)/\sqrt m\). Expanding proves (6). For four tests these are the two axes and two unit diagonals, with \(u=(1,-2)/\sqrt5\); the two diagonal weights differ by \(-4\delta/5\), giving (6). Thus the first variation of the defect vanishes, by differentiating the Gaussian log determinants at \(Q=Q_0^{1/2} I Q_0^{1/2}\).

Now suppose a finite integer law gives a profile \(V\) with \(\mathcal D(V)<0\). Add \(\epsilon V\) to the base profile for small \(\epsilon>0\), varying the base parameters by \(O(\epsilon)\) to keep all tested entropies equal. Here is the exact justification. Keep \(Q_{11}=1\), and write \(x,y\) for infinitesimal changes of \(Q_{22},Q_{12}\). The differentials of the other tested entropies minus the first are
\[
 (x/2,\ x/2+y)
\]
for three tests, and for four, with \(z\) the change of \(p\),
\[
 (x/2,\ x/4+y/2-z\log2,\ x/4-y/2-z\log2).
\]
Both maps are invertible. The implicit function theorem gives the asserted adjustment inside the allowed open parameter region. By stationarity the defect of the resulting profile is \(\epsilon\mathcal D(V)+O(\epsilon^2)<0\). The denominator stays positive; all tests are balanced, so (1) now gives \(\operatorname{SD}>r\). Conversely a nonnegative defect on every integer law yields \(\operatorname{SD}\le r\) by (1) and the conditional-entropy formula. This proves 1 equivalent to 2.

## 3. Other exact formulations

Independent concatenation and base encoding multiply any integer-law defect by arbitrary positive integers. Each such law embeds without collisions of any listed form into a sufficiently large prime cyclic group. Hence a uniform lower bound in 2, or over all prime cyclic groups, implies 2 with zero. Conversely (5) with \(Q=Q_0\) shows that 2 implies 3, since the added Gaussian has zero defect. The grid approximation likewise shows that 2 implies 4.

A smooth compactly supported noise pair of fixed law, independent of an integer pair and scaled sufficiently small, makes the joint density smooth with compact support. For every listed projection the translates of the corresponding noise density at distinct integer values are disjoint, as are joint translates at distinct integer pairs. Its profile is the sum of the integer profile and the noise profile. Thus unbounded negative defects in 2 give unbounded negative defects in 4. This proves the asserted equivalences through 4.

For (2), denote the inner sum by \(A_d\) and the left side by \(Z\). Only finitely many pairs have positive weight since two tests separate points. When \(Z>0\), the finite log-sum variational identity yields
\[
 \log Z=\sup\left\{\gamma J+\delta U+
      \sum_i w_i\,\mathbb E\log f_i(L_i)\right\},
 \tag{7}
\]
over laws supported on these positive-weight pairs. Indeed maximize first conditionally in each nonempty output fiber with probabilities proportional to the summand, then maximize over outputs with probabilities \(A_d^\gamma/Z\). The entropy term is \(U+\gamma(J-U)\). For fixed law each expectation is at most \(-h_i\) by relative entropy, with equality for the corresponding marginal. Conversely choosing those marginals as the \(f_i\) makes the law admissible in (7). Thus \(\sup\log Z=\sup(-\mathcal D)\), and the case \(Z=0\) needs no restriction. This proves Theorem 1. \(\square\)

## 4. All planar Gaussian covariances

We prove the Gaussian part of Theorem 2 first in dimension one. In three tests \(m\ge3\) and \(\gamma\ge\log3/\log4>7/9\) since \(3^9>4^7\). Each of \(b(b-a),a(a-b),ab\) lies in \([-m/3,m]\), by completing squares. Thus
\[
 \gamma-\tfrac13\le w_i\le1-\gamma/3<\gamma,\qquad
 w_i>2\delta.
 \tag{8}
\]
For four tests \(\gamma>16/23\), since \(5^7>2^{16}\). In particular \(w_S,w_T>\delta\) and all four weights are strictly positive.

Use the unit directions in (6). Write \(Q=Q_0^{1/2} R Q_0^{1/2}\) with \(R\) positive definite. Subtracting the defect at \(Q_0\) and multiplying by two reduces the assertion to
\[
 \sum_i w_i\log(v_i^{\mathsf T}R v_i)
 \ \ge\ \gamma\log\det R+\delta\log(u^{\mathsf T}R u).
 \tag{9}
\]
By common scaling take the eigenvalues to be \(1,t\), with unit eigenvector \(e_t\) for \(t\). Put \(q_i=(e_t\cdot v_i)^2,\ k=(e_t\cdot u)^2\). By (6) the terms proportional to \(\log t\) cancel on subtracting the tangent interpolation \(q\log t\) from \(\log(1+(t-1)q)\). We need
\[
 \sum_i w_i F(q_i)\ge \delta F(k),\qquad
 F(q)=\log(1+(t-1)q)-q\log t .
\]
If \(t=1\) this is equality. Otherwise \(F\) is strictly concave, positive inside \((0,1)\), zero at the endpoints. For \(k=0,1\) the inequality is strict since not all test lines can be eigenlines. For \(0<k<1\),
\[
 F(q)\ge T_k(q)F(k),\qquad
 T_k(q)=\min\{q/k,(1-q)/(1-k)\}.
\]

For three tests \(T_k(q)\ge\min(q,1-q)\). The three test lines are equally spaced at angles \(\pi/3\) modulo \(\pi\), so
\(\sum_i\min(q_i,1-q_i)\ge1/2\). Indeed the three doubled angles correspond to unit vectors at angles \(2\pi/3\) from each other. Any signed sum of them has norm at most two, so the sum of the absolute cosines against any direction is at most two. Now apply (8).

For four tests consider an orthogonal pair with weights \(w,w'\) and projection squares \(x,1-x\) where \(x\le1/2\). Both tents are at least \(x\) and one is at least \(\min(1-x,2x)\): by interchanging \(k\) and \(1-k\) and swapping the arguments if needed, assume \(k\ge1/2\) and use \(T_k(1-x)\). The pair therefore contributes at least
\[
 (w+w'+\min(w,w'))\min(x,1/3).
\]
For \(x\le1/3\) this is immediate; for \(x\ge1/3\) use \((w+w')x+\min(w,w')(1-2x)\), nondecreasing there.

The axis and diagonal pairs have coefficients \(A=1+w_S>7/5\) and \(B=\gamma+w_P>23/25\) by \(\gamma>16/23\). Their smaller projection squares are \(x=(1-|\cos2\theta|)/2,\ y=(1-|\sin2\theta|)/2\), where \(\theta\) is the angle of \(e_t\). If either is at least \(1/3\), its pair alone contributes more than \(23/75>7/23>\delta\). Otherwise the total is at least
\[
 \tfrac75 x+\tfrac{23}{25}y
 \ \ge\ \tfrac12\left(\tfrac75+\tfrac{23}{25}
 -\sqrt{(7/5)^2+(23/25)^2}\right)>7/23
\]
by Cauchy–Schwarz and squaring. Thus (9) is strict unless \(R\) is scalar in both configurations.

## 5. Correlated Gaussian coordinates

The scalar bound tensorizes even for arbitrary correlations between coordinates. In the whitened coordinates of (9), apply a common orthogonal change of the two slots so the normalized output is the first slot \(U_0\); write the other slot as \(V_0\), and the normalized tests as \(\alpha_i U_0+\beta_i V_0\). Here \(\alpha_i^2+\beta_i^2=1\), all \(\beta_i\ne0\), and the ratios \(\alpha_i/\beta_i\) are distinct. This reduction in \(d\) dimensions is the same as in §4: the unwhitening factors in the log determinants contribute exactly \(d\) times the scalar defect at \(Q_0\), which is zero.

We must show
\[
 \sum_i w_i\log\det\operatorname{Cov}(\alpha_i U_0+\beta_i V_0)
 \ \ge\ \gamma\log\det\operatorname{Cov}(U_0,V_0)
       +\delta\log\det\operatorname{Cov}(U_0).
 \tag{10}
\]
A common invertible map on the \(d\) coordinates in both slots preserves the difference of the sides because \(\sum w_i=2\gamma+\delta\). Take \(\operatorname{Cov}(U_0)=I_d\). The centered Gaussian regression of \(V_0\) on \(U_0\) has matrix \(B_0\) and positive definite residual covariance \(C_0\). Thus the joint determinant is \(\det C_0\) and a test's covariance is
\[
 (\alpha_i I+\beta_i B_0)(\alpha_i I+\beta_i B_0)^{\mathsf T}
 +\beta_i^2 C_0.
\]

Simultaneously conjugate these matrices by a complex unitary making \(B_0\) upper triangular by Schur triangularization; write the resulting matrix as \(B_1\) and the new residual covariance as \(CC^*\) with \(C\) upper triangular and positive diagonal (Cholesky in reverse order). This is a matrix calculation only, so the Gaussian entropies still refer to real variables. Write \(b_j,c_j\) for the diagonals of \(B_1,C\). The joint determinant is \(\prod_j c_j^2\). Cauchy–Binet on the \(d\)-by-\(2d\) matrix
\[
 [\,\alpha_i I+\beta_i B_1\mid \beta_i C\,]
\]
bounds the test determinant below by
\[
 \prod_j \big(|\alpha_i+\beta_i b_j|^2+\beta_i^2c_j^2\big).
\]
Indeed retain only the squared minors choosing for each \(j\) exactly one of the two \(j\)-th columns. In index order each resulting matrix is triangular.

Dropping the imaginary parts of the \(b_j\) only lowers this product. Apply (9), in the rotated basis, separately with normalized scalar covariance
\[
 \begin{pmatrix}
 1&\Re b_j\\ \Re b_j&(\Re b_j)^2+c_j^2
 \end{pmatrix}.
\]
This gives (10). Equality requires the \(b_j\) real, then \(b_j=0,\ c_j=1\) by scalar strictness. Equality also forces all omitted minors to vanish. Left multiplication by \((\beta_i C)^{-1}\) preserves such vanishing and changes the second block to \(I\). Choosing column \(j\) of the first block and all identity columns except column \(k\ne j\) shows that every off-diagonal entry of \(C^{-1}((\alpha_i/\beta_i)I+B_1)\) vanishes. Subtracting for two tests forces \(C^{-1}\) diagonal and hence \(C=I,\ B_1=0\). Undoing the changes gives precisely covariance \(Q_0\otimes K\) for arbitrary positive definite \(K\), all of which achieve zero Gaussian defect.

## 6. Arbitrary lattice corrections

Take a positive integer \(q\) with \(q\mathbb Z^{2d}\subseteq\Gamma\) and use the uniform pair \((S,T)\) on \(\Gamma\bmod q\), with slots in \(F=(\mathbb Z/q\mathbb Z)^d\). Every image is uniform on its subgroup. As each listed row is primitive, \(L(\Gamma)\) contains \(q\mathbb Z^d\). Thus this finite entropy profile differs from the negative log indices in (3) by \(d\log q\) times \(e\); their defects agree.

Write \(x_i=h_i-J/2,\ z=U-J/2\), so the finite defect is
\(\sum_i w_i x_i-\delta z\). Whenever two tested rows are a unimodular pair, \(x_i+x_j\ge0\) by subadditivity. Let \(A_1,A_2\) be the subgroup supports of \(S,T\). The support of \(D\) is contained in \(A_1+A_2\). For \(L=P\), or \(L=N\) when present,
\[
 U\le\log|A_1+A_2|\le h_L+h_S+h_T-J,
 \qquad z\le x_S+x_T+x_L .
 \tag{11}
\]
Indeed the homomorphism \(L\) maps the product \(A_1\times A_2\) onto \(A_1+A_2\) and its kernel there has size \(|A_1||A_2|/|A_1+A_2|\). Restricting to the joint subgroup cannot enlarge the kernel.

For three tests (11) gives a lower bound \(\sum_i(w_i-\delta)x_i\) for the defect. The coefficients are positive and satisfy strict triangle inequalities: by (8), \(w_i<\gamma\), and \(\sum_i(w_i-\delta)=2(\gamma-\delta)\). Thus this expression is a strictly positive linear combination of \(x_i+x_j\) over the three pairs. Equality requires \(x_i=0\) for all \(i\), so \(S,T\) are independent, the joint subgroup is \(A_1\times A_2\), and \(A_1,A_2,A_1+A_2\) have the same order. Hence \(A_1=A_2=A\). Conversely the subgroup \(A^2\) gives equality since \(\gcd(a,b)=1\).

For four tests put \(x=\min(x_P,x_N)\). By (11) and \(w_P+w_N=\gamma\), the defect is at least
\[
 (w_S-\delta)(x_S+x)+(w_T-\delta)(x_T+x)\ge0.
\]
Here \(w_S+w_T=1\) and both coefficients are positive. Equality requires \(x_P=x_N=x,\ x_S=x_T=-x\). In particular \(S,P\) are independent, uniform on subgroups \(A,B\), respectively. Then \(T=P-S\) has support \(A+B\) of the same size as \(A\), forcing \(B\subseteq A\). The support of \(N=2S-P\) is \(2A+B\), of the same size as \(B\); thus \(2A\subseteq B\). Conversely these conditions on \(A,B\) give equality since the output \(D=3S-2P\) has support \(3A+2B=A\) (it contains \(3A+4A\)). Taking preimages modulo \(q\) gives the corresponding subgroup descriptions over \(\mathbb Z^d\); the converses follow by reduction modulo a common period.

This proves nonnegativity of the lattice part and classifies zero defect there, without yet imposing equal test entropies. For \(\mathcal R=r\), (1) requires both parts to have zero defect and all tests to balance. In three tests the listed covariances and subgroups already balance. In four tests the two diagonals have Gaussian entropy \((d/2)\log2\) higher than the axes, and the extra index cost is \(\log[A:B]\), giving exactly (4). In these balanced cases the denominator is \(d\) times the positive base denominator of §2, by direct substitution. This completes Theorem 2. \(\square\)

## 7. A residue check beyond uniform subgroups

For any law on a pair in a finite abelian group of exponent two the defect is nonnegative, without a uniformity or independence condition. For four tests \(P=N\) and \(D=S\), so the defect is exactly
\[
 (w_S-\delta)\, I(S;P)+w_T I(T;P),
\]
where \(I\) denotes mutual information. For three tests the output equals one test \(L_j\) modulo two by primitivity. Subtract \(\delta\) from that weight. The resulting three weights are positive by (8), sum to \(2\gamma\), and each is less than \(\gamma\). As in §6 the defect is a positive combination of pairwise mutual informations. In particular even arbitrary correlated parity laws added to a Gaussian profile cannot give a strict improvement. These checks do not cover general finite-group laws; a single negative defect there would instead imply a strict improvement by Theorem 1.

[B]: https://teorth.github.io/optimizationproblems/constants/3b.html
[C]: https://teorth.github.io/optimizationproblems/constants/3c.html
[P]: https://github.com/blakestone-x/math/blob/e67e705a2a98cedc6086f689d838ad1161bd9721/Katz-Tao/three-slope-minimum-and-folded-entropy-coefficient-3479/theorem.md
[PZ]: https://arxiv.org/pdf/2411.13395#page=2
[Z]: https://arxiv.org/pdf/2608.17952v2#page=7
