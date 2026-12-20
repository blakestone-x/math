# A verified voltage-only write and erase cycle

The [pulse experiment](../2026-12-20-pulse/pulse.md) has a version with rigorous guarantees from startup through **arbitrarily many complete switches**. It uses a longer downward pulse than the numerical experiment. In the same phase-shifted two-resonance network, keep $\mu_H=0$, $T_H=2$ and $T_C=1$. The only control is $v=\mu_C$. The two probe densities are one and the flux prefactor is removed. Neither probe is clamped during operation.

| Phase | Bias | Duration | Guaranteed outcome |
|---|---:|---:|---|
| Initialize once | 13 | 30,000 or longer | Smaller current magnitude |
| Set | 15 | 16,000 | Return to 13 |
| Hold | 13 | 1,500,000 or longer | Larger current magnitude |
| Reset | 9 | 10,000 | Return to 13 |
| Hold | 13 | 100,000 or longer | Smaller current magnitude |

Start the probes at $(\mu_A,T_A,\mu_B,T_B)=(0,2,0,1)$. Applied bias steps leave these four variables continuous. After initialization repeat the last four rows as often as desired. Each hold after its indicated minimum time can be arbitrarily long. The hot particle current throughout the smaller-magnitude read region lies between $-0.05743$ and $-0.05741$. In the larger-magnitude read region it lies between $-0.25494$ and $-0.25491$.

The proof uses a posteriori bounds on differential equations in a deterministic model with ideal voltage steps. It does not predict physical seconds without the density and conductance normalization. Pulse duration tolerance, finite rise times, noise, leakage and dissipation in a controller are outside the certificate. The shorter controls and the numerical duration crossovers in [pulse.md](../2026-12-20-pulse/pulse.md) retain their separate numerical status.

## Replay

Run the following from this directory. The guide generator needs NumPy and SciPy. The independent C++17 verifier needs round-to-nearest binary arithmetic with at least 64 bits of significand for long double, as on the tested x86-64 GNU/Linux build. Keep assertions enabled and avoid fast math or contraction.

~~~sh
python3 -B ../2026-12-20-pulse/capture.py
OPENBLAS_NUM_THREADS=1 python3 -B guide.py
g++ -std=c++17 -O3 -ffp-contract=off tube.cpp -o tube
./tube < guide.txt
~~~

The [guide generator](guide.py) writes a local scratch file named guide.txt. It obtains sample points from a numerical Radau solve, integrates a degree-five interpolant of the sampled velocity on each piece, and proposes bases from numerical eigenvectors of the instantaneous Jacobian. These choices serve only to locate a path. The [verifier](tube.cpp) accepts no error estimates from this generator. It checks the entire differential inclusion used below, including all basis changes and mismatches between consecutive pieces. Guide data can vary between machines. The [sample replay](tube.txt) records counts and bounds from one successful run.

## Returning to invariant neighborhoods

Let $X=(\mu_A,T_A,\mu_B,T_B)$, and put
$$
 y(X)=\left(\frac{4-\mu_A}{T_A},\frac1{T_A},\frac{11-\mu_B}{T_B},\frac1{T_B}\right).
$$
Use the two exact centers $c$ and basis matrices $V$ of [capture.py](../2026-12-20-pulse/capture.py). At each reading the verifier tests containment in $\|V^{-1}(y-c)\|_\infty<r$ with the indicated radius.

| Reading | $r$ | Physical restart radius $b$ |
|---|---:|---:|
| Smaller magnitude | $2^{-32}$ | $2^{-27}$ |
| Larger magnitude | $2^{-30}$ | $2^{-22}$ |

These smaller cubes are invariant at 13 by the same [contraction bounds](../2026-12-20-pulse/capture.txt). The upper bounds on the center speeds, $43\times10^{-17}$ and $110\times10^{-17}$, are less than $r$ times the respective verified decay rates, $10^{-3}$ and $10^{-5}$. The derivative bounds on the larger cubes apply throughout these smaller ones. Each smaller cube contains its attracting equilibrium, for example by invariance and convergence.

