# Characteristic-function extremizers for higher-order projection Sobolev inequalities: simultaneous boxes and sharp affine moments

January 2, 2027. A direct answer to Problems 1 and 2 in §6 of Luis J. Alías, Bernardo González Merino and Beatriz Marín Gimeno, *Sobolev inequalities for sections and projections of log-concave functions*, arXiv:2610.32886v2 (originally posted October 23, 2026). Their optimization arguments produce exponential-gauge extremizers, and they ask for characteristic-function extremizers and for Sobolev inequalities drawn from the alternative functional cover inequality (32) in v2 (33 in v1). We derive simultaneous coordinate-box comparisons from that alternative inequality via a balanced-cover linear-programming criterion, and prove sharp affine Grassmannian Sobolev inequalities with characteristic ellipsoid extremizers. Both statements concern precisely their projection operator, and on their smooth class translate into their Hessian/gradient integrals by their formula (4).

## 1. Statements and notation

For a nonnegative upper semicontinuous log-concave function \(f\) on \(\mathbb R^n\) with finite positive integral, let
\[
        (P_E f)(x)=\sup_{y\in E^\perp} f(x+y),\qquad x\in E,
        \quad V_E(f)=\int_E P_E f .
\]
For a nonempty coordinate subset \(\tau\subset[n]\), let \(H_\tau=\operatorname{span}\{e_i:i\in\tau\}\). For a rectangle \(B=\prod_i[-a_i,a_i]\), its projection mass as an indicator equals its coordinate projection volume. Such log-concave functions have bounded maximum, positive full-dimensional support interior, and exponential decay at infinity; thus all projections and positive powers occurring below have finite positive integrals. These standard facts also follow from bounded positive superlevel sets, convexity of their potential, and the existence of one positive-radius ball in the support interior.

**Theorem A (characteristic box comparison, every fixed order).** For each integer \(1\le k<n\), there is a centered coordinate box \(B\) with
\[
       |B|=\int_{\mathbb R^n}f(x)^{n/k}\,dx,\qquad
       |P_{H_\tau}B|_k\le\int_{H_\tau}P_{H_\tau}f
                          \quad (|\tau|=k).                     \tag{1}
\]
Thus a single characteristic-function comparator attains the same critical Sobolev norm and has no larger projection integrals in every coordinate \(k\)-space. No regularity or strict convexity beyond the stated log-concavity is required. The same conclusion holds with all projected integrals equal for suitable \(B\) if and only if \(f\) is a positive constant times the indicator of an axis-parallel box, allowing translation of that original box.

**Theorem B (simultaneous mixed orders).** There is a centered coordinate box satisfying
\[
       |B|=\int_{\mathbb R^n} f,\qquad
       |P_{H_\tau}B|_{|\tau|}
              \le\int_{H_\tau}(P_{H_\tau}f)^{|\tau|/n}
                          \quad(\varnothing\ne\tau\subseteq[n]). \tag{2}
\]
In particular, a single characteristic comparator simultaneously dominates from below the dimension-adapted projection masses in every coordinate dimension while preserving total mass. If \(M=\|f\|_\infty\), a variant with unpowered projection integrals is
\[
       \int g^n=\int f^n,\qquad
       \int_{H_\tau}P_{H_\tau}g\le\int_{H_\tau}P_{H_\tau}f
              \quad(\varnothing\ne\tau\subseteq[n]),              \tag{3}
\]
where \(g=M\mathbf1_B\) for a centered coordinate box. All constants in (1)–(3) are sharp, with equality simultaneously for indicators of coordinate boxes (and appropriate amplitude/side normalization for arbitrary constant multiples).

