---
title: "Two simple poles or a single repeated location"
subtitle: "Low-degree reciprocal scattering above the direct heat-engine maximum"
date: "19 December 2026"
geometry: margin=0.86in
fontsize: 11pt
---

**Proposed computer-assisted results.** Two distinct simple poles suffice for over **1.07% net power gain** under a specified joint tolerance budget. The determinant pole count falls from six in the [earlier three-pole example](../2026-12-19-three-poles/paper.md) to four. With ideal scattering, a second design at **one pole location** gives over **1.60% gain** at determinant degree five by reusing a first-order scalar all-pass factor. Its matrix pole is of order five. We also give an obstruction for a single simple matrix pole for reflecting backgrounds and for a rank-one delay when the background separates leads from probes. Minimum degree with general backgrounds is open.

## 1. Comparison and operating points

Use $k_B=h=1$, unit-mode terminals in the order $H,A,B,C$, $T_H=2$, $T_C=1$, $\mu_H=0$, $\mu_C=v>0$. Let $x=E-2v$, $f_i=(1+e^{a_i+b_i x})^{-1}$, with $b_i=1/T_i$ and $a_i=b_i(2v-\mu_i)$. The lead states are $(v,1/2)$ and $(v,1)$. For reciprocal probabilities $t_{ij}$ and symmetric heat conductances $K_{ij}$ define
$$
 F_i=\sum_j\int_{\mathbb R}(1,x)^\top t_{ij}(f_i-f_j)\,dx
 +\left(0,\sum_j K_{ij}(T_i-T_j)\right)^\top .
$$
Require $F=(F_A,F_B)=0$. The probes thus exchange neither net particles nor net energy with the outside. The gross power and incoming hot heat are $P=vF_{H,0}$ and $Q=F_{H,1}+2P$, respectively.

The direct elastic engine has the same external mode counts and no probes. Its maximum power at fixed $v$ is $v\log(1+e^{-v})$, from full transmission above $E=2v$ and zero transmission below. The [matched-heat reference](../2026-12-19-matched-heat/matched.md) gives the bias-optimized $P_*=0.316346711370\ldots$ and associated $Q_*=1.520925068455\ldots$. The checker verifies $P_*<0.31634672$ and $Q_*>1.52092505$. We compare with $P_*$ at a heat **cap** $Q_*$. Internal resources differ.

Write $N$ for the number of distinct nominal pole locations, $m$ for the maximum pole order of a matrix entry and $D$ for the determinant pole count with multiplicities.

| Input | $N$ | $m$ | $D$ | $v$ | Power above | Heat below | Gain above |
|:--|--:|--:|--:|--:|--:|--:|--:|
| [pair](pair.json) | 2 | 1 | 4 | 1.467 | 0.31974 | 1.51845 | 1.07% |
| [five](five.json) | 1 | 5 | 5 | 1.31625 | 0.32142 | 1.51981 | 1.60% |
| [design](design.json) | 1 | 5 | 6 | 1.28082 | 0.31896 | 1.51981 | 0.82% |
| [extra](extra.json) | 1 | 6 | 6 | 1.27799 | 0.32570 | 1.51981 | 2.95% |

The first row uses net power and loaded heat under the errors in Section 2. The other three rows use ideal power and heat, with $K=0$. All have exact balanced states unique in their stated boxes, with probe temperatures strictly between one and two. No global uniqueness or manufacturing result is claimed.

## 2. Two simple poles with fabrication tolerances

In the variable $x$ set
$$
 A=4.249(x-1.767)(x-4.369),\qquad B=(x+5.733)(x+1.416).
$$
Choose the quadratic $D_s$ with positive leading coefficient and lower half-plane roots satisfying $D_s D_s^\#=A^2+B^2$, with $D_s^\#(x)=\overline{D_s(\bar x)}$. Use
$$
 J=\frac1{D_s}\begin{pmatrix} A&B\\ B&-A\end{pmatrix},
 \qquad S=\begin{pmatrix}0&J\\J^\top&0\end{pmatrix}.
$$
The matrix is symmetric and unitary on the real axis. Contractivity in the upper half-plane follows by the maximum principle applied between arbitrary unit vectors, since the limit at infinity is finite and unitary. The poles in $x$ lie within $10^{-9}$ of
$$
 4.45025962339-3.83411481402i,\qquad
 0.98851148489-0.87158925312i .
