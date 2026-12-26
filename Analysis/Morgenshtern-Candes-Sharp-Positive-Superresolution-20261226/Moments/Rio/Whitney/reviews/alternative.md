# Higher Whitney jets, independent challenge and proof

26 December 2026. I obtain the proposed bound independently. The proof below uses an infimum over finite binary trees with polynomial corrections. It produces two dimension-free derivatives of an auxiliary scalar function, even though the prescribed higher derivatives are tensors. It also shows why subtracting a single nearest polynomial in a discontinuous manner before smoothing would be risky. I have not verified priority.

## Statement and normalization

Write \(p=m+\alpha>2\), \(m=\lceil p\rceil-1,\ 0<\alpha\le1\), and \(S=\sqrt{p(p+d)}\). Suppose \(E\ne\varnothing\) is closed in \(\mathbb R^d\), the \(P_a\) are scalar polynomials of degree at most \(m\), and
\[
      \|D^j(P_a-P_b)(a)\|_{\rm op}
          \le |a-b|^{p-j}/\Gamma(p-j+1)
                  \qquad(a,b\in E,\ 0\le j\le m).
\]
There is an extension \(g\in C^{m,\alpha}\) in the homogeneous sense, with these jets and
\[
                [D^m g]_\alpha\le C^p S^{p-2}/\Gamma(p+1).
\]
No global boundedness of lower derivatives is implicit. Multiply the input by \(\Gamma(p+1)\) throughout this proof and divide back at the end. Thus the bound at \(a\) is at most \(p^j|a-b|^{p-j}\). By Taylor expansion at \(a\),
\[
  \|D^j(P_a-P_b)(x)\|\le p^j e^p(|x-a|+|x-b|)^{p-j}.
 \tag{1}
\]
Here and below \(C\) denotes a numerical constant whose value may increase. In particular the factors \(p^j\) at \(j\le2\) are absorbed into \(C^p\).

## First stage, an auxiliary interpolation with two controlled derivatives

Put \(\rho(x)=\operatorname{dist}(x,E)\) and let \(b_x\) be any nearest point. Use obstacles
\[
 L(x)=\sup_{a\in E}(P_a(x)-K^p|x-a|^p),\qquad
 U(x)=\inf_{a\in E}(P_a(x)+K^p|x-a|^p)
\]
for a sufficiently large fixed numerical \(K\). By (1) with \(b=b_x\), they are finite and
\[
  \tfrac12 K^p\rho^p\le U-P_{b_x},\quad
  \tfrac12 K^p\rho^p\le P_{b_x}-L,\quad U-L\le2K^p\rho^p .
 \tag{2}
\]
Here the polynomials are evaluated at \(x\). Extremizers exist by continuity in the site, following from (1), and coercivity. Every active site lies within \(2\rho(x)\) of \(x\). Write
\(\Delta_v f(x)=(f(x+v)+f(x-v))/2-f(x)\).
For **any** reference site \(b\) one therefore has
\[
 \Delta_v(U-P_b)(x),\quad
 \Delta_v(P_b-L)(x)
               \le C^p(|x-b|+|v|)^{p-2}|v|^2.
 \tag{3}
\]
Use the active polynomial and power penalty at \(x\) as the majorant near it. Formula (1) and the Hessian bound for \(|\cdot|^p\) control the whole segment. In particular this does not require differentiability of the obstacles.