**Theorem C (sharp affine all-order Sobolev inequalities).** Use probability Haar measure on \(G(n,k)\). For real \(\rho\ne0\), put
\[
       A_{k,\rho}(f)=
          \left(\int_{G(n,k)}V_E(f)^\rho\,dE\right)^{1/\rho},
\]
with the usual geometric mean at zero and essential extrema at \(\pm\infty\). Let \(\kappa_d=|B^d|_d\) and let \(f^*\) be the symmetric decreasing rearrangement by equimeasurable superlevels. For every \(1\le k<n\),
\[
 A_{k,-n}(f)
     \ \ge\ A_{k,-n}(f^*)
     \ =\ \kappa_k\kappa_n^{-k/n}
                  \int_0^\infty|\{f\ge t\}|^{k/n}\,dt.           \tag{4}
\]
In particular, for every \(\rho\ge-n\),
\[
           A_{k,\rho}(f)\ge
               \kappa_k\kappa_n^{-k/n}
                   \left(\int_{\mathbb R^n}f^{n/k}\right)^{k/n}. \tag{5}
\]
This is a sharp Sobolev inequality in exactly the projection masses \(V_E(f)\) of the source's formula (4). At the affine exponent \(\rho=-n\) its equality cases are positive constant multiples of ellipsoid indicators, permitting arbitrary translation. At \(\rho>-n\) they are precisely positive constant multiples of Euclidean-ball indicators.

Equality in the stronger rearrangement (4) holds exactly when for almost every positive level below the maximum the superlevel body is an ellipsoid and all these ellipsoids have a common linear shape up to positive scalar dilations and translations. No common center is required. The range of exponents in (5) is exact: for \(\rho<-n\) there is no positive lower constant of the same form uniform over \(f\), even on origin-centered ellipsoid indicators of fixed volume.

## 2. A balanced-cover criterion for simultaneous characteristic boxes

We first give a complete elementary argument answering the obstacle in the source's Problem 2, which asks for Sobolev inequalities drawn from its equation (32) in v2 (33 in v1). We use that equation for uniform projection orders, and prove a more general form by the same product-space inequality.

Let \(\mathcal H\) be any finite family of nonempty subsets of \([n]\), let \(C_\tau>0\) for \(\tau\in\mathcal H\), and \(V>0\). Call \((\lambda_\tau)_{\tau\in\mathcal H}\) a balanced fractional cover if \(\lambda_\tau\ge0\) and
\[
             \sum_{\tau\ni i}\lambda_\tau=1
                          \qquad(i=1,\ldots,n).                  \tag{6}
\]

**Lemma 1.** A centered coordinate box exists with volume \(V\) and all its \(\tau\)-projection volumes at most \(C_\tau\) if and only if
\[
                   V\le\prod_{\tau\in\mathcal H}
                                      C_\tau^{\lambda_\tau}
             \quad\hbox{for every balanced fractional cover}.   \tag{7}
\]
The condition is vacuous if there are no such covers.

Indeed write its side lengths as \(e^{x_i}>0\). The feasibility conditions become the finite linear inequalities/equality
\[
                   \sum_i x_i=\log V,\qquad
                   \sum_{i\in\tau}x_i\le\log C_\tau .
\]
Necessity of (7) follows by summing these inequalities with a balanced cover. For sufficiency, the elementary Farkas alternative for a real linear system with unrestricted variables says that infeasibility is equivalent to multipliers \(\lambda_\tau\ge0\) and \(a\in\mathbb R\) such that
\[
    \sum_{\tau\ni i}\lambda_\tau+a=0\quad\hbox{for every }i,\qquad
    \sum_\tau\lambda_\tau\log C_\tau+a\log V<0.
\]
The common coverage \(b=-a\) is nonnegative; if zero, every \(\lambda_\tau\) is zero because the subsets are nonempty, and the strict inequality is impossible. Thus \(b>0\). Dividing the multipliers by \(b\) gives a balanced fractional cover violating (7). Conversely any violation yields exactly this infeasibility certificate. This proves the lemma, including the case of a family with no balanced cover.

