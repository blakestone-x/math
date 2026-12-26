# Independent review of the variation theorem with small mass near zero

26 December 2026

I checked Multiplier/line-general.tex against the preceding proof of variation and the complex escape criterion. The argument passes under the stated assumptions. It uses the near-zero hypothesis only to orient the first singular hit. In particular no decay of the Fourier transform at every frequency is required, and a singular continuous probability law is allowed.

## Orientation, inversion and the support bound

The implication from \(\mathbb E(1/Z)<\infty\) holds since \(ye^{-yZ}\to0\) pointwise and \(ye^{-yZ}\le1/Z\). A first zero of \(u_j\) at a regular argument is already ruled out by the strict trap. At the remaining first hit of \(s_j=0\), \(u_{j-1}\) is holomorphic and nonzero locally. On a lower ray with leading direction in the open right half-plane one has \(\Re s\ge c|s|\), hence \(\Re(1/s')\ge c'/|s|\) uniformly over \(|s'-s|\le c|s|/2\). For any sequence \(y_n\to\infty\) with \(y_n Q(y_n)\to0\), one may solve \(|s|=c'/y_n\) along this ray by continuity and the local leading power. Then \(|u_j|=o(|s|)\) and the local contraction follows by summing the geometric series of increments. The excluded directions leave only a simple zero with derivative \(-i c_0\) for \(c_0>0\).

Inverting \(s_j=-1/w\) gives the displayed sign \(-i/(c_0 w)\). The remainder is uniform on the exterior of a fixed large disk. Choosing \(c_*\) larger than \(c_0\) times a bound for its rescaled error forces the imaginary part of the parameter displacement to be negative throughout \(\Re w>c_*\). The displacement itself is uniformly small enough to remain inside the rectangle. A zero of \(P(w)\) there would give a zero ordinary mean and no escape. For small positive \(\delta\), the pair \((a\delta,\delta\omega(a\delta))\) has a strict trapping neighborhood. Taking \(P(w)\) in a fixed sufficiently small disk about \(\delta/b\) and increasing \(c_*\) makes the next state land in that neighborhood, uniformly on the half-plane. Reducing the disk radius strictly gives the positive harmonic logarithm used in the proof. Harnack's factor on the positive real axis is \(x-c_*\), by the stated conformal map. Thus \(\log P(x)\le Cx+O(1)\) on the positive axis. Positive probability above any \(K>C\) would contradict this, so the support is bounded.

## Logarithmic derivative

For any \(c>c_*\), the exponential tilt at \(c\) is finite and nonzero. It gives \(|P(c+z)|\le P(c)e^{\beta\Re z}\) and \(|P(c-z)|\le P(c)\) in the right half-plane. This proves the nonnegativity assertions. The absence of zeros of \(P(c+z)\) and the possibility of zeros of \(P(c-z)\) give exactly the harmonic and superharmonic functions asserted. They extend continuously at each finite boundary point since \(P\) has no zero on \(\Re w=c\). Their boundary values agree by conjugation.

The positive harmonic measure representation of \(H\) has no singular boundary component away from the unique point at infinity by local continuity across compact arcs. At infinity there is no atom by the real growth \(\log P(c+x)=\beta x+o(x)\), using the definition of essential supremum. In the comparison for \(L\), one can take radii approaching one avoiding all transformed zeros on the circles, since the zero set is countable. The Poisson inequality for nonnegative superharmonic functions and Fatou then give the lower bound by the same continuous boundary density. This argument makes no implicit assumption about the behavior of \(L\) at infinity. Rearranging \(L\ge H\) gives precisely
\[
 \log|P(c+x+iy)|-\log|P(c-x+iy)|\ge\beta x.
\]
Its symmetric derivative at \(x=0\) gives \(2\Re(P'/P)\ge\beta\). The same constant holds at every \(c>c_*\).

## Contour and final contradiction

The tilted product measure has diagonal mass zero because the original law has no atoms. Dominated convergence applied to the averages of the difference exponentials gives the mean square limit. The derivative bound \(|dP(c+iy)/dy|\le\beta P(c)\) turns any sample of modulus at least \(\delta/|b|\) into a fixed positive contribution on a fixed-length interval containing it, using the portion to one side if the point is near an endpoint. Consequently arbitrarily late intervals of the required length have modulus everywhere below the threshold.

On any such interval, integrating the positive lower bound for \(\partial_x\log|P|\) gives divergence to infinity along each horizontal ray, strict monotonicity and a smooth single-valued solution of the level equation. At the level, writing \(P'/P=A+iB\), one has \(x'=B/A\), so the argument derivative is \(A+B^2/A\ge\beta/2\). The length \(T_0>4\pi/\beta\) guarantees a full turn and exact attainment of \(bP=\delta\). No uniform upper bound on \(x(y)\) is needed, because \(y\) tends to infinity and the earlier inverse estimates hold throughout the half-plane. The resulting sequence has \(u_j\to\delta\), and the following state approaches a strict trap inside a region of known escape. This excludes all first hits. The previously proved argument excluding a top interval without hits applies unchanged.

## Alternative check via translated transforms

There is a separate way to understand why a nonzero high-frequency cluster is impossible once bounded support and the orientation are known. This observation is optional.

At the oriented simple zero, along the top segment parameterize \(1/s_j=c_1+i t+O(1/t)\), with \(c_1\) the real part of the constant Laurent coefficient and \(t\) a real parameter tending to either infinity. Suppose that along \(t_n\) the functions \(bQ(c_1+i(t_n+z))\) have a nonzero limiting value at \(z=0\). Bounded support gives a locally uniform subsequential entire limit \(W(z)\) of exponential type, bounded on the closed lower half-plane and tending to zero on the negative imaginary axis at infinity. For every real \(z\), \(W(z)\) is a cluster value of the ordinary mean \(u_j\) on the top segment. For \(\Im z>0\), it is a cluster value from the interior below the top segment. Indeed in the local inverse for \(1/s_j=c_1+i(t_n+z)\), the parameter displacement is \(i/(c_0(-i c_2+i(t_n+z)))+O(|t_n|^{-3})\) with \(c_2\) the imaginary part of the constant Laurent coefficient. Its imaginary part is strictly negative eventually for fixed \(\Im z>0\).

The compact set of real-line cluster values avoids strictly negative reals by escape. The entire limit has no zero in the lower half-plane. To see this use the Poisson probability measure \(\mu\) for any lower point \(z\). The identity
\[
 \left(\int\sqrt{1+\lambda W(x)}\,d\mu(x)\right)^2
                 = 1+\lambda W(z)
\]
holds near zero by the bounded holomorphic Poisson formula, and along all \(\lambda\ge0\) by continuation since the real-line cluster set misses strictly negative values. Divide by \(\lambda\) and let it tend to infinity. The integral of \(\sqrt{W(x)}\) has positive real part because \(W(0)\ne0\). Hence \(W(z)\ne0\).

Neither upper-half-plane nor boundary values can approach zero through a fixed cone strictly within the open right half-plane. For each sufficiently small such nonzero value \(v\), the resulting limit \((av,v\omega(av))\) is strictly trapping by the same disk estimate around \(av\). This precludes upper zeros by openness and leaves only simple real zeros with strictly positive imaginary derivative by the direction argument applied in the upper half-plane.

By Hadamard factorization for exponential type with all zeros real, the derivative of a continuous argument on each real zero-free interval is a single constant \(\gamma\), independent of the interval. The canonical product is real on the real axis. If \(\gamma=0\), the function is real on the line up to rotation, hence bounded in both half-planes by reflection, a contradiction. The principal argument avoids the negative ray and so every such interval is bounded. At consecutive zeros it starts at \(\pi/2\) from the right of the first and ends at \(-\pi/2\) from the left of the second. Therefore \(\gamma<0\) and the zeros form an arithmetic progression with spacing \(\pi/|\gamma|\). A second application of the same factorization, comparing with the sine having those zeros and using boundedness on the real line, gives
\[
              W(z)=C e^{-i|\gamma|z}\sin(|\gamma|(z-z_0))
\]
for a real zero \(z_0\) and \(C\ne0\). This contradicts decay down the imaginary axis.

Thus \(Q(c_1+it)\to0\). Local normality of imaginary translates then gives decay uniformly as \(|w|\to\infty\) with \(\Re w\) bounded below. The great Picard theorem at infinity for the transcendental entire \(Q\) now gives a preimage sequence for a sufficiently small nonexceptional value \(\delta/b\), \(\delta>0\), necessarily with \(\Re w\to-\infty\). This contradicts the omitted disk for \(P(w)=Q(-w)\). The manuscript's argument through the logarithmic derivative avoids these additional theorems.
