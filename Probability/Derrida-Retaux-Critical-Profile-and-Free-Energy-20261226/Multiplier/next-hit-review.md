# Independent review of the first correction at a winning lattice zero

26 December 2026. I reviewed next-hit.tex under the fixed rational generating function hypothesis, including the example. I found no gap. The expansion uses the exact location \(\widehat t_m\) of the first zero encounter. Replacing this center by the earlier approximation \(T_*\) without a sharper error estimate could lose the stated correction.

## Refinement of the events

* The earlier separation result puts every upper event within \(o(M^{-2})\) of the minimal height in a window \(M(t-\widehat t_m)=o(1)\) modulo one. The estimates on this window are uniform over all limiting phases by compactness. In particular, taking \(w=M(t-\widehat t_m)\), the functions \(z(t)\) and \(z(t-1)\) are holomorphic on a fixed sufficiently small disk, with prior history regular. The previous estimate and the exact center give \(z(t)=\xi e^{\alpha_{\phi_m}w}+o(1)\), \(z(t-1)=o(1)\).
* It is important to subtract the exact center before shrinking the window. Cauchy's estimate on a smaller disk bounds the derivative of the error by \(o(1)\), and the error vanishes at \(w=0\). Thus
\[
   z(t)-\xi=\xi\alpha_{\phi_m}w+O(w^2)+o(|w|).
\]
Here \(\alpha_{\phi_m}\) is bounded above and away from zero. This proves \(|z(t)-\xi|\asymp |w|\) uniformly after shrinking the disk.
* In that disk choose the image neighborhood of \(\xi\) to contain no poles and no other zeros of \(A\). The difference \(z(t)-z(t-1)\) stays bounded away from zero. An unbounded \(m|A(z(t))|\) along a subsequence would force escape at the next step, excluding any event. Thus \(w=O(m^{-1/b})\). Substitution of \(w=v/(\alpha_{\phi_m}m^{1/b})\) in the recurrence gives \(z(t+1)=\xi+c\xi^{b+1}v^b+o(1)\) locally uniformly. The power and the scale are correct. The derivative in the first coordinate is taken before applying the next multiplier.
* The target set must include zero. At \(z=0\) the conditional mean is \(d\) and the multiplier contains \(A(0)=0\). Away from \(E_1\), \(F_1(v)\) misses every target, including \(\xi\), so the difference between the next two limiting coordinates is nonzero. Hence the subsequent step escapes uniformly on compact sets disjoint from \(E_1\). This excludes later encounters leaking onto the scale at other points.
* The preimage \(v=0\) of \(\xi\) is itself an exact encounter at the first step. Every other limiting preimage has nonzero derivative for \(F_1\), and its small neighborhood avoids any first encounter. Rouché gives an actual simple second encounter there, for every sufficiently large \(m\), independently of multiplicities of zeros or poles of \(A\).
* To pass to the minimum, approximate the infimum of the upper event heights to within \(o(\epsilon_1)\), possible separately at each \(m\). Such points meet the initial \(o(M^{-2})\) condition. Their rescaled positions are bounded and each subsequential limit belongs to \(E_1\). Conversely every point of \(E_1\) is approached. This proves the formula even when \(\gamma_1=0\), which can leave a smaller correction unresolved. Actual closest singularities belong to the closure of events and can be approximated to the same precision, up to integer translation. The analysis does not require the initial zero itself to be a boundary singularity.

## Unique pole and example

When the minimizing point is unique and its image is a pole, the point is necessarily nonzero. Near it the first multiplier is regular and nonzero, and the next coordinate stays in a small disk about the pole with no other targets. The difference of the two coordinates stays away from zero. The multiplier at the next coordinate therefore has modulus at least a fixed multiple of \(m\) off the exact hit. The exact hit is a simple preimage, and the punctured neighborhood escapes. This excludes competing events even at scales smaller than \(\epsilon_1\) there. The pole order and Fourier conclusion then follow by the same local escape product and contour argument as in nearest.tex.

For \(P(w)=(w+8w^4)/9\), the nonzero roots satisfy \(w^3=-1/8\). At the upper root \(\zeta=(1+i\sqrt3)/4\), the derivative is \(-1/3\), so \(c=-(1-\zeta)^2/(3d)\) and \(\xi=d\zeta/(1-\zeta)=id/\sqrt3\). The other nonzero root images are \(-id/\sqrt3\) and \(-d/3\), and the pole at \(-d\) has order four. Direct substitution gives
\[
 v_p=\frac{-d-\xi}{c\xi^2}=\frac{3}{\zeta^2(1-\zeta)}=-8\sqrt3\,i.
\]
Every generating root \(w\), including zero, gives the ratio \(v_w/v_p=(\zeta-w)/(1-w)\). The real parts are \(0,1/2,1/2,1/4\) in the stated order. Since \(v_p\) is strictly negative imaginary, the pole uniquely minimizes the imaginary part. This confirms the degree-three Fourier polynomial.
