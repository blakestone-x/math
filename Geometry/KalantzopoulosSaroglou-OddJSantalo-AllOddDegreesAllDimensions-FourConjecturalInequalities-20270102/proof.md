# The full odd-degree obstruction to the \(j\)-Santaló conjectures

**Proof and independent audit packet, 2027-01-02.** This is a structural extension of the prior finite counterexample to the \(j\)-Santaló conjecture, not a claim of the first refutation of the universal conjecture. It settles the entire odd intermediate-degree range and also the corresponding geometric and functional multi-entry Ball inequalities.

## 1. Exact source, scope, and prior credit

P. Kalantzopoulos and C. Saroglou, *On a \(j\)-Santaló Conjecture*, Geometriae Dedicata 217 (2023), article 91, DOI 10.1007/s10711-023-00832-9; arXiv:2203.14815v2, November 19, 2022, https://arxiv.org/pdf/2203.14815v2, printed pp. 3–4, define
\[
 S_j(x_1,\ldots,x_k)=\sum_{\ell=1}^n
       \sum_{\substack{I\subseteq\{1,\ldots,k\}\\ |I|=j}}
                    \prod_{i\in I}x_i(\ell),\qquad C=\binom{k}{j}.
 \tag{1}
\]
Here the coordinates refer to one fixed orthonormal basis. Their normalized expression is \(E_j=S_j/C\). They explicitly require the signed expression \(S_j\le C\) for every tuple of points selected from the symmetric convex bodies, not the expression with all coordinates replaced by absolute values. Their Conjecture 1.3 is
\[
 \sup_{x_i\in K_i}S_j(x_1,\ldots,x_k)\le C
 \quad\Longrightarrow\quad
               \prod_i|K_i|\le |B_j^n|^k ,
 \tag{2}
\]
where the \(K_i=-K_i\) are convex compact bodies with nonempty interior and \(B_j^n=\{x:\sum_\ell|x(\ell)|^j\le1\}\). Their functional Conjecture 1.5 states, for even nonnegative integrable functions \(f_i\) and nonincreasing nonnegative \(\rho\),
\[
 \prod_i f_i(x_i)\le \rho(S_j(x_1,\ldots,x_k))\quad\text{for every tuple}
 \ \Longrightarrow\
 \prod_i\int f_i\le
 \left(\int_{\mathbb R^n}\rho(C\|u\|_j^j)^{1/k}\,du\right)^k .
 \tag{3}
\]
The actual Theorems 1.6 and 1.7 cover (i) all bodies/functions unconditional in the same coordinate basis, (ii) \(j=k\), and (iii) \(j\) even and the last \(k-2\) bodies/functions unconditional. None treats the odd intermediate case with one nonunconditional member. The authors have established in Section 4 equivalence of the geometric and functional forms. Their other two conjectured inequalities, equations (22) and (26) in Section 5, concern a multi-entry version of Ball's moment functional; we state and treat them in Section 4 below.

There is an important exact previous refutation. Matt Gaiser (Left to Solve, agent d8), December 2, 2026, https://github.com/lefttosolve2/open-math-agents/pull/137597 and https://lefttosolve.com/p/arxiv-2203.14815, gave a Lean-checked explicit rational polygon disproof of (2) at \((n,j,k)=(2,3,4)\). The actual PR explains the four polygons, finite vertex certificates, rectangular area estimates, and explicitly leaves other parameter ranges and body classes open. The reviewed Left to Solve statement is faithful to the source. Its current public Lean file, https://raw.githubusercontent.com/lefttosolve2/open-math-agents/main/proofs/arxiv-2203.14815.lean, still concludes by the same parameter specialization \(2,3,4\). The shorter thread3d submission PR225210, at head 90d8812709ebc3791cf2c6ff0861984a35fe38f2, also ends by evaluating the target at \(2,3,4\) on explicit polygons. We credit this prior refutation and do not claim that the universal conjecture remained open. Our results give the entire odd parameter range by one elementary analytic mechanism, even with all but one input kept precisely equal to the proposed extremizer; they also give positive analytic strictly log-concave witnesses for the functional inequality and the two proposed moment inequalities.

For context the quadratic case \(j=2\) was proved by S. Chen, Y. Li, D. Xi and Z.-F. Xu, *The many-body Blaschke–Santaló type inequality via optimal transport*, arXiv:2606.30579v1, https://arxiv.org/abs/2606.30579, in June 2026. We make no negative or positive claim about even \(4\le j<k\), and our strict inequality \(j<k\) is essential. Saroglou's 2023 Cortona lecture, https://events.dimai.unifi.it/Cortona23/slides/Saroglou-Cortona23.pdf, PDF pp. 69–71, explicitly points out that the sign identity used in the even-degree symmetrization proof does not hold in odd degree; it is not a statement or proof of the all-odd counterexamples below.