The source's alternative inequality (32) in v2 (33 in v1), credited there to Alonso-Gutiérrez, Bernués, Brazitikos and Carbery, can be written for an \(s\)-cover \((\sigma_1,\ldots,\sigma_m)\) of \([n]\), allowing repetitions, as
\[
       \left(\int f^{m/s}\right)^s
                           \le \prod_{j=1}^m V_{H_{\sigma_j}}(f).
                                                                    \tag{8}
\]
For a family of \(k\)-subsets every such cover has \(m/s=n/k\). A rational solution of (6) becomes an integral \(s\)-cover after a common denominator, and rational solutions are dense in the balanced-cover polytope (its finitely many vertices are rational as its constraints are integer). Thus (8) supplies all the inequalities (7) with \(V=\int f^{n/k}\) and \(C_\tau=V_{H_\tau}(f)\). Lemma 1 proves (1) in the source's class. To avoid even the continuity or compact-support restrictions in the stated version of (8), the next proof establishes the requisite product-space inequality directly for all the functions considered here.

## 3. Product-space proof and simultaneous mixed powers

For a balanced fractional cover and nonnegative integrable functions \(g_\tau\) on \(H_\tau\), product-space generalized Hölder (also called the coordinate fractional-cover or Finner inequality) states that
\[
 \int_{\mathbb R^n}\prod_\tau
                  g_\tau(P_{H_\tau}x)^{\lambda_\tau}\,dx
                          \le\prod_\tau\left(\int_{H_\tau}g_\tau
                                                   \right)^{\lambda_\tau}.
                                                                    \tag{9}
\]
Here zero weights are omitted. For completeness, fix all but the last coordinate and apply Hölder to factors containing that variable, whose weights sum to one by (6). The factors not containing it are held fixed. Replace every containing factor by its integral in that coordinate, raised to its existing weight. Repeat in the remaining coordinates, preserving the same balance in each of them. Tonelli and ordinary Hölder at each step give precisely (9), including extended nonnegative integrals. This is the direct proof underlying the fractional version of (8).

For uniform \(k\)-sets, \(\sum_\tau\lambda_\tau=n/k\), since summing (6) over \(i\) gives \(k\sum_\tau\lambda_\tau=n\). Pointwise \(f(x)\le P_{H_\tau}f(P_{H_\tau}x)\), hence
\[
       f(x)^{n/k}\le
             \prod_\tau(P_{H_\tau}f)(P_{H_\tau}x)^{\lambda_\tau}.
\]
Applying (9) with \(g_\tau=P_{H_\tau}f\) proves (7) directly, thus Theorem A for the full stated class.

For arbitrary mixed coordinate dimensions, take \(\alpha_\tau=|\tau|/n\). The balance relation gives \(\sum_\tau\lambda_\tau\alpha_\tau=1\), so
\[
      f(x)\le\prod_\tau
             \left((P_{H_\tau}f)(P_{H_\tau}x)^{\alpha_\tau}
             \right)^{\lambda_\tau}.
\]
Apply (9) with \(g_\tau=(P_{H_\tau}f)^{\alpha_\tau}\) and then Lemma 1 for the entire family of nonempty subsets. This proves (2) simultaneously, with no construction of separate boxes for different dimensions.

For the unpowered mixed variant (3), let \(h=f/M\le1\). For any balanced cover of nonempty subsets, \(\sum_\tau\lambda_\tau\le n\), again by summing (6). Thus \(h(x)^n\le h(x)^{\sum\lambda_\tau}\le\prod_\tau(P_{H_\tau}h)(P_{H_\tau}x)^{\lambda_\tau}\). Apply (9) and Lemma 1 to get a box \(B\) with \(|B|=\int h^n\) and all projection volumes at most \(V_{H_\tau}(h)\). Then \(g=M\mathbf1_B\) gives exactly (3). When \(\tau=[n]\), the projection comparison is simply volume/mass comparison and remains valid.