For \(0<|v|\le R\), \(e=v/|v|\), take equally spaced nodes \(t_i=-1+2i/m\), \(0\le i\le m\), and real weights \(c_i\) such that
\[
 \sum_i c_i P(x+t_i R e)=-\Delta_v P(x)
       \quad(\deg P\le m),\qquad
 \sum_i |c_i|\le C^p |v|^2/R^2 .
 \tag{4}
\]
Use the negative centered difference of the Lagrange basis on these nodes at spacing \(|v|/R\). The sum of the sup norms of the second derivatives on \([-1,1]\) is at most
\[
  \sum_i\frac{m(m-1)2^{m-2}}{(2/m)^m i!(m-i)!}
       \le C^p .
\]
Define a correction \(H(x;v,R)\) as follows. In (4) replace \(P\) by \(U\) for \(c_i\ge0\), by \(L\) for \(c_i<0\), then add
\[
             B^p |v|^2(R^{p-2}+R^{-2}(U(x)-L(x)))
\]
where \(B\) is a large numerical constant fixed below. For any reference polynomial \(P_b\) the expression
\[
 C_b(x;v,R)= H(x;v,R)+\Delta_v P_b(x)
\]
is thus a positive linear combination of \(U-P_b\) and \(P_b-L\) at the translated nodes and at \(x\), plus the constant \(B^p |v|^2R^{p-2}\). Its weight sum is at most \(C_B^p |v|^2/R^2\), with \(C_B\) numerical after \(B\) is fixed. From (3),
\[
 \Delta_w C_b(x;v,R)\le
 C_B^p \frac{|v|^2}{R^2}(|x-b|+R+|w|)^{p-2}|w|^2.
 \tag{5}
\]
There is also the crucial lower estimate
\[
 \Delta_v L(x)+H(x;v,R)
  \ge (B/2)^p |v|^2(R^{p-2}+\rho(x)^p/R^2).
 \tag{6}
\]
Indeed take \(b=b_x\). By (1), (2), the signed sample errors in (4) are at most
\(C^p |v|^2(\rho(x)+R)^p/R^2\) in absolute value. The lower estimate for \(\Delta_v(L-P_b)\) in (3) costs at most \(C^p|v|^2(\rho(x)+R)^{p-2}\). Both are absorbed by the added term using (2), for \(B\) large enough independently of \(p\).

Take the infimum \(V(x)\) over all finite binary trees beginning at \(X_0=x\). At a nonterminal node choose any \(0<|v_i|\le R_i<\infty\), pay \(H(X_i;v_i,R_i)\), then move to \(X_i\pm v_i\) with equal probabilities. Stop at a leaf and pay \(U(X_T)\). The cost is the expected sum. Stopping immediately and telescoping (6) give \(L\le V\le U\). Concatenating any two nearly optimal subtrees gives
\[
                    \Delta_v V(x)\ge-H(x;v,R).
\]
Taking \(R=\rho(x)>0,\ |v|\le\rho(x)\) and using (1), (2), (4) proves
\[
             \Delta_v(V-P_{b_x})(x)
                      \ge -C_B^p\rho(x)^{p-2}|v|^2 .
 \tag{7}
\]

Here is the uniform upper bound, where propagation across scales matters. Prune every tree from the leaves upward whenever stopping immediately costs less than or as much as its current subtree. This only decreases cost and ensures each conditional subtree costs at most \(U\) at its start \(z\). Consequently the conditional expectation in **every** remaining subtree satisfies
\[
 \mathbb E_z\sum_{i<T}|v_i|^2(R_i^{p-2}+\rho_i^p/R_i^2)
          \le \theta^p \rho(z)^p,\qquad
 \rho_i=\rho(X_i),\quad \theta=4K/B.
 \tag{8}
\]
This is (6) telescoped using \(U\ge L\) and (2). The sum starts at the current node. A node in \(E\) must stop. We shall choose \(\theta\) smaller than a fixed numerical constant.

Fix \(b=b_x\) for the entire tree and take \(|w|\le\rho(x)\). Translate this tree by \(\pm w\), using exactly its chosen increments, scales and stopping rule at the corresponding nodes. These translated trees are always legal and need not be pruned. By (4), subtraction of \(P_b(x)\) replaces the terminal cost by \(U-P_b\) and the running costs by \(C_b\), since the polynomial differences telescope. Write \(q=p-2\), \(D_i=|X_i-b|+|w|\). By (3), (5), the centered difference of the tree cost minus \(P_b\) is bounded above by \(C_B^p |w|^2\) times
\[
         \mathbb E\left[D_T^q+
           \sum_{i<T}\frac{|v_i|^2}{R_i^2}(D_i+R_i)^q\right].
 \tag{9}
\]
I claim (9) is at most \(C^p\rho(x)^q\), uniformly in the tree's depth and even as \(q\downarrow0\).

