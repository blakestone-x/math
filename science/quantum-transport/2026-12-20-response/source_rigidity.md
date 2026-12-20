# Periodic passivity fixes the full linearized source

## 1. From two moments to an entire frequency profile

Use the local kernel fluxes and independent source test of [the sign obstruction](source_obstruction.md), Sections 1–3. At zero potential and unit temperature let $q>0$ denote the tested ordinary frequency and $m,b$ the complex amplitudes of the potential and temperature drives. Allow a general first variation from frequency $y-q/2$ to frequency $y+q/2$,
$$
                     C_1(y)=m u_q(y)+b r_q(y),
$$
assuming just
$$
           \int_{\mathbb R}(1+|y|)(|u_q(y)|+|r_q(y)|)\,dy<\infty .
$$
Keep the hypotheses on first flux variations and period energy conservation. We first drop even the chemical phase assumption.

**Proposed theorem.** At each fixed $q$, the quadratic Clausius coefficient is nonnegative for all amplitudes and all passive rational scalar inner filters if and only if
$$
        u_q(y)\text{ is real and nonnegative},\qquad
        r_q(y)=y u_q(y)\quad\text{almost everywhere}.           \tag{1}
$$
With chemical phase covariance and exact Fermi equilibrium this forces
$$
               C_1(y)=(m+yb)
               \frac{F(y-q/2)-F(y+q/2)}q .                      \tag{2}
$$
Thus the full first variation at the tested frequency is uniquely that of the thermal clock.

Moreover, under a causal response assumption spelled out below, it is enough to impose the periodic tests on **any nonempty open interval** of ordinary frequencies. These can all be arbitrarily low. The probe characteristic matrix then coincides with that of the thermal clock throughout the open right half-plane, for every fixed coupled rational scatterer. In particular, a linearized growing mode at the common equilibrium is unavoidable for every finite positive density of a single floating probe. This version uses filters of unbounded finite order in the periodic tests.

These are implications for the stated model under externally imposed histories, with the filter allowed to vary across tests. No large excursion in state space, passivity claim for arbitrary microscopic baths, or assertion of nonlinear instability is needed.

## 2. Building phase tests from passive poles

For a scalar inner function $S$ write $U_q(y)=S(y+q/2)\overline{S(y-q/2)}$. We show that $U_q$ can approximate $e^{ia\chi(y)}$ for every real smooth compactly supported $\chi$ and real $a$. We use successive limits locally uniform on the real line. All multipliers have modulus one, so these limits preserve inequalities tested against integrable complex functions.

Fix $h>0$ and put $f(x)=(x-i h)/(x+i h)$. Use products of the factors
$$
                     S_k(E)=f(E-x-q/2-k q)
$$
for any chosen $x\in\mathbb R$. Each contributes
$$
           \frac{f(y-x-k q)}{f(y-x-(k+1)q)}
$$
to $U_q(y)$. The product over $0\le k<L$ telescopes to $f(y-x)/f(y-x-Lq)$ and tends to $f(y-x)$ as $L\to\infty$. The product over $-L\le k<0$ tends to $1/f(y-x)$.

Finite products are allowed, since scalar rational inner functions multiply. Thus for any real $b$ we obtain
$$
     \left(\frac{f(y-x+b/M)}{f(y-x)}\right)^M
             \ \longrightarrow\ e^{i b P_h(y-x)},\qquad
                       P_h(u)=\frac{2h}{u^2+h^2} .
$$
Here $P_h$ is the derivative of the continuous phase of $f$. Again by products we can exponentiate arbitrary real linear combinations of translates of $P_h$. Approximate the convolution $a\chi*P_h/(2\pi)$ by Riemann sums at fixed $h$, then let $h$ decrease to zero. Since $P_h/(2\pi)$ is an approximate identity, this gives the desired multiplier.

## 3. Pointwise identification

