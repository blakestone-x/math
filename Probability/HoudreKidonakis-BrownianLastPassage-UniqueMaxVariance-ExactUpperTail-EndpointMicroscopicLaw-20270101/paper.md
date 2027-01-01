# Exact upper tail and endpoint localization for correlated Brownian last passage with a unique maximal variance

Blake Stone — January 1, 2027

## Abstract

The Brownian last-passage functional arising as the scaling limit of longest weakly increasing subsequences in Markov random words generally has correlated and unequal-variance Brownian inputs. Houdré and Kidonakis (2026) leave the identification of its nonisotropic law open. We determine its exact upper-tail equivalent whenever one coordinate has strictly greater variance than every other coordinate, allowing arbitrary positive-semidefinite covariance. The tail is that of the single maximal-variance Gaussian times an explicit finite constant, the product of the exponential moments of two independent infinite-horizon drifted Brownian last-passage functionals. We also identify the joint microscopic endpoint law conditional on a high exceedance: the two local path families become independent exponentially tilted drift-free Brownian difference families, and the excess converges to an independent exponential variable. Every exceedance-producing path spends all but a tight O(u^-2) time on the unique maximal-variance coordinate. For two-coordinate Brownian inputs and for three letters with the middle letter of uniquely largest variance, the tail constant is an elementary rational expression in the covariance. No claim of a full finite-level distribution, of a general Gaussian matrix representation, or of a theorem for tied maximal variances is made.

## 1. Statement and motivation

Let B=(B_1,...,B_m) be an m-dimensional centered Brownian motion, B(0)=0, with arbitrary real positive semidefinite covariance matrix Σ, so E B_i(s)B_l(t)=Σ_il min(s,t). Define

\[
 F_\Sigma=\sup_{0=t_0\le t_1\le\cdots\le t_m=1}
 \sum_{i=1}^{m}(B_i(t_i)-B_i(t_{i-1})).
\tag{1}
\]

The simplex is compact and Brownian paths are continuous, hence the supremum is a maximum. In the uniform stationary distribution case of the Markov random-word functional central limit theorem this is exactly the first-row Brownian functional. More generally one can apply the theorem to a block of tied stationary frequencies with induced covariance. We impose a condition on the covariance, not on the stationary frequencies.

The precise question motivating this result appears in C. Houdré and D. Kidonakis, *Markovian Random Words, a Gaussian Random Matrix Model and Beyond*, https://arxiv.org/pdf/2610.12950 , Remark 6.4 at printed pp. 33–34 of the current PDF: it asks to identify the law of the Brownian functional beyond the isotropic regime. Their Section 5 gives nonisotropic counterexamples to Gaussian matrix representations. The following theorem addresses the upper tail and its conditional mechanism, not the whole open problem.

Assume a unique index j satisfies
\[
 v=\Sigma_{jj}>0,\qquad \Sigma_{ii}<v \quad(i\ne j).
\tag{2}
\]
Set Γ=Σ/v, write c_i=1−Γ_ij for i≠j, and define the covariance matrix for Brownian differences
\[
 \Delta_{il}=\Gamma_{il}-\Gamma_{ij}-\Gamma_{jl}+1,\qquad i,l\ne j.
\tag{3}
\]
Positive semidefiniteness and strict maximality give |Γ_ij|≤√Γ_ii<1, so c_i>0. In addition
\[
 0<\Delta_{ii}=1+\Gamma_{ii}-2\Gamma_{ij}<2c_i,
 \qquad C_*=\max_{i\ne j}\Delta_{ii}/c_i<2.
\tag{4}
\]
Strict positivity follows because an identical coordinate would have equal variance; more directly if Δ_ii=0 the corresponding two Brownian coordinates agree almost surely.