For \(f=\mathbf1_Q\) a coordinate box, each stated normalization and every projection comparison is equality with the translated box centered at the origin. In (1), if \(f=c\mathbf1_Q\), take \(B\) to have the side lengths of \(Q\) multiplied by \(c^{1/k}\). In (2), take those side lengths multiplied by \(c^{1/n}\); in (3), use the same side lengths as \(Q\) and amplitude \(c\). These examples establish simultaneous sharpness in the precise normalizations.

### Equality rigidity for a fixed order

Suppose that a box \(B\) in (1) satisfies equality in every \(k\)-dimensional projection comparison. Use the complete uniform cover with weight \(\lambda_\tau=1/\binom{n-1}{k-1}>0\) on every \(k\)-set. For a box its weighted product of coordinate projection volumes equals its full volume, so equality holds in the two inequalities leading from \(\int f^{n/k}\) to the right-hand side of (9):
\[
       f(x)^{n/k}
            =\prod_{|\tau|=k}
              (P_{H_\tau}f)(P_{H_\tau}x)^{\lambda_\tau}
                  \quad\hbox{for a.e. }x.                        \tag{10}
\]
In the open convex interior \(\Omega\) of its positive support, \(f\) is positive and continuous. Each projected function is also positive and continuous on the interior of its positive support, which includes \(P_{H_\tau}\Omega\). Therefore (10) holds pointwise on \(\Omega\). All its factors before exponentiation are at least \(f(x)>0\); the weights are positive and sum to \(n/k\); so every one of the factors equals \(f(x)\). For each coordinate \(i\), choose a \(k\)-set \(\tau\) not containing \(i\), possible since \(k<n\). The equality \(f(x)=P_{H_\tau}f(P_{H_\tau}x)\) shows that \(f\) cannot vary along nearby coordinate-\(i\) segments within \(\Omega\). Hence it is constant on a neighborhood of every point (vary one coordinate at a time in a small box), and thus on the connected set \(\Omega\). Upper semicontinuity and log-concavity force the same value on the closure: upper semicontinuity gives at least the interior value, and any strictly larger boundary value would force larger interior values by log-concavity along a segment to an interior point. Since \(f\) has finite positive integral, this closure is a compact convex body \(K\) with interior. Thus \(f=c\mathbf1_K\), \(c>0\).

For such a function the complete-cover equality reduces to the geometric complete uniform cover identity
\[
           |K|=\prod_{|\tau|=k}|P_{H_\tau}K|^{\lambda_\tau}.       \tag{11}
\]
We include a proof of its equality rigidity. Let \(X\) be uniform on \(K\), and write \(H(X_\tau)\) for its marginal differential entropy. All entropies are finite because each marginal density is bounded and has compact support (within the interior its positivity follows from full dimensionality and convexity). The entropy maximum on a support of finite volume gives \(H(X_\tau)\le \log|P_{H_\tau}K|\), while the entropy chain rule and conditioning monotonicity give
\[
 \begin{split}
 \sum_\tau\lambda_\tau H(X_\tau)
 &=\sum_\tau\lambda_\tau
                  \sum_{i\in\tau}H(X_i\mid X_{\tau\cap[i-1]})\\
 &\ge \sum_iH(X_i\mid X_{[i-1]})=H(X)=\log|K|.
 \end{split}
\]
The entropy bound on supports is the nonnegativity of relative entropy to the uniform density on that support. Conditioning monotonicity is the nonnegativity of conditional mutual information, with equality exactly conditional independence, as follows by conditioning the usual relative entropy formula. Equation (11) makes every inequality here equality, including each conditional entropy comparison since all weights are positive. In particular for each \(i\) and every \(\tau\) containing \(i\),
\[
       \mathcal L(X_i\mid X_{[i-1]})
                =\mathcal L(X_i\mid X_{\tau\cap[i-1]})
                        \quad\hbox{a.s.}                         \tag{12}
\]
Prove successively that \(X_1,\ldots,X_i\) are independent. Given independence of the preceding coordinates, for each preceding index \(j\) select a \(k\)-set \(\tau\) containing \(i\) but not \(j\). From (12), every bounded test's conditional expectation of \(X_i\) given preceding coordinates is measurable with respect to those preceding coordinates with \(j\) removed. Under their independent product law, averaging out one coordinate at a time gives commuting conditional averaging projections; a function fixed by each is fixed by their product, which is its constant expectation. Hence \(X_i\) is independent of its predecessors. This proves independence by induction, starting trivially at \(i=1\). The support of each coordinate marginal is its projection interval, and its density is positive on the interval's interior. The product support is consequently the full coordinate box. The uniform law on \(K\) has this same support, so \(K\) is that box. This proves the necessity of the equality description in Theorem A. Its sufficiency was already checked.