Start a stage at any node \(z\notin E\), put \(r=\rho(z)\), \(D=|z-b|+|w|\ge r\). End this stage at the first displacement at least \(r/2\) from \(z\), or upon reaching a leaf. If there was such an exit, start the next stage at the exit node, even if it is a leaf. Otherwise count the terminal cost in the current stage. A stage starting at a leaf simply contributes \(D^q\). At every included nonterminal node of the stage \(r/2\le\rho_i\le3r/2\), \(D_i\le3D/2\). Formula (8) implies
\[
 \mathbb E_z\sum_{\rm stage}
  \left(\frac{|v_i|^2}{R_i^2}
       +\frac{|v_i|^2}{r^2}+\frac{|v_i|^p}{r^p}\right)
                      \le (C\theta)^p .
 \tag{10}
\]
For the middle term split \(R_i\le r\) and \(R_i>r\). For the last term use \(R_i\ge |v_i|\). Likewise
\(\mathbb E_z \sum_{\rm stage}|v_i|^2 R_i^{q-2}\le(C\theta)^p r^q\)
by the same split, using the first term in (10) for small \(R_i\) and (8) divided by \(r^2\) for large \(R_i\). Hence the current stage's contribution to (9) is bounded by \(C^pD^q\).

If \(Y\) is the end position minus \(z\), then \(\mathbb E_z |Y|^2\) equals the expected sum of squared steps in this stage by orthogonality of martingale increments. For \(|Y|\le r\) use \(|Y|^p\le r^{p-2}|Y|^2\). For \(|Y|>r\) the last step had length at least \(|Y|/2\). Thus \(\mathbb E_z|Y|^p\le(C\theta)^p r^p\). In particular the exit probability is at most \((C\theta)^p\), and since \(|Y|\ge r/2\) there,
\[
  \mathbb E_z[\mathbf 1_{\rm exit}(|z+Y-b|+|w|)^q]
                    \le(C\theta)^p D^q .
\]
These constants are numerical, independent of \(B\) and \(p\). Take \(B\) sufficiently large so the last coefficient is at most \(1/2\). Summing the stage bounds in expectation gives (9), as claimed, since \(D_0\le2\rho(x)\).

Apply the translated comparisons to trees converging to the infimum at \(x\). For each fixed \(w\) the error at \(x\) tends to zero, while \(V(x\pm w)\) is at most the translated cost. This proves the reverse estimate to (7). The infimum defines a measurable function, since it is an infimum of continuous functions of the starting point with fixed relative choices. On \(B(x,\rho(x)/8)\) the same second-difference bounds hold with the single polynomial \(P_{b_x}\), by (1) and scale comparability. Subtract this polynomial. By (2), (1) the value residual is bounded by \(C^p\rho(x)^p\) there. The two second-difference estimates imply local \(C^{1,1}\) with Hessian norm at most \(C^p\rho(x)^{p-2}\). For instance the two quadratic compensations are midpoint convex and locally bounded, hence convex. The gradient bound by \(C^p\rho(x)^{p-1}\) follows by taking directional differences of length comparable to \(\rho(x)\) on a smaller ball. Thus on a ball of radius \(\rho(x)/32\) the residual derivatives through order two are bounded by \(C^p\rho(x)^{p-j}\), with order two interpreted almost everywhere.

## Smoothing and extension

Use the dimension-free regularized cutoffs and polynomial radial kernel of rio-prior.md with \(\rho=\operatorname{dist}(\cdot,E)\) and scales \(h\in8^{\mathbb Z}\). The cutoff construction only uses Lipschitz continuity of the scale. It is locally finite on the complement and satisfies \(\sum w_h=1\), with supports in \(h/2\le\rho\le24h\) and
\(\|D^j w_h\|\le C^p h^{-j}S^{(j-2)_+}\) through \(m+1\). Modify the radial kernel to a signed one reproducing polynomials of degree \(\le m\). Use Lagrange evaluation at zero on \(m+1\) equally spaced radii in \([1/2,1]\), combining mass-one dilates of the original kernel on balls of those radii. The sum of absolute coefficients is at most \(C^p\) by the same denominator estimate as (4). Each nonconstant monomial of degree \(j\le m\) acquires the factor \(\sum c_i r_i^j=0\), and the mass is one. The derivative bounds remain \(C^p S^j\) in \(L^1\) through \(m+1\), so dilating to a fixed small multiple of \(h\) gives a kernel \(K_h\) supported in \(B(0,h/4096)\).

