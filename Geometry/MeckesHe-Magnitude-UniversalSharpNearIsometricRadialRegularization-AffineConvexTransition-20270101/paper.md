# Universal sharp near-isometric regularization of magnitude, with affine compact convex realizations

Blake Stone — January 1, 2027

## 1. Statements and source

For a compact metric space \(X=(X,d)\) of negative type, let
\[
 \operatorname{Mag}(tX)=\sup_{\substack{m\ge1,\ x_i\in X\\w\in\mathbb R^m\setminus\{0\}}}
 \frac{(\sum_i w_i)^2}{\sum_{i,j}w_iw_j\exp(-t\,d(x_i,x_j))}
 \qquad (t>0).
 \tag{1}
\]
In the supremum one can require distinct \(x_i\); the exponential kernel is then strictly positive definite. Magnitude can be infinite. A metric has negative type here when \(d\), not \(d^2\), is conditionally negative definite.

In *Magnitude and Holmes--Thompson intrinsic volumes of convex bodies*, Canadian Mathematical Bulletin 66 (2023), 854--867, [arXiv:2206.02600](https://arxiv.org/abs/2206.02600), Mark W. Meckes defined for compact convex \(K\subset L_1\)
\[
 \mu_1^{L_1}(K)=\sup\{\mu_1^F(K\cap F):
              F\subset L_1\text{ finite-dimensional affine subspace}\},
 \tag{2}
\]
where \(F\) carries its restricted norm and the Holmes--Thompson normalization of the paper. His Corollary 1.4 proves that finiteness of (2) implies finite magnitude (and the one-point property); Conjecture 1.5 asks for the converse. Both the definition and stated conjecture appear on printed page 4 of the arXiv manuscript. Zixuan He has already disproved the converse in his December 10, 2026 paper [WRS-P006993-v1](https://worldresearchstate.com/research/papers/WRS-P006993/v/1/), using products of finite simplices with summable block masses and increasing block dimensions, whose fixed block sums yield a spherical Schoenberg realization. His paper also determines the coordinate-width formula, product magnitude identity and first variation, and gives superpolynomial, subexponential large-scale growth for the example. We make no claim of priority for the negative answer. Our main result is a universal sharp regularization theorem on every compact space of negative type. Its affine specialization gives a different axis-simplex graph example of the already-disproved necessity, with a sharp transition under arbitrarily low distortion.

**Theorem A (additional affine family and exact finiteness transition).** Let \(a_i>0\), \(a_i\to0\), and \(\sum_{i=1}^{\infty}a_i=\infty\). Write \(A=\sup_i a_i\in(0,\infty)\). With standard coordinate vectors \(e_0,e_1,\ldots\) of \(\ell_1\), define
\[
 K_\lambda=\overline{\operatorname{conv}}\bigl(\{0\}\cup
                   \{a_i(e_i+\lambda e_0):i\ge1\}\bigr),
 \qquad \lambda\ge0.
 \tag{3}
\]
These are compact convex sets. For every \(\lambda>0\),
\[
 \mu_1^{L_1}(K_\lambda)=\infty,\qquad
 1\le\operatorname{Mag}(tK_\lambda)
 \le \exp\left(\frac{t A(1+\lambda)^2}{2\lambda}\right)
 \quad (t>0).
 \tag{4}
\]
In contrast,
\[
 \operatorname{Mag}(tK_0)=\infty\qquad(t>0).
 \tag{5}
\]
There is an affine homeomorphism \(K_0\to K_\lambda\) with metric distortion at most \(1+\lambda\), converging uniformly to the identity in the ambient \(\ell_1\) as \(\lambda\downarrow0\). Thus even among compact convex sets with infinite first Holmes--Thompson volume, all-scale finiteness of magnitude cannot be inferred from an arbitrarily accurate affine bi-Lipschitz description of the metric. In particular, \(\lambda=1\) already supplies another elementary counterexample: \(K_1\) lies on the sphere of radius \(A\) about \(Ae_0\), which is not required to belong to \(K_1\). Its magnitude is at most \(e^{2tA}\).

**Theorem B (universal near-isometric finite-magnitude regularization).** Let \((X,d)\) be any nonempty compact metric space of negative type and \(o\in X\). Put \(R=\max_{x\in X}d(o,x)\). For any \(\lambda>0\) the formula
\[
 d_\lambda(x,y)=d(x,y)+\lambda|d(o,x)-d(o,y)|
 \tag{6}
\]
defines a negative-type metric on the same set \(X\) for which
\[
 d\le d_\lambda\le(1+\lambda)d,\qquad
 1\le\operatorname{Mag}(X,t d_\lambda)
 \le\exp\left(\frac{t R(1+\lambda)^2}{2\lambda}\right)
 \qquad(t>0).
 \tag{7}
\]
The coefficient \(R(1+\lambda)^2/(2\lambda)\) of \(t\) in the exponent is optimal as a uniform bound over all such spaces with this basepoint radius \(R\). More precisely, for \(R>0\) and \(\lambda>0\), there are finite negative-type star metrics with radius \(R\) whose regularized right derivatives of magnitude at zero converge to that coefficient. Consequently no smaller coefficient gives (7) for all \(t>0\), even just for finite spaces admitting isometric \(\ell_1\) realizations.

When \(X\subset L_1\) and \(d\) is its induced metric, (6) is realized exactly by the graph
\[
  x\longmapsto (x,\lambda\|x-o\|_1)\in L_1\oplus_1\mathbb R.
 \tag{8}
\]
If \(X\) is convex, \(o=0\in X\), and all functions in \(X\) are nonnegative almost everywhere, this graph map is affine, and its image remains compact and convex. In particular, finite-magnitude compact convex sets are dense under arbitrarily low affine bi-Lipschitz distortion within this class, irrespective of their first Holmes--Thompson volumes.

We explicitly distinguish the named conjecture here from the different first-variation conjecture about magnitude and mean width (Meckes 2020, Conjecture 5; the hypermetric generalization in his 2023 article is Conjecture 1.7). Recent proofs concerning first variation and equality for ellipsoids do not establish the converse of Corollary 1.4. The present argument uses the elementary Hilbert-space construction underlying Schoenberg negative type together with a new one-coordinate radial graph. The spherical Schoenberg representation and its exponential magnitude estimate are classical in origin and also occur explicitly in V. S. Pendyala, *Thirteen Results in Magnitude Theory*, [2610.13958](https://borowiecki.dev/abs/2610.13958), §3; we give the short direct argument so no new external theorem about magnitude is required. The claimed distinct results are the universal radial regularization, its uniform sharp coefficient, and its affine graph finiteness transition. The particular counterexample to Conjecture 1.5 is credited in priority to He, whose different fixed-block construction does not contain the universal metric regularization or its sharp coefficient.

## 2. The one-coordinate spherical regularization

The first inequalities in (7) follow directly from the triangle inequality. The sum in (6) is a metric, because its second summand is a pseudometric and the first summand a metric; it induces the original compact topology.

By Schoenberg's negative-type representation there is a real Hilbert space \(H\) and a map \(v:X\to H\) with \(v(o)=0\) such that
\[
 \|v(x)-v(y)\|^2=d(x,y),\qquad
 \|v(x)\|^2=r(x):=d(o,x)\in[0,R].
 \tag{9}
\]
For completeness this follows by positive semidefiniteness of the kernel \((d(o,x)+d(o,y)-d(x,y))/2\), which follows from conditional negative definiteness by adding the negative of the sum of coefficients at \(o\). Its canonical Gram Hilbert-space realization has (9).

Augment \(H\) by \(L_2([0,\lambda R])\), defining
\[
 V(x)=\bigl(v(x),\mathbf 1_{[0,\lambda r(x)]}\bigr).
 \tag{10}
\]
Indicators at endpoint zero are interpreted as zero as elements of \(L_2\). The squared distance of the two extra components is exactly the length of their symmetric difference, so
\[
 \|V(x)-V(y)\|^2=d_\lambda(x,y).
 \tag{11}
\]
In particular (6) has negative type.

Take the single vector
\[
 h=\left(0,\frac{1+\lambda}{2\lambda}
                    \mathbf 1_{[0,\lambda R]}\right).
 \tag{12}
\]
Then
\[
 \begin{aligned}
 \|V(x)\|^2&=(1+\lambda)r(x),\\
 \langle V(x),h\rangle&=\frac{1+\lambda}{2}r(x),\\
 \|h\|^2&=\frac{R(1+\lambda)^2}{4\lambda}.
 \end{aligned}
\]
It follows that every \(W(x)=V(x)-h\) belongs to the same Hilbert sphere, with squared radius
\[
 \varrho^2=\frac{R(1+\lambda)^2}{4\lambda}.
 \tag{13}
\]
The center of this sphere need not be an image point, which is crucial: we impose no equidistance requirement on the original space.

For any finite list \(x_i\), the kernel for the new metric satisfies
\[
 e^{-t d_\lambda(x_i,x_j)}
 =e^{-2t\varrho^2}e^{2t\langle W(x_i),W(x_j)\rangle}.
\]
The last matrix minus the all-ones matrix is positive semidefinite: expand the exponential in its convergent series, whose degree-\(k\) matrix is the Gram matrix of the \(k\)-fold symmetric tensors \(W(x_i)^{\otimes k}\). Thus for all real weights \(w_i\),
\[
 \sum_{i,j}w_iw_j e^{-t d_\lambda(x_i,x_j)}
 \ge e^{-2t\varrho^2}\left(\sum_i w_i\right)^2.
 \tag{14}
\]
Taking the supremum in (1) proves the upper bound (7); one-point subsets prove the lower bound. In particular the new space has the one-point property and finite magnitude at every positive scale, although the original may have infinite magnitude at every scale. The construction also proves preservation of negative type independently of a closure argument. Formula (8) follows from the definition of the \(\ell_1\) direct sum; in the nonnegative cone the norm equals integration and is linear, as claimed.

The case \(\lambda=1\) in Theorem A can alternatively be proved without the Hilbert-space construction. For \(x\in K_1\), each coordinate is nonnegative and \(x_0=\sum_{i\ge1}x_i\le A\), so \(\|x-Ae_0\|_1=A\). The joint Gram matrix of the exponential kernel on any finite subset of \(K_1\) with the external point \(Ae_0\) has diagonal entry 1 at the latter point and all cross entries \(e^{-tA}\). Its Schur complement gives exactly (14) with \(2\varrho^2=2A\). Equivalently the ambient kernel function \(e^{tA}e^{-t\|x-Ae_0\|_1}\) restricts to the constant 1 on \(K_1\) and has squared ambient reproducing-kernel norm \(e^{2tA}\).

## 3. Optimality of the uniform coefficient

Fix \(R>0\) and consider the finite star
\[
 X_n=\{0,Re_1,\ldots,Re_n\}\subset\ell_1,\qquad o=0.
\]
Its basepoint radius is \(R\). Under (6) every leaf is at distance \((1+\lambda)R\) from the center, while every two distinct leaves are at distance \(2R\). Let
\[
 c=e^{-2tR},\qquad k=e^{-(1+\lambda)tR},
 \qquad b_n=c+\frac{1-c}{n}.
\]
Among real weights of total mass one let \(B\) be the sum of the weights on the leaves, so the center has weight \(1-B\). The leaf weights minimizing the energy for fixed \(B\) are all \(B/n\): the off-diagonal kernel term depends only on \(B\), and the remaining positive diagonal excess \(1-c\) multiplies the sum of squares of the leaf weights. The minimum for this fixed \(B\) is consequently
\[
 (1-B)^2+2kB(1-B)+b_nB^2.
\]
The coefficient of \(B^2\) is positive by strict positive definiteness; \(b_n-k^2>0\) also follows from \(b_n\ge c>k^2\). Minimizing over \(B\in\mathbb R\) gives the exact magnitude
\[
 \operatorname{Mag}(X_n,t d_\lambda)
    =1+\frac{(1-k)^2}{b_n-k^2}.
 \tag{15}
\]
For small \(t>0\),
\[
 b_n-k^2=2tR(\lambda+1/n)+O(t^2),\qquad
 (1-k)^2=t^2R^2(1+\lambda)^2+O(t^3).
\]
Hence
\[
 \lim_{t\downarrow0}
   \frac{\operatorname{Mag}(X_n,t d_\lambda)-1}{t}
 =\frac{R(1+\lambda)^2}{2(\lambda+1/n)}
 \xrightarrow[n\to\infty]{}\frac{R(1+\lambda)^2}{2\lambda}.
 \tag{16}
\]
Any uniformly valid estimate \(\operatorname{Mag}(X,t d_\lambda)\le e^{Ct}\) implies that its right derivative at zero, when it exists, is at most \(C\). This proves the asserted sharpness. It is sharpness of the uniform exponential coefficient, not a claim that the upper bound is attained by a compact space at every \(t>0\).

## 4. Infinite Holmes--Thompson volume and the two magnitude phases

Define \(K_0\) as in (3). The set of generating points is compact: \(a_i e_i\to0\) in norm. The closed convex hull is compact in a Banach space. One elementary proof is to approximate a compact generating set by a finite \(\varepsilon\)-net in norm; its convex hull is contained in the convex hull of that finite net plus \(\varepsilon B\). The finite convex hull is compact, so the closed convex hull of the original set is totally bounded, and completeness makes it compact. Every point of \(K_0\) has all coordinates nonnegative, zero coordinate indexed by \(0\), and \(\sum_{i\ge1}x_i\le A\). The map
\[
 T_\lambda x=x+\lambda\Big(\sum_{i\ge1}x_i\Big)e_0
 \tag{17}
\]
is a continuous linear map on the zero-coordinate subspace. It maps \(K_0\) onto \(K_\lambda\): it maps the respective generating sets onto one another, and its image of \(K_0\) is compact and convex; conversely all elements of the closed convex hull are norm-limits of images of finite convex combinations. Its inverse on the image deletes coordinate 0. Thus
\[
 \|T_\lambda x-T_\lambda y\|_1
 =\|x-y\|_1+\lambda|\|x\|_1-\|y\|_1|,
 \quad x,y\in K_0.
 \tag{18}
\]
The radius of \(K_0\) about zero is exactly \(A\), so (4) follows from Theorem B except for the volume assertion.

For each \(n\), let \(F_n=\operatorname{span}(e_0,\ldots,e_n)\subset\ell_1\). This is a finite-dimensional coordinate subspace with induced taxicab norm. It contains \(0\) and all \(a_i(e_i+\lambda e_0)\) for \(1\le i\le n\). For each coordinate \(i=1,\ldots,n\), the projection of \(K_\lambda\cap F_n\) onto that coordinate line contains \([0,a_i]\) by convexity. (In fact it is exactly this interval, since the generators have that coordinate between 0 and \(a_i\).) The coordinate-zero projection contains \([0,\lambda\max_{i\le n}a_i]\), and is nonnegative. In the normalization of the paper, Meckes's Corollary 2.4 gives for every compact convex set \(C\) in \(\ell_1^{n+1}\), including lower-dimensional sets,
\[
 \mu_1^{\ell_1^{n+1}}(C)
   =2 V'_1(C)
   =2\sum_{i=0}^n
         \operatorname{length}(\operatorname{proj}_{\mathbb R e_i} C).
 \tag{19}
\]
One can also see the identity from the generating measure \(\frac12\sum_i(\delta_{e_i}+\delta_{-e_i})\) and the first projection formula in that paper. Applying (19) to \(K_\lambda\cap F_n\) in (2) yields
\[
 \mu_1^{L_1}(K_\lambda)\ge 2\sum_{i=1}^n a_i\longrightarrow\infty.
 \tag{20}
\]
There is no ambient approximation assumption here: the actual finite-dimensional coordinate sections are among the affine subspaces over which the original definition takes its supremum. The same proof gives infinite first volume for \(\lambda=0\).

For the remaining magnitude assertion (5), consider the finite subset
\[
 E_n=\{0,a_1e_1,\ldots,a_ne_n\}\subset K_0.
\]
At scale \(t\) let \(k_i=e^{-ta_i}\). Distinct leaf-leaf kernel entries are \(k_i k_j\), and center-leaf entries are \(k_i\). For arbitrary weights of total mass one, write the center weight as \(w_0=1-\sum_{i=1}^n w_i\). Their energy is
\[
 \left(w_0+\sum_{i=1}^n k_i w_i\right)^2
       +\sum_{i=1}^n(1-k_i^2)w_i^2.
\]
The kernel matrix is the positive diagonal leaf block of excesses plus the rank-one outer product of \((1,k_1,\ldots,k_n)\). Equivalently, using Cauchy--Schwarz on these squares, the exact value of (1) is
\[
 \begin{aligned}
 \operatorname{Mag}(tE_n)
 &=1+\sum_{i=1}^n\frac{(1-k_i)^2}{1-k_i^2}\\
 &=1+\sum_{i=1}^n\tanh(ta_i/2).
 \end{aligned}
 \tag{21}
\]
For example, in the square variables \(u_0=w_0+\sum k_iw_i\) and \(u_i=\sqrt{1-k_i^2}w_i\), the numerator linear functional has coefficients \(1,(1-k_i)/\sqrt{1-k_i^2}\); its squared dual Euclidean norm gives both the value and attainment of (21). The series diverges for every \(t>0\) because \(a_i\to0\), \(\sum_i a_i=\infty\), and \(\tanh(ta_i/2)\sim ta_i/2\). Monotonicity of magnitude under inclusion, immediate from (1), proves (5). This finite star computation and the corresponding infinite simplex phenomenon belong to the background of Leinster and Meckes's *Spaces of extremal magnitude*, [arXiv:2112.12889](https://arxiv.org/abs/2112.12889), Theorem 2.1, already cited as motivation for Meckes's Conjecture 1.5; they are included here for a self-contained comparison, not claimed as new.

Finally, the affine maps (17) have uniform displacement at most \(\lambda A\), and (18) proves the distortion estimate. For each fixed \(t>0\), their finite-subset kernel matrices converge as \(\lambda\downarrow0\); the magnitude of each such finite subset is continuous because its limiting kernel is strictly positive definite. In particular (21) gives
\[
 \lim_{\lambda\downarrow0}\operatorname{Mag}(tK_\lambda)=\infty.
 \tag{22}
\]
Thus the approximants have individually finite magnitude at every scale although their compact convex limit does not. This limit statement is compatible with lower semicontinuity of magnitude and does not assert a new failure of that property.

Choosing for instance \(a_i=A/i\) makes the construction explicit. Rescaling \(A\) keeps the first volume infinite while making the diameter as small as desired. Taking \(\lambda=1\) and using the external equal-distance point gives an additional elementary witness for He's already-established negative answer to Meckes's converse. The direct construction (6)--(14) explains why this counterexample belongs to a much larger geometric phenomenon.

## 5. Scope and references

1. M. W. Meckes, *Magnitude and Holmes--Thompson intrinsic volumes of convex bodies*, Canad. Math. Bull. 66 (2023), 854--867, [arXiv:2206.02600](https://arxiv.org/abs/2206.02600), definition (2) above, Corollary 1.4, Conjecture 1.5 and Corollary 2.4. The finite-volume sufficient direction remains true; He previously disproved the proposed converse.
2. T. Leinster and M. W. Meckes, *Spaces of extremal magnitude*, [arXiv:2112.12889](https://arxiv.org/abs/2112.12889), Theorem 2.1: the antecedent infinite-dimensional simplex of infinite magnitude.
3. I. J. Schoenberg, *Metric spaces and positive definite functions*, Trans. Amer. Math. Soc. 44 (1938), 522--536: the negative-type Hilbert representation.
4. V. S. Pendyala, *Thirteen Results in Magnitude Theory*, [2610.13958](https://borowiecki.dev/pdf/2610.13958), §3, particularly the spherical Schoenberg exponential energy argument; the source proves first-variation results and several continuity counterexamples, which are distinct from the finite-volume converse here.
5. M. W. Meckes, *On the magnitude and intrinsic volumes of a convex body in Euclidean space*, Mathematika 66 (2020), 343--355, [arXiv:1904.08923](https://arxiv.org/abs/1904.08923), Conjecture 5, concerns first variation rather than (2).
6. *A triangle counterexample to Meckes's conjecture on magnitude*, [Hexagon 2612.12610v1](https://hexagonmath.org/pdf/2612.12610v1), concerns that Euclidean first-variation conjecture and characterizes equality by ellipsoids; it is not the finiteness criterion in Conjecture 1.5.

7. Z. He, *A compact convex L1 set with finite magnitude and infinite Holmes–Thompson width*, December 10, 2026, [WRS-P006993-v1](https://worldresearchstate.com/research/papers/WRS-P006993/v/1/), Theorem 1, §§2–4. The full preprint text and its scope are available through this record. It proves the negative answer to the exact Conjecture 1.5 using a product of fixed-mass simplices; it also proves the general width formula (which we only need on genuine finite coordinate sections), exact slope, multiplicative product law and asymptotic growth. These are credited rather than claimed anew. Our radial graph applies to every bounded negative-type space and does not require an existing fixed-mass or product structure.

The results here concern \(\ell_1\) and arbitrary negative-type metrics. They do not decide whether the finite-volume characterization might hold for compact convex subsets of a Hilbert space under its ordinary Hilbert metric, rather than the induced \(L_1\) metric of the example. We also do not claim a characterization of all finite-magnitude spaces or equality in (7) at nonzero scales.