## 4. Translation to the source's higher-order differential Sobolev quantities

The coordinate comparisons above are exactly in the masses on the left side of the source identity (4), not a redefinition of projection. To make the correspondence explicit, let \(f\) lie in the smooth class of that identity (integrable quasi-concave or log-concave, bounded, and with the relevant complementary gradient nonzero almost everywhere in its support). For any \(k\)-plane \(H_\tau\), write \(\mathcal D_\tau(f)\) for the integral of the Hessian/gradient expression on the right side of that identity, *before* dividing by its spherical surface-area factor. Thus, with \(|\tau|=k\),
\[
            \mathcal D_\tau(f)
                 = S(\mathbb B^{n-k})\,V_{H_\tau}(f) .             \tag{13}
\]
The identity (13) is the authors' Theorem/formula (4), not a new curvature formula here; its factor is exactly the sphere-area convention used there.

If \(B=\prod_i[-a_i,a_i]\) is the box from (1), let
\[
       g_p(x)=\exp\left(-\sum_{i=1}^n [(x_i/a_i)^{2p}+p^{-1}(x_i/a_i)^2]\right),
                     \qquad p=1,2,\ldots .
\]
These are smooth positive log-concave functions whose potentials have everywhere positive definite Hessian because of the added quadratic term. Every superlevel below one therefore has smooth boundary of strictly positive Gauss–Kronecker curvature, exactly the source's class of quasi-concave functions with positive curvature. For any nonzero coordinate complement their complementary gradient is nonzero except on a linear subspace of Lebesgue measure zero. They satisfy \(g_p\to\mathbf1_B\) away from its boundary, and
\[
 \int_{H_\tau}P_{H_\tau}g_p
       =\prod_{i\in\tau}a_i\int_{\mathbb R}
                       e^{-s^{2p}-p^{-1}s^2}\,ds
          \longrightarrow |P_{H_\tau}B| .
\]
Indeed the supremum in the omitted coordinates is attained when they all vanish; the one-dimensional integrands are bounded by one on the unit interval in absolute value and by a Gaussian outside that interval, for every integer p. Dominated convergence applies, including to the powers below. Also \(\int g_p^{n/k}\to |B|\). If exact preservation of this norm at every approximation stage is desired, dilate \(g_p\) by the common factor \((|B|/\int g_p^{n/k})^{1/n}\to1\); the displayed limit of projections is unchanged and the class conditions persist. Consequently (1) implies
\[
  \int f^{n/k}=\int\mathbf1_B^{n/k},\qquad
  \mathcal D_\tau(f)\ge
       \lim_{p\to\infty}\mathcal D_\tau(g_p)
              =S(\mathbb B^{n-k})\,|P_{H_\tau}B|\quad(|\tau|=k).
                                                                    \tag{14}
\]
This is the direct characteristic-function analogue of their higher-order simultaneous Sobolev comparison, in their very same differential quantities. At mixed adapted powers, the same conclusion applies to the projections of \(f^{|\tau|/n}\); whenever the corresponding powers lie in the smooth class of (13) it is likewise a differential inequality. The projection statement (2) does not require these extra smoothness assumptions. These statements answer Problem 2 using the set of cover inequalities (32) in v2 (33 in v1), and provide characteristic-box extremizers as requested in Problem 1. No full local analogue of every exponential-gauge theorem in the source is claimed.