Set \(g=\sum w_h(V*K_h)\) off \(E\). Near each point \(x\) of the complement, subtract \(P_{b_x}\) from \(V\) inside every convolution. This gives exactly \(g-P_{b_x}\), because polynomial reproduction is exact and the cutoffs sum to one. Differentiate each residual up to twice before convolution, then the kernel. The product rule gives
\[
   \|D^j(g-P_{b_x})(x)\|\le C^p \rho(x)^{p-j} S^{(j-2)_+},
                 \qquad 0\le j\le m+1 .
\]
For \(a\in E\), (1) now bounds \(\|D^j(g-P_a)(x)\|\) by \(C^p S^{p-2}|x-a|^{p-j}\) for \(j\le m\), since \(p^j\le C^p S^{p-2}\). On \(E\) prescribe the given jets. The same estimate there follows from the input. These bounds prove continuity and successive differentiability at \(E\), since \(p-j>1\) for \(j<m\). For the top seminorm at two points at distance exceeding a fixed small multiple of the first point's \(\rho\), apply these bounds at a common nearest site to the first point. For smaller distances \(t\), on the joining segment use the minimum of \(C^p \rho^\alpha S^{m-2}\), from the \(m\)-th derivative relative to a fixed polynomial, and \(C^p t\rho^{\alpha-1} S^{m-1}\), from the next derivative. The first estimate with a fixed polynomial follows by repeating the same local convolution estimates throughout a ball of radius \(\rho/100\) using the fixed reference \(P_{b_x}\), or by (1) and \(p^m\le C^p S^{m-2}\). Taking the geometric mean with weights \(1-\alpha,\alpha\) gives \(C^p t^\alpha S^{p-2}\). Divide by \(\Gamma(p+1)\). If \(E\) is the whole space, only the input Taylor remainders are needed.

## Lower obstruction

The separated product-code construction in rio-prior.md supplies the matching order up to an absolute base to power \(p\), already with all positive-order jets zero. For \(d\) large use blocks of even size \(N\asymp16\lceil p\rceil\) and \(q=\lfloor d/N\rfloor\) blocks. Uniform laws on a binary linear code and a remote coset match moments through \(m\) by dual distance and have supports separated by \(c\sqrt{qN}\) in the product. Prescribe the constant polynomials 0 and \((c\sqrt{qN})^p/\Gamma(p+1)\) on these supports. Any extension's seminorm \(L\) satisfies
\[
 (c\sqrt{qN})^p/\Gamma(p+1)
       \le L\,q\,2\Gamma(1+\alpha)N^{p/2}/\Gamma(1+p),
\]
by telescoping block replacements and Taylor subtraction. Thus \(L\ge c^p q^{p/2-1}\), as required since \(\Gamma(p+1)\asymp (p/e)^p\sqrt p\) and \(N\asymp p\). For \(d\lesssim p\) use two sites at distance one with flat jets of values zero and \(1/\Gamma(p+1)\). Taylor's bound gives \(L\ge1/\Gamma(1+\alpha)\). This construction rules out any improvement of the dimension exponent for fixed \(p>2\).

## Shorter proof combining the signed stencil with discounting

After deriving the finite-tree proof, I saw the discounted operator in whitney-bellman.md. Combining the two ideas eliminates both degree induction and stopping or compactness issues. This version is my preferred proof. The same homogeneous normalization and (1) apply. Only a rough approximation at a single unit scale is needed, as the subsequent smoothing and scale cutoffs can use arbitrary approximants at each fixed dyadic scale.

Set \(w_a=(1+|x-a|^2)^{p/2}\) and
\[
 U=\inf_b(P_b+K^p w_b),\qquad L=\sup_b(P_b-K^p w_b)
\]
with \(K\) a large fixed numerical constant. For every \(a\) we have, for \(|z|\le 1/p\),
\[
 |U-P_a|+|P_a-L|\le C^p w_a,\qquad
 \Delta_z(U-P_a),\ \Delta_z(P_a-L)\le C^p |z|^2 w_a .
 \tag{11}
\]
Indeed (1) absorbs site differences into the weights. Optimizers have \(w_b(x)\le C w_a(x)\) by comparison to the term \(a\). Apply the active site on the segment at \(x\) and use (1) and \(\|D^2w_a\|\le Cp^2 w_a\), with \(w_a(x+z)\le e^{p|z|}w_a(x)\). In particular for some absolute \(C_0\),
\(\operatorname{Av}_{\pm} w_a(x\pm v)\le(1+C_0p^2|v|^2)w_a(x)\)
when \(|v|\le1/p\).