The checker encloses the entire physical image of each smaller cube inside $\|X-X(c)\|_\infty<b$. It then starts the next pulse from that whole physical box. This is what permits an arbitrary additional hold and iteration by induction. The two current statements follow from the steady [current bounds](../2026-12-20-equal/binary.txt). Indeed the integrated absolute difference between two Fermi functions is at most $|\Delta\mu|+2\log(2)|\Delta T|$, by integrating the absolute parameter derivatives. Each of two probe states in a given restart box differs from its equilibrium by at most $2b$ per physical parameter. Each transmission is at most one, so the total hot current error is at most $4b(1+2\log 2)<10b$.

## Enclosing a moving path

On a piece of duration $h$, let $u=2(t-t_0)/h-1$. A guide consists of a vector polynomial $P(u)$ of degree six in physical variables and a constant invertible matrix $B$. The velocity $f(X)$ is the one in [pulse.md](../2026-12-20-pulse/pulse.md) for the bias on this piece. Use the maximum norm and its induced matrix norm. Set
$$
 Z(t)=B^{-1}(X(t)-P(u)),\qquad d(t)=\|Z(t)\|_\infty .
$$
For the preceding endpoint enclosure $X(t_0)\in a+B_0[-r_0,r_0]^4$, a valid initial bound is
$$
 A=\|B^{-1}(a-P(-1))\|_\infty+r_0\|B^{-1}B_0\|_\infty .
