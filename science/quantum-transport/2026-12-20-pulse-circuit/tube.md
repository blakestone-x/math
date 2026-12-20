# Robust pulse generation with four independent lead errors

Use the static [six-band path](../2026-12-20-oscillation/hopf.md) of the [large oscillation](../2026-12-20-contrast/strong.md). The only departures from the nominal model allowed here are the lead potentials and temperatures. They can vary independently, even as bounded measurable functions of time, subject at every time to
$$
    |\mu_L+11|,\ |\mu_R-11|\le10^{-4},\qquad
    |T_L-2|,\ |T_R-2|\le10^{-5}.
$$
Everything below concerns the instantaneous unit-density inventory law with one channel per terminal, a fixed reciprocal scatterer, and no feedback, readout loading or internal equilibration delay.

**Proposed computer-assisted theorem.** There is an explicit four-dimensional trapping region from which both lead currents keep pulsing. On **every turn** the ratio of the largest to smallest magnitude of each current exceeds **1,100**, using essential bounds in time. For fixed errors throughout a run, the region contains exactly one periodic orbit and it is orbitally exponentially attracting. Every return contracts by less than $5\times10^{-5}$ in the section norm of Section 5. In the case of time-dependent errors we claim sustained pulses with bounds on each turn, without requiring a periodic response.

The two probe states need not be mirror images. Their temperatures stay below both lead temperatures. The left current stays negative, while the right current remains positive. The device consumes electrical work.

## 1. Exact common and difference equations

Use the two inventory pairs of the [path calculation](../2026-12-20-oscillation/hopf.md). Set
$$
 p_A=(-\mu_A-2,(\mu_A^2+cT_A^2-4-c)/2),\quad
 p_B=(\mu_B-2,(\mu_B^2+cT_B^2-4-c)/2),\quad c=\pi^2/3,
$$
and write $p=(p_A+p_B)/2$, $u=(p_A-p_B)/2$. At a single pair $z=(X,Y)$ put
$$
 f_z(E)=F((2+X+E)/T),\quad
 T=\sqrt{1+(2Y-4X-X^2)/c},\quad F(w)=(1+e^w)^{-1}.
$$
Use $\epsilon=0.2$, $s=F(8)(1-F(8))$ and scaled time $\epsilon s$ times the original time. The symbol $\langle\cdot\rangle$ denotes averaging over $v\in[-1,1]$. Write $w_0=0.00917$, $w_2=0.00342$, $E_i=i+\epsilon w_i v/2$ for $i=0,2$ and $E_x=10+0.1v$. Define
$$
 \begin{aligned}
 b(z)&=s^{-1}\sum_{i=0,2}w_i
       \left\langle \binom{1}{-E_i}(f_z(E_i)-F((11+E_i)/2))\right\rangle,\\
 f(z)&=b(z)+\frac2s\left\langle\binom{f_z(E_x)+f_z(-E_x)-1}{0}\right\rangle,\\
 a(z)&=b(z)+\frac2s\left\langle\binom{0}{-E_x(f_z(E_x)-f_z(-E_x))}\right\rangle .
 \end{aligned}
$$
At all states the **exact** equations are
$$
  \dot p=\mathcal F=\tfrac12(f(p+u)+f(p-u))+b_+,\qquad
  \dot u=\mathcal A=\tfrac12(a(p+u)-a(p-u))+b_- .                   \tag{1}
$$
Here $b_\pm=(b_A\pm b_B)/2$ where $b_A,b_B$ denote the changes in $b$ due to each incident lead. For $B$ reflect energies and potentials including the right lead's potential. To see (1), at energy $E$ the internal outgoing occupation difference of $A$ is $f_{p_A}(E)+f_{p_B}(-E)-1$. Reflecting the energy in the second term makes the internal zeroth moments add and the first moments subtract. The internal contributions are identical for the two $X$ rates and opposite for the two $Y$ rates. This also identifies $J=Df$ and $A=Da$ with the two blocks of the [annulus proof](../2026-12-20-oscillation/annulus.md), now evaluated throughout a two-dimensional neighborhood.