Use (4) with \(R=1/p\), and define
\[
 H_v(x)=\sum_{c_i\ge0}c_i U(x+t_i R e)
                    +\sum_{c_i<0}c_i L(x+t_i R e).
\]
No extra penalty is needed. For \(J_{a,v}=H_v+\Delta_vP_a\), the signed sum now uses only positive weights on \(U-P_a\) and \(P_a-L\). Hence (11) and (4) give
\[
 |J_{a,v}|\le C^p |v|^2 w_a,\quad
 \Delta_z J_{a,v}\le C^p |v|^2|z|^2 w_a\qquad(|z|\le1/p).
 \tag{12}
\]
The factor \(p^2\) from \(R^{-2}\) is absorbed in the absolute base once.

Put \(\lambda=(2C_0+2)p^2\), take all \(0<|v|\le(2\lambda)^{-1/2}\), and put \(\tau_v=\lambda|v|^2\). Start at \(G_0=U\) and iterate
\[
 G_{n+1}(x)=\min\left(U(x),\
     \inf_v\left[\tau_v U(x)+(1-\tau_v)
    \left(\tfrac12(G_n(x+v)+G_n(x-v))+H_v(x)\right)\right]\right).
 \tag{13}
\]
This is monotone in its input and gives \(G_{n+1}\le G_n\). After subtracting a fixed \(P_a\), the recursion is exactly the same with \(U-P_a,G_n-P_a,J_{a,v}\). Let \(M=C_1^p\) for \(C_1\) large enough. Then for all \(n,a\),
\[
 |G_n-P_a|\le M w_a,\qquad
 \Delta_z(G_n-P_a)\le M |z|^2 w_a\qquad(|z|\le1/p).
\]
For the absolute bound apply (11), (12). For the upper bound on differences use the same candidate \(v\) at \(x\pm z\) as at \(x\) and take nearly minimizing candidates. Both estimates reduce to the same scalar inequality
\[
 (1-\tau_v)(1+C_0 p^2|v|^2)M + C^p(\tau_v+|v|^2)\le M.
\]
This holds by the choice of \(\lambda\), using \(M\ge4C^p\). Thus the pointwise limit \(G\) is finite and satisfies the two estimates. For **each** permitted \(v\), pass to the limit in the single comparison from (13) to get
\[
 \Delta_v(G-P_a)\ge
    \frac{\tau_v}{1-\tau_v}(G-U)-J_{a,v}
                         \ge-C^p |v|^2 w_a .
\]
No uniqueness of a fixed point is needed, and no second-difference quotient is passed to a limit at a vanishing step. Local boundedness and the two-sided difference inequalities imply \(C^{1,1}_{\rm loc}\) exactly as in the first proof. For \(|x-a|\le C_2\) the residual derivatives up to two have bounds \(C^p\) for any fixed numerical \(C_2\), using a step of order \(1/p\) to bound the gradient. Rescale by applying this result to \(t^{-p}P_a(t\,\cdot)\) on \(t^{-1}E\) and multiplying by \(t^p\). This gives, for \(|x-a|\le C_2t\), the needed residual estimates \(C^p t^{p-j}\), \(0\le j\le2\). Use these approximants in place of \(V\) at each scale in the preceding smoothing proof. To ensure \(C^\infty\) regularity off \(E\), convolve the original radial kernel once with a smooth probability of bounded compact support and rescale before taking the signed reproducing dilates.

This one-step version uses no choice of a scalar approximation to each second derivative, no control of a terminal exponent near zero, and no need to bound the tails of near-optimal trees. All nonlinear choices are infima, suprema and monotone pointwise limits. The correction deliberately uses both obstacles, since using \(U\) alone with signed weights would invalidate (12).

## Prior work and limits of the comparison

I checked arXiv metadata for Whitney jets or fields, sharp and quantitative Whitney extension, Hilbert or Banach extension and high-dimensional bounds, Crossref records for dimension-sensitive estimates, and the Semantic Scholar citation list available for Chang. I read the following primary sources where linked. Citation index coverage was partial. I did not find a theorem giving the proposed joint \(p,d\) dependence for homogeneous scalar full jets with the multilinear operator convention. This is evidence of a possible contribution, not a priority guarantee.

