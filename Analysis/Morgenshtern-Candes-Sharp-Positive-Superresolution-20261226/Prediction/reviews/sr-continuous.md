# Continuous locations via finite test spaces

26 December 2026. Independent construction for the Algorithms manuscript. The finite grid indexes the tests and observations while the source locations remain continuous. The reconstruction is a finite vector of predicted moments, equivalently a bandlimited complex density. It need not be sparse. No source total variation enters. The first construction has an additive tolerance at user-chosen precision, with operation bounds polynomial in its bit length. The last section removes this tolerance entirely for rational coefficient inputs by testing a recurrence candidate against the approximate prediction.

## Set-up

Use the circle support condition and notation of the Algorithms paper, initially with the true support partitioned into $r$ separated layers. Write $\rho=(1-\kappa^{-1})/8$, $T=f/r\ge2/\rho$, $J,b,M,d,m,\gamma,K,\lambda,\eta,C_*$ as there. Let $\mu$ be a finite complex measure of arbitrary amplitudes supported on the allowed sites. The input is the vector of Fourier coefficients through $f$, possibly with the triangular weighting, plus additive errors. Let $z(t)=\sum_{|j|\le f}u_j e(jt)$ be the error polynomial for the supplied coefficients before any inverse triangular preprocessing.

Given $H\ge f$ and $0<\epsilon\le1$, the construction returns Fourier coefficients of a complex density $\nu$ such that simultaneously for $f\le H'\le H$ and $1\le p\le\infty$,
\[
 \|K_{H'}*(\nu-\mu)\|_{L^p(\mathbb T)}
 \le C_\kappa^r(H'/f)^{2r-1+1/p'}\|z\|_{L^p(\mathbb T)}+\epsilon .
 \tag{1}
\]
For RMS prediction of all frequencies through $H$, run at maximum cutoff $2H$ and use the Fejér gain at least $1/2$ through $H$. Parseval and the normalizing ratio give the power $2r-1$ times the input RMS, plus an arbitrarily prescribed additive error. The same program works for every $p,H'$ within its range. The noise size and the number or locations of the sites are not inputs.

## Why sampling the tests works

Choose an integer $L\ge2H$ to be set below, and a synthetic grid of size
\[
             N=\left\lceil 100(r+1)(L+1)(1+T)^2\right\rceil .
\]
Write $\mathcal P_L$ for the trigonometric polynomials of degree at most $L$. Use exactly the grid difference matrix $D$ from the discrete paper. For every $g\in\mathcal P_L$, $0\le l<r$, and $w=w_a^{\pm1}$ or $w=1$, one has
\[
  (\gamma/T)^l\sup_{t} w(t)|g^{(l)}(t)|/l!
                 \le4\max_{x\in G_N}w(x)|(Dg)_{x,l}|.
 \tag{2}
\]
Indeed take a maximizing point $t$ and a closest grid sample $x$. For $h=g^{(l)}$ the exact identity
\[
 N^l\Delta^l g(x)
       =\int_{[0,1]^l}h\big(x+(u_1+\dots+u_l)/N\big)\,du
\]
includes order zero. Its difference from $h(t)$ is bounded by $2\pi L(l+1)\|h\|_\infty/N$ by Bernstein. The ratio $\max w/\min w\le(1+T)^2$ makes this error, multiplied by $w(t)$, at most half the maximum. The change of weight to $x$ costs at most two. This proves (2) at arbitrary real sites, not just intersections with the grid.

Apply the short-list interpolation proof in operators.tex with initial domain the true support itself, not the grid. The proof of weighted discrete division on a subset uses only distinct periodic lifted sites, their distances, the divided-difference identities, and deletion of the current layer. All these work on an arbitrary finite real support. For the initial test $g\in\mathcal P_L$, every divided difference over a short list in this support is bounded by $\sup |g^{(l)}|/l!$ on its real hull. The weight changes there by a factor at most two. Thus (2) bounds its initial scaled short-list seminorm by $8\max_{x,l}w(x)|(Dg)_{x,l}|$. The rest of the proof is unchanged. It gives a linear interpolation operator $I_0:\mathcal P_L\to\mathcal P_m$, agreeing with the test at all true sites, and
\[
 |I_0 g(x)|\le (C_*/2)^r
             \max_{t,l}|(Dg)_{t,l}|/w_x(t) .
\]
The extra factor four compared to the grid argument is absorbed in the same explicit constant because $8rK^{106r+10}\le(C_*/2)^r$. The analytic construction of $I_0$ is independent of the chosen weight and the operator is linear in $g$. Complex Hahn–Banach on the range of $D|_{\mathcal P_L}$ then gives the weighted row representation $I_0(g)|_{G_N}=UD(g|_{G_N})$ with $[U]_x\le C_*^r$. No interpolation values or derivatives are algorithm inputs.

## Synthetic observations and a finite LP

From the supplied low coefficients form the preprocessed polynomial $Y_{\rm pol}$ as in the paper, and let the synthetic data be masses $Y_x=Y_{\rm pol}(x)/N$ on $G_N$. Write $Y=Y_0+Z$. Against every polynomial of degree at most $d+m$ the grid vector $Y_0$ has the exact pairings of the original continuous measure, by orthogonality and the flat preprocessed subband. Also
\[
       \|Z\|_{\ell^p}\le C_\kappa N^{-1/p'}\|z\|_{L^p}.
 \tag{3}
\]
The preliminary inverse on the triangular subband has bounded integral kernel norm. To sample any degree-$f$ polynomial $v$, use $v=(2K_{2f-1}-K_{f-1})*v$. This reproducing kernel has integral norm at most three and translated absolute grid means at most three by positivity and orthogonality. Hölder or Jensen gives $(N^{-1}\sum|v(x)|^p)^{1/p}\le3\|v\|_p$ including the endpoint estimates. This proves (3).

In each block of the original program the output variable is now a linear functional $\nu^{(a)}$ on $\mathcal P_{L+d}$, recorded by its Fourier moments. Use the density with these moments when testing it. Impose exactly the original row conditions, objective and fit on $\mathcal P_m$. Restrict the factorization and range conditions to $h\in\mathcal P_L$, evaluated on the synthetic grid. Thus for $P\in\mathcal P_d$ impose
\[
   \langle Ph,\nu^{(a)}\rangle
           =\langle P I(h),Y\rangle+\langle P,R(h)\rangle,
     \qquad I(h)=UDh,\quad R(h)=WDh,\quad I(h)\in\mathcal P_m|_{G_N}.
\]
Use the Fourier basis of each test space. The first pairing uses the output moments and all other pairings use the synthetic grid. It would also work to return a complex grid vector with these same moments using the inverse DFT, since $N>2(L+d)$. There is no positivity constraint on this vector. The program's admissible tests are **not** all grid arrays.

The exact witness consists of the true moments through $L+d$, the above $U$, $v=-Z$ and $W=-\operatorname{diag}(Z)U$. Indeed $P I_0(h)$ has degree at most $d+m$ and agrees with $Ph$ at the true support. Thus every optimal block satisfies $F_a(\tau)\le C_\kappa^r F_a(|Z|)$ as before. The zero witness using noise $Y$ also gives $F_a(\tau)\le C_\kappa^r F_a(|Y|)$. These facts hold without a bound on amplitudes. The objective sublevel bounds all variables since every output frequency through $L+d$ is the sum of one index through $L$ and one through $d$.

## The data-only control that pays for truncation

An additional output norm constraint is unnecessary. Every optimal block satisfies
\[
 \max_{|j|\le L+d}|\widehat\nu^{(a)}(j)|
       \le C_\kappa^r (1+T)^2(1+L/f)^{r-1}\|Y\|_1 .
 \tag{4}
\]
Indeed the zero witness and $\max w_a\le(1+T)^2$ give $\sum_x\tau_x\le C_\kappa^r(1+T)^2\|Y\|_1$. For $h=e(jt)$, $|j|\le L$,
\[
   \|Dh\|_\infty\le\max_{l<r}(2\pi\gamma |j|/T)^l/l!
                 \le e^{2\pi\gamma r}\max(1,L/f)^{r-1}.
\]
Use this in the factorization with $P$ any Fourier monomial of degree at most $d$. This proves (4), even if the true high coefficients are arbitrarily large and the supplied data are zero.

For a normalized test $g$ of degree at most $H+2\lfloor T/4\rfloor\le2H$, use the true-support analytic division from operators.tex, now on the entire circle. Write $g=B+P h$ with $\sup |P|\le1$, $P|_{\operatorname{supp}\mu}=0$, $B\in\mathcal P_m$ and $P\in\mathcal P_d$. At $u=\max(f,\deg g)/f$ the quotient has supremum at most $C_\kappa^r u^r$ on the strip of half-width $\lambda/(uT)$. Let $h_L$ be its Fourier truncation through $L$. Shifting contours gives
\[
   \|h-h_L\|_\infty
         \le C_\kappa^r u^r(uT)\exp(-2\pi\lambda L/(uT)).
 \tag{5}
\]
Although $h$ need not be bandlimited, the error
\[
            E=g-B-P h_L
\]
is a polynomial of degree at most $L+d$, of supremum at most the right side of (5). Crucially $E=P(h-h_L)$ vanishes at every true site, so $\langle E,\mu\rangle=0$ **exactly**. There is no error multiplied by the unknown source mass. On the candidate side,
\[
    |\langle E,\nu^{(a)}\rangle|
       \le (2(L+d)+1)\|E\|_\infty
                   \max_{|j|\le L+d}|\widehat\nu^{(a)}(j)|.
\]
Estimate (4) controls this entirely by known parameters and data.

The row bounds for $h_L$ also follow without a new analytic argument. The original quotient satisfies $\max w_a|Dh|\le C_\kappa^r u^{2r-1}$ by the analytic Cauchy bound and the grid simplex formula. The additional term is bounded by $(1+T)^2(2N)^r\|h-h_L\|_\infty$ since $\|D\|_{\infty\to\infty}\le(2N)^r$. Taking $L$ as below makes this at most one. Consequently the proof of the block estimate with $h_L$ in place of $h$ gives
\[
        |\langle g,\nu^{(a)}-\mu\rangle|
            \le C_\kappa^r u^{2r-1} E(a) + e_0,
      \qquad E(a)=\sum_x (|Z_x|+\tau_x)/w_a(x)
 \tag{6}
\]
where $e_0$ can be made smaller than $\epsilon/N^4$ uniformly in the blocks by choosing $L$ polynomially large.

## Choosing the degrees and proving the error

Let $B_{\rm data}\ge1$ bound $\log_2(2+\sum_{|j|\le f}|y_j|_\Box)$ for the original coefficient data, so $\log(2+\|Y\|_1)=O_\kappa(1+B_{\rm data})$. Write $B_{\rm acc}=\lceil\log_2(2/\epsilon)\rceil$ and $A=2+H+r+B_{\rm data}+B_{\rm acc}$. One may use $L=\lceil C_\kappa A^4\rceil$ and the above $N$, with a sufficiently large fixed design constant. Indeed $L/(uT)\ge L/(2H)$ in (5). Every factor multiplying its exponential in the row-tail bound, the coefficient bound (4), the pairing error and $N^4/\epsilon$ has logarithm summing to $O_\kappa(r\log(N+2)+B_{\rm data}+B_{\rm acc})$. This is dominated by $\pi\lambda L/H$ for that choice. All implied constants can be overestimated from the analytic lemma. Alternatively choose a sufficiently large integer constant shift in $A$ depending only on $\kappa$, then $L=A^4$. The orders are not optimized.

Use the same nonnegative partition $\theta_a$ as in program.tex. Define the output density by summing $\theta_a\nu^{(a)}$ over the synthetic grid. For a test on a real cell of length $1/\lfloor T\rfloor$ use
\[
     g(t)=\int_{\text{cell }i}c(v) K_{H'}(v-t)\,dv,\qquad |c|\le1 .
\]
The proof of the weighted bound in proof.tex gives $\sup_t w_{a_i}(t)|g(t)|\le C$ by integrating the positive kernel and using its sine decay beyond distance $3/T$. A single output point uses $K_{H'}(v-t)$ and has weighted norm at most $C H'$. For each block the product $\theta_a g$ has degree at most $H'+2n\le 2H'$ and its weighted norm with $w_a$ is at most $C(T/N)/w_{a_i}(a)$ times the corresponding bound. Apply (6) after normalization and sum. Up to an absolute multiple of $e_0$ inside the parentheses, the two cell estimates are
\[
 \|A_{H'}(\nu-\mu)\|_{L^1(i)}
      \le C_\kappa^r (H'/f)^{2r-1} E_i^* + C e_0,\qquad
 \|A_{H'}(\nu-\mu)\|_{L^\infty(i)}
      \le H'\big(C_\kappa^r(H'/f)^{2r-1} E_i^* + C e_0\big),
\]
where $E_i^*=(T/N)\sum_a E(a)/w_{a_i}(a)$. Here $A_{H'}$ is continuous Fejér convolution. The summable weight convolution and cell estimate in proof.tex apply unchanged to the synthetic inputs, so
\[
    \|(E_i^*)_i\|_p\le C_\kappa^r (N/T)^{1/p'}\|Z\|_{\ell^p}
                    \le C_\kappa^r T^{-1/p'}\|z\|_{L^p}.
\]
Interpolating the two output bounds within each cell gives (1) after absorbing $r^{1/p'}$ into the base. The extra errors cost at most $C H T e_0\le\epsilon$, increasing the degree constant if needed. This produces a single output for all norms and requested resolutions.

For the unpartitioned arc condition use the $r$-fold lift of the continuous measure with equal shares as in the discrete proof. First flatten the original triangular subband. The lifted observation and error polynomials are obtained by composition with $t\mapsto rt$, preserve each $L^p$ norm, and give the required moment identities through the enlarged degree $d'+m'\le(1-\rho)rf$. Use new cutoff $rf$ and maximum target $r(H+1)-1$, then push the output down by $t\mapsto rt$. This is a contraction in each $L^p$ on densities. The pushed Fejér convolution at $r(H'+1)-1$ is exactly the ordinary convolution at $H'$ of the pushed measure by the Fourier multipliers. The resolution ratio changes by at most a factor two. The trivial singleton case uses the original program without a lift.

## Finite-bit implementation

For fixed rational $\kappa$, rational real and imaginary data and desired precision in bits, all computations above reduce to a polynomial-size rational LP plus elementary evaluations of roots of unity. A requested absolute-error tolerance makes the exact-input separation argument of precision.tex unnecessary. One explicit construction is as follows.

After any lift enlarge $A$ to include the working dimensions and input length. Put $S_0=N+A+C_\kappa$ with a sufficiently large fixed integer constant, $R_0=2^{S_0^6}$, $\xi=2^{-S_0^{12}}$. Bound every real coordinate including auxiliaries by $R_0$. Preserve all rational row inequalities and objectives. Express the range requirement as $(1-Q_m)UDh=0$ on the synthetic grid for each monomial $h=e_j$, $|j|\le L$. Use the same Fourier basis for the factorization, and the ordinary monomial fit for $|j|\le m$. The moment side of the factorization is a single output coordinate. Approximate all real coefficients of those equalities to $\xi^2$ and impose absolute tolerance $\xi$. All exact witnesses within the box remain feasible, and true equation residuals on accepted points are at most $2\xi$ per real coordinate by the bound on row lengths.

To see that suitable witnesses are within the box, in each block use the true signal if $F_a(|Z|)\le F_a(|Y|)$ and otherwise zero with noise $Y$. This retains both bounds on block cost. The chosen noise has total absolute mass at most $(1+T)^2\|Y\|_1$. Thus $[U]_x,[W]_x,v,\tau$ and all minimal absolute-value auxiliaries fit in the box, and (4) proves the same for the moment variables, without using any bound on the actual total variation. The rational rounded program still has independent blocks. Its output satisfies the same cost inequalities. For an accepted approximate solution the frequency estimate (4) acquires at most an additional $3\xi$ per coefficient, by its single monomial factorization equation. This is covered by replacing $\|Y\|_1$ by $1+\|Y\|_1$ in the pairing error bound for $E$.

For (6), the new scalar fit and factorization errors against $B,P,h_L$ are at most $C N^2\xi$ times $1+\|B\|_\infty+\|h_L\|_\infty$, by expansion in their respective Fourier bases. Each coefficient is bounded by the corresponding supremum. In pairing $P I(h_L)$ against $Y$, project $I(h_L)$ to degree $m$ first, at a cost at most $C N \xi\|h_L\|_\infty\|Y\|_1$ from the approximate range constraints. The projected test product now pairs with the noise only. Its pointwise weighted bound is unchanged up to a fixed factor since $C N\xi (1+T)^2\ll1$. Thus no tolerance is multiplied by an uncontrolled source measure. For every normalized test in (6), $\|B\|_\infty+\|h_L\|_\infty\le C_\kappa^r(2H)^{2r}$ after the tail estimate. The added errors therefore fall well below $\epsilon/N^4$ with the displayed choices. Reserve half the prescribed accuracy for these perturbations and final moment rounding.

The field constants before rounding consist of roots of unity and rational numbers with polynomial bit lengths. Each coefficient is a polynomial-size sum of products of bounded depth after expanding the finite differences. Elementary series with guard bits evaluate the needed roots to the stated precision. A polynomial-time rational LP solver returns a polynomial-bit optimum. Finally form the requested low output moments by summing the coefficient convolutions with $\theta_a$, and round to ensure total Fourier coefficient error at most the remaining budget. This controls the error in every Fejér output and every normalized Fourier RMS. The same argument works for algebraic input represented in the cyclotomic power basis used in the paper, changing only the guard-bit bookkeeping.

## Stronger rational-data result, no additive precision floor

For rational input coefficients one can remove the additive tolerance, including noisy data arbitrarily close to a limit of colliding sources. A naive exact branch testing only ordinary atomic representations would fail. A derivative of a point mass with moments proportional to the integer frequencies lies in the closure of two-point complex sources with unbounded weights. The correct exact branch uses confluent exponential sequences. I independently arrived at the monic annihilator projection and minimal recurrence approach before learning of the parallel construction. A way to bypass all exact root classification follows below.

### Extension of the analytic argument to multiplicities

Allow a complex distribution on the circle acting as
\[
        \Lambda(g)=\sum_x\sum_{j=0}^{m_x-1}c_{xj}g^{(j)}(x)
\]
where the arc count includes each site $m_x$ times. The lifting argument colors occurrences cyclically with coincident occurrences assigned to distinct layers. Under lifting apply the original functional to the average of the pulled-back test. Derivatives contribute the usual factors $r^{-j}$, and the Fourier identity is unchanged.

There is an especially short replacement of the initial discrete interpolation estimate. Use
\[
    D_j^c(h;w)=\max_{l\le j}(\gamma/T)^l
                      \sup_t w(t)|h^{(l)}(t)|/l! .
\]
For a separated layer $F$, smooth $h$ vanishing on $F$, and its scalar $q$ from operators.tex,
\[
        D_{j-1}^c(h/q;w)\le K^{90}D_j^c(h;w).
\]
At a point farther than $\eta/T$ from $F$ multiply by $1/q$. Otherwise about a nearest site $x$ write
\[
      \frac{h(t)}{q(t)}
        =\frac{T(t-x)}{q(t)}
                    \frac1T\int_0^1 h'(x+u(t-x))\,du.
\]
The analytic multipliers have the same Cauchy bounds as in operators.tex on disks of radius $\eta/(2T)$. In differentiating the integral $l$ times the factor $\int_0^1u^l du=1/(l+1)$ cancels the factorial ratio. Changing weight costs at most two, so the integral term costs at most $2/\gamma$ in scaled derivative norm. The normalized Leibniz rule has the same geometric sum as the discrete divided-difference product. This proves the estimate at the site as well by the integral formula.

Run the same continuous interpolation for each finite input test through $r$ layers, using $r-1$ divisions and a final value interpolation. Estimate (2) controls its initial norm, and the exact residual has the form
\[
        g-I_0 g=q_1\cdots q_{r-1}(h_{r-1}-B_r).
\]
At a site of multiplicity $m_x$ this expression vanishes to order at least $m_x$. Every earlier occurrence contributes its factor $q_i$ and a possible final occurrence contributes the last value zero. Restricted finite tests are entire and all quotient singularities are removable. Therefore $I_0$ interpolates all required jets simultaneously and $P I_0(h)$ agrees with $P h$ against $\Lambda$ for arbitrary polynomial $P$. This supplies the LP witness for generalized sources. In the high test division the annihilator $P=q_1\cdots q_r$ has a zero at each site of at least its multiplicity, so all previous assertions involving $\langle P h,\mu\rangle=0$ or $\langle E,\mu\rangle=0$ hold for $\Lambda$ too. Consequently the approximate LP is valid for multiplicities without modifying the algorithm.

There is also an exact deterministic difference estimate between two such generalized sources. Combine their colored layers with multiplicities into $2r$ layers, and apply the analytic value interpolation to the desired weighted high test through $2r-1$ divisions and a final interpolation. The resulting test polynomial has degree at most $2rM+b\le(1-\rho)f$, agrees to the required orders on both supports, and has weighted real norm at most $C_\kappa^r(H/f)^{2r-1}$ by the strip argument. Pairing it against the preprocessed low difference gives precisely the weighted estimate underlying (1), without any tolerance. Cell aggregation is the same, omitting the LP block merging. A shorter equivalent justification is to apply (1) to the *same* data as exact observations of one generalized source and noisy observations of the other. Let the requested precision tend to zero and use the triangle inequality. This uses no algorithmic identification of the source locations.

### Nearness forces an exact confluent recurrence

For explicit loose bounds let $P_0$ be an integer at least $f+B_{\rm in}+\operatorname{den}(\kappa)+30$ where $\kappa>1$ is fixed rational and $B_{\rm in}$ is the input bit length of rational real and imaginary coefficient parts. In this subsection let $U=P_0$ and put $\zeta_0=2^{-U^{20}}$. Denote the supplied moments after dividing by the nonzero observation gains by $s_0,\ldots,s_{2f}$ indexed starting at frequency $-f$. If the original coefficient errors have maximum at most $\zeta_0$ then the flattened moment errors are at most $(f+1)\zeta_0$.

For a true ordinary admissible measure with $k$ sites, $k\le f$ by the arc count. Let $A(X)=\prod_{i=1}^k(X-z_i)$, $z_i=e(-x_i)$, and
\[
     H_j=(s_{a+b})_{0\le a\le 2f-j,\ 0\le b\le j}.
\]
The coefficient vector of $A$ has $\ell^1$ norm at most $2^k$, leading coefficient one and constant coefficient of modulus one. Thus $\|H_k A\|_\infty\le2^k(f+1)\zeta_0$.

A common positive denominator clearing all matrix entries is at most $2^{3U^3}$ by multiplying the rational denominators after flattening. Every cleared entry is a Gaussian integer of modulus at most $2^{4U^3}$. All cleared minors have modulus at most $2^{U^5}$ by the determinant expansion, since their order is at most $2f+1$. Any nonsingular square submatrix of an original $H_j$ has inverse of maximum absolute row sum at most $2^{2U^5}$ by the adjugate estimate and the unit lower bound on nonzero Gaussian integer moduli.

Take a maximal nonsingular minor of $H_k$ and correct just its pivot columns of $A$ by solving against the residual on the pivot rows. This makes the corrected vector annihilate all rows by maximal rank, and costs at most $2^{3U^5}\zeta_0$ in each coefficient. A rank-zero matrix needs no correction. The leading coefficient stays nonzero, so normalize back to monic. This yields an exact degree-$k$ polynomial $A_*$ with $H_k A_*=0$, nonzero constant and
\[
           \|A_*-A\|_{\rm coeff,1}\le 2^{4U^5}\zeta_0.
\]
It is important to allow the leading coefficient to be corrected before renormalizing. A direct correction of only the lower coefficients would require first proving consistency of that restricted system. If $k=0$ the same conclusion forces the whole input sequence to vanish.

Extend the sequence to all integer indices by the recurrence $A_*$, possible in both directions because its outer coefficients are nonzero. Its annihilators form an ideal of $\mathbb C[X]$ and the monic generator $Q$ divides $A_*$. For any $j\le f$, every polynomial of degree at most $j$ in the kernel of $H_j$ annihilates this bilateral sequence. Indeed its action gives a sequence satisfying the recurrence $A_*$ with $2f-j+1\ge k+1$ consecutive zeros, hence vanishing everywhere. Conversely every annihilator belongs to the corresponding finite kernel. The first nontrivial finite kernel thus occurs in degree $\deg Q$, is one-dimensional, and has a unique monic vector with nonzero constant coefficient. This identifies $Q$ from the data alone. It is also the reason a polynomial determined by *any* least-degree nontrivial finite kernel works here, despite potential boundary defects in arbitrary finite sequences.

By Cramer's rule the coefficients of $Q$ have a common Gaussian integer denominator, and that denominator and the numerators have moduli at most $2^{U^5}$ by the same minor bounds. When $Q$ is constant the sequence is zero. Otherwise clear its denominator and multiply by the coefficientwise conjugate polynomial to get an integer polynomial of degree at most $2f$, height at most $2^{3U^5}$, with positive leading coefficient $D$. Every root $\xi$ of $Q$, and every conjugate of such a root, has modulus at most $2^{4U^5}$. Also $D\xi$ is an algebraic integer by the leading-coefficient scaling.

For any two roots of $Q$, possibly equal, and $\omega=1$ or $e(\kappa r/f)$ one obtains
\[
      \xi_i\overline{\xi_j}-\omega\ne0
       \quad\Longrightarrow\quad
        |\xi_i\overline{\xi_j}-\omega|\ge 2^{-U^{11}}.
 \tag{7}
\]
Indeed $D^2(\xi_i\overline{\xi_j}-\omega)$ is an algebraic integer in a field of degree at most $(2f)^2 f\,\operatorname{den}(\kappa)\le4U^4$. Every conjugate has modulus at most $2^{15U^5}$. The norm of a nonzero algebraic integer has modulus at least one, giving (7) after dividing by $D^2$. This uses only a pair of roots at a time, not a splitting field of possibly very large degree.

Set $h=2^{-U^{13}}$. On the boundary of the union of disks of radius $h$ around the true roots one has $|A(z)|\ge h^k$, while $|A_*(z)-A(z)|\le2^k 2^{4U^5}\zeta_0<h^k$. Thus each connected component of that union contains the same number of roots of both polynomials with multiplicities. This follows by the nonvanishing boundary homotopy $A+t(A_*-A)$, or by using a generic radius between $h$ and $2h$ to avoid tangencies. Each component has diameter at most $4kh$ using the larger radius. Match every occurrence of a root of $Q$ to a distinct true root in that component, possible because $Q$ divides $A_*$. Every matched distance is at most $4kh$. Applying (7) with $i=j$ and $\omega=1$ forces each root of $Q$ to have modulus exactly one.

The arc bound holds with the **original** rational $\kappa$, not only a weakened one. Reflection $x\mapsto -x$ preserves the maximum occupancy of half-open arcs since for a finite list an occupancy violation is equivalent to a set of $r+1$ occurrences with angular span strictly smaller than the arc length. If $d=\kappa r/f<1$ and the roots of $Q$ counted with multiplicity violate this condition, take the two end occurrences of a violating list in a real lift, of span $l<d$. Then $e(l)=\xi_i\overline{\xi_j}$ in the proper ordering. By (7), $2\pi(d-l)\ge2^{-U^{11}}$. On the unit circle the angular distance between a matched root and true root is at most one quarter the complex distance by the elementary sine bound. Therefore the matched distinct true occurrences still lie in a span less than $d$, a contradiction. This includes the case of identical end roots in a zero-length list. If $d\ge1$ the total multiplicity is at most $k\le r$. The use of (7) avoids any need to reduce the separation constant or enlarge the required cutoff near its allowed endpoint.

Finally the recurrence $Q$ on the bilateral sequence with unit-modulus roots gives a sum of terms $j^l \xi_i^j$ for $0\le l<m_i$ where $m_i$ is the multiplicity. This is exactly the moment sequence of a confluent distribution as above after restoring the index shift by $-f$. For a proof, each such term is annihilated by $(E-\xi_i)^{m_i}$ for the forward shift $E$. The resulting sequences are independent by applying the other relatively prime factors or by the confluent Vandermonde matrix. Their number is the dimension of solutions to the recurrence. Replacing the starting index by the actual frequency simply changes the polynomial coefficients. Hence the supplied data are exactly the observations of an admissible confluent distribution.

### An exact-noise-scale algorithm without root classification

Run the approximate moment predictor at maximum cutoff $2H$ with additive physical tolerance $e_*=\zeta_0/(100(2H+1))$, reserving part of it for rational rounding of the returned coefficients. Denote those predicted coefficients through $H$ by $v_j$. Compute the lowest-degree nontrivial Hankel kernel as above. If it is one-dimensional with nonzero outer coefficients, compute the monic recurrence and extrapolate the low sequence exactly through frequencies $-H,\ldots,H$ in both directions. Include the constant-polynomial zero-sequence case. Let $b_j$ denote this candidate. If there is no suitable recurrence, use the approximation $v_j$. Otherwise use $b_j$ if $\max_{|j|\le H}|b_j-v_j|_\Box\le 10e_*$, and use $v_j$ if this comparison fails. This procedure does not evaluate, isolate or classify any algebraic root.

If the true maximum coefficient error is at most $\zeta_0$, the preceding proof forces the recurrence to exist and to represent exact observations of an admissible confluent distribution. The approximate LP estimate applied with *that distribution* as truth and zero noise gives $\|K_{2H}*(v-\Lambda)\|_{L^1}\le e_*$, where $v$ here denotes the full LP estimate before restricting the returned coefficients. Thus through $H$ its coefficients differ from $b_j$ by at most $2e_*$ in ordinary modulus, up to the already budgeted rounding. The exact candidate is accepted. Its error relative to the actual truth satisfies the zero-additive-tolerance deterministic bound between generalized sources. This includes exact data with arbitrary cancellation.

If the true maximum coefficient error exceeds $\zeta_0$, then for every $p$ the physical error norm satisfies $\|z\|_{L^p}\ge\max|u_j|>\zeta_0$. The LP additive tolerance is absorbed. Even if a recurrence is accepted that is not a valid source, its returned coefficient changes contribute at most $10(2H+1)e_*<\zeta_0$ in supremum norm after any Fejér convolution through $H$. This is again absorbed into the same guarantee. The RMS conclusion follows by using this construction with target $2H$ or directly from the per-coefficient comparison and the factor $\sqrt{2f+1}$ in the input normalization.

For rational data all these steps have polynomial bit complexity in $H,f,r$ and the bit length. Hankel kernels and monic recurrences use rational real and imaginary linear algebra. Rational forward and backward recurrence evaluations have polynomial bit size through $H$. Clear the fixed denominators of both recurrence updates, then products of at most $O(H+f)$ companion matrices have denominator growth at most that many powers and numerator bit lengths growing by at most a polynomial per multiplication. The degree of the approximate LP uses $\log(1/e_*)=O(U^{20}+\log H)$. Its rational output comparison thus requires only polynomial bit lengths. The computed high-frequency vector may be complex and need not correspond to a sparse or positive measure. The performance statement concerns prediction of the Fourier coefficients and their smoothed outputs. There is no assertion of finite-bit recovery of arbitrary off-grid locations as exact real numbers.