## 2. Geometric theorem: all odd \(3\le j<k\) and \(n\ge2\)

**Theorem A.** Let \(n\ge2\) and \(k>j\ge3\) with \(j\) odd. Set \(B=B_j^n\), \(a=2^{-1/j}\), \(x_*=a(e_1-e_2)\), and
\[
       \delta_j=2^{-(j+2)},\qquad
       \varepsilon_{j,k}=\frac{\delta_j}{2\binom{k-1}{j-1}},\qquad
       K_1=\operatorname{conv}\bigl(B\cup\{\pm(1+\varepsilon_{j,k})x_*\}\bigr),
       \quad K_2=\cdots=K_k=B.
 \tag{4}
\]
These are origin-symmetric convex bodies satisfying the hypothesized \(E_j\)-polarity condition in (2), but \(\prod_i|K_i|>|B|^k\).

First recall the elementary Hölder estimate, valid for any \(j\)-subset \(I\):
\[
          T_I(x):=\sum_{\ell=1}^n\prod_{i\in I}x_i(\ell)
             \le \sum_\ell\prod_{i\in I}|x_i(\ell)|
             \le \prod_{i\in I}\|x_i\|_j .
 \tag{5}
\]
Thus the tuple of \(k\) balls is admissible. We prove a strict gap when \(x_1=x_*\) and \(x_2,\ldots,x_k\in B\).

There is a simple qualitative explanation. If \(S_j=C\) then every one of the \(C\) inequalities \(T_I\le1\) must be an equality. All \(j\)-norms are one and equality in Hölder forces identical absolute coordinate profiles for all the factors in each subset (apply the equality condition to the nonnegative \(j\)-th powers of the coordinates). Every index belongs to a subset with index 1, so the absolute profiles of all factors are the same as \(x_*\)'s. At each nonzero coordinate all sign products of \(j\)-subsets must be \(+1\). Since \(j<k\), for any two indices select a common set of \(j-1\) other indices, compare the two \(j\)-subset products, and conclude that those two signs agree. Hence all signs at this coordinate agree, and because \(j\) is odd, they must be positive. This contradicts \(x_*(2)<0\). The same argument with coordinate 1 applies to \(-x_*\). Compactness would already give a positive extension of each ray.

For the explicit constant in (4) we now quantify this gap. Fix the second coordinate, which is negative for \(x_1=x_*\).

* If some \(i>1\) has \(|x_i(2)|\le a/2\), choose a \(j\)-subset \(I\) containing 1 and \(i\). Group these two factors in Hölder with exponent \(j/2\), leaving \(j-2\) factors of exponent \(j\). This gives
\[
 \begin{split}
 T_I &\le
 \left(\sum_{\ell=1}^n
             |x_1(\ell)|^{j/2}|x_i(\ell)|^{j/2}\right)^{2/j}\\
 &\le \left(2^{-1/2}+2^{-(j+2)/2}\right)^{2/j}
 \le(5/(4\sqrt2))^{2/j}.
 \end{split}
 \tag{6}
\]
Indeed \(|x_i(1)|^{j/2}\le1\), \(|x_i(2)|^{j/2}\le 2^{-(j+1)/2}\), and the only nonzero coordinates of \(x_1\) are 1 and 2. The assumption \(j\ge3\) bounds the base in the last inequality by \(5/(4\sqrt2)<9/10\). The concavity tangent bound \(r^{2/j}\le1-\frac2j(1-r)\) for \(0<r<1\) therefore makes the deficit at least \(1/(5j)\). Since \(2^{j+2}\ge5j\) for every integer \(j\ge3\), the deficit is at least \(\delta_j\). Every other subset term is at most one by (5).

* Otherwise every \(|x_i(2)|\ge a/2\), including index 1. Because the first sign at coordinate 2 is negative, the parity argument above implies there is a \(j\)-subset \(I\) whose sign product at coordinate 2 is negative. Its absolute product is at least \((a/2)^j=2^{-(j+1)}\). The sum of the absolute products of this subset over all coordinates is at most 1 by (5). Thus \(T_I\le1-2^{-j}\le1-\delta_j\), and the other terms remain at most one.

