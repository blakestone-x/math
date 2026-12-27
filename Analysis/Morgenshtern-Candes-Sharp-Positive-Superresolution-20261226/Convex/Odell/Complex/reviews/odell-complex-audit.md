# Independent review of the exact complex ℓp construction

26 December 2026. I checked the complex ℓp extension in odell-hilbert-check.md against its two stated input drafts and the compact-model and converse arguments of the Odell manuscript. No substantive gap found. An optional extension to sums of finite-dimensional spaces is given at the end.

| Source | SHA-256 |
|---|---|
| odell-hilbert-check.md | 19efdc0176ab30ed0b15bcd834554b6a6510b8c84de5f468c7179c0b1e3dece6 |
| odell-hilbert.md | 0481d93ec7337230a46b7deab1d2f7aaddc245f52d92f55881e5e465abcc8f24 |
| odell-complex.md | 63119db7ade395cde4719af2ce22f5e916a8bd7aa07809dfa694551b35b64319 |
| Odell/compact.tex | 677b18c01ce56b248270ad70d4c853d180ff9f8356937ccbab8b9efb9fc9e1e1 |
| Odell/converse.tex | ad364f98eaff68312ae90058dd99cef9bd293d21f59caaf3542ccce480c0b723 |

## Randomized rounding and exact normalization

* Lines 35–51. A real grid interval containing a coordinate has constant sign on its interior, including the cells adjacent to zero. The unbiased two-endpoint rule therefore preserves the absolute value in expectation and has second centered moment equal to the product of the distances to the endpoints, at most \(h|t|\) at real input t. Exact grid coordinates may simply be left fixed. Summing real and imaginary second moments and using \(|s|+|t|\le\sqrt2|s+it|\) gives exactly the two scalar bounds. The worst-case complex error per coordinate is at most \(\sqrt2h\), hence total ℓq error at most a. The product distribution can equivalently be described by products of continuous tent functions \((1-|s-kh|/h)_+\), which proves continuity even at grid points.
* Lines 53–61. K is a nonempty compact convex set in a finite-dimensional real vector space, since complex equality of the evaluations is two real affine equations. Coordinates with \(w_j=0\) are identically zero. Its dimension may drop to zero, which causes no problem for Brouwer on compact convex sets. For \(z\in K\), \(\|z-w\|\le12a\), whence \(\|V-w\|\le13a<\rho\), \(\|V\|\le3/2+13a<2\), \(|V(t)-w(t)|\le a\). Thus truncation of the grid to the radius-two ball deletes no positive probabilities. A grid vector having zero denominator is never selected for any \(z\in K\), for the fixed t. Defining its contribution to be zero makes the expectation a finite sum of continuous functions on K.
* Lines 61–66. Evaluation of F at t equals \(w(t)\). Precisely because \(z(t)=w(t)\), the complex relative error \(w(t)/V(t)-1\) is bounded by \(2a\). Hence \(|F_j(z)-z_j|\le2\sqrt2a(1+8a)|w_j|\), strictly below \(8a|w_j|\) when \(w_j\ne0\). Both affine equations and all coordinate disks are preserved by \(z\mapsto w+z-F(z)\), so Brouwer applies. At the resulting fixed point the needed relation is \(\mathbb E[V/V(t)]=w/w(t)\). The interpolation itself is unbiased around its auxiliary point z. The variance about w equals the variance about z plus \(|z_j-w_j|^2\), giving (M). Neither the auxiliary point nor probabilities enter the label sets. No measurable dependence on t or w is needed.

## Scalar and weighted estimates