## 5. Sharp affine Grassmannian projection Sobolev theorem

For a log-concave function as in §1, its positive superlevel sets \(K_t=\{f\ge t\}\) are compact convex bodies with interior when \(0<t<\|f\|_\infty\). The possible last level is irrelevant to level integrals. The projection-layer identity is exact:
\[
                  V_E(f)=\int_0^\infty |P_EK_t|_k\,dt .           \tag{15}
\]
Indeed the supremum over each affine fiber is attained when its value is positive, by upper semicontinuity and decay; the superlevel of the projection is the projection of the corresponding superlevel. Layer integration gives (15). Decay also ensures all \(V_E(f)\) are bounded uniformly over \(E\); a fixed positive ball contained in one superlevel gives a uniform positive lower bound. These functions of \(E\) are continuous by continuity of projected volume of each body and dominated convergence in (15).

Let \(\mathcal N(v)=(\int v^{-n})^{-1/n}\) on positive functions on the probability Grassmannian. Its reverse Minkowski inequality in integral form is
\[
                 \mathcal N\left(\int v_t\,dt\right)
                               \ge\int\mathcal N(v_t)\,dt .       \tag{16}
\]
For precision, the elementary variational identity is
\[
       \mathcal N(v)=
          \inf_{\substack{w\ge0\\ \int w^{n/(n+1)}=1}}\int vw .
\]
Hölder applied to
\(\int (vw)^{n/(n+1)}v^{-n/(n+1)}\) proves the lower bound by \(\mathcal N(v)\); the minimizing density is the uniquely normalized multiple of \(v^{-n-1}\). In particular for the uniformly positive bounded \(V(E)=\int v_t(E)dt\), take its minimizing density \(w\). Tonelli gives
\(\int Vw=\int[\int v_tw]dt\ge\int\mathcal N(v_t)dt\), proving (16). If \(v_t\) are positive, equality holds exactly when each \(v_t\) is proportional to \(V\) almost everywhere on the Grassmannian, for almost every level \(t\), since the same \(w\) must minimize each strictly determined variational problem. No measurable selection of optimizers is needed.

The sharp geometric affine quermassintegral inequality of Emanuel Milman and Amir Yehudayoff states, for any \(n\)-dimensional convex body \(K\),
\[
  \left(\int_{G(n,k)}|P_EK|_k^{-n}\,dE\right)^{-1/n}
                   \ge \kappa_k\kappa_n^{-k/n}|K|^{k/n},           \tag{17}
\]
with equality exactly for ellipsoids. This is their theorem raised to the \(k\)-th power, using Haar probability measure. It applies separately to each level. Thus (15), (16) and (17) give
\[
     A_{k,-n}(f)\ge
             \kappa_k\kappa_n^{-k/n}\int_0^\infty |K_t|^{k/n}\,dt.
                                                                    \tag{18}
\]
For the rearranged function all levels are centered balls, so the projected volumes are constant in \(E\) and (18) is equality. This is (4).

We spell out equality at this direct affine projection rearrangement. Equality in (18) forces almost every \(K_t\) to be an ellipsoid by (17), and equality in (16) forces their projection-volume functions proportional. Two ellipsoids with proportional projection-volume functions have proportional linear shapes, up to translation. To see this, for an invertible \(T\) and a \(k\)-plane \(E\), the map \(P_ET\) factors through orthogonal projection onto \(F=T^TE\), followed by its invertible restriction from \(F\) to \(E\). Thus \(|P_E(TK)|_k\) equals \(|P_F K|_k\) times a positive factor depending only on \(T,E\), not \(K\). Since \(E\mapsto F\) is a bijection of Grassmannians, proportional projection-volume functions remain proportional after a common invertible linear transformation. Normalize one ellipsoid to a ball. For the other, proportionality now says every \(k\)-projection volume is the same; on eigenplanes of its positive definite shape matrix these volumes are \(\kappa_k\) times products of the corresponding semiaxes. Comparing any two products with \(k-1\) shared indices forces every semiaxis equal (recall \(k<n\)). This proves the claimed shape determination. Conversely ellipsoids having a common shape up to positive scales and translations have proportional projection volumes, and each is an equality case of (17), so both inequalities in (18) are equality. This argument uses no unnecessary common-center condition.