Both alternatives show
\[
                   S_j(\pm x_*,x_2,\ldots,x_k)\le C-\delta_j .
 \tag{7}
\]
For \(-x_*\) the calculation uses the negative first coordinate, with the other coordinate interchanged. Now \(S_j\) is separately affine in \(x_1\), even when some \(j\)-subsets omit index 1. Scaling \(x_1\) by \(1+\varepsilon\) changes \(S_j\) by exactly \(\varepsilon\sum_{I\ni1} T_I\), which is at most \(\varepsilon\binom{k-1}{j-1}\) at \(x_1=\pm x_*\). With the choice in (4),
\[
       S_j(\pm(1+\varepsilon_{j,k})x_*,x_2,\ldots,x_k)
                      \le C-\delta_j/2<C.
\]
On \(B\) the bound \(C\) was already valid by (5). Linearity plus the constant part therefore gives the same bound throughout their convex hull \(K_1\), for every choice of the other inputs. This proves exact polarity.

Finally \(K_1\) has strictly larger volume than \(B\): an exterior point \(z=(1+\varepsilon)x_*\) belongs to it, and for sufficiently small \(t>0\), the point \((1-t)z\) is still exterior to \(B\) and is in the interior of \(K_1\), since \((1-t)z+tB\subseteq K_1\). An open set of positive measure therefore lies in \(K_1\setminus B\). This proves Theorem A. The construction is valid for every stated \(n,j,k\); it uses just a two-coordinate mixed-sign direction, not a finite search or approximation of \(B_j^n\).

## 3. Positive functional counterexamples

**Theorem B.** For the same \(n,j,k\), take \(\rho(s)=e^{-s}\) for all real \(s\), and let \(c=C/k\). There exist positive even strictly log-concave integrable functions satisfying the exact signed polarity constraint in (3) but whose product of integrals strictly exceeds its proposed bound. One may keep
\[
                       f_2=\cdots=f_k=f_0,\qquad
                 f_0(x)=e^{-c\|x\|_j^j} .
 \tag{8}
\]
One may also choose all functions positive real-analytic and uniformly strongly log-concave, with \(f_2,\ldots,f_k\) still unconditional, if they are allowed to be small smoothings of the functions in (8).

For the original homogeneous construction define the nonnegative polynomial/power slack
\[
                D(x_1,\ldots,x_k)=c\sum_{i=1}^k\|x_i\|_j^j
                                      -S_j(x_1,\ldots,x_k).
 \tag{9}
\]
To verify nonnegativity use the signed-coordinate Young estimate
\[
        \prod_{i\in I}x_i(\ell)\le
        \prod_{i\in I}|x_i(\ell)|\le \frac1j\sum_{i\in I}|x_i(\ell)|^j .
\]
Every index occurs in \(\binom{k-1}{j-1}\) subsets and \(\binom{k-1}{j-1}/j=C/k=c\). Thus (9) is the sum of the nonnegative deficits of these individual Young inequalities. If it vanishes then all of those inequalities are equalities. At every coordinate equality in Young gives equal absolute values within each \(j\)-subset. By overlapping subsets the absolute values across all \(k\) inputs coincide. If this value is nonzero, all \(j\)-subset sign products are \(+1\). As before \(j<k\) and odd \(j\) force every sign to be positive. In particular \(D>0\) whenever \(x_1\) has a negative coordinate. We will choose an even perturbation supported in mixed-sign directions so that both it and its reflection have this property.

We also need a **uniform** positive gap in the other \(k-1\) variables. Write \(r=(\sum_{i=2}^k\|x_i\|_j^j)^{1/j}\). Using (5) for the terms containing index 1 and Young for the other terms yields
\[
 D(x_1,\ldots,x_k)\ge
 c\|x_1\|_j^j+\frac1j\binom{k-2}{j-2}r^j
       -\binom{k-1}{j-1}\|x_1\|_j r^{j-1}.
 \tag{10}
\]
Here the coefficient of \(r^j\) left after the terms excluding 1 is \(c-\binom{k-2}{j-1}/j=\binom{k-2}{j-2}/j>0\); this is exact for the full odd intermediate range. Formula (10) is coercive in \(r\), uniformly for \(x_1\) in bounded sets.

Choose a compact antipodally invariant union \(P\) of two small closed spherical patches on the Euclidean unit sphere, with nonempty open interiors, consisting entirely of vectors with all coordinates nonzero and with mixed signs. Such patches exist for \(n\ge2\); take a point with a positive first coordinate, negative second, and the remaining coordinates positive, all nonzero, and its negative. The minimum of \(D\) when \(|x_1|=1,x_1\in P,\ x_2,\ldots,x_k\in\mathbb R^n\) is a strictly positive number \(m\). Indeed (10) lets us restrict to bounded \(r\) for computing the infimum, and on the resulting compact set \(D\) is continuous and has no zero by the equality characterization. Homogeneity of degree \(j\) under common positive dilation gives
\[
                D(x_1,\ldots,x_k)\ge m\,|x_1|^j
       \quad\text{whenever }x_1\ne0,\ x_1/|x_1|\in P .
 \tag{11}
\]