For fixed complex amplitudes let $B(y)=(\bar m+y\bar b)(m u_q(y)+b r_q(y))$. The sign test, by Equation (4) of [the sign obstruction](source_obstruction.md), is $\Re\int(1-U_q)B\ge0$. Therefore
$$
          H(a)=\Re\int(1-e^{ia\chi(y)})B(y)\,dy\ge0
$$
for every real $a$ and every test function $\chi$ as above.

Since $H(0)=0$, differentiation gives
$$
        \int\chi\,\Im B=0,\qquad
        \int\chi^2\,\Re B\ge0 .
$$
The first implies $\Im B=0$ almost everywhere. The second implies $\Re B\ge0$ almost everywhere, for instance by using translated and rescaled squares of one nonzero test function to form an approximate identity. Taking $(m,b)=(1,0)$ gives $u_q\ge0$ real. Taking $(0,1)$ makes $y r_q$ real, so $r_q$ is real almost everywhere. Finally $(1,i)$ gives $r_q-yu_q=0$ by the imaginary identity. Conversely (1) makes $B=|m+yb|^2 u_q\ge0$, proving the required sign since $\Re U_q\le1$.

Under chemical phase covariance the known expression for $u_q$ gives (2) immediately. The proof works unchanged for any common static occupation with sufficient integrability of its divided differences.

## 4. A low-frequency interval is enough

Use chemical phase covariance with exact Fermi equilibrium. Consider one floating probe at this equilibrium, coupled to any number of identical fixed leads by a fixed rational inner scattering matrix. The leads and probe are independent sources, with no input cross covariances. Assume the periodic scalar sign test on an open interval $I\subset(0,\infty)$. For the coupled device assume that flux first variations are obtained by the indicated kernel rule on those harmonics. In addition assume its linearized probe flux response is a time-invariant causal convolution acting on exponentials $e^{st}$ by a matrix $J(s)$ analytic when $\Re s>0$ and continuous up to $s=-2\pi i q$ for $q\in I$. This holds, for example, for finite sums of derivatives of finite measures on nonnegative delays.

For $q\in I$ formula (2) determines $J(-2\pi i q)$ completely. In fact the flux harmonic is
$$
       \int (1,y)
        \big[1-S_{ii}(y+q/2)\overline{S_{ii}(y-q/2)}\big]
                          C_1(y)\,dy ,
$$
where $i$ is the probe channel. Only its own source changes. Thus $J$ has the same boundary values on that interval as the corresponding thermal clock with exact Fermi profile.

The latter response is analytic on the right half-plane and continuous at these boundary points. To check this directly use the single and double convolutions of Section 6 of [the thermal clock](thermal_clock.md). In the opposite time order conjugate the coefficients at $\bar s$ to define the analytic continuation. On compact subsets of $\Re s\ge0$ the singularities of the temperature kernel cancel uniformly at zero lag. The remaining integrands are dominated using $|e^{-sr}|\le1$, exponential impulse decay and the differentiated convolution identities there. The direct terms are polynomial in $s$.

Apply Schwarz reflection locally to each entry of the difference, whose continuous boundary values are zero. The identity theorem gives equality everywhere in $\Re s>0$. Hence the growing mode in Section 6 there holds for every coupled one-probe device considered here, assuming positive transmission on a set of positive measure. The [passive storage obstruction](passive.md) also transfers directly. With several probes at the common state, under the same assumptions on every varied source and measured response, each matrix block is likewise fixed. Thus the [high-density modes](multigrowth.md) transfer as well.

Even with the more restricted delay and single-pole tests of [the sign obstruction](source_obstruction.md), the two forced incident moments on any open interval suffice for the same reflection argument **on a swap**, under the fourth-moment condition there. This gives the low-frequency version of its growing-mode conclusion without our full phase construction.

This continuation uses exact data on a continuum of frequencies. No robustness to measurement error or approximate passivity is asserted. The result concerns linearized feedback under these source, scattering and current prescriptions.

This is an AI-assisted mathematical derivation for independent review.