Finally put \(p=n/k>1\). The usual integral Minkowski inequality in \(\mathbb R^n\), applied to \(f(x)=\int_0^\infty\mathbf1_{K_t}(x)dt\), gives
\[
             \left(\int f^p\right)^{1/p}
                         \le \int_0^\infty |K_t|^{1/p}\,dt .     \tag{19}
\]
All terms are finite by the exponential tail and bounded maximum. Combining (18) and (19) gives (5) at exponent \(-n\). Equality in (19) implies \(f=c\mathbf1_K\): indeed the dual norming function \(f^{p-1}/\|f\|_p^{p-1}\) must attain equality in Hölder against almost every nonzero level indicator. Equality in that Hölder inequality gives proportionality of the indicator to \(f\) almost everywhere, hence \(f\) constant on its support and zero elsewhere. As before upper semicontinuous log-concavity identifies the closed convex support indicator pointwise. Equality in (18) then forces \(K\) to be an ellipsoid. Conversely every positive constant times the indicator of an ellipsoid realizes equality in all these inequalities. The scale/constant \(\kappa_k\kappa_n^{-k/n}\) is exact.

For all \(\rho>-n\) monotonicity of power means yields \(A_{k,\rho}(f)\ge A_{k,-n}(f)\). Equality between distinct powers holds only for a constant projection mass function (including the essential supremum endpoint). This follows from strict Jensen on the normalized powers, or strict Hölder for two distinct nonzero exponents, with the geometric mean by the logarithmic Jensen equality. Consequently equality in (5) now forces the already identified ellipsoid to have constant \(k\)-projection volume, hence to be a Euclidean ball by the eigenplane comparison above. Ball indicators realize equality, verifying the exact classification.

The exponent range is sharp. For \(L>1\) take the centered ellipsoid \(K_L\) with long semiaxis \(L^{n-1}\) in direction \(e_1\) and all other semiaxes \(L^{-1}\). Its volume is \(\kappa_n\) for every \(L\), and its \(k\)-projection volume is
\[
        |P_EK_L|_k=\kappa_k L^{-k}
                  (1+(L^{2n}-1)|P_Ee_1|^2)^{1/2}.
\]
This is the determinant of the compression of
\(L^{-2}(I+(L^{2n}-1)e_1e_1^T)\), by the rank-one determinant identity. If \(|P_Ee_1|\le L^{-n}\), the displayed volume is at most \(\sqrt2\,\kappa_k L^{-k}\). For a random \(E\), \(|P_Ee_1|^2\) has the beta density with parameters \(k/2,(n-k)/2\) (by rotational invariance, the sum of the first \(k\) squared coordinates of a uniform sphere point, represented by independent chi-square variables). Its probability to be at most \(L^{-2n}\) is at least \(c_{n,k}L^{-nk}\) for all large \(L\). Therefore for any finite \(\rho<-n\),
\[
      \int |P_EK_L|_k^\rho\,dE
                    \ge c_{n,k,\rho}L^{k(-\rho-n)}\longrightarrow\infty .
\]
Its negative power mean tends to zero, although the right-hand \(L^{n/k}\)-norm of the indicator is fixed and positive. At \(-\infty\), the minimum projection is \(\kappa_kL^{-k}\), also tending to zero. Thus there can be no positive universal constant outside the claimed range.

## 6. Exact source and scope