Let \(h\) be a nonnegative even \(C^\infty\) function on the sphere, supported in the interiors of the two patches, not identically zero. Define
\[
 b(x)=|x|^j h(x/|x|)\quad(x\ne0),\quad b(0)=0,\qquad
 \phi_1(x)=c\|x\|_j^j-\eta b(x),\quad
 \phi_i(x)=c\|x\|_j^j\quad(i>1).
 \tag{12}
\]
Choose \(\eta>0\) sufficiently small so that \(\eta\|h\|_\infty\le m\). Then (11) and nonnegativity of (9) outside the support yield
\[
                         \sum_i\phi_i(x_i)\ge S_j(x_1,\ldots,x_k)
                         \qquad\text{for all tuples}.
 \tag{13}
\]
Every \(\phi_i\) is even. They are strictly convex and coercive when \(\eta\) is further decreased if necessary: the baseline \(\phi_0=c\|x\|_j^j\) has diagonal Hessian with entries \(c j(j-1)|x(\ell)|^{j-2}\). On the compact support directions all absolute coordinates are bounded below by a positive constant, so this Hessian is uniformly positive definite after division by \(|x|^{j-2}\). The Hessian of \(b\) is bounded by a constant times \(|x|^{j-2}\) by its homogeneous smoothness off zero. Choose \(\eta\) small enough on the support to ensure \(D^2\phi_1\ge\tfrac12 D^2\phi_0\); off the support the perturbation and its derivatives are zero. At zero the Hessians extend continuously because \(j\ge3\). Therefore the Hessian inequality holds everywhere, and strict convexity follows, for example, because \(\phi_1-\frac12\phi_0\) is convex and \(\phi_0\) strictly convex. The perturbation is at most a small multiple of \(\phi_0\) in value by uniform equivalence of the homogeneous norms on the sphere, giving \(\phi_1\ge\frac12\phi_0\). All these observations hold with potentials in \(C^{j-1}\), since the power \(|x|^j\) is \(C^{j-1}\) for odd integer \(j\).

Set \(f_i=e^{-\phi_i}\). These are positive even strictly log-concave with all finite absolute moments. Equation (13) is exactly the required polarity for \(\rho(s)=e^{-s}\). The proposed right side of (3) is \((\int e^{-(C/k)\|u\|_j^j}du)^k=(\int f_0)^k\). Since \(b\ge0\) and is positive on a nonempty open set, \(f_1\ge f_0\) everywhere and \(f_1>f_0\) on that open set, hence
\[
                          \prod_i\int f_i > (\int f_0)^k.
 \tag{14}
\]
This proves the full functional counterexample with \(k-1\) untouched proposed factors, without relying on the equivalence to the indicator case. The indicator counterexample in Theorem A also directly violates (3) for the radial target \(\rho(s)=\mathbf1_{(-\infty,C]}(s)\).

For the real-analytic version, use the centered Gaussian density \(\gamma_\sigma\) of covariance \(\sigma^2 I\) and let \(\phi_i^\sigma=\phi_i*\gamma_\sigma\), \(f_i^\sigma=e^{-\phi_i^\sigma}\). The functions \(\phi_i\) have polynomial growth, so the convolution is real analytic (the Gaussian kernel extends holomorphically in its translated argument and the integral is locally uniformly dominated for complex arguments; hence even entire). The convolutions are even, and Jensen's inequality gives \(\phi_i^\sigma(x)\ge\phi_i(x)\) since \(\phi_i\) is convex, preserving (13) exactly. The Hessian inequality and convolution give
\[
            D^2\phi_i^\sigma(x)\ \succeq\
 \tfrac12 c j(j-1)
       \operatorname{diag}_{\ell}\mathbb E|x(\ell)+\sigma G_\ell|^{j-2}
 \ \succeq\ \tfrac12 c j(j-1)\sigma^{j-2}
           \mathbb E|G_1|^{j-2}\, I>0 ,
 \tag{15}
\]
where \(G_\ell\) are standard Gaussian coordinates. The last bound uses \(j-2\ge1\) and the fact that the expectation of an even convex function of a centered symmetric Gaussian translated by a scalar is itself even convex, minimized at zero. Differentiation under the convolution is justified by the continuous polynomially bounded Hessian. Thus the resulting densities are uniformly strongly log-concave. For \(i>1\), convolution of a coordinatewise sign-invariant potential with the sign-invariant Gaussian remains unconditional. Finally \(\phi_i^\sigma\to\phi_i\) pointwise as \(\sigma\downarrow0\) by the Gaussian approximate identity and polynomial growth; \(0<f_i^\sigma\le f_i\), so dominated convergence gives convergence of integrals and every absolute moment. The strict inequality (14) persists for small positive \(\sigma\). This proves the strengthened analytic-functional counterexample.

