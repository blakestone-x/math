# Recovering a potential from the lowest eigenvalue alone as length varies

## 1. The inverse problem

**Proposed theorem.** Let $0\le V(x)\le B/x^2$ be measurable on $(0,R_*)$, where $R_*$ may be infinite. For $0<R<R_*$ write $\lambda(R)$ for the lowest eigenvalue of the Dirichlet form on $H_0^1(0,R)$,
$$
         \int_0^R (|u'|^2+V|u|^2)\,dx .
$$
Knowing this one eigenvalue at **every length** determines $V$ almost everywhere. No smoothness, monotonicity, or prescribed behavior at the singular endpoint is required within this bound. Section 5 gives a convergent reconstruction using the curve and its derivatives. Section 7 gives a sharp one-quarter stability exponent in a local integral norm for monotone potentials. In particular on the full half-line,
$$
      R^2\lambda(R)\equiv E
         \quad\Longleftrightarrow\quad V(x)=c/x^2
                \quad\text{almost everywhere}
$$
for corresponding constants $E,c$. Section 6 connects this rigidity to the inverse problem of inferring the marked family tail from the long-run speed of a branching walk.

**Prior work.** A closely related inverse problem uses the location of the first zero of the regular solution as a function of energy, the inverse of the curve here. [Lassaut, Larsen, Sofianos and Wallet, Theorems 1–2](https://arxiv.org/pdf/0710.3524#page=7) and [the related Theorem 2.2](https://arxiv.org/pdf/0809.2903#page=6) include hypotheses of local constancy of the potential near zero and integrability conditions in their radial setting. They also consider other nodal indices. The present proof concerns the ground curve and permits an unknown, oscillating inverse-square singularity in the total potential. We make no priority claim.

**Method.** Remove the lowest pole of the boundary logarithmic derivative. The negatives of the remaining positive-order Taylor coefficients are nonnegative. Their cumulative tails satisfy an evolution with a known forcing term and a contraction independent of the unknown potential. Starting at smaller and smaller lengths erases the dependence on initial data. The use of cumulative tails is essential to the proof of contraction below.

## 2. The boundary derivative and its poles

Write $t=\log R$, $V_t(x)=R^2 V(Rx)$ and $H_t=-\partial_x^2+V_t$ on the unit interval with zero boundary values. For complex $z$ off the spectrum solve
$$
     -u''+V_t u=z u,\qquad u(0)=0,\quad u(1)=1,\qquad m(t,z)=u'(1).
$$
The equation is weak in the interior, with $u\in H^1$. The form is well defined by $\int |u/x|^2\le4\int|u'|^2$ for $u(0)=0$ (integration by parts and Cauchy–Schwarz). Write $f=u_{t,0}$. It minimizes the energy with these traces, lies between zero and one by truncation, and
$$
      1\le m_0(t)=m(t,0)=\int_0^1 ((f')^2+V_t f^2)\,dx\le 1+B .
$$
Use $x$ as competitor. The boundary identity follows by testing against $f$ minus a smooth lift supported near 1, then integrating the lift by parts. Ordinary differential equation uniqueness away from zero gives $f>0$ in the interior.

The positive closed form and compact embedding give an orthonormal real eigenbasis $\phi_i$ with eigenvalues $\rho_i$ in increasing order. Simplicity follows from ordinary uniqueness at the regular endpoint 1. The first eigenfunction can be chosen strictly positive by minimization with absolute value and interior uniqueness. With $b_i=\langle f,\phi_i\rangle$,
$$
 u=f+z(H_t-z)^{-1}f,\qquad
 m(t,z)=m_0(t)-z\sum_{i\ge1}\frac{\rho_i b_i^2}{\rho_i-z}.             \tag{1}
$$
For the second identity test the weak equations for $u$ and $f$ against each other with a lift as above, giving $m-m_0=-z\int fu$. In particular the pole at $E(t)=\rho_1=R^2\lambda(R)$ has positive residue $E^2 b_1^2$.

We use the following uniform bounds in $t$, allowing constants to depend on $B$.
$$
        \pi^2\le E\le C,\qquad \rho_2-E\ge c>0,\qquad b_1\ge c>0.
$$
The first pair follows by comparison with zero potential and testing a smooth function supported inside the interval. For the gap, suppose the first two eigenvalues both tend to the same limit. The corresponding two normalized eigenfunctions have bounded $H_0^1$ norms, hence subsequences converge uniformly and weakly in $H_0^1$, preserving orthonormality. Extract a common weak-star subsequence of the potentials on each $[1/k,1]$ by the local uniform bound and a diagonal argument. Passing the equations against smooth compactly supported tests gives two independent solutions at the same energy vanishing at 1. Near 1 their second derivatives are bounded and uniqueness at the endpoint forces dependence. This is impossible. The same argument using the uniformly bounded $H^1$ norm of $f$ and the first eigenfunction gives two nonnegative, nonzero limiting functions, both strictly positive in the interior by uniqueness. Their integral product cannot vanish, proving the claim about $b_1$.

## 3. The moving pole

Here and below primes on time-dependent coefficients mean $t$ derivatives. The boundary derivative obeys
$$
       m_t+2z m_z=m-m^2+e^{2t}V(e^t)-z.                              \tag{2}
$$
Indeed at fixed physical energy $\mu=z/R^2$ a left solution $y$ is common to all nearby endpoints up to normalization. Differentiate $R y'(R)/y(R)$ at fixed $\mu$. To justify this even near a pole choose a smaller physical endpoint $r_0$ whose lowest eigenvalue is above all real energies in the local spectral neighborhood, and solve there with trace one. Formula (1) and the resolvent give analytic dependence on $\mu$ there. Extend the initial data at $r_0$ by the ordinary equation on compact intervals to its right. The integral equation gives analytic dependence by iteration and locally absolutely continuous data in the endpoint. Any left solution is proportional by uniqueness of the boundary problem at $r_0$.

The first eigenvalue varies continuously with the endpoint. Indeed the first eigenvalue on the unit interval is continuous under local weak-star convergence of potentials with the common bound $B/x^2$, by the compactness and positivity argument of Section 2. The limiting eigenfunction solves the weak equation on all $H_0^1$ by density and Hardy's inequality, and its positivity identifies the first eigenvalue. Dilations are continuous in local $L^1$. Near any fixed $t$, on a small fixed contour around $E(t)$ isolating just that pole, (2) can thus be integrated coefficientwise. The contour integrals of $m$ and $zm$ give the residue and its product with $E$. Both are locally absolutely continuous and the residue is positive. This also proves local absolute continuity of $E$ and, using the moving center, the Laurent coefficients. The same reasoning works about zero.

Write $m=A/(z-E)+B_1+O(z-E)$. Comparing the two negative powers in (2) gives
$$
        A=2E-E',\qquad A'=A(3-2B_1).
$$
Consequently
$$
 q=A/E=2-E'/E,\quad 0<c\le q\le C,\qquad
 2B_1-1=q-q'/q.
$$
The uniform bounds follow from $A=E^2b_1^2$. These formulas hold pointwise using continuous representatives, since the right sides of the differential equations for $E,A$ are continuous. In particular $E$ is twice continuously differentiable. The time variable
$$
          \tau=-\log\lambda(R)=2t-\log E(t)
$$
satisfies $d\tau/dt=q$, and tends to minus infinity as $R$ tends to zero.

Expand (1) about zero in powers of $z/E$:
$$
 m=m_0-\sum_{j\ge1}q(1+y_j)(z/E)^j,\qquad
  y_j=\frac{E}{q}\sum_{i\ge2} b_i^2(E/\rho_i)^{j-1}\ge0 .
$$
The removed first pole contributes $-qz/(E-z)$, whose constant Laurent coefficient at $E$ is $q$. Thus
$$
    S=\sum_{j\ge1} y_j,\qquad m_0=B_1-q+qS .                        \tag{3}
$$
The $y_j$ decay exponentially uniformly by Section 2 and $\sum b_i^2\le1$.

## 4. Contraction and uniqueness

Compare powers in (2). For $c_j=q(1+y_j)$ the coefficient equations are
$$
 c_j'=E\mathbf1_{\{j=1\}}-(2m_0-1+jq)c_j+\sum_{1\le i<j}c_i c_{j-i}.
$$
Use (3) and $2B_1-1=q-q'/q$. In the time $\tau$ this becomes
$$
 \frac{d y_j}{d\tau}=\frac{E}{q^2}\mathbf1_{\{j=1\}}-2\sum_{k\ge j}y_k
      -(2S+j-1)y_j+\sum_{1\le i<j}y_i y_{j-i}.                       \tag{4}
$$
These first derivatives are exponentially summable uniformly with all polynomial weights. The input $g(\tau)=E/q^2$ is known from the ground eigenvalue curve alone.

Compare two solutions $y,\tilde y$ in these coordinates. Define
$$
 d_j=y_j-\tilde y_j,\quad T_j=\sum_{k\ge j}d_k,\qquad
 a_j=y_j+\tilde y_j,\quad A_*=\sum_{j\ge1}a_j .
$$
Write $\Delta g=g-\tilde g$. The differences obey
$$
 \frac{d d_j}{d\tau}=\Delta g\mathbf1_{\{j=1\}}-2T_j-(j-1)d_j-A_* d_j-a_jT_1+\sum_{1\le i<j}a_i d_{j-i}.
$$
Sum from $j$ to infinity. The tail of the last convolution includes $T_1\sum_{i\ge j}a_i$, which cancels exactly. Also $\sum_{k\ge j}(k-1)d_k=(j-1)T_j+\sum_{k>j}T_k$. Thus
$$
 \frac{d T_j}{d\tau}=\Delta g\mathbf1_{\{j=1\}}-(j+1)T_j-3\sum_{k>j}T_k
                     -A_* T_j+\sum_{1\le i<j}a_i T_{j-i}.           \tag{5}
$$
Take the scalar product with $T$ in $\ell^2$. Each right shift has norm one and $a_i\ge0$, so the last two terms together contribute at most zero. The rest gives
$$
 \frac12\frac{d}{d\tau}\sum_j T_j^2
 \le \Delta g\, T_1-\sum_j(j-1/2)T_j^2-\tfrac32\left(\sum_j T_j\right)^2 .
$$
All sums and differentiations are justified by the exponential bounds and (4). Integrating the norm inequality and sending the initial time to minus infinity, using boundedness there, gives
$$
        \|T(\tau)\|_2\le\int_{-\infty}^{\tau}
                         e^{-(\tau-s)/2}|\Delta g(s)|\,ds .         \tag{6}
$$
At zero norm the inequality follows by regularizing with $\sqrt{\|T\|_2^2+\epsilon^2}$ and passing to the limit.

When the two ground curves agree, $T=0$. Then (3) determines $m_0$ identically, and (2) at $z=0$ recovers
$$
                 e^{2t}V(e^t)=m_0'(t)+m_0(t)^2-m_0(t)               \tag{7}
$$
almost everywhere. This proves uniqueness. If $E$ is constant on the entire line, $q=2$ and $B_1=3/2$. Every time translate has the same $g$, hence the same tails by (6), forcing constant $m_0$. Formula (7) gives the inverse-square characterization. The converse follows by dilation. The unit ground energy for $c/x^2$ increases by at least $c'-c$ when $c$ increases to $c'>c$, since $x^{-2}\ge1$.

## 5. A reconstruction from finite truncations

The following scheme proves convergence for exact smooth curve data and its derivatives. It gives no noise guarantee for differentiating experimental observations.

Write $Y_j=\sum_{k\ge j}y_k$ and project onto the first $n$ coordinates. In $\mathbb R^n$ use the vector field
$$
 {\cal F}_j(Y,s)=g(s)\mathbf1_{\{j=1\}}-(j+1)Y_j-3\sum_{k=j+1}^nY_k
       -Y_1Y_j+\sum_{i<j}(Y_i-Y_{i+1})Y_{j-i}.                     \tag{8}
$$
The true first $n$ tails satisfy this equation up to the omitted term $-3\sum_{k>n}Y_k$ in each component. Its Euclidean norm is $O(e^{-\kappa n})$ for some $\kappa>0$. This follows by summing (4) directly. In particular the truncated vector field uses the tail at $n$, aggregating all coefficients indexed by $n$ and above.

For a requested time $\tau$ start at zero at $\tau-n$ and take $n^7$ explicit Euler steps of size $h=n^{-6}$. After every step apply Euclidean nearest-point projection onto the closed convex set
$$
         Y_1\ge Y_2\ge\cdots\ge Y_n\ge0,\qquad \|Y\|_2\le n .
$$
This contains every true truncated vector for all sufficiently large $n$. For any two points in the set extend them by zeros beyond $n$. The differences of (8) obey the same spatial right side as (5), with $a_i$ the sum of their nonnegative consecutive drops. Hence the one-sided Lipschitz constant is at most $-1/2$. The ordinary Lipschitz constant is at most $C n^2$ by the triangle inequality applied to the finite matrix and products. One step contracts distances at fixed input by at most
$\sqrt{1-h+C^2n^4h^2}\le1-h/4$ for large $n$, since projection cannot increase distance.

The true truncated trajectory has uniformly bounded second time derivative in Euclidean norm. Indeed (3) and the gap bound give bounded $B_1$, so $g$ has bounded derivative in $\tau$. Differentiating (4) gives another uniformly exponentially summable family, using the first derivative estimate there. Each Euler step from a true point thus costs $O(h^2+h e^{-\kappa n})$ in error. Geometric summation proves a final error
$$
           O(e^{-n/4}+h+e^{-\kappa n}).
$$
Its first coordinate gives $S$ and therefore $m_0$ by (3). Running this for the three lengths with log coordinates $t,t\pm n^{-2}$ and taking a centered difference for $m_0'$ recovers (7) at every point of differentiability where (7) holds. The error bound for approximating the three values of $m_0$ is uniform in the requested time as long as these three lengths lie in the given range. Convergence of the difference quotient is pointwise.

## 6. Consequence for the branching velocity

This application uses the [bounded-displacement framework and comparison arguments](../v8/leading.md) with $\mathbb E J<\infty$. It is conditional on the integrated test-function upper argument and the weighted forest lower argument there. Write $D=\sigma^2/2>0$, $F(t)=Q(\log J>t)$, $L=\log N$ and
$$
              H_N=L^2\theta(v-v_N).
$$
We propose the following converse for **every finite value**. The sequence $H_N$ has a finite limit if and only if $t^2 F(t)$ has a finite limit. If the latter is $c$, the former is the principal Dirichlet energy of $-D\partial_x^2+c/x^2$ on $(0,1)$.

First, bounded $H_N$ forces bounded $t^2F(t)$ at infinity. Deleting all but the best $N$ children of each family leaves selection unchanged. Iterating the resulting mean exponential weight without selection gives $\theta(v-v_N)\ge(1-Ce^{-L})F(2L)$ by the last argument in [Section 1 of the leading-speed note](../v8/leading.md). Use $N=\lfloor e^{t/2}\rfloor$ and monotonicity. Thus for $L_i\to\infty$ one can extract a subsequence along which
$$
         L_i^2 F(L_i x)\longrightarrow G(x)
$$
at each continuity point, where $G$ is nonincreasing with $0\le G(x)\le C/x^2$. This follows by diagonal selection on positive rationals and monotonicity.

For clarity, the direct speed argument for these profiles is as follows. Take $L_i$ to be logs of integer capacities. The corresponding $H_N$ tend to the unit ground energy for $G$. For the lower bound on $H_N$ use the test in Section 1 of the leading-speed note. Replace the smooth potential there by a rightward average of $G(y+s)$ with a smooth probability density supported in $(\delta,2\delta)$, $\delta>0$. With its notation $y=(x+d)/(w+2d)$, the actual threshold $x+\delta L_i/2$ is below $L_i(y+s)$ for large $i$. Thus $L_i^2F(x+\delta L_i/2)$ dominates the smooth potential up to uniform $o(1)$, by monotonicity and local $L^1$ convergence under the average. This is all the upper speed proof needs. As $\delta$ decreases to zero the energies converge to the energy for $G$ by compactness, local convergence and the Hardy bound, exactly as in Section 2 above.

For the upper bound on $H_N$, use Sections 2–3 of that note with $\beta=1-2\eta$, $0<\eta<1/4$. At each parent independently draw a uniform $s\in[\eta/2,\eta]$ and erase the family when $\log J>x+s L_i$. This preserves the required pair cap. Averaging the marked deletion probability gives, uniformly for $0\le x\le \beta L_i$,
$$
 L_i^2\,\mathbb E_s F(x+s L_i)
   = \frac2\eta\int_{\eta/2}^{\eta} G(x/L_i+s)\,ds+o(1).
$$
This continuous averaged potential is bounded for fixed $\eta$. The normalized walk still differs from the original tilted walk by resampling on only a tight number of steps on diffusive intervals. Thus the same return-mass proof works with this averaged potential on $(0,\beta)$. Send $\eta$ to zero and test smooth functions supported inside $(0,1)$ to obtain the desired upper bound. These two averages handle atoms without requiring uniform convergence of the original tails.

If $H_N\to E_*$, apply the profile result to capacities $\lfloor e^{R L_i}\rfloor$ for every fixed $R>0$. Rounding does not affect limits at continuity points, by monotonicity. The new profile on $(0,1)$ is $R^2G(Rx)$. Therefore $-D\partial_x^2+G$ on $(0,R)$ has lowest eigenvalue $E_*/R^2$ at every length. Apply the rigidity theorem to $G/D$ to conclude $G(x)=c/x^2$ almost everywhere, hence at every positive $x$ by monotonicity. Its coefficient is uniquely fixed by $E_*$. Every extracted profile has this form, so evaluation at one gives the claimed full limit. For arbitrary real $L_i$ one may first round the capacities as above. The reverse implication is the direct profile result.

**A separate route with unbounded displacements.** Conditional on the [general spectral equivalent](spectral.md), the same converse holds under the assumptions there with $F(t)=Q(\log W>t)$ for the normalized total tilted mass $W$ defined there. Indeed the spectral energy on $(0,L)$ is at least $F(L)$ by monotonicity, so bounded $H_N$ forces $t^2F(t)$ bounded at infinity by rounding down the exponential capacity. Rescaling the spectral quotient to $(0,1)$ and using Section 2's continuity under local weak-star convergence of uniformly inverse-square bounded potentials gives the same profile result directly, including at every dilated length $R$. For bounded displacements $\log W$ and $\log J$ differ by a bounded amount, which leaves all finite limits of the scaled tails unchanged by monotonicity.

More generally, when $t^2 F(t)$ stays bounded, a whole subsequential curve of measured limiting values at all scaled log capacities $R L_i$ determines the entire limiting marked-tail profile at its continuity points. Divide that curve by $DR^2$ and use the inverse theorem with $V=G/D$. The input to this reconstruction is asymptotic data across a continuum of scale factors. Identical observations below any fixed capacity ceiling, as in the [finite coupling](../v8/indistinguishable.md), are compatible with this result.

## 7. Sharp stability on monotone profiles

There is another way to compare observations, directly in terms of the measured eigenvalues without differentiating their errors. Write $P(t)=e^{2t}V(e^t)$ and use subscripts 1 and 2 to distinguish potentials. Suppose $V_i$ are nonincreasing and satisfy the common inverse-square bound. For every $b<\log R_*$ put $\epsilon=\sup_{t\le b}|E_1(t)-E_2(t)|$. We propose
$$
       \int_{b-1}^b |P_1(t)-P_2(t)|\,dt\le C_B\epsilon^{1/4}.          \tag{9}
$$
For $B>0$ the exponent cannot be increased uniformly in this class. The norm on the right uses all smaller lengths.

**Uniform derivative bounds.** Denote differences by $\Delta$. By (1)–(4), $E,q,1/q,B_1,m_0$ are bounded uniformly. So are $m_0'$ by (2), $q'$ by Section 3, and $S'$ by (4). Consequently $B_1'=m_0'+q'(1-S)-qS'$ is bounded almost everywhere with $B_1$ locally absolutely continuous. The equations for $q$ and $E$ give uniform bounds on $q''$ and $E'''$ almost everywhere and Lipschitz continuity of $q'$ and $E''$. Assume $0<\epsilon\le1$, the other cases following by uniqueness and boundedness. Backward first and second differences at mesh $\epsilon^{1/3}$, using a three-point second-order approximation for the first derivative, give
$$
 \|\Delta E'\|_\infty\le C_B\epsilon^{2/3},\quad
 \|\Delta E''\|_\infty\le C_B\epsilon^{1/3},\quad
 \|\Delta q\|_\infty\le C_B\epsilon^{2/3},\quad
 \|\Delta q'\|_\infty\le C_B\epsilon^{1/3}
$$
on $t\le b$. Compare the tails at the same $t$ in place of the same $\tau$. In $t$ the vector field (8) is multiplied by $q$ with $g=E/q^2$. The difference has a contracting part with rate at least $q_1/2$ as in (5), plus the forcing $q_1\Delta g$ at the first coordinate and $\Delta q$ times the entire second field. The latter field is bounded in $\ell^2$ by the uniform exponential estimates. Integrating from minus infinity now gives $\|\Delta S\|_\infty\le C_B\epsilon^{2/3}$. Formula (3) gives $\|\Delta m_0\|_\infty\le C_B\epsilon^{1/3}$.

**Smoothing the inverse identity.** In distributions,
$$
 m_0=\tfrac12+q(S-\tfrac12)-\tfrac12(\log q)',\qquad
 \Delta\log q=-W\,(\Delta\log E)',\qquad
 W=\int_0^1[\xi q_1+(1-\xi)q_2]^{-1}\,d\xi.
$$
Here $W,W'$ are bounded uniformly. Convolve (7) at $t\le b$ with a smooth probability density supported inside $(0,h)$, obtained by dilation of one fixed density and using past values only. Derivatives of order $j$ of the density have $L^1$ norm $O(h^{-j})$. Denote smoothing by a subscript $h$. The first derivative of $\Delta[q(S-1/2)]$ costs $C_B\epsilon^{2/3}/h$. For the second derivative of $\Delta\log q$ integrate by parts against the product of $W$ with the twice differentiated density, costing $C_B\epsilon(h^{-3}+h^{-2})$. The undifferentiated terms in (7) cost $C_B\epsilon^{1/3}$. Thus
$$
 \|(\Delta P)_h\|_\infty
 \le C_B(\epsilon h^{-3}+\epsilon^{2/3}h^{-1}+\epsilon^{1/3})\quad(0<h\le1).
$$
On $[b-2,b]$ each $P$ has uniformly bounded total variation since $e^{-2t}P(t)$ is nonincreasing and $0\le P\le B$. The smoothing error in $L^1[b-1,b]$ is at most $C_B h$ by the translation estimate for bounded variation, or directly by integrating the variation measure over intervals of length $h$. Take $h=\epsilon^{1/4}$.

**Sharpness.** Set $b=0$, choose $0<c<B$ and a nonzero smooth nonnegative $\phi$ supported in a compact subinterval $[a,d]\subset(e^{-1},1)$. Compare $V_1=c/x^2$ with
$$
                    V_2=c/x^2+\gamma h\phi(x)\sin(x/h).
$$
For sufficiently small fixed $\gamma>0$ these satisfy the same bounds and monotonicity for $0<h<1$, since the derivative of the perturbation is uniformly $O(\gamma)$. The left side of (9) is bounded below by a positive constant times $h$ by integrating over whole periods on an interval where $\phi$ is bounded below.

For $R\le a$ the spectra agree. For $a\le R\le1$ let $u_i$ be the positive, $L^2$-normalized physical ground states. Their inner product stays bounded below uniformly for small $h$ by the spectral gap of the unperturbed operator and the $O(h)$ bound on the perturbation. Indeed the unperturbed form on $u_2$ exceeds the unperturbed minimum by at most twice this bound. Their $H^1$ norms are bounded uniformly by the energies. On $[a,R]$ the derivatives up to order three are bounded uniformly by the equations, bounded potentials and first derivatives there, and the $H^1$ bound (bound the first derivative using the longer interval $[a/2,R]$). The weak eigenvalue equations give
$$
 (\lambda_2(R)-\lambda_1(R))\int_0^R u_1u_2
      =\gamma h\int_a^R\phi(x)u_1(x)u_2(x)\sin(x/h)\,dx .
$$
The amplitude and its first derivative vanish at $R$ and all derivatives vanish at $a$. Three integrations by parts give $O(h^3)$ for the integral including the remaining boundary term. Hence $\epsilon=O(h^4)$, proving sharpness. The estimate concerns deterministic curves with a uniform input bound. Transferring it to finite populations would require a quantitative direct approximation.


## 8. Reproducible checks

[The diagnostic](inverse_check.py) verifies the passage from (4) to (5) and the scalar product inequality on 7,380 pairs of nonnegative integer sequences, retaining all degrees of their convolution. It separately integrates (8) with a fourth-order Runge–Kutta method and no projection, testing the equations rather than the guaranteed convergence algorithm. It uses $V(x)=c/x^2+a$ with $c=0,2$ and $a=0,4$. Then $E(t)=K+a e^{2t}$, where $K=\pi^2$ for $c=0$ and $K$ is the square of the first positive root of $\tan k=k$ for $c=2$. The latter follows from the [explicit ground state](../v8/leading.md). One has $B_1=3/2$ and $g(\tau)=K/[4(1-ae^\tau)^3]$. At $R=1$ the reference $m_0$ comes from the logarithmic derivative of $\sinh(\sqrt a\,x)$ for $c=0$ or $\cosh(\sqrt a\,x)-\sinh(\sqrt a\,x)/(\sqrt a\,x)$ for $c=2$, with the corresponding power laws at $a=0$. All four 20-coordinate approximations have absolute error below $10^{-6}$. These are finite diagnostics, with no implication of formal proof verification.