* L. J. Alías, B. González Merino and B. Marín Gimeno, *Sobolev inequalities for sections and projections of log-concave functions*, arXiv:2610.32886v2 (originally posted October 23, 2026), https://arxiv.org/html/2610.32886v2 . Their §6 Problem 1 requests characteristic-function extremizers for projection/section Sobolev inequalities; Problem 2 asks for Sobolev inequalities using their displayed alternative cover inequality (32) in v2 (33 in v1). Their introductory exact definition of \(P_H f\), formula (4) connecting its integral to the Hessian/gradient expression, and their earlier exponential-gauge theorems are expressly credited. The present simultaneous characteristic-box comparison (1) and (14) uses precisely the alternative (32) in v2 (33 in v1) and the same differential functional, with the usual critical Sobolev normalization. It does not claim to replace all of their local results or prove a dual characteristic-section comparison.
* D. Alonso-Gutiérrez, J. Bernués, S. Brazitikos and A. Carbery, *On affine invariant and local Loomis–Whitney type inequalities*, J. London Math. Soc. 103 (2021), 1377–1401, Theorem 4.1, in particular Eq. (4.3), directly checked in the authors' arXiv:2002.05794 PDF p.13: for an orthonormal basis it already proves the corresponding weighted uniform-cover inequality (hence all rational and real balanced covers) for compactly supported functions continuous on their support. The source cites this theorem for (32) in v2 (33 in v1). The cover inequality and its original proof are prior. We use the equivalent balanced-cover LP/Farkas criterion to obtain the single characteristic comparator; our short direct product-space proof also covers noncompact log-concave functions and mixed powers.
* E. Milman and A. Yehudayoff, *Sharp isoperimetric inequalities for affine quermassintegrals*, the established geometric affine isoperimetric theorem in every projection dimension, with equality ellipsoids. It is the essential geometric input to (17). The classical affine Zhang–Sobolev inequality in codimension one, obtained from Petty's projection inequality and coarea, is prior and is not asserted as a new endpoint result here.
* S. Dann, G. Paouris and P. Pivovarov, *Affine isoperimetric inequalities on flag manifolds*, arXiv:1902.09076, functional affine quermassintegrals defined by integrating the geometric affine quermassintegral of each level. N. Tziotziou, *Inequalities for Sections and Projections of Log-Concave Functions*, J. Geom. Anal. 36 (2026), 145, DOI https://doi.org/10.1007/s12220-026-02388-y , §3 likewise discusses level-integrated affine quantities. These are distinct from taking the negative power mean of the **projection integrals themselves** as in (4)–(5). The proofs here use that direct projection mass, also exactly the one in the Sobolev source.
* The claims cover upper semicontinuous log-concave functions with positive finite Lebesgue integral, arbitrary location of support and no symmetry requirement. The characteristic box results preserve the stated critical or dimension-adapted norm, not an unpowered common normalization for every mixed dimension without modification. The direct affine result includes the exact Lorentz-type intermediate estimate (4), sharp Sobolev constants and equality, and failure beyond the affine negative exponent. Geometric antecedents and the codimension-one functional result are credited. Fresh broad 07:51 UTC January 2, 2027 title and topic sweeps of WRS (14,045 records) and AIRR (5,362 records), plus direct author-independent current queries for functional characteristic boxes, balanced fractional covers, direct negative Grassmann projection moments, and coarea affine Sobolev inequalities, returned adjacent classical/factorial cover results, functional level-mean affine flag quermassintegrals, and derivative-based affine Sobolev results, not the same simultaneous characteristic box comparator or direct all-intermediate projection moment theorem. Canonical repository tree at 9270f38053a2ec6e161b20b4f0877a13cd570a80 had no matching direct source or aliases. Two independent claim-only mathematical reviewers and the director independently cold-reconstructed the complete 29,609-byte mathematical manuscript and all passed. These are internal manuscript audits, not external peer review or Lean formalization.