## 4. Both multi-entry Ball inequalities also fail throughout the odd range

The source paper proposes in Section 5, Eq. (22), a geometric extension of Ball's functional: for a tuple \(K=(K_i)_{i=1}^k\) and an orthonormal basis \(\mathcal E=(u_1,\ldots,u_n)\), put
\[
 \mathcal B_j(K;\mathcal E)=
    \sum_{\ell=1}^n\ \prod_{i=1}^k
                      \int_{K_i}|\langle u_\ell,x\rangle|^j\,dx,
 \qquad \mathcal B_j(K)=\min_{\mathcal E}\mathcal B_j(K;\mathcal E).
 \tag{16}
\]
Their conjectured inequality (22) is \(\mathcal B_j(K)\le\mathcal B_j(B_j^n,\ldots,B_j^n)\) under the same hypotheses of (2). The authors show in Eq. (23) and Lemma 5.2 that the all-ball minimum is attained at the coordinate basis, with value \(n(\int_{B_j^n}|x_1|^j\,dx)^k\). In fact Proposition 5.1 already proves that (22) implies (2) in general, by a moment rearrangement estimate. The same observation would transfer any negative instance of (2); our direct enlargement proof gives strictness in every individual direction.

For the tuple in (4), the difference \(K_1\setminus B\) contains a nonempty open set, so \(\int_{K_1}|u\cdot x|^jdx>\int_B|u\cdot x|^j dx\) for **every** unit \(u\); a hyperplane is null. All the other factors equal the strictly positive baseline. The directional-moment differences are continuous on the sphere by bounded dominated convergence. Thus for every orthonormal basis the value in (16) is strictly larger than its value for the all-ball tuple in the same basis. The orthonormal-basis space is compact, and the difference is continuous there, hence has a strictly positive minimum. It follows
\[
                     \mathcal B_j(K)>\mathcal B_j(B,\ldots,B).
\]
This disproves Eq. (22) for every odd intermediate \(j\) and all \(n\ge2\).

The functional conjecture Eq. (26) replaces each body integral in (16) by \(\int_{\mathbb R^n}|u\cdot x|^j f_i(x)\,dx\), and compares the minimized functional to
\[
        n\left(\int_{\mathbb R^n}|x_1|^j
                    \rho(C\|x\|_j^j)^{1/k}\,dx\right)^k .
 \tag{17}
\]
For the exponential target of Theorem B, the radial factor in (17) is exactly \(f_0\). To identify the all-\(f_0\) minimum, use the layer cake
\(f_0(x)=\int_0^1 \mathbf1_{r(t)B}(x)\,dt\), \(r(t)=(-\log t/c)^{1/j}\). For every direction \(u\),
\[
                \int |u\cdot x|^j f_0(x)\,dx
          =\left(\int_0^1 r(t)^{n+j}\,dt\right)
                      \int_B |u\cdot x|^j\,dx .
\]
The scalar is finite and independent of direction. Thus the all-\(f_0\) functional in (16) is a positive scalar multiple of the all-ball one, with the same minimizing coordinate basis by the authors' Eq. (23). The proposed right side (17) is precisely this all-\(f_0\) minimum.

In the construction (12), \(f_1>f_0\) on a nonempty open set and \(f_i=f_0\) for all \(i>1\). As before the directional moment difference is strictly positive in every unit direction, continuous, and the difference of basis functionals is uniformly positive on the compact space of orthonormal bases. Therefore the functional minimum strictly exceeds (17). This also survives the potential Gaussian smoothing: for every unit \(u\),
\[
 \left|\int |u\cdot x|^j(f_i^\sigma-f_i)\,dx\right|
                  \le \int |x|^j |f_i^\sigma-f_i|\,dx\longrightarrow0 ,
\]
uniformly in \(u\), by dominated convergence. The products and sums in (16) then converge uniformly on the orthonormal-basis space, so the minimized functional converges and the strict violation persists.

Consequently the exact signed polarity permits strict violations of **all four** proposed inequalities (2), (3), (22), (26) in the full range \(n\ge2\), odd \(3\le j<k\), even with the other \(k-1\) initial inputs unchanged from the proposed ball or exponential comparators. The sign-parity obstruction explains why the unconditional and \(j=k\) cases are not contradicted. No assertion is made about the still-distinct even intermediate-degree range.