1. A. Chang, [The Whitney extension theorem in high dimensions](https://doi.org/10.4171/rmi/952), *Rev. Mat. Iberoam.* 33 (2017), 623–632, [preprint](https://arxiv.org/abs/1508.01779), Theorem 1.3 and Remarks 1.4–1.7. Chang obtains a **linear** extension on compact sets for bounded inhomogeneous \(C^m\) jets, with norm \(C_m d^{5m/2}\). The \(C^m\) hypothesis includes a vanishing remainder and the theorem uses max coordinate partial norms. Remark 1.5 explicitly warns that norm choice may change the exponent. This is a high-dimensional precedent, with different regularity, seminorm and linearity.
2. J. Carruth, A. Frei-Pearson and A. Israel, [The norm of linear extension operators for \(C^{m-1,1}(\mathbb R^n)\)](https://doi.org/10.1016/j.aim.2022.108698), *Adv. Math.* 410 (2022), 108698, [preprint](https://arxiv.org/abs/2109.03770). Proposition 2.3 and the paragraph following it are especially relevant. They state the classical prescribed-jet result and invoke Chang for \(C_m n^{5m/2}\), with \(C_m\) bounded by a polynomial in \(m!\) by inspection. Their derivative tensor norms use sums of squares, see pp. 2 and Section 2.3.2. Their main result is a linear extension and finiteness principle for a values-only interpolation problem, with much larger constants. A sharp full-jet nonlinear estimate does not by itself settle linear selection from values or the constants in that finiteness theorem.
3. C. Fefferman, [A sharp form of Whitney's extension theorem](https://doi.org/10.4007/annals.2005.161.509), *Ann. Math.* 161 (2005), 509–577, [full text](https://annals.math.princeton.edu/wp-content/uploads/annals-v161-n1-p10.pdf), Theorem A. This is also a finiteness principle. Local compatible jets are allowed to depend on the tested finite subset. The word “sharp” here should not be taken as a sharp joint order and dimension bound for extending one given Whitney field. Compare also his [A generalized sharp Whitney theorem for jets](https://doi.org/10.4171/rmi/430), checked at record level.
4. D. Azagra and C. Mudarra, [\(C^{1,\omega}\) extension formulas for 1-jets on Hilbert spaces](https://doi.org/10.1016/j.aim.2021.107928), *Adv. Math.* 389 (2021), 107928, [preprint](https://arxiv.org/abs/1912.13317), Theorems 1.5–1.7, (1.12) and Corollary 1.8. The first-derivative regime has strong near-optimal dimension-free extension theory. The quadratic endpoint is classical, including J. C. Wells, [Differentiable functions on Banach spaces with Lipschitz derivatives](https://doi.org/10.4310/jdg/1214431488), *J. Differential Geom.* 8 (1973), 135–152, and E. Le Gruyer, [Minimal Lipschitz extensions to differentiable functions defined on a Hilbert space](https://doi.org/10.1007/s00039-009-0027-1). I checked the latter two through records and the primary discussions in Azagra–Mudarra, Johanis and Chang.
5. M. Johanis, [On Whitney-type extension theorems for smooth mappings between Banach spaces](https://arxiv.org/abs/2507.09384), Lemma 12, Theorem 13 and Corollaries 14–15. The introduction credits Wells with nonextension in \(\ell_2\) for both \(C^{2,1}\) and \(C^3\). Johanis proves much broader negative results. Lemma 12 gives a necessary quantitative bound for a scalar separator of two specific subsets of a Euclidean ball, using a Hessian modulus \(\omega\). For \(\omega(t)=L t^\alpha\), height one and \(L\ge1\), it implies \(d\lesssim_\alpha L^{2+2/\alpha}\). The exponent \(\alpha/(2+2\alpha)\) in the resulting obstruction is weaker than the exponent \(\alpha/2\) in the product construction for \(p=2+\alpha\). There is a minor hypothesis distinction because the prescribed constant on the positive set in the product construction is equality, while in the separator problem one only needs a lower bound on that set. The product argument works unchanged under the one-sided requirement by testing the difference of the two laws.

The natural claim to evaluate is the optimal order, up to an absolute base to power \(p\), for **nonlinear scalar extension of fully prescribed homogeneous jets measured in the operator norm**. The exponent \((p-2)/2\) at each fixed \(p>2\) survives any dimension-free changes in normalization. The theorem alone establishes neither optimal linear operator norms nor a bound for a different tensor norm with constants uniform in dimension.