* Lines 70–81. Under the complex linear pairing used here, \(t_j=|b_j|^{q-2}\overline{b_j}\) and \(\sum|t_j|^p=1\). The defects are the Taylor remainders for \(|z|^p/p\) on the real plane at \(\zeta t_j\) because \(|t_j|^{p-2}\overline{t_j}=b_j\) at nonzero coordinates. Their sum is \(g-(1-\|x\|_p^p)/p\le g\). In (Y), apply Hölder to the linear terms and Young's inequality with a scale chosen to keep \(\|x_A\|_p^p/(2p)\) on the left.
* Lines 83–102. Homogeneity permits normalizing the sum of the two moduli to one for the scalar pointwise lower bound. Near coinciding points both are bounded away from zero, so the Hessian argument is valid for \(p<2\) too. For \(1<p<2\), writing \(s_j=|x_j|+|t_j|\) and \(d'_j=x_j-\zeta t_j\), Hölder gives \(\|d'\|_p^2\le(\sum s_j^{p-2}|d'_j|^2)\|s\|_p^{2-p}\), with zero conventions. For \(p>2\), \(|t_j|^{p-2}=|b_j|^{2-q}\) and the dual weight on a is its reciprocal on the support of b. Weighted Cauchy–Schwarz gives both (C) and \(|a(t)|\le N_b(a)\). Division in (N) uses
\[
 v/v(t)-b=((v-b)-(v(t)-1)b)/v(t)
\]
and \(N_b(b)=1\). **Minor wording refinement.** For \(p>2\) use the norm on the space of supported functionals for which the defining weighted sum is finite, or allow value infinity in the inequality. Mere support inclusion does not ensure finiteness. Every application here has finite norm since the operands are finite-coordinate functionals on that support, b, and their finite linear combinations.
* Lines 112–131. The \(\pi_m\) have sum one by the geometric series. The \(N_m\)'s are nondecreasing and \(\|b_{\ge N_m}\|_q>D_m\) by minimality, including \(N_m=1\). The union of the blocks after the head contains all remaining nonzero coordinates since \(\|b_{>N_m}\|\le D_m\to0\), even if the indices eventually stabilize. Thus \(\sum\beta_m=U+\sum\|z_m\|_q^q=1\). The two displayed bounds (B) use \(\|z_m\|_q\le D_{m-1}\). Also \(\|z_m\|_q^q/\pi_m\le\|z_m\|_q/\pi_m\le BD\), proving the upper bound on \(L_m\).
* Lines 133–150. \(U>0.9\), \(\|v_0-u\|\le\eta\), and \(\|w_m-v_0\|\le2BD\,\sigma^{(m-1)/2}\) give \(\|w_m\|\le1+\eta+2BD<3/2\). The identity \(w_m(t)=v_0(t)L_m/U\) gives modulus above \(3/4\) and \(|v(t)-L_m|\le2\eta+\rho_m\). The elementary inequality \(|\phi(z)-1|\le 2|z-r|/r\) for \(r>0\) gives the asserted phase estimate. In (A), first conditional averaging gives \(w_m/w_m(t)\). Then the head menu gives \(u/U\) for the normalized head. Averaging in m leaves exactly \(\sum_m\pi_m u+\sum_m z_m=b\). All normalized vectors are uniformly bounded and the probabilities sum to one. The phase of \(v_0(t)\) cancels in the second term by division. In particular the positive scalar \(L_m/U\) contributes no new phase.
* Lines 152–178. For \(p\le2\) the deterministic error and (N) suffice since \(D^2\le(BD)^2\). For \(p>2\) the zeros of b are respected by both menus including the second, whose center is itself zero on those coordinates. The first variance bound is dimension independent by \(\sum_{l\le n}|b_l|^{q-1}\le n^{1/q}\). The block estimate gives \(N_b(w_m-v_0)^2\le4B^2D^q\). In the second variance bound it is essential to average over \(v_0\) as done in the draft. Fixed m does not bias that law. On head coordinates \(\mathbb E|(w_m)_j|\le C|b_j|\), and on the new block the bound is \(2|b_j|/\pi_m\). Similarly \(\mathbb E N_b(w_m)^2\le C/\pi_m^2\) follows by disjointness and the first estimate. The first and second terms of the conditional rounding variance thus contribute at most \(C(\rho_m/\pi_m+\rho_m^2/\pi_m^2)\), uniformly \(O(\eta)\). This proves (E) without assumptions on the smallest nonzero coordinate or the dimension.
* Lines 180–185. The estimate \(\|v-b\|<1/100\) implies \(|v(t)|>0.99\) and \(\|v/v(t)-b\|\le2/99\). Since \(\gamma_p<1/40\), the entire segment is outside radius \(1/2\) and raw outputs at v and the head equal their unit phases. The phase factor converts the raw output exactly to \(\phi(v(x)/v(t))\). Taylor expansion is real two-dimensional. Averaging its linear term uses (A) and real linearity of the differential. Its quadratic remainder is bounded by \(12|(v/v(t)-b)(x)|^2\). Thus (C) and (E) imply (R), including exact evaluation when \(g=0\).

## Compactification and index

* Lines 187–198 and Hilbert lines 94–108. Each head label is marked by \(N_0,v_0\) and owns all the finite records \((m,N_1,\dots,N_m,v)\) satisfying the common bound. No auxiliary vector, distribution, or functional is a parameter of this topology. There are countably many heads, each with countably many isolated children. Making a head the point at infinity of the child set produces a compact metrizable space of first empty derivative at most two, even for a finite or empty set of children if the head is then isolated. The one-point compactification of the sum of these spaces has index at most three, and is countable compact metric. All actual outcomes are included. At fixed x, only finitely many heads pass the inclusive-tail test since \(\|x_{\ge n}\|_p\to0\) and at each head length the menu is finite. At a fixed head the difference for \(m\to\infty\) tends uniformly to zero by the shrinking norm bound. At bounded m all sufficiently large \(N_m\) fail the final tail test, leaving only finitely many children that could differ by a fixed amount. This proves the required continuity at each head and at the last added point, also for unit x.
* Lines 199–211. Failure at \(N_i\) means the product term in (Y) is at most \(\kappa\|b_{\ge N_i}\|_q^q\). Thus the head cannot fail in the phase window and \(D_i^q\le2qg,\ D_{i-1}^q\le4qg\) at the first later failure. The full record is deterministic for fixed b at each m up to the two menu entries. Precisely the outcomes with \(m\ge i\) replace the output by the head. Keeping the coefficients unchanged, using \(\beta_m\le2\pi_m\) and the Lipschitz bound of \(\psi\), gives at most \(4\eta D_i^q+8\sum_{m\ge i}|z_m(x)|\). In the part on coordinates \(\ge N_i\), disjointness and Hölder give \(\kappa D_{i-1}D_i^{q-1}\le 4q\kappa g\). The remaining part is in the open interval \((N_{i-1},N_i)\). When nonempty its b-norm to power q is bounded by \(D_{i-1}^q-D_i^q\), by subtracting the inclusive tail at \(N_i\) from the strict tail after \(N_{i-1}\). On this interval (Y) gives \(\|x_A\|_p\le C_p g^{1/p}\), so its contribution is \(O_p(\kappa g)\). Empty and repeated blocks cause no difficulty. Choosing \(\kappa,D,\eta_0\) in that order is legitimate even as q approaches one, since \(q>1\) is fixed and all powers of D tend to zero.
* Line 215 and Hilbert lines 124–139. A measure on the layer has total variation one, since all outcome labels are retained. A repeated label for the same b has the same phase. Closeness of its mass to one comes separately from the phase estimate. For each j the auxiliary space is \(Z=X\oplus_\infty(\bigoplus_{i<j}C(K_i))_\infty\). At the point \(z_x=(x,H_1(x),\ldots,H_{j-1}(x))\), the residual is a bounded linear functional of \(z_x\) of norm at most \(2^{j-1}+\sum_{i<j}2^{j-1-i}=2^j-1\). No linearity in x of the previous outputs is being used. Separable Z has a metrizable dual ball in the weak-star topology. Each finite-height countable compactum has \(C(K_i)\) finite dimensional or isomorphic to \(c_0\). For an explicit justification, partition off clopen neighborhoods of the finite last derivative, then enumerate clopen annuli shrinking to each such point. Subtracting the value at that point yields a \(c_0\)-sum whose components have strictly smaller finite height, with norm distortion at most two per step, so the inductive isomorphism costs are uniform at each bounded height.
* In the dual of the equivalent \(\ell_p\)-sum model, the q-th powers of head and complementary tail norms sum to at most the q-th power of the norm. This holds for the \(\ell_1\) part by \((a+b)^q\ge a^q+b^q\). In an A-ball, a point of q-th power greater than \(A^q-(\epsilon/2)^q\) has a finite head with the same strict inequality. A sufficiently small weak-star neighborhood controls that head and forces the tails strictly below \(\epsilon/2\) by a uniform margin. Requiring the diameter of the heads below twice that margin gives diameter below \(\epsilon\). Each Szlenk derivative consequently reduces the q-th power of the bounding radius by \((\epsilon/2)^q\) or empties the ball. The same finite-index-at-each-scale conclusion follows for the original norm by equivalence. This verifies the hypothesis of the complex single-accuracy lemma in compact.tex. Apply it to the residual after rescaling by \(2^j\). The resulting label spaces for the two approximants have finite height. A finite product with L has finite height by summing the finite point ranks, and the closed subset of used labels and their limits retains finite height. Restricting to this closure keeps all the measures unchanged and will be needed to control all the late output coordinates.

## Scalar reconstruction and final quotient

* Hilbert lines 141–148 with the modified parameters. Set \(\tau=\gamma_p/2,\ T_j=\tau 2^{-j},\ e_j=T_j/1000,\ \eta_j=\min(\eta_0,e_j/10)\). The first two labels are fixed for a given b, so the real mixing coefficient s is constant across all atoms in the third factor. The two implications are \(s>0\Rightarrow g<1.201T_j\) and \(s<1\Rightarrow g>0.999T_j\), using \(|1-|a(x)|-g|\le e_j\). Thus the phase estimate applies whenever needed and there is at most one step with a mixture. The clipped branch's integral is the clipped value times the complex mass. The error from \(\operatorname{clip}(2r_{j-1})\) is at most \(10\eta_j+2e_j\le3e_j\), by nonexpansiveness and the unit bound.
* Hilbert lines 150–160. On the full-phase run the residual error from \(\zeta(1-2^jg)\) is at most \((2^j-1)g/16\). The real reference coefficient is positive because \(2^j g\le1.3\tau\) there. The first index with \(s<1\) has \(2^{j-1}g\ge0.45\tau\). The preceding residual has modulus at most \(1-0.4\tau\), by the preceding bound or directly at \(j=1\). Pure clipping gives a next residual of modulus at most \(1-0.8\tau+3e_j<1-0.7\tau\). A positive phase fraction also gives the same upper bound for its separate residual by the initial-run estimate through j. The actual residual is a real convex combination. Under later pure clipping the gap grows by a factor at least \(3/2\) above modulus \(3/4\), because the error \(3e_j\) is less than half the established gap. Once the modulus is at most \(3/4\), two more steps give modulus below \(1/2\), after which the next modulus is at most \(3e_j\). For any fixed \(\|x\|<1\), \(g\ge1-\|x\|\) bounds the length of the initial run uniformly over b. Thus on every sufficiently late layer the used atoms all have \(s=0\) and \(|R(x)|\to0\) uniformly. Their closure inherits the bound by scalar continuity. This gives the required decay of the entire layer norms.
* Hilbert lines 162–166. The one-point compactification of the countable sum of the \(K_j\)'s is countable compact metrizable and its derivative at \(\omega\) is contained in the added point. Mazurkiewicz–Sierpiński gives an initial ordinal interval ending at or below \(\omega^\omega\), with the finite case trivial. Precomposition with the retraction onto this interval gives a complex linear isometry. For the operator A, absolute convergence of the row sums follows from unit variation, and all coordinate functionals act complex linearly by integration. The identity
\[
    \sum_{j=1}^n 2^{-j}\nu_{j,b}(H_j(x))
                        =b(x)-2^{-n}r_n(b,x)
\]
is exact. Hence the pullback under A of the closed evaluation copy of X maps onto X, with each open unit point having a lift of norm at most one. Scaling a point up to arbitrarily close to unit norm proves equality of quotient norms. Continuity of the outputs on the compactification is needed only for open-ball inputs. No boundary lift assertion follows.
* Least ordinal. For smaller ordinal intervals the compactum has finite height, hence its continuous function space is isomorphic to \(c_0\) or finite dimensional. The finite-head lemma of converse.tex applies to either scalar field. In the \(c_0\) case it directly implies every such map into a reflexive space is compact. Indeed, finite-dimensional heads send the unit ball to a totally bounded set and the tail estimate controls the remaining diameter by \(2\eta\) plus an arbitrarily small finite-head error. A compact map cannot be onto an infinite-dimensional Banach space. This proves the claimed isomorphic sharpness.
* Finite dimensions, lines 217–221. The single menu with \(w=b\) gives (N) and the required \(O_p(\rho)\) squared error at every fixed dimension, including vanishing coordinates. Use the same scalar recurrence with the window \(g\le1/4\), \(\tau\le1/8\) and the fixed finite menu parameter shrunk at each level. The auxiliary spaces are all finite dimensional, so the two approximation sets may be finite. The output is a \(c_0\)-sum of finite coordinate spaces, isometric to complex \(c_0\). This route avoids needing the finite-cell proof. I checked the latter separately. Its branch thresholds \(9\cdot2^{-j}/64\) and \(7\cdot2^{-j}/64\) imply an entry gap at least \(3/64\), and \(2\epsilon_j+2\cdot2^{-j-8}<2^{-j-6}\) is sufficient for the same convergence. The phase menu supplies exactly its required estimate.

## Optional strengthening to countable sums of finite-dimensional blocks

The following independent extension preserves the original compact height. Its point is that finite menus may depend on the prefix length as strongly as needed. The topology puts no common bound on menu cardinalities. This gives in particular
\[
        X=\left(\bigoplus_{j\ge1}\ell_{r_j}^{n_j}(\mathbb C)\right)_p,
        \qquad 1<p<\infty,\quad 1<r_j<\infty,
\]
for arbitrary finite \(n_j\) and with no uniform constraints on the inner exponents. Finite sums give isometric subquotients of \(c_0\).

More generally let the nonzero finite-dimensional blocks \(E_j\) have fixed complex coordinate systems. Assume that for each \(j\) there is a finite constant \(C_j\ge1\) such that every unit functional \(\xi\in E_j^*\) has a unit norming vector w with \(\xi(w)=1\) satisfying
\[
        |\xi_l|\,|v_l-w_l|^2
                  \le C_j(1-\Re \xi(v))
                       \quad (\|v\|\le1,\ 1\le l\le n_j).
\tag{1}
\]
Here \(\xi(v)=\sum_l\xi_l v_l\). The constants can grow arbitrarily. Each finite-dimensional block with a quadratic supporting deficit satisfies (1) by equivalence of finite-dimensional norms. For \(\ell_r^n\) use the scalar Young calculation of the draft, at zero phase. For \(1<r\le2\) the norm deficit controls the square of the distance. For \(r>2\), writing \(s=r/(r-1)\), the weight in that calculation is \(|\xi_l|^{2-s}\ge|\xi_l|\) at \(|\xi_l|\le1\). This proves (1).

Use \(\ell_p\)-sum vectors x and dual \(\ell_q\)-sum vectors b. Put \(B_j=\|b_j\|,\ \xi_j=b_j/B_j\) for \(B_j>0\), \(T_j=B_j^{q-1}\), \(t_j=T_j w_j\). Take \(t_j=0\) at zero blocks. These \(T_j\)'s in this paragraph are block lengths, unrelated to the layer thresholds. Pairing b with t gives 1. The scalar Young defect is replaced by the nonnegative block defect
\[
 d_j=\|x_j\|^p/p+B_j^q/q-\Re(\overline\zeta b_j(x_j)).
\]
Its sum is at most g. The two inequalities (Y) hold unchanged on sets of blocks by Hölder. To analyze Taylor error, distinguish multiples of b on whole blocks from the finite stochastic errors. This avoids any need for uniform curvature constants.

First define \(N^\circ_B\) to be the scalar norm \(N_b\) of the draft for the nonnegative scalar sequence B. For \(a=(\alpha_j b_j)_j\),
\[
        |a(x-\zeta t)|^2\le C_p g\,
                           N^\circ_B((\alpha_j B_j)_j)^2.
\tag{2}
\]
Indeed apply the scalar Young argument to \((\xi_j(x_j))_j\), with zero on zero blocks and norm at most one. The bound on the difference from \(\zeta(T_j)_j\) in that argument requires no tangency assumption.

For a functional e on a finite prefix of blocks vanishing at all scalar coordinates where b vanishes, define
\[
 W_b(e)^2=\sum_{B_j>0} M_j\max(1,B_j^{q-2})
                 \sum_{l:\xi_{jl}\ne0} |e_{jl}|^2/|\xi_{jl}|.
\]
There are constants \(M_j<\infty\) depending only on the block data and p for which
\[
          |e(x-\zeta t)|^2\le C_p g\,W_b(e)^2 .
\tag{3}
\]
To see this put \(X_j=\|x_j\|\). On each positive block,
\[
 |\xi_{jl}|\, |x_{jl}-\zeta t_{jl}|^2
      \le M'_j (X_j+T_j)^{2-p} d_j.
\]
Indeed the scalar lengths in the Young defect control
\((X_j+T_j)^{p-2}(X_j-T_j)^2\), while the angular part equals \(B_jX_j(1-\Re \xi_j(\overline\zeta x_j/X_j))\) when \(X_j>0\). When \(T_j/2\le X_j\le2T_j\) use (1) on the normalized input for the angular difference, and the scalar estimate for the radial difference. Outside this range \(|X_j-T_j|\ge(X_j+T_j)/3\), so the scalar estimate suffices using the bounded coordinate maps and bounded dual coordinates. In each block apply Cauchy–Schwarz with the weights \(|\xi_{jl}|\), then sum across the blocks by Cauchy–Schwarz using \(\sum d_j\le g\). Here \((X_j+T_j)^{2-p}\le C_p\max(1,B_j^{q-2})\). Taking \(M_j=n_j M'_j\) proves (3).

Use the same finite-menu proof with the actual dual norm on the prefix of n blocks. For any prescribed accuracy \(\rho<10^{-3}\), arrange, in addition to normalized expectation and support error at most \(\rho\), that on each scalar coordinate
\[
        \mathbb E |v_{jl}|\le 2 |w_{jl}|,
       \qquad
        \mathbb E |v_{jl}-w_{jl}|^2
               \le \frac{\rho}{1+\sum_{j'\le n} M_{j'}n_{j'}}
                        |w_{jl}|.
\tag{4}
\]
Here w denotes the menu center. For this version first choose \(a>0\) arbitrarily small depending only on n, the block norms and \(\rho\). Use the same real-coordinate interpolation, with mesh small enough that the rounded error about z in the actual norm is at most a. The set \(|z_{jl}-w_{jl}|\le8a|w_{jl}|\) implies \(\|z-w\|\le C(n)a\) by finite-dimensional norm equivalence. Choose \(a\) small enough for \(\|V-w\|\le\rho\). The proof of the fixed point still uses only \(|V(t)-w(t)|\le a\), since \(z(t)=w(t)\) exactly. The scalar variance is bounded by \(\sqrt2 h(1+8a)|w_{jl}|+64a^2|w_{jl}|^2\). All coordinates of w are bounded in terms of n alone on the radius-\(3/2\) ball. Shrinking a and h ensures (4), including its first moment. None of these choices depend on b.

Use the original head menu with tolerance \(\eta\) and the conditional menu with tolerance \(\rho_m=\eta\pi_m D_m^q\), now with all cuts at block boundaries. For the first error \(e=v_0-u\), (4) yields \(\mathbb E W_b(e)^2\le\eta\) since
\[
             \max(1,B_j^{q-2})\,|b_{jl}|/|\xi_{jl}|
                 =\max(1,B_j^{q-2}) B_j\le1.
\]
For the second error \(e=v-w_m\), condition on m, take expectation also over \(v_0\), and use \(\mathbb E|(w_m)_{jl}|\le 2|b_{jl}|/\pi_m\) by the first absolute moment in (4) and disjointness. This gives \(\mathbb E W_b(e)^2\le2\rho_m/\pi_m\le2\eta\).

The remaining parts of
\[
  v-v(t)b=(v-w_m)+(v_0-u)+(u-b)
          +\frac{v_0(t)}{U\pi_m} z_m -(v(t)-1)b
\]
are multiples of b blockwise. Apply (2) to those terms using the original block size bounds (B) and \(|v(t)-1|\le\|v-b\|\). Apply (3) to the first two terms. Dividing by \(v(t)\), and using the fact that the normalized difference annihilates t, gives exactly the scalar Taylor-error control (R) of the draft. The phase cancellation still follows from (A), and all tail estimates use only (Y) on coordinate sets of blocks. This proves (P). The reconstruction works verbatim because finite prefixes of the blocks are finite dimensional and the complement estimates for the dual q-sum remain true for projection onto whole blocks.

Thus the same exact isometric conclusion holds in this block class. This additional observation has only my internal proof check so far. I make no originality claim for it.