Let D^- be a Brownian vector on [0,∞) indexed by i<j, with covariance given by the corresponding principal submatrix of Δ. Let D^+ be an independent Brownian vector indexed by i>j, with covariance the other principal submatrix. These are allowed to be degenerate. Define two infinite-horizon drifted last-passage quantities (an empty family has value zero):
\[
\begin{split}
 M_-&=\sup_{0=s_0\le\cdots\le s_{j-1}<\infty}
 \sum_{i=1}^{j-1}
 [D_i^-(s_i)-D_i^-(s_{i-1})-c_i(s_i-s_{i-1})],\\
 M_+&=\sup_{0=r_0\le\cdots\le r_{m-j}<\infty}
 \sum_{\ell=1}^{m-j}
 [D_{m-\ell+1}^+(r_\ell)-D_{m-\ell+1}^+(r_{\ell-1})
       -c_{m-\ell+1}(r_\ell-r_{\ell-1})],\\
 M&=M_-+M_+.
\end{split}
\tag{5}
\]
The order at the right endpoint is reversed, because the final row m runs first when time is measured backwards from 1. Both quantities are nonnegative by allowing zero durations.

Write Ψ(x)=P(N(0,1)>x). The main equivalent is
\[
 \boxed{\quad
 \mathbb P(F_\Sigma>u)
 \sim \Psi(u/\sqrt v)\,\mathbb E e^{M_-}\,\mathbb E e^{M_+}
 \quad(u\to\infty).
 \quad}
\tag{6}
\]
In particular, both constants are finite. In fact there exists q>1 (depending only on Γ) with E e^{qM}<∞.

We prove a joint conditional refinement. Put x=u/√v, normalize \(\bar B=B/\sqrt v\), and define X=\(\bar B_j(1)\). For a fixed T<∞ and all sufficiently large x, define paths for 0≤s≤T,
\[
\begin{split}
 U^-_{x,i}(s)
 &=x(\bar B_i-\bar B_j)(s/x^2)+c_i s X/x,\quad i<j,\\
 U^+_{x,i}(s)
 &=x[(\bar B_i-\bar B_j)(1)
       -(\bar B_i-\bar B_j)(1-s/x^2)]+c_i s X/x,\quad i>j.
\end{split}
\tag{7}
\]
These are centered Gaussian paths and independent of X; the correction is exactly removal of their linear regression on X. Unconditionally their finite-window laws tend to those of (D^-,D^+) in the uniform topology. Conditionally on F_Σ>u, however, their joint limiting law is tilted by density
\[
 \frac{e^M}{\mathbb E e^M}
\tag{8}
\]
relative to the complete infinite-horizon pair (D^-,D^+). This tilt factorizes into independent left and right tilts because M is a sum of independent quantities. In this joint limit let E be an independent exponential random variable of mean one, independent of the tilted paths. Then
\[
 \left(x(x-X),\quad x(F_\Sigma/\sqrt v-x)\right)
 \ \Longrightarrow\ (M-E,E)
 \qquad \text{under the condition }F_\Sigma>u,
\tag{9}
\]
jointly with the paths (7) on every fixed compact time window. The second coordinate is \(u(F_\Sigma-u)/v\). The first measures the deficit of the maximal-variance terminal Gaussian on the same scale.

Finally under the same conditioning all paths with energy greater than u in (1) have tight x² times their total duration off row j. Precisely, for every ε>0 there is R<∞ such that
\[
 \limsup_{u\to\infty}\mathbb P\left(
 \begin{array}{c}
 \text{some path in (1) has energy }>u,\\
 x^2\sum_{i\ne j}(t_i-t_{i-1})> R
 \end{array}
 \ \middle|\ F_\Sigma>u\right)<\varepsilon .
\tag{10}
\]
Thus (10) applies to every maximizing path on that event, without any requirement of uniqueness of maximizers.

If m=1 the theorem reduces to the elementary Gaussian tail and Gaussian excess law; all path families in (5),(7) are empty. We henceforth suppose m≥2 and prove the theorem under normalization v=1. The general formulas follow by division of B and u by √v.

## 2. Orthogonal Gaussian decomposition and two endpoint windows