$$
The [checker](pair.py) applies the earlier rational Rouché test to the two disks for $B+iA$ and folds their centers into the lower half-plane. They remain disjoint. $A,B$ have no common root and $\det S=(D_s^\#/D_s)^2$, proving the counts.

The physical model and error proof are those of Sections 2–5 of the [three-pole paper](../2026-12-19-three-poles/paper.md) with the second gate an exact swap. Specifically $s=A^2/(A^2+B^2)$, $t_{HB}=t_{AC}=s$, $t_{HC}=t_{AB}=1-s$, and $t_{HA}=t_{BC}=0$. Each scalar branch $(B\pm iA)/D_s$ has one all-pass factor. Both branches can be implemented using fixed unitary mixers. The assumptions apply simultaneously.

* For each factor the center and half-width can independently shift by up to 1% of its nominal half-width. Offsets are fixed across energy. Each branch permits a static phase error up to 0.01 radians.
* Centered stationary phase noise has root mean square at most 0.01 radians per branch at each energy, with arbitrary correlation and reciprocity in each event. Currents use average probabilities. Add absolute error at most $10^{-5}$ per unordered pair probability, requiring elastic reciprocal unitary scattering or a stationary mixture. Spectra are independent of probe state.
* Independently $0\le K_{ij}\le0.05$ on $HB,AB,AC$ and zero elsewhere. Apply $P_{\rm net}=(1-\ell)P-C$ and $Q_{\rm total}=Q+L$, with $0\le\ell\le0.001$, $0\le C\le10^{-4}$ and $0\le L\le0.0004$, without changing the equilibrium.

The input gives the center and radii for $(-a_A,-b_A,-a_B,-b_B)$ and the six-by-four preconditioning matrix. The inherited proof has no minimum degree condition. It takes signed integrals before absolute values for the fixed offsets, encloses nonlinear terms on cells, and applies contraction to the four balances. The two adjusted output rows agree with physical outputs at a root. The replay uses 380 analytic panels, passes all four contraction tests and gives 32 positive pivots for the raw symmetric Jacobian test. The [output](pair.txt) also certifies net efficiency above 21.05%. The earlier three-pole row 0 gives over 5% gain under the same assumptions. The two-pole row reduces degree at the cost of a smaller guaranteed margin.

## 3. A scalar all-pass factor reused at a single location

The remaining designs have exact decimal data. For the top-level fields `a` and `b` write $a_p,b_p$. Form
$$
 z=\frac{x-a_p-i b_p}{x-a_p+i b_p},\qquad
 B_j=I+(z-1)\frac{u_j u_j^\dagger}{u_j^\dagger u_j}.
$$
Each entry of `vectors` lists the four real and then the four imaginary components of one $u_j$ as two arrays. Read the upper triangle of the Hermitian $W$ in row order from `matrix`, with one real number for each diagonal and a real and imaginary pair for each off-diagonal entry. Let $J_0$ be the reversal permutation. Set
$$
 U=(I+iW)(I-iW)^{-1}\frac{(1+i)I+(1-i)J_0}{2},
 \qquad R=B_k\cdots B_1 U,
$$
$$
 S=R\operatorname{diag}(zI_r,I_{4-r})R^\top .
$$
Use the ordinary transpose on return. Thus each stage is a constant unitary or a projection delay using the same scalar factor. The Cayley transform and reversal-root matrix are unitary. Each $B_j$ contracts for $|z|\le1$ and is unitary for $|z|=1$, and transposition preserves the operator norm. This proves upper half-plane passivity, reciprocity and real-axis unitarity. The probabilities are $t_{ij}=|S_{ij}|^2$.

The determinant is $(\det U)^2 z^{2k+r}$. Polynomial degree in $z$ is at most $m=2k+\mathbf1_{r>0}$. The checker verifies a nonzero coefficient at that degree by homogeneous evaluation at numerator one and denominator zero. Hence $m$ is the true maximum entry order. The poles in unshifted $E$ and the factor counts are

| Input | $k$ | $r$ | $E$ pole |
|:--|--:|--:|:--|
| five | 2 | 1 | $3.28940-2.63553i$ |
| design | 2 | 2 | $3.62946-2.59928i$ |
| extra | 3 | 0 | $3.59379-2.69173i$ |

These are repeated scalar factors. Location count alone does not measure the number of internal modes or the precision needed to align them. The tolerance guarantee in Section 2 applies only to the first row of the main table.

## 4. Rigorous proof for repeated locations

Use $y=(a_A,b_A,a_B,b_B)$, the positive-logit convention, with center $y_0$ from `center` and common radius $r_0=10^{-9}$. [certify.py](certify.py) uses Gaussian integers and rational bounds for each row separately.

### Accuracy of the center moments

The flow moments and all Jacobian entries at $y_0$ have integrands composed of probabilities, a Fermi difference or logistic density $g=f(1-f)$, and powers $x^j$ through $j=2$. We use the real trapezoidal sum of step $1/8$ over all grid points from $-96$ through $96$ inclusive, with full endpoint weights, and bound each resulting entry error by $\epsilon=10^{-12}$.

To see this, continue the probability analytically as
$S_{ij}(z)\overline{S_{ij}(1/\bar z)}$. In $|\Im x|\le1$ we have $1/3\le|z|\le3$ since $b_p>2$. The polynomial and its reversed conjugate have modulus at most one on the unit disk by the maximum principle. The product above is thus bounded by $3^6=729$. For $s=\Re x$, the logits have real coefficients $0<a<2$, $1/2\le b\le1$. Their imaginary parts have modulus at most one. The exponential has nonnegative real part, so $|f|,|1-f|\le1$. Bounding $f$ for $s\ge0$ and $1-f$ for $s\le0$ by the corresponding exponential gives
$$
 |f_i-f_j|\le16e^{-|s|/2},\qquad |g_i|\le8 e^{-|s|/2}.
$$
Each strip boundary integral of the absolute integrand is at most
$M=3\cdot729\cdot16\cdot52$, using $\int_{\mathbb R}(1+|s|)^2e^{-|s|/2}ds=52$. The infinite trapezoidal error is at most $2M/(e^{16\pi}-1)<4\cdot10^{-14}$. Indeed, in the Poisson summation formula shift the contour by one towards exponential decay for each nonzero Fourier frequency $16\pi n$ and sum the geometric bounds. The exponential decay justifies the shifts. On the real line use $t_{ij}\le1$. By monotonicity beyond 96, the omitted grid tails cost at most
$$
 2\cdot3\cdot16\left(2\cdot97^2+8\cdot97+16\right)e^{-48}<2\cdot10^{-14}.
$$
A rational lower sum verifies $e^{48}>10^{20}$ for both estimates.

At each node the matrix numerators and common denominator are exact Gaussian integers. Only the probability is floored to the grid of step $1/S_0$, $S_0=10^{30}$. For a real logit $d$, compute $\exp(-|d|/128)$ via the alternating Taylor polynomial through degree 33. The argument magnitude is at most one. Each successive term computed by multiplying the previous magnitude by $|d|/(128j)$ and flooring loses at most $j$ grid units by induction. The alternating tail is smaller than one grid unit since $34!>S_0$. Including floors the error is at most $1+\sum_{j=1}^{33}j=562$ units. Seven squarings with floors on $[0,1]$ cost at most $128\cdot562+127<10^5$ units in total. Applying $u/(1+u)$ or its complement and forming $g$ each adds at most one unit because the relevant maps are unit Lipschitz. Each product of a probability with a Fermi difference or density therefore costs less than $10^6$ units. The weighted sum costs less than $3\cdot193\cdot96^2\cdot10^6/S_0<10^{-15}$. This proves the stated error allowance.

### From approximate balances to an exact operating state

Throughout the box the second derivative of the Fermi function in its logit is bounded by $8e^{-|x|/2}$. A variation in one endpoint logit is at most $(1+|x|)r_0$. Using row probability sums at most one and both endpoints bounds
$$
 \|DF(y)-DF(y_0)\|_\infty
 \le 16 r_0\int_{\mathbb R}(1+|x|)^3 e^{-|x|/2}\,dx
 <10000 r_0
$$
in the induced maximum norm. The hot moments change by at most $8\cdot52r_0<1000r_0$ each. These bounds supply integrable majorants for differentiation.

Let $Y$ be the rational matrix `inverse`, and $\widehat F,\widehat J$ the computed center residuals and Jacobian. The checker forms
$$
 d=\|Y\widehat F\|_\infty+\|Y\|_\infty\epsilon,\qquad
 c=\|I-Y\widehat J\|_\infty+\|Y\|_\infty(4\epsilon+10000r_0).
$$
In every case $c<0.01$ and $d+cr_0<r_0$. Thus $y\mapsto y-YF(y)$ contracts the box into itself. Since $YDF$ is invertible, so is $Y$, and the fixed point is an exact root. The checker expands the two computed hot moments by $\epsilon+1000r_0$ each and verifies the power and heat bounds by rational comparisons.

As a separate conditioning check, every elimination pivot of $-(\widehat J+\widehat J^\top)/2-0.11I$ is positive. The perturbation in spectral norm is at most $4(\epsilon+10000r_0)<0.01$, so the negative symmetric Jacobian exceeds $0.10 I$ throughout the box. This sign is reversed from the earlier paper because we use positive logits here.

## 5. What a single simple matrix pole would require

An energy-independent reciprocal scattering law cannot deliver positive power. Constant transmissions give integrated charge differences $\mu_i-\mu_j$, so the probe balances imply $-P=\sum_{i<j}t_{ij}(\mu_i-\mu_j)^2\ge0$.

Suppose a rational reciprocal lossless four-port has only one simple matrix pole and is finite at infinity. Then it is $S_0+zS_1$ with the scalar $z$ above. Unitarity on the circle forces $S_0^\dagger S_1=S_0 S_1^\dagger=0$ and $S_0^\dagger S_0+S_1^\dagger S_1=I$. The two Gram matrices are complementary projections. The symmetric partial isometries have orthogonal ranges, so their Takagi factorizations give a single unitary $V$ with
$$
 S=V\operatorname{diag}(zI_r,I_{4-r})V^\top .
$$
The determinant degree is $r$. Replacing $S$ by $\overline{S_1}+z\overline{S_0}$ preserves every real-axis probability and exchanges $r$ with $4-r$. Consequently only ranks one and two need be studied.

There is a further obstruction at **any** rank if $S$ is diagonal at even one real energy or in the limit at infinity. Let $z_0$ be its value of $z$ there. For $i\ne j$ all amplitudes are then $(z-z_0)(S_1)_{ij}$. In particular all off-diagonal probabilities are constant nonnegative weights $w_{ij}$ times the same $g=|z-z_0|^2$. For a common reference Fermi function $f_0$ define $u_i=\int g(f_i-f_0)\,dx$. The particle balances impose the resistor network equations $\sum_j w_{ij}(u_i-u_j)=0$ at the probes. The hot current is $G(u_H-u_C)$ for effective conductance $0\le G\le\sum_j w_{Hj}$, taking $w_{ii}=0$. This follows by setting boundary potentials one and zero and applying the discrete maximum principle, with disconnected components contributing zero. Thus $0\le Gg\le1$ at each energy by row capacity. The current equals that of a direct elastic engine of transmission $Gg$, and $P\le P_*$. This covers a reflecting background and applies to any number of probes with zero net particle currents.

A stronger obstruction holds for **rank one** if the two leads as a group decouple from the probes at even one real energy or at infinity. The lead block may have arbitrary reflection and the probe block arbitrary mixing. Take that point as $z_0$. Write $S_1=u u^\top$ with $\|u\|=1$, $d_i=|u_i|^2$. For each probe $j$ at all energies,
$$
 t_{Hj}=g d_H d_j,\qquad t_{Cj}=g d_C d_j,\qquad g=|z-z_0|^2.
$$
If $d_H+d_C=0$ the leads never couple to the probes. Otherwise take the hot current with weight $d_C/(d_H+d_C)$ minus the cold current with weight $d_H/(d_H+d_C)$. Balance makes this combination equal to the hot current. All probe occupations cancel, leaving a direct transmission
$$
 t_{HC}+\frac{d_C}{d_H+d_C}\sum_{j\text{ probe}} t_{Hj}\ \in[0,1].
$$
Again $P\le P_*$. The rank reversal also covers rank three for four ports. In particular a single rank-one resonance placed on an otherwise ideal direct wire cannot outperform the direct optimum even if the probe block has arbitrary unitary background mixing. General backgrounds remain unresolved.

## 6. Independent replay and limits

The designs came from constrained floating-point searches over the bias, the probe state, and the gate parameters or unitary and projection parameters, followed by rounding and a new balance solve. These searches establish no optimum. The proofs use the archived decimal inputs.

The [numerical replay](numerical.py) separately constructs the complex matrices or scalar branch ratio and solves for chemical potentials and temperatures using unshifted energy moments on two composite Gauss grids. For the two-pole design it checks all 32 sign corners of the four pole offsets and relative phase, each with centered two-point noise and a $10^{-5}$ mixture of the $HA,BC$ swaps. Including the nominal case and all eight leak corners gives 264 cases on each grid. The maximum change over both grids in reported outputs and probe logits was below $10^{-9}$. The corner tests supplement the continuous error proof. Neither calculation includes arbitrary loss, inelastic scattering or state-dependent spectra. A physical heat engine would require verification of those assumptions and both probe balances.