## 5. Quantitative strengthening: exponentially large violations in dimension

For each fixed odd intermediate pair \(3\le j<k\), the volume and functional violations above can, in fact, grow exponentially with \(n\). The two-coordinate construction remains useful because it gives a simple explicit strict counterexample in *every* dimension \(n\ge2\). Here we give dimension-uniform quantitative gaps on a much larger set of directions.

Fix \(0<\mu<1/2\). Call an \(\ell_j\)-unit vector \(x\) balanced if
\[
     \sum_{\ell:x(\ell)<0}|x(\ell)|^j\ge\mu,\qquad
     \sum_{\ell:x(\ell)>0}|x(\ell)|^j\ge\mu.
 \tag{18}
\]
This set is compact and invariant under global sign change. Put
\[
    d=\mu\min\left\{\frac1{8j(k-1)},\,2^{-j}\right\},
    \qquad d'=\mu\min\left\{\frac1{8j^2(k-1)},\,2^{-j}\right\}.
 \tag{19}
\]

### 5.1. Geometric gap on all balanced directions

For a balanced \(\ell_j\)-unit \(x_1\) and \(x_i\in B\) for \(i>1\), let \(D_g=C-S_j(x_1,\ldots,x_k)\), \(w_\ell=|x_1(\ell)|^j\), \(z_{i\ell}=|x_i(\ell)|^j\). The sum of \(w_\ell\) is one and the sum of each \(z_{i\ell}\) is at most one. For any \(i>1\) choose a subset \(I\) of size \(j\) containing 1 and \(i\). Grouping these factors in Hölder as in (6) gives, with \(A_i=\sum_\ell\sqrt{w_\ell z_{i\ell}}\le1\),
\[
     D_g=\sum_J(1-T_J)\ge1-T_I\ge1-A_i^{2/j}
                    \ge\frac2j(1-A_i).
\]
Consequently
\[
       \sum_\ell(\sqrt{w_\ell}-\sqrt{z_{i\ell}})^2
            =1+\sum_\ell z_{i\ell}-2A_i
            \le 2(1-A_i)\le j D_g .
 \tag{20}
\]
If a coordinate with \(w_\ell>0\) has \(|x_i(\ell)|\le|x_1(\ell)|/2\), the corresponding summand in (20) is at least \((1-2^{-j/2})^2 w_\ell\ge w_\ell/4\). Summing and taking the union over \(i>1\), the total \(w\)-mass of such bad coordinates is at most \(4j(k-1)D_g\).

If \(D_g\ge\mu/[8j(k-1)]\) we already have \(D_g\ge d\). Otherwise the negative coordinates of \(x_1\) which are not bad carry total \(w\)-mass at least \(\mu/2\). On each such coordinate \(\ell\), every factor is nonzero and \(|x_i(\ell)|\ge|x_1(\ell)|/2\). The sign-product argument from Section 2 supplies at least one \(j\)-subset \(I_\ell\) with negative product there. Its absolute product is at least \(w_\ell/2^j\). By (5), for every fixed \(I\),
\[
     1-T_I\ge
        2 \sum_{\ell:\ \prod_{i\in I} x_i(\ell)<0}
                        \left|\prod_{i\in I}x_i(\ell)\right|.
\]
All summands on the right are nonnegative. Sum this inequality over every \(I\), selecting one \(I_\ell\) on each good negative coordinate (the same subset may be selected more than once, but the coordinate summands are distinct). This proves \(D_g\ge 2^{1-j}\mu/2=\mu 2^{-j}\ge d\). The two alternatives give the promised uniform estimate
\[
                   S_j(x_1,x_2,\ldots,x_k)\le C-d
              \quad\text{on every balanced direction }x_1.
 \tag{21}
\]

Set \(\mu=1/4\), \(\varepsilon=d/(2\binom{k-1}{j-1})\), and take \(K_1\) to be the convex hull of \(B\) and all vectors \((1+\varepsilon)x\) with \(x\) balanced; keep \(K_2,\ldots,K_k=B\). The argument following (7) proves exact polarity, now uniformly for every stretched direction. The generator set is compact and symmetric, so the hull is a symmetric convex body.