For a deterministic path t in (1), let \(d_i=t_i-t_{i-1}\) and
\[
 a(t)=\sum_{i\ne j}c_i d_i,\qquad
 Y(t)=\sum_i(B_i(t_i)-B_i(t_{i-1})),\qquad X=B_j(1).
\]
Because the time intervals assigned to different rows are disjoint, the Gaussian process Y over the simplex satisfies
\[
 \operatorname{Var}Y(t)=\sum_i\Gamma_{ii}d_i,
 \qquad
 \operatorname{Cov}(Y(t),X)=\sum_i\Gamma_{ij}d_i=1-a(t).
\tag{11}
\]
Let
\[
 L(t)=Y(t)-X,\qquad Z(t)=L(t)+a(t)X.
\tag{12}
\]
Then Z is a continuous centered Gaussian process independent of X. This follows first for every finite collection of path parameters by zero covariance, then for the complete process by evaluation on a countable dense set. In particular nonlinear functions of Z, including its supremum, are independent of X. The energy decomposition is
\[
 Y(t)=(1-a(t))X+Z(t).
\tag{13}
\]
Again by disjoint intervals and (4),
\[
 \operatorname{Var}L(t)=\sum_{i\ne j}\Delta_{ii}d_i
 \le C_* a(t),\qquad
 \operatorname{Var} Z(t)=\operatorname{Var}L(t)-a(t)^2
 \le C_* a(t).
\tag{14}
\]

In the rest of this proof x=u (the normalized case). For s_i=x²d_i with i≠j, let A(\mathbf s)=∑_{i≠j}c_i s_i. The feasible values are s_i≥0 and ∑ s_i≤x²; row j occupies exactly the remaining time. All the non-j intervals on the left lie in [0,∑_{i<j}s_i/x²], and those on the right in [1−∑_{i>j}s_i/x²,1]. Conditional on X=x-z/x, (13) yields
\[
 x(F_\Sigma-x)=-z+S_x(z),\qquad
 S_x(z)=\sup_t [x Z(t)-(1-z/x^2)x^2a(t)].
\tag{15}
\]
The right-hand random variable S_x(z) in this equation is a function of the independent residual Gaussian process, evaluated with deterministic z. Its supremum over paths always includes the path using only j, with Z=a=0. Thus S_x(z)≥0.

For each finite R>0 restrict that supremum to x²a(t)≤R, and denote it by S_{x,R}(z). Then all s_i≤R/c_min, with c_min=min_{i≠j}c_i>0. For x sufficiently large the feasibility constraint ∑s_i≤x² is automatic on this compact set. In the rescaled intervals the uncorrected path differences on the two endpoints are Brownian vectors of exactly the limiting covariance Δ on each side and are independent of each other: before rescaling the underlying time intervals are disjoint, so the full vectors of Brownian increments are independent, regardless of the cross-side coordinate covariance. Reverse time in the final window gives Brownian increments with the same covariance, not their negatives. The regression-corrected versions (7) differ from these vectors by at most C_R |X|/x on that compact parameter set. Since X is standard normal, these differences vanish in probability in the uniform topology. Their distribution therefore converges to (D^-,D^+) as asserted, jointly on all fixed finite windows.

There is an exact expression of xZ(t) using increments from the paths (7), with s_i durations to the left ordered increasingly by i and right in reverse order. Indeed, summing the correction terms \(c_i s_i X/x\) gives x a(t) X, exactly the additive correction in (12). Conditional on X=x-z/x, their drift in (15) remains \(-(1-z/x²)c_i s_i\). For fixed z and R the latter coefficients converge uniformly to \(-c_i s_i\). By the continuity of the maximum of a continuous function over a fixed compact simplex, we obtain
\[
 S_{x,R}(z)\ \Longrightarrow\ M_R,
\tag{16}
\]
where M_R is the supremum of the sum of the two expressions in (5) under the joint weighted-duration constraint A(\mathbf s)≤R. This convergence holds jointly with the centered endpoint paths (7) on any fixed finite window. Here the evaluation map is continuous for the uniform path topology, since each expression involves only finitely many increments and linear drifts. As R increases the supremum increases, and \(M_R\uparrow M_-+M_+\) (possibly infinite at this stage), because the union exhausts all finite-duration vectors. The two independent unrestricted suprema add, even if their maximizing durations are not specified.

## 3. Uniform exponential overshoot bounds

We give a quantitative domination argument needed for the asymptotic tail, rather than using pointwise limiting Gaussian process convergence alone. We use the standard Borell–Tsirelson–Ibragimov–Sudakov inequality: for a centered separable Gaussian process W with bounded supremum in expectation and supremum variance ≤σ², one has P(sup W>E sup W+y)≤exp(−y²/(2σ²)) for y≥0. All processes used below are continuous on compact finite-dimensional parameter sets, or a restriction of such a process, with finite mean supremum explicitly bounded by Brownian maxima.