$$
A trial radius $R>A$ defines an ordinary interval box covering the path tube. In each coordinate it takes $P(0)$ plus or minus the sum of magnitudes of the nonconstant coefficients plus $R$ times the absolute row sum of $B$. The temperature lower bounds are positive. The checker bounds
$$
 e\ge\sup_{-1\le u\le1}\|B^{-1}(f(P(u))-2P'(u)/h)\|_\infty,\quad
 m\ge\sup_X\max_i\left(M_{ii}+\sum_{j\ne i}|M_{ij}|\right),
 \quad M=B^{-1}f'(X)B,
$$
the latter throughout the ordinary box. The signed-maximum-coordinate argument gives $D^+d\le m d+e$ up to any first exit. For $m h<1$ set $q=(A+he)/(1-mh)$. A valid end bound is
$$
 r=\begin{cases}
 q,&m\ge0,\\
 \min\{A+he,\max(q,e/(-m))\},&m<0.
 \end{cases}
$$
For $m\ge0$ this follows from $\exp(mh)\le1/(1-mh)$ and scalar comparison. For $m<0$ the same exponential bound applies to the positive excess over the fixed point $e/(-m)$, and dropping $md$ gives the other estimate. In both cases $\max(A,r)$ bounds the whole piece because the comparison solution is monotone. The verifier requires this maximum strictly below $R$, so no exit occurs. At the endpoint use $a=P(1)$, $B_0=B$ and $r_0=r$. The bias sequence and all five durations are checked independently of the guide, using exact dyadic time addition on a grid of $2^{-30}$.

## Bounding the continuous defect from 25 evaluations

Samples alone would leave an uncontrolled gap. The verifier uses analyticity on the disk $|u|\le8$ to control it. For each probe, let $m_0=\mu(0)-4$, $T_0=T(0)$ along the polynomial. The code checks $1/2\le T_0\le100$, $|m_0|\le100$, and $|m_0-c|\le20 T_0$ for $c=0,7$. The sum of absolute nonconstant coefficients weighted by $8^k$ is less than $T_0/16$ separately for $\mu$ and $T$. Thus both vary by less than $T_0/16$ on the disk. The exterior settings obey the same bounds.

Write $m=\mu-4$, $z=c-0.6i$ and $D=1/2+i(z-m)/(2\pi T)$. Each ratio $(z-m)/T$ differs from its value at zero by less than $(1+20+1.2)/15$. Consequently $\Re D>1/4$, $|D|<5$, and $T$ stays in the open right half-plane. The complexified velocity uses the ordinary analytic continuation of each real part, replacing $\Re g(u)$ by $(g(u)+\overline{g(\bar u)})/2$. Both terms satisfy the same bounds. The digamma recurrence, shifting by 16 as below, gives $|\psi(D)-\log 16|<100$. Indeed each of 16 reciprocal terms is at most 4, and the shifted logarithm and corrections together contribute less than 5. Also $|\log T|<7$.

For an explicit loose bound, $|m|<110$, $|T|<107$, $|T|>0.45$, and the filled-sea first moment $(m^2+\pi^2T^2/3)/2$ has magnitude below 26,000. The four background coefficients in each current row and all probability residues have magnitudes at most one by the explicit [network formulas](../2026-12-20-equal/binary.md). With two poles of magnitude below eight, the particle currents have magnitude below 2,300 and the first moments below 130,000 by the triangle inequality in the residue formulas. Substitution into the physical velocity bounds every component by $10^6$. Hence the tail beyond degree 24 of the Taylor series of $f(P(u))$ at zero is bounded for $|u|\le1$ by
$$
 10^6/(7\cdot8^{24})<10^{-15}.
$$
Subtracting $2P'(u)/h$ preserves this tail bound.

For a polynomial of degree at most 24 its supremum on $[-1,1]$ is at most six times the largest sampled magnitude at $\cos(k\pi/24)$ for $0\le k\le24$. To see this write $u=\cos\theta$ and use the even trigonometric interpolant on 48 equally spaced angles. The interpolation kernel before division by 48 is
$$
 1+2\sum_{k=1}^{23}\cos(k\theta)+\cos(24\theta)
 =\sin(24\theta)\cot(\theta/2).
$$
It reproduces each cosine through degree 24 by discrete orthogonality. At circular distance $d>0$ the kernel has absolute value at most $\min(48,2/d)$. Off the grid, each distance interval $[j\pi/24,(j+1)\pi/24)$ contains at most two nodes. The interpolation norm is thus at most $2+(2/\pi)\sum_{j=1}^{23}1/j<6$, with the grid case immediate. Apply this to the degree-24 Taylor polynomial of the defect. If $a$ bounds the untransformed defect at the 25 samples, a valid continuous bound is $e=\|B^{-1}\|_\infty(6a+7\cdot10^{-15})$.

## Interval arithmetic and special functions

The verifier evaluates the same fixed two-pole partial fractions and their first derivatives directly. In physical variables the sea-relative moments are $m$ and $(m^2+\pi^2T^2/3)/2$, and the pole transform, up to a common constant, is $\psi(D)-\log16+\log T$. All probability residues have zero row sums. The real and imaginary rectangles use outward enlargement of each binary basic operation by $(|x|+10^{-100})2^{-61}$ on a machine with unit roundoff at most $2^{-64}$. This includes slack for rounding the enlargement and its addition, with an absolute floor dominating subnormal errors. The constants enclosing $\pi$ and $\log 2$ can be checked by Machin's formula and the odd series for $2\operatorname{atanh}(1/3)$. The Chebyshev nodes use half-angle formulas, with square-root enclosures checked by squaring the endpoints.

For $\psi$ and $\psi'$ the [Euler–Maclaurin argument](../2026-12-19-nine-poles/residues.md) uses shift 16 and ten corrections. The respective errors are bounded by $530/(20\cdot16^{20})$ and $530/16^{21}$. The shifted logarithm uses the odd series for $2\operatorname{atanh}(D/(32+D))$, and positive real temperatures use powers-of-two reduction and the analogous series. Argument magnitudes are checked below $1/4$. The remainder after power 37 is less than $2(1/4)^{39}/(39(1-1/16))$. These errors fit within the displayed $10^{-21}$ pads in the verifier. Basis matrices need no accuracy guarantee since the checker encloses each inverse and evaluates its norm and transformed derivatives afresh.