Use $U=10^{-5}$, $R=(U,0.26U)$. Then $|b_A|,|b_B|,|b_\pm|\le R$ componentwise. Indeed at band $i=0,2$ write $h_i=\epsilon w_i/2$, $\alpha=10U$, $\beta=U$, $z_i=(11-\alpha+i-h_i)/(2+\beta)>0$. The absolute occupation error is at most
$$
       F(z_i)(1-F(z_i))
       \frac{\alpha+\beta(11+i+h_i)/2}{2-\beta}.
$$
This uses the monotonicity of $F(1-F)$ on the positive axis. Multiply by $w_i/s$ and by $1$ or $i+h_i$, and sum. The resulting bounds are strictly inside $R$, checked with the same interval arithmetic as for the contacts.

## 2. A trapping region specified by one turn

Use the closed periodic guide $P(\theta)$, scalar weight $G(\theta)$ and center $C=(0.886298,1.449995)$ of [the large orbit](../2026-12-20-contrast/strong.md). The common coordinate $p$ lies in the wider annulus
$$
 d=P-C,\qquad p=C+\lambda d,\quad \lambda=1+\rho G,\qquad
 |\rho|\le\delta=0.000148,\qquad 0\le\theta\le1 .
$$
Write $[x,y]=x_1y_2-x_2y_1$, $K=[d,P']$, with primes denoting phase derivatives. The checker still verifies $K>0$, $G>0$, $\lambda>0$, and a total turn of $d$ between $6.282568$ and $6.283803$. Therefore the phase is well defined modulo one. The three-dimensional starting section consists of $\theta=0$, all radii above, and
$$
                 |u_1|\le 5U,\qquad |u_2|\le16U .
$$
The box radii for $u$ vary linearly on each slice of the guide as specified below. At $\theta=1$ they are both strictly smaller than at the starting section. Their union over the turn, including the initial section, specifies the trapping region.

We use the interval arithmetic and cubic interpolation of the original proof. The input integers represent guide values and derivatives times $2^{50}$. Each of its 32,768 panels now has eight equal slices. The signed boundary determinants for $f(p)$ at $\rho=\pm\delta$ are evaluated on each panel by the 17-node scheme there. Here are the changes needed for the larger width. On $|z|\le16$ in the local affine panel coordinate, the same polynomial checks imply componentwise $|p_i-P_{0i}|<0.0066$, $|p'_i|<10$ on either boundary, with $P_0$ the guide start of that panel. For instance,
$$
   0.0039+\delta\cdot6(3+0.0039)<0.0066 .
$$
We have $T_0^2>0.21$ at that start and $|2+P_{01}|<3.1$. Thus
$$
 \left|T^2/T_0^2-1\right|\le
 \frac{0.0066(2+6.2+0.0066)}{0.21c}<0.079,\qquad
 |T_0/T-1|<0.043 .
$$
The logit imaginary parts are bounded by $(0.0066\cdot1.043+13.2\cdot0.043)/\sqrt{0.21}<\pi/2$. Therefore the bound $10^6$ on the boundary determinants, the interpolation error test and the real-band integral bounds in [the larger excursion proof](../2026-12-20-contrast/strong.md) still apply. Real-state temperature checks of $0.45<T<1.75$ include the entire enlarged slice boxes for both probes.

## 3. A local comparison on each slice

Let $N=8n$ where $n$ is the panel count. Write $r=(r_1,r_2)$ for the upper bounds on $|u|$ at slice entry, initially $(5U,16U)$. Evaluate the guide on the whole slice, introducing the box $|u|\le\widehat r=(41/40)r$, rounded up. Enclose every $p\pm u$ in a single rectangular box. Let $\boldsymbol J$ and $\boldsymbol A$ be interval matrices enclosing $J$ and $A$ throughout that box. Define the intervals
$$
   J_*= (\boldsymbol J-\boldsymbol J)/2,\qquad
   A_*= (\boldsymbol A-\boldsymbol A)/2.
$$
The subtraction here uses independent copies of the intervals. If $q$ is the midpoint guide value on the slice, the following enclosures hold:
$$
 \begin{aligned}
 f(p)&\in f(q)+\boldsymbol J(p-q),\\
 \mathcal F-f(p)&\in B=J_*[-\widehat r,\widehat r]+[-R,R],\\
 \mathcal A&\in\boldsymbol A[-\widehat r,\widehat r]+[-R,R].
 \end{aligned}                                                   \tag{2}
$$
For the second line integrate $\frac12(J(p+tu)-J(p-tu))u$ over $0\le t\le1$. In the last line $\mathcal A-b_-$ is an actual matrix in $\boldsymbol A$ times $u$, by integration along the segment from $p-u$ to $p+u$.

Let $D=[d,\mathcal F]$. The checker verifies $D>0$ and, on both boundaries, obtains
$$
   \sigma[p_\theta,\mathcal F]\ge
      \sigma[p_\theta,f(p)]-\sup|[p_\theta,B]|>0,\qquad \rho=\sigma\delta .
$$
These inequalities imply positive phase speed and strictly inward radial boundaries, since $[p_\theta,p_\rho]=-\lambda G K$. Put $h=\lambda K/(ND)$, the time derivative with respect to the local variable $s_0$ advancing from zero to one on this slice. This local variable is linear in phase. Let $\mathcal M$ be $\boldsymbol A$ with each off-diagonal interval replaced by $[0,\max|\boldsymbol A_{ij}|]$. For any positive linear upper-bound profile $r(s_0)$ inside $\widehat r$, it suffices for invariance of the transverse box to have, componentwise,
$$
       r'(s_0) > \sup h(R+\mathcal M r(s_0)).                  \tag{3}
$$
Indeed on each signed face the corresponding outward velocity obeys this bound, retaining the signed diagonal. Since each individual upper test is affine in $r(s_0)$ for fixed choices of the uncertain coefficients, tests at both endpoints suffice.

The verifier chooses the endpoint starting with $r+\sup h(R+\mathcal M r)$, rounded up with one extra integer unit. It raises coordinates as needed to satisfy the analogous endpoint test with the **same starting** $r$ and the new endpoint inside the parentheses. It checks termination, strict positivity and the cap $\widehat r$. Thus (3) holds on each slice and the box stays invariant. After one turn the upper bounds on $|u_1|,|u_2|$ are below $0.000044396,0.000134362$ respectively. They fit strictly inside the starting bounds, so the calculation repeats.

All boundary tests use a strict uniform margin on each compact slice. For measurable lead data one can apply the differential inequalities almost everywhere. Solutions in physical time exist uniquely by local Lipschitz dependence on the states with uniform bounds on compact positive-temperature sets. Time is a strictly increasing locally bi-Lipschitz function of phase until exit. A first exit through any face is impossible by integration of the strict inward inequality in a neighborhood of that face, also at corners. The finitely many slices and the reset can then be repeated without a finite accumulation of turns.

## 4. Detecting a pulse

The two currents have magnitudes given by $\epsilon s$ times the first component of $b(p\pm u)$ plus its corresponding lead perturbation, with the perturbation included before multiplication. The signed left current is the negative of this expression. To enclose its variation from the midpoint guide current, multiply $\epsilon s$ by the sum of
$$
 \frac{|A_1 P'|}{2N},\qquad \delta G|A_1 d|,\qquad
 |A_{11}|\widehat r_1+|A_{12}|\widehat r_2,\qquad U .
$$
Here $A_1$ denotes the first row of $\boldsymbol A$, equal before enclosure to the derivative of the first component of $b$. Take interval upper bounds throughout. Indeed split the displacement from $q$ into the motion along the guide to the given phase, radial motion and transverse displacement. The guide term follows by integrating its derivative for a phase length at most $1/(2N)$. The same calculation covers the right current with reversed sign.

Summation of $h$ bounds the time of each turn. For the remaining rows the intervals bound the essential infimum and supremum of each current magnitude, since each trajectory traverses every positive-length slice. All numbers are outward bounds in the original model units.

| Quantity on a full turn | Lower | Upper |
|---|---:|---:|
| Duration | 1,122,486.6 | 1,168,283.5 |
| Smallest magnitude in units of $10^{-6}$ | 0.7431 | 0.7563 |
| Largest magnitude in units of $10^{-6}$ | 833.2786 | 833.3497 |

The checker sums lower time bounds on consecutive slices for the two thresholds below. On each lead there is a single uninterrupted segment of scaled duration at least $0.175936$ with magnitude above $800\times10^{-6}$, and one of at least $29.214222$ with magnitude below $10^{-6}$. In particular each lasts over 2,000 original time units.

Therefore the [finite detector argument](../2026-12-20-contrast/readout.md) still gives a recorded ratio above **727**. Observe for a span of at least 2,340,000 original time units after entering the region. Let the measurement start times span that interval with gaps at most 1,000 units. Each reading may average with its own nonnegative normalized kernel supported in the next 1,000 units, plus arbitrary error of magnitude at most $10^{-7}$. The span includes a complete turn. At least one average is taken entirely in each guaranteed segment. Even after the errors all readings stay positive in the magnitude convention and the ratio exceeds $799.9/1.1$.

## 5. Constant errors and the return derivative

Now take any allowed lead errors constant in time. Use the section variables $(\rho,u_1,u_2)$ with norm
$$
          \|(r,x,y)\|=\max\{|r|,|x|,|y|/3\}.
$$
The phase-parameterized equations on each slice are
$$
   \frac{d\rho}{ds_0}=\frac{\lambda[\mathcal F,P']}{NGD}
                     -\frac{\rho G'}{NG},\qquad
   \frac{du}{ds_0}=h\mathcal A .
$$
For the exact section derivative write $J_m,J_s$ for the half sum and half difference of $J(p+u),J(p-u)$, and likewise $A_m,A_s$. They lie in $\boldsymbol J,J_*,\boldsymbol A,A_*$ respectively. The first row of the Jacobian in these equations has entries
$$
 \begin{aligned}
  L_{\rho\rho}&=\frac{[\mathcal F,P']}{ND}-\frac{G'}{NG}
       +h\frac{[J_m d,\mathcal F]}{D},\\
  L_{\rho i}&= h\frac{[J_s e_i,\mathcal F]}{GD}.
 \end{aligned}
$$
Indeed $[y,P']D-[\mathcal F,P'][d,y]=K[y,\mathcal F]$. The remaining two rows, grouped by columns, are
$$
 \begin{aligned}
  L_{u\rho}&=hG A_s d+hG\left(\frac1\lambda-\frac{[d,J_m d]}{D}\right)\mathcal A,\\
  L_{ui}&=h A_m e_i-h\frac{[d,J_s e_i]}D\mathcal A .
 \end{aligned}
$$
Here $i$ indexes the two $u$ coordinates with basis $e_i$.

Enclose these expressions using (2). For the variational system, bound coordinate magnitudes by a positive piecewise linear vector as in (3), now with the off-diagonal magnitudes of $L$, the signed diagonal, and no additive term. Start at $(1,1,3)$ and enforce the derivative bounds at both endpoints of every slice. This argument does not require the true derivative to have nonnegative off-diagonal elements. It bounds all solutions of the variational system with initial norm at most one. The respective endpoint bounds after a full turn are
$$
               10^{-9}(40376,43474,135631).
$$
Thus the return derivative has norm below $5\times10^{-5}$ on the entire convex starting box. The phases and all comparisons depend smoothly on the initial section variables on each slice, with the subdivision locations fixed in phase. The resulting return is a contraction into the starting box, proving the asserted attracting orbit and uniqueness there. Positive phase speed and bounded turn duration transfer the transverse exponential convergence to orbital attraction in physical time.

## Reproduce

Use the neighboring [guide generator](../2026-12-20-contrast/strong.py) with NumPy and SciPy. Its output is a proposal to the [integer verifier](tube.cpp). Keep assertions enabled and use a C++17 compiler with arithmetic right shift and signed 128-bit integers. From this directory run

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B ../2026-12-20-contrast/strong.py
g++ -std=c++17 -O3 -fsanitize=undefined -fno-sanitize-recover=all tube.cpp -o tube
./tube < strong.dat
~~~

Compare the [transcript](tube.txt). Read the labels for the period as the time of one turn for nonconstant errors. The generated guide is disposable. No error estimate for the numerical integrator is assumed. At different builds of the numerical libraries the guide and the resulting interval endpoints can vary.

This is a deterministic model calculation. Thermal or shot noise in the probes, filter fabrication errors and the startup basin outside the specified tube are additional uncertainties.