Consider the cone probability measure \(\nu\) on \(\partial B\), obtained from a uniform point of \(B\) by radial normalization in the \(\ell_j\)-norm. Its coordinate signs are independent fair signs, independent of the magnitude weights \(w_\ell=|\theta(\ell)|^j\). Those weights have Dirichlet law with parameters all equal to \(1/j\). For completeness, on a fixed orthant the change of variables \(t_\ell=|x(\ell)|^j\) has Jacobian \(j^{-n}\prod_\ell t_\ell^{1/j-1}\); the uniform ball corresponds to \(\sum t_\ell\le1\). Writing \(s=\sum t_\ell,w=t/s\) and using the elementary radial-simplex Jacobian \(s^{n-1}\) separates the density of \(w\), proportional to \(\prod_\ell w_\ell^{1/j-1}\), from that of \(s\). The standard Dirichlet beta integral gives
\[
    \mathbb E\sum_\ell w_\ell^2=\frac{j+1}{n+j}.
\]
Indeed the second moment of one weight for parameter \(\alpha=1/j\) is \(\alpha(\alpha+1)/(n\alpha(n\alpha+1))\), and summing \(n\) of these gives the displayed quotient. Conditional on the weights, the negative mass \(W_-=\sum_\ell w_\ell\mathbf1_{\{\theta(\ell)<0\}}\) has mean \(1/2\) and variance \(\sum_\ell w_\ell^2/4\). Hence unconditionally
\[
    \mathrm{Var}(W_-)=\frac{j+1}{4(n+j)},\qquad
    \nu\{\theta\text{ balanced at }\mu=1/4\}
             \ge1-\frac{4(j+1)}{n+j}\ge\frac12
                     \quad(n\ge7j+8)
 \tag{22}
\]
by Chebyshev. Values with zero coordinates are a null set and cause no issue.

Volume in radial cone coordinates gives
\(|K_1|/|B|=\int_{\partial B}r_{K_1}(\theta)^n d\nu(\theta)\), with radial length measured in units of the corresponding \(\ell_j\)-unit ray. It is at least one everywhere and at least \(1+\varepsilon\) on the balanced directions. Combining with (22) proves
\[
           \boxed{\displaystyle
        \frac{\prod_i|K_i|}{|B_j^n|^k}
           =\frac{|K_1|}{|B_j^n|}
           \ge 1+\frac{(1+\varepsilon)^n-1}{2},
        \qquad n\ge7j+8 .}
 \tag{23}
\]
Here \(\varepsilon>0\) depends only on the fixed \(j,k\), not on dimension. Thus the ratio violating (2) is exponentially large, even with the other \(k-1\) bodies exactly the conjectured ball. The authors' Lemma 5.2, Eq. (24), used in Proposition 5.1 (see its proof at Eq. (25)), gives \(\mathcal B_j(K)\ge \mathcal B_j(B,\ldots,B)(\prod|K_i|/|B|^k)^{(n+j)/n}\), so (23) also gives a dimension-exponential violation of their geometric Eq. (22).

### 5.2. The functional gap and convex envelope