There exists a finite constant K depending only on Γ,m such that for all x≥1 and T≥1,
\[
 \mathbb E\sup_{t:\ x^2a(t)\le T} xZ(t)\le K\sqrt T .
\tag{17}
\]
To prove this, on this set all non-j intervals occur inside the two endpoint windows of length at most δ=min(1,T/(c_min x²)). Thus
\[
 |L(t)|\le 2\sum_{i\ne j}\sup_{0\le r\le\delta}|(B_i-B_j)(r)|
\]
with the right-endpoint terms interpreted as reversed increments anchored at time 1. Each Brownian maximum has expectation bounded by a constant times √δ, by the Brownian reflection principle (or the L² Doob bound). Multiplication by x gives at most \(K_1\sqrt T\). For the correction in (12), \(xa(t)|X|\le \min(T/x,c_{\max}x)|X|\), since a(t)≤c_max. This minimum is at most \(\sqrt{c_{\max}T}|X|\) by the geometric-mean inequality, giving (17) since E|X|<∞. This bound does not assume that L and X are independent; it is an unconditional bound on the residual process, which is itself independent of X. An analogous argument for the limiting two independent endpoint families, omitting the correction term, applies to the centered energy over A≤T.

Choose a number \(\gamma\in(0,1)\) so small that \(2(1-\gamma)>C_*\), possible by (4). For z≤γ x² one has \(1-z/x²\ge 1-\gamma\). For integer h≥0, consider paths with \(h\le x²a(t)<h+1\). The mean bound (17) above and the variance bound (14) give
\[
 \mathbb P\left(
   \sup_{t:\ h\le x²a(t)<h+1}
     [xZ(t)-(1-z/x²)x²a(t)]>z
 \right)
 \le
 \exp\left\{-\frac{[z+(1-\gamma)h-K\sqrt{h+1}]_+^2}
                 {2 C_*(h+1)}\right\}.
\tag{18}
\]
If a shell is empty its probability is zero. One can use the closed shell, which has compact parameter set, to avoid any measurability or separability issue. We used the larger set in (17) to bound its mean, and its variance bound (14) is uniform.