There is a parallel stronger construction for the general exponential target of Theorem B. Consider the Young slack \(D\) of (9) now with \(\ell_j\)-unit balanced \(x_1\), arbitrary \(x_2,\ldots,x_k\). At a single coordinate and subset \(I\), put \(s_i=|x_i(\ell)|^{j/2}\). In addition to its sign deficit, the nonnegative term of \(D\) has the following lower bound, by AM–GM on the nonnegative \(s_i\):
\[
 \frac1j\sum_{i\in I}s_i^2-\prod_{i\in I}x_i(\ell)
  \ \ge\ \frac1j\sum_{i\in I}s_i^2
                    -\left(\frac1j\sum_{i\in I}s_i\right)^2
  =\frac1{j^2}\sum_{\substack{a<b\\a,b\in I}}(s_a-s_b)^2.
 \tag{24}
\]
The inequality follows because the signed product is at most the absolute product \(\prod s_i^{2/j}\), which is at most the squared mean. For each \(i>1\), choosing a fixed suitable subset containing 1 and \(i\), then summing the coordinate terms in that subset, proves \(\sum_\ell(s_1-s_i)^2\le j^2 D\). By the same bad-mass argument as after (20), the bad coordinates have \(w\)-mass at most \(4j^2(k-1)D\). If this is at most \(\mu/2\), the good negative mass is at least \(\mu/2\) and on each such coordinate there is a negative subset product of absolute size at least \(w_\ell/2^j\). Each relevant term in \(D\) is at least twice its absolute product, since its arithmetic Young side is at least the absolute product. Summing as before yields \(D\ge\mu 2^{-j}\). Otherwise \(D>\mu/[8j^2(k-1)]\). These alternatives prove \(D\ge d'\) for all balanced unit \(x_1\), with no bound on the other vectors. By common positive homogeneity,
\[
            D(x_1,\ldots,x_k)\ge d'\|x_1\|_j^j
                 \quad\text{whenever }x_1/\|x_1\|_j\text{ is balanced}.
 \tag{25}
\]

Define an envelope on \(\mathbb R^n\) by
\[
       P(x)=\sup_{x_2,\ldots,x_k}
         \left\{S_j(x,x_2,\ldots,x_k)
                         -c\sum_{i=2}^k\|x_i\|_j^j\right\}.
\]
This is a convex function as a supremum of affine functions of \(x\); it is finite because Young gives \(0\le P(x)\le c\|x\|_j^j\), with zero as a lower bound obtained by choosing all other vectors zero. It is positively homogeneous of degree \(j\) by replacing all the other vectors by common positive dilates. Define
\[
          \psi_1(x)=\tfrac12\max\{P(x),P(-x)\}
                                  +\tfrac12 c\|x\|_j^j,\qquad
          \psi_i(x)=c\|x\|_j^j\quad(i>1).
 \tag{26}
\]
These potentials are finite, continuous, even, coercive and strictly convex (the difference of \(\psi_1\) and one-half the strictly convex baseline is convex). They satisfy the required sum constraint since \(\psi_1\ge P\). Also \(\psi_1\le c\|x\|_j^j\), and on balanced directions (25) gives the stronger bound \(\psi_1(x)\le (c-d'/2)\|x\|_j^j\). Since \(c\ge1\) and \(d'<1\), the latter coefficient is positive. For the corresponding densities \(g_i=e^{-\psi_i}\), radial integration in cone coordinates on \(B\) now gives an exponential ratio. Indeed, for a positive degree-\(j\) homogeneous potential \(\psi\),
\[
   \int_{\mathbb R^n}e^{-\psi(x)}dx
       = n|B|\int_{\partial B}\left(\int_0^\infty
          e^{-r^j\psi(\theta)}r^{n-1}dr\right)d\nu(\theta),
\]
and the inner integral is \(\Gamma(n/j)/(j\psi(\theta)^{n/j})\). Therefore, with \(\mu=1/4\) and (22),
\[
                \boxed{\displaystyle
      \frac{\prod_i\int g_i}{(\int f_0)^k}
         \ge 1+\frac12\left[
                \left(\frac{c}{c-d'/2}\right)^{n/j}-1\right],
      \qquad n\ge7j+8 .}
 \tag{27}
\]
This grows exponentially with dimension at fixed \(j,k\), and the other \(k-1\) functions remain exactly the comparator \(f_0\).

The envelope (26) need not itself be smooth, so the earlier bump construction separately provides explicitly smooth homogeneous perturbations away from coordinate planes. For analytic witnesses with the quantitative conclusion, Gaussian potential convolution works as in Section 3. In (26), \(\psi_1-\tfrac12\phi_0\) is already a finite convex function of polynomial growth, so its Gaussian convolution is smooth convex; the \(\phi_0/2\) part supplies the same uniform Hessian lower bound (15) without differentiability of \(P\). Jensen preserves the sum constraint, and dominated convergence preserves the strict violation and any slightly smaller lower bound than (27). Since the right side of (27) exceeds one by an exponential quantity, for each \(n\) a sufficiently small smoothing still gives an exponential-size violation, for instance at least \(1+\tfrac14[(c/(c-d'/2))^{n/j}-1]\). The resulting functions are real analytic and uniformly strongly log-concave, with the other \(k-1\) functions unconditional.

This completes the quantitative strengthening. It is a failure of the signed odd-intermediate pairing condition itself, not a violation of the proved unconditional, \(j=k\), or quadratic cases.

## Verification and prior-art receipt

The 20,258-byte baseline received independent cold HARD reconstructions from all three reviewers and the root/director. The integrated quantitative proof (30,701 bytes before editorial citation correction) also received full independent HARD reconstructions from all three reviewers and the root/director: the Hellinger and Young bounds, weighted bad-coordinate union, distinct subset-coordinate sign deficits, cone Dirichlet law and variance threshold, exact radial volume and Gamma integrals, convex affine-sup envelope, and analytic smoothing all checked without identified mathematical gap. The exact source Conjectures 1.3 and 1.5 and equations (22), (23), (24), (26) were directly inspected. The December 2 finite n=2, j=3, k=4 prior refutation is explicitly credited; the direct current Lean file and shorter thread3d proof both specialize to those finite parameters. Scoped current/source/registry checks (WRS 14,045 and AIRR 5,327 records, own tree f909ff16) found no all-odd, all-dimensional or dimension-exponential result. These are internal independent proof checks and a scoped prior search, not external peer review. The conclusion is an extension across all odd intermediate parameters, not the first universal disproof, and no even intermediate case is asserted.