We show there are q>1, b>0 and L<∞ such that the right side of (18) is at most \(L e^{-q z-b h}\) for z≥0 and z≤γ x². Pick a' with \(C_*/2<a'<1-\gamma\). The inequality \(K\sqrt{h+1}\le(1-\gamma-a')h+K'\) holds for all h with a finite K'. Increasing K' if necessary gives
\[
 z+(1-\gamma)h-K\sqrt{h+1}\ge z-K'+a'(h+1).
\]
For z≥K' let w=z-K', t=h+1. Choose b>0 small enough that \(a'^2-2C_* b>0\) and
\[
 q=\frac{a'+\sqrt{a'^2-2C_*b}}{C_*}>1
\]
(which is possible because 2a'/C_*>1). Expanding the square and applying \(A^2+B^2\ge2AB\) yields
\[
 \frac{(w+a't)^2}{2 C_*t}
 =bt+\frac{w^2}{2C_*t}
       +\frac{a'^2-2C_*b}{2C_*}t+\frac{a'w}{C_*}
 \ge bt+q w .
\tag{19}
\]
For 0≤z<K' one obtains a bound \(L' e^{-b h}\), uniformly in z, by observing that the lower bound in the square is at least \(a't-K'\); for large t its square divided by 2C_*t dominates \(b t\), because b<a'^2/(2C_*). Increasing a constant covers the finitely many smaller h and the bounded z factor \(e^{-qz}\). This proves the assertion.

Summing over h proves the uniform estimate
\[
 \mathbb P(S_x(z)>z)\le L_1 e^{-qz},
 \qquad 0\le z\le\gamma x².
\tag{20}
\]
For every fixed real z, the norms of the analogous shell upper bound, with \(w=z-K'\) possibly fixed negative, also give a vanishing geometric tail for h large. Thus
\[
 \lim_{R\to\infty}\sup_{\substack{x\ge x_0(z)\\ x^2\ge R/c_{\max}}}
 \mathbb P\{\exists t:x²a(t)>R,\ 
        xZ(t)-(1-z/x²)x²a(t)>z\}=0 .
\tag{21}
\]
The auxiliary inequality x²≥R/c_max can be omitted: if it fails then x²a(t)≤x²c_max<R and the event is empty. One may replace the target z in (21) by any fixed number while keeping the drift parameter z fixed; the proof is identical with the constant \(K'\) adjusted to that target. In particular the difference between S_x(z) and its truncated maximum is zero unless some term with x²a(t)>R has value >0, because the all-j term is zero. Applying (21) with target zero proves that, for each fixed z,
\[
 S_x(z)\Longrightarrow M
\quad\text{jointly with the endpoint paths (7) on each finite window.}
\tag{22}
\]
Here the limiting M is finite almost surely: the same shell bound for the limiting energy using (17) without correction and Var≤C_*A proves \(P(M>y)\le L_1 e^{-qy}\) for y≥0, by taking drift coefficient 1, or by applying the bound to each M_R and monotone convergence. Hence M_R↑M almost surely with a finite value. This proves (22) from (16) by bounded-test-function approximation. It also proves \(E e^{q'M}<\infty\) for every \(1<q'<q\), by tail integration. Notice that strict maximality (4) is used exactly in choosing q>1; the proof does not handle tied maxima.

## 4. Excluding far-deficit values of the terminal Gaussian

The estimate (20) covers the crucial conditional range \(X=x-z/x\ge(1-\gamma)x\). We need to justify excluding its complement on the exponentially small tail scale of Ψ(x).

Let \(g=\min_{i\ne j}(1-\Gamma_{ii})>0\). For each fixed a_0>0, paths with a(t)>a_0 satisfy
\[
 \sum_{i\ne j}d_i\ge a_0/c_{\max},\qquad
 \operatorname{Var}Y(t)\le 1-g a_0/c_{\max}.
\tag{23}
\]
For a_0 sufficiently small this is a constant strictly between zero and one. The mean of the supremum of Y on the entire simplex is finite, as it is bounded by a finite sum of Brownian maxima. Borell's inequality on the compact set a(t)≥a_0 therefore gives
\[
 \mathbb P\{\exists t:a(t)>a_0,\ Y(t)>x\}
 \le \exp\{-x^2/[2(1-g a_0/c_{\max})]+O(x)\}
 =o(\Psi(x)).
\tag{24}
\]
The last equality follows from the elementary Mills asymptotic \(\Psi(x)\sim\phi(x)/x\), where \(\phi(x)=(2\pi)^{-1/2}e^{-x²/2}\).

For paths with a(t)≤a_0<1, if X≤(1−γ)x then by (13),
\[
 Y(t)\le(1-\gamma)x+Z(t).
\]
Indeed the multiplier 1−a is between zero and one; multiplying the upper bound \(X\le(1-\gamma)x\), a positive upper bound, proves the inequality also for negative X. By (14) such Z have variance at most C_*a_0 and finite mean supremum. Choose \(a_0>0\) small enough that \(C_*a_0<\gamma^2\), as well as the restrictions above. Borell's inequality then shows
\[
 \mathbb P\{X\le(1-\gamma)x,\ \exists t:a(t)\le a_0,\ Y(t)>x\}
 \le \mathbb P\{\sup_{a(t)\le a_0}Z(t)>\gamma x\}
 =o(\Psi(x)),
\tag{25}
\]
since the leading exponential rate on the right is \(-\gamma^2 x²/(2C_*a_0)<-x²/2\). Combining (24),(25) gives
\[
 \mathbb P(F_\Sigma>x,\ X\le(1-\gamma)x)=o(\Psi(x)).
\tag{26}
\]
This estimate is unconditional and does not rely on the residual integral domination for far values of z.

## 5. Exact Gaussian tail and joint conditional law

Conditioning on the standard normal variable X and making the change of variables \(X=x-z/x\), with Jacobian absolute value 1/x, gives the exact identity in the normalized model
\[
 \mathbb P(F_\Sigma>x)=\frac{\phi(x)}x
  \int_{\mathbb R} e^{z-z^2/(2x²)}
                      \mathbb P(S_x(z)>z)\,dz .
\tag{27}
\]
By (26), the portion z>γ x² contributes \(o(\Psi(x))\) before division by \(\phi(x)/x\), hence tends to zero in the integral. For z≤γ x² and z≥0, (20) bounds the integrand by \(L_1e^{-(q-1)z}\). For z<0 it is bounded by e^z. These are integrable, independent of x. At every continuity point z of the distribution of M, (22) gives convergence of the probability to P(M>z); there are at most countably many exceptions, enough for Lebesgue dominated convergence. Therefore
\[
 \lim_{x\to\infty}\frac{\mathbb P(F_\Sigma>x)}{\Psi(x)}
 =\int_{\mathbb R} e^z\mathbb P(M>z)\,dz
 =\mathbb E e^M<\infty .
\tag{28}
\]
The final equality uses Tonelli and \(\int_{-\infty}^M e^z\,dz=e^M\). Since M=M_-+M_+ and the two independent path families are used in (5), the constant factorizes. This proves (6).

For the joint conditional law, choose any bounded continuous test function H of the two paths on a fixed finite window, the deficit variable z, and the excess variable. By the exact decomposition (15) and independence of the centered paths from X, replace \(\mathbb P(S_x(z)>z)\) in (27) by
\[
 \mathbb E\bigl[
 H(U_x^-,U_x^+,z,S_x(z)-z)\,{\bf1}_{S_x(z)>z}
 \bigr].
\]
The integrable domination remains true after multiplication by \(\|H\|_\infty\); so does the negligible far-deficit contribution by (26). At every z with P(M=z)=0 the joint convergence (22) and the bounded-continuous-test theorem give the limiting corresponding expression with D^-,D^+,M-z. (The only potential discontinuity of the indicated integrand is its indicator threshold.) After dividing by the limit in (28), the expectation becomes
\[
 \frac{1}{\mathbb E e^M}
 \mathbb E\left[ \int_{-\infty}^M
    e^z H(D^-,D^+,z,M-z)\,dz\right].
\tag{29}
\]
Set e=M−z, so e≥0 and e^z dz becomes \(e^M e^{-e}\,de\) with the integration order reversed. This identifies the stated tilt (8) and an independent Exp(1) random variable E, with z=M−E and excess E. Since the test H and the finite window were arbitrary, (9) holds jointly with all the asserted finite-window path limits. The family of consistent limits over increasing windows is precisely the tilted infinite-horizon law (8), which is a probability measure since \(E e^M<∞\).

To prove localization (10), consider the analogous integral but with event that some t with x²a(t)>R has Y(t)>x. For fixed z, its conditional probability is bounded by the tail shell sum in (21), tending to zero uniformly for large x as R→∞. For 0≤z≤γx², bound it again by (20), and for z<0 by one; for z>γx² its contribution is bounded by (26). First restrict z to a finite interval [−A,A]: the shell estimates in (18) give convergence to zero uniformly on this interval as R increases, because all coefficients and additive constants can be bounded uniformly there (take x sufficiently large so z≤γx²). On its complement the integrable dominating tails can be made uniformly arbitrarily small by increasing A. Thus the limsup of the event probability divided by Ψ(x) tends to zero as R→∞. Divide by (28), whose constant is positive (at least one because M≥0). Finally \(a(t)\ge c_{\min}\sum_{i\ne j}d_i\), so the asserted localization follows with a rescaled R. All arguments concerned existence of a path in the high-probability set, not uniqueness of a selected path.

## 6. Explicit examples and interpretation

When one of the sides in (5) contains just one row i, its contribution is the supremum over s≥0 of a Brownian motion of variance rate Δ_ii with negative drift −c_i. By the classical one-dimensional Brownian hitting-time formula,
\[
 P(M_{\mathrm{single}}>y)=e^{-\kappa_i y}\quad(y\ge0),
 \qquad \kappa_i=2c_i/\Delta_{ii}>1.
\]
This formula follows, for example, by applying the exponential martingale \(\exp((2c_i/\Delta_{ii})(D_i(s)-c_i s))\) to the first hitting time of y or a lower cutoff, and then sending the lower cutoff to minus infinity; the negative drift ensures almost sure escape to minus infinity on the complement. Thus
\[
 \mathbb E e^{M_{\mathrm{single}}}
 =\frac{\kappa_i}{\kappa_i-1}
 =\frac{2(v-\Sigma_{ij})}{v-\Sigma_{ii}} .
\tag{30}
\]
The middle expression is in the normalization (3), and the last expression restores v. For m=2, the other side is empty, so (30) is the complete prefactor. For m=3 and j=2, each side contains one row and the complete constant is
\[
 \boxed{\quad \prod_{i\in\{1,3\}}
             \frac{2(v-\Sigma_{i2})}{v-\Sigma_{ii}} .\quad}
\tag{31}
\]
These formulas make clear that the maximal variance alone determines the large-deviation exponent but not the correct prefactor. They do not imply a product formula for a side with two or more correlated rows. The general constants in (6) are defined by precise finite-dimensional drifted Brownian last-passage laws and can be approximated by truncating the duration at R: the shell proof gives exponential tail in R for excursions above any fixed level and integrable exponential moments. No closed form of these constants is asserted in general.

For example, for independent Brownian coordinates with unequal variances and middle largest v, (31) becomes \(\frac{4v²}{(v-\Sigma_{11})(v-\Sigma_{33})}\). For a covariance of a uniform stationary three-state Markov random word, the covariance annihilates the all-ones vector; if the middle coordinate has largest variance this does not prevent (31) from applying, because our proof expressly permits singular covariance and uses only its strict maximal diagonal. Conversely, if all coordinate variances are equal, the full simplex contains maximal-variance paths and there may be additional polynomial factors in the tail; our theorem makes no assertion there.

The path-level conditioning identifies a microscopic random environment, rather than only a variance-scale upper bound. The nonmaximal rows occupy times of order x^-2 near the left and right ends, and their local energy fluctuations remain comparable to the Gaussian tail overshoot of order 1/x. Although these coordinates were correlated before conditioning, the two limiting endpoint windows become independent (first at the centered Gaussian level and then also under the factorized exponential tilt). This is a useful exact part of the nonisotropic law question.

## 7. Antecedents and scope

- C. Houdré, D. Kidonakis, *Markovian Random Words, a Gaussian Random Matrix Model and Beyond*, arXiv:2610.12950, https://arxiv.org/pdf/2610.12950 . Actual current PDF final Remark 6.4 (printed pp. 33–34) states the nonisotropic law question, and Section 5 discusses the failure of a universal Gaussian maximal-eigenvalue law. We address only the upper tail with strictly unique maximal variance and the corresponding conditional localization.
- Y. Baryshnikov, *GUEs and queues*, Probability Theory and Related Fields 119 (2001), 256–274; P. Glynn and W. Whitt, *Departures from many queues in series*, Annals of Applied Probability 1 (1991), 546–572; and N. O'Connell and M. Yor, *Brownian analogues of Burke's theorem*, Stochastic Processes and their Applications 96 (2001), 285–299. These are classical Brownian last-passage/queue representations and are not claimed as new.
- V. I. Piterbarg, *Asymptotic Methods in the Theory of Gaussian Processes and Fields*, Translations of Mathematical Monographs 148 (1996). Conditioning at a variance maximum, Gaussian localization, and tangent-process constants form a classical Gaussian-extreme methodology. Our proof is a direct specialization to the correlated Brownian last-passage simplex with its explicit drift/endpoint geometry and uniform shell bound; it does not rely on or claim a new general Gaussian extreme-value theorem.
- S. G. Kobelkov and V. I. Piterbarg, *On maximum of Gaussian random field having unique maximum point of its variance*, arXiv:1904.05563, https://arxiv.org/abs/1904.05563 . This is a direct general Gaussian-field predecessor of the variance-maximum strategy; our claim is the specific last-passage tangent factorization and joint endpoint excursion law, with an independent direct proof that covers degenerate covariance in this setting.
- R. J. Adler and J. E. Taylor, *Random Fields and Geometry*, Springer (2007), §2.1, standard Borell–TIS inequality used explicitly.

Current exact-source and targeted searches for correlated or unequal-variance Brownian last-passage exact tail and endpoint conditioning found the above Brownian queue and Gaussian-extreme antecedents, but no exact matching statement for this covariance-general, uniquely maximal-variance tail and its joint exponentially tilted endpoint law. The claim is not a first-ever use of Gaussian conditioning or Brownian queue supremum. Current scoping and independent cold proof review are required before release.
