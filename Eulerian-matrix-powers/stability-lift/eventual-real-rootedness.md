# Eventual real-rootedness of the weighted Eulerian square

Let A(n,k) denote the shifted Eulerian triangle and E_n(x)=Σ_k A(n,k)x^k. Fix a compact interval I contained in (0,∞). Define
$$
 P_{n,\lambda}(x)=\sum_{k=1}^n A(n,k)\lambda^{n-k}E_k(x),
 \qquad \lambda\in I.
$$
**Theorem.** For all sufficiently large n, uniformly in λ∈I, all n zeros of P_{n,λ} are real and simple; one is zero and the others are negative. In particular this proves the eventual, rather than the all-degree, version of the ordinary square conjecture. The cutoff here is not quantified. The inputs are the verified [nearest-pole/tilt estimates](bulk-sqrt.md) and [sign ladder and growing high-edge estimates](root-bridges.md). The new work is a two-saddle annulus analysis and an exact rank match at its lower boundary.

## 1. The annular saddles and event labels

Write v=−u, so an outer root is x=−e^v. In reversal the coefficient of z^j in z^n P_{n,λ}(1/z) is a sum over i+h=j of λ^i A(n,n−i)A(n−i,n−i−h). In the annulus
$$
 a\sqrt n\le v\le C\sqrt{n\log n},
$$
for fixed positive a,C, the two continuous saddle coordinates I=I(v), H=H(v) solve
$$
 n/I=v+\log(H/\lambda),\qquad (n+1-I)/H=v.
$$
The corresponding discrete coordinates are i*=I−1, h*=H−1. To construct them, substitute H=(n+1−I)/v into the first equation and solve for I in [n/(2v),2n/v]. The derivative in I of the difference is −n/I²+1/(n+1−I)<0, and the endpoint signs are opposite. Uniformly in the stated annulus, both I,H are asymptotic to n/v; the logarithms in the first equation are O(log n). Implicit differentiation gives
$$
 I'=\frac{1-1/v}{-n/I^2+1/(n+1-I)},\qquad
 H'=-H/v-I'/v.
$$
Both are negative and asymptotic to −n/v², uniformly. In particular half-integer crossings of each of i*,h* are separated within their own family by a fixed positive distance, because the absolute derivatives are bounded above.

Call these half-integer crossings the annular events. Select a sufficiently small fixed d>0 relative to that spacing and to the local analytic neighborhoods below. Group two events of opposite families if their distance is at most d, and leave the others isolated. No triple can be grouped because of the within-family spacing. Define groups on a fixed enlargement of the test interval, then use only groups in its interior; the actual endpoints below are separated from all events, so no required group is discarded. The within-family spacing bound also ensures that distinct paired-group discs of radius 2d, mixed discs, and isolated discs of radius d/4 are disjoint once d is sufficiently small. We prove exactly one simple negative root for each isolated event and exactly two for each pair, locally within these groups. This is a local root assertion, not an assumption that no events can nearly coincide.

## 2. Local expansion and uniform tails

Fix a real group center v₀ (the event itself or the midpoint of a pair), and round i*(v₀),h*(v₀) to nearest integers i₀,h₀. Work on a fixed small complex v-disc about v₀; all comparison estimates use Re v for term magnitudes. Put
$$
 \gamma=(h_0+1)^{-1},\quad
 Z_I(v)=v+\log((h_0+1)/\lambda),\quad
 Z_H(v)=v.
$$
For the first model take p=n and k₀=i₀, for the second p=n−i₀ and k₀=h₀. Define f and g by their respective signed power-sum series, normalized by the signed reference term:
$$
 S_{p,k_0}(Z)=
 \sum_{k\ge0}(-1)^{k-k_0}
 \left(\frac{k+1}{k_0+1}\right)^p e^{-(k-k_0)Z},
 \qquad f(v)=S_{n,i_0}(Z_I(v)),\quad
 g(v)=S_{n-i_0,h_0}(Z_H(v)).
$$
After factoring the corresponding signed product reference term from the actual reversed polynomial at z=−e^{-v}, its normalized analytic value is
$$
 f(v)g(v)-\gamma f'(v)g'(v)+O(\gamma^2).
\tag{1}
$$
The error is uniform in the annulus, group center, complex disc, and λ∈I.

Here are details ensuring (1) is a relative, localized estimate. By the Eulerian run injection the magnitude of a term of the original reversal is at most that of the pure-power term
$$
 (i+1)^n(h+1)^{n-i}\lambda^i e^{-v(i+h)}.
$$
Within |i−i₀|,|h−h₀|≤log n, replacing the two binomial alternating Eulerian sums by these leading powers incurs relative error exp(−Ω(√n)). Indeed A(N,k)/k^N=1+O(N e^{-N/k}) when N e^{-N/k} is small, and N/k is uniformly of order v on this rectangle. The ratio of the pure-power term to the corresponding product-model term, before signs, is exactly
$$
 \exp\!\left(-(i-i_0)\log\left(1+\frac{h-h_0}{h_0+1}\right)\right)
 =1-\gamma(i-i_0)(h-h_0)
   +O\!\left(\gamma^2(|i-i_0|\,|h-h_0|^2+|i-i_0|^2|h-h_0|^2)
           e^{O(\gamma|i-i_0|\,|h-h_0|)}\right).
$$
Derivative in v of a normalized model term multiplies by −(i−i₀) or −(h−h₀), giving the negative correction in (1).

For completeness, each model has a Gaussian envelope about its rounded center. Its unsigned log coefficient is p log(k+1)−k Re Z. The exact adjacent log ratios from the rounded reference to its two neighbors are bounded above by a constant: the first derivative at the rounded reference is the curvature p/(k₀+1)^2 times a displacement in [−1/2,1/2], up to O(p/(k₀+1)^3+1/(k₀+1)+|v−v₀|). The curvature term in each neighbor comparison cancels its possible positive half-step. The error is bounded, since p/(k₀+1)^3=O(log^{3/2}n/√n)=o(1) uniformly. On the rectangle where i+1 and h+1 are between one half and three halves of I(v₀),H(v₀), respectively, the logarithmic second derivatives are bounded above by a negative constant (n/I² and n/H² are bounded below). Thus the separable model terms have absolute normalized envelope C₁ exp(−c₁[(i−i₀)²+(h−h₀)²]). The exact coupling on this rectangle is bounded by exp(C₂ γ |i−i₀| |h−h₀|), which is absorbed in a slightly weaker Gaussian. This justifies summing the Taylor error to O(γ²) and neglecting the part of that rectangle outside the logarithmic window.

Outside the rectangle for the actual finite sum, discard the factor (h+1)^{-i} in the pure-power upper bound. The resulting separable log weight has continuous maxima at i+1=n/(Re v−log λ) and h+1=n/Re v, both (1+o(1)) times I(v₀),H(v₀). At least one coordinate outside the rectangle costs c₃n in log weight, by the strict maximum of log w−w at w=1. The normalization differs from the uncoupled maximum by o(n), since its reference coordinates are relatively 1+o(1) away from the maxima and the discarded central coupling exp(−i₀ log(h₀+1)) has log size o(n). Thus even the whole finite outside sum is exponentially small. For the infinite separable model tails, the same Gaussian envelope inside each reference interval and the continued decrease of the exact log ratios past its right edge give exponentially small tails; the finite left tails decrease similarly. These estimates prove (1), and also bound model derivatives of any fixed order uniformly in a slightly smaller disc. They are valid uniformly on a fixed small enlargement of our real interval, allowing endpoint discs.

## 3. Where each model vanishes

For the one-dimensional power-sum with exponent p and an adjacent midpoint label k≥1, the equal-weight threshold for terms k−1,k is
$$
 z_k=p\log((k+1)/k).
$$
Let A=p/k². In all local tests below k is asymptotic to n/v, so A is bounded below by a positive constant and above by O(log n), whereas p/k³=o(1). At z=z_k+t, normalize first by the signed term at k−1. The model becomes, uniformly on bounded complex t-discs,
$$
 \mathcal T_A(t)+O(p/k^3),\qquad
 \mathcal T_A(t)=\sum_{j\in\mathbb Z}(-1)^j\exp(-A j(j-1)/2-tj).
\tag{2}
$$
In fact the log ratio of the term indexed j to the reference is
p[log(1+j/k)−j log(1+1/k)]−tj. On |j|≤log n expand the bracket to −j(j−1)/(2k²)+O((|j|³+|j|)/k³). Sum that error against a fixed Gaussian envelope. Beyond the window the unsigned log ratio decreases at a Gaussian rate up to |j| of order k, and geometrically once to its right; this follows from the logarithmic second derivative and then monotonicity of adjacent ratios. This proves (2) and its derivative version on smaller discs.

The [Jacobi triple product](https://dlmf.nist.gov/20.5.E9), with q=e^{-A}, gives
$$
 \mathcal T_A(t)=\prod_{j\ge1}(1-q^j)(1-e^{-t}q^{j-1})(1-e^t q^j).
\tag{3}
$$
Its zeros are exactly t∈Aℤ+2πiℤ. Near t=0, $\mathcal T_A(t)/t$ is a nonzero analytic unit uniformly bounded above and below for A bounded below. Uniformity as A→∞ follows also directly from (3), since q→0 and the limit is 1−e^{-t}. Thus the model has a simple real root at z_k+O(p/k³), and after factoring this root the normalized analytic unit is bounded above and below on a fixed small disc. This follows from (2), Rouché's theorem, conjugation invariance, and the maximum principle for the quotient of the difference after matching its zero. Changing from the threshold reference k−1 to the rounded reference changes this by a bounded nonvanishing exponential factor near the event: the reference indices are k−1 or k, and those two terms have equal modulus at z_k. To obtain the unit estimate for the perturbed model, divide by its single zero and compare on a slightly larger fixed circle; the reference unit is uniformly bounded below there and the difference is O(p/k³), so the maximum principle gives the same unit estimate on the smaller disc.

An additional uniform bound is useful away from a model event: if the real parameter stays a fixed positive distance from all its adjacent thresholds, the normalized power-sum has modulus bounded below in a sufficiently thin fixed complex neighborhood. For A in a bounded range this follows by the same (2) on a bounded t-strip, which the very same Gaussian comparison permits, used between consecutive thresholds: their spacing is A+O(p/k³), so the strip stays away from the zeros in (3). The reference term at k−1 and the largest term differ by bounded factors in this case. For sufficiently large A, normalize by the largest term. One neighbor has relative modulus at most e^{−δ} for the fixed distance δ from the thresholds, the other at most e^{−A/3}, and the remaining terms together are O(e^{−cA}), by the same monotone log ratios. Taking A large makes their total smaller than one by a fixed margin. The largest term and the rounded reference have bounded ratio on the local disc by the envelope in Section 2. These arguments give the required away bound in every curvature range.

## 4. Matching model events and splitting close pairs

An I-event labeled k has I=k+1/2, so its v-coordinate equals n/(k+1/2)−log(H/λ). The first model's threshold in v-coordinates is n log((k+1)/k)−log((h₀+1)/λ). They differ by
$$
 O(n/k^3+1/H)=O(\log^{3/2}n/\sqrt n)
$$
for events in a fixed neighborhood of v₀. For an H-event labeled k, the event has H=k+1/2 and coordinate (n+1−I)/(k+1/2); the second model threshold is (n−i₀)log((k+1)/k), with the same error bound. Here the expansion is the symmetric midpoint approximation log((k+1)/k)=1/(k+1/2)+O(k^{-3}), and I,H change by O(1) on a fixed interval. Conversely, any model threshold in the local neighborhood has its corresponding continuous event within this error: the two residual functions in v defined by the saddle equations at the fixed half-integer coordinate have derivative −1+O(1/v), so the intermediate value theorem applies across a small enlargement. Thus Section 3 applies uniformly to both zero and away tests on each group. Including the model-zero correction from (2), the root location errors are O(log^{3/2}n/√n)=o(√γ), uniformly since γ≥c/√n in this annulus. The error in (1) is O(γ²), smaller than the order-γ sign separation used below.

If an event is isolated, choose a fixed circle about it of radius small compared with d. The corresponding model has one simple real root there and its other model is bounded away from zero throughout a slightly smaller neighborhood, by the absence of the other family's threshold. The correction and error in (1) tend uniformly to zero, so Rouché gives exactly one root inside, real by conjugation invariance and simple by counting multiplicity.

For a paired group let a_f,a_g be the two real model roots. In a fixed small neighborhood containing the pair, each model factors as v−a_i times an analytic unit bounded above and below, and each derivative after orienting its sign stays positive on the real segment covering the pair, bounded below by c>0 and above by C. To ensure the derivative bound choose the grouping threshold d sufficiently small using the uniform model second derivative bounds. Orient f,g independently by the signs of their derivatives at their roots. At the midpoint of a_f,a_g their oriented product is nonpositive, whereas −γ f'g' is at most −c²γ, hence the normalized value (1) is strictly negative for large n. At min(a_f,a_g)−K√γ and max(a_f,a_g)+K√γ the oriented product is at least c²K²γ, so the normalized value is positive if K is a sufficiently large fixed constant. This gives two distinct real roots. On a fixed circle about the pair center enclosing both, the product of the two model factors is bounded below (their zeros are a fixed distance from the circle), so Rouché gives exactly two roots there. They are therefore simple. The single-group discs and pair-group discs can be chosen disjoint, since the within-family event spacing is fixed and d is small. This proves the annular assertion including exact multiplicity.

## 5. Exact lower boundary match by a factorial-theta winding count

Choose v_- in a fixed-width interval about a√n, taking a below the negative-u constant in the nearest-pole theorem. We can require that both I−1/2 and H−1/2 are a fixed distance from integers, and that the fractional part of H−1/2 lies between 1/8 and 3/8. Indeed H runs through a full period of its fractional part on a fixed-length interval about a√n, by the derivative estimates. Restricting that complete period to a subinterval of length 1/4 in H with the stated fractional values, I changes by 1/4+o(1), since dI/dH=1+o(1). Removing, for example, a fixed 1/32 neighborhood of the integers for I−1/2 cannot exhaust this set. The derivatives of both saddles have a fixed upper bound, so the chosen cut is a fixed distance in v from each event. Choose the grouping radius d smaller than a fixed fraction of this distance bound. Write
$$
 N_I=\lfloor I(v_-)-1/2\rfloor,\qquad N_H=\lfloor H(v_-)-1/2\rfloor.
$$

Let v=v_- and let T=λ v/(1+e^v), L=log(n/T). For the factorial tilt on ℋ_n, recall the continuous root r of the log-ratio and m=r+1/2 from [the bulk proof](bulk-sqrt.md), at this T. Its equation reads
$$
 \frac{n}{m+1}=L+\log(1-r/n)+O(n/(r+1)^3)= n/I+o(1).
$$
The last equality uses L=v+log(n/(λv))+log(1+e^{-v}), I,r=O(√n) and n/I=v+log((n+1−I)/(λv)). Since the derivative of n/x has magnitude bounded below here, m=I−1+o(1). Set j₀ equal to the nearest integer to m. By the cut choice j₀=N_I, and δ=m−j₀ stays in a compact subinterval of (−1/2,1/2).

Normalize ℋ_n(Tw) by b_{j₀}T^{j₀}w^{j₀}. The local Gaussian expansion and its tail envelope from the bulk proof, now allowing |w| in a fixed small annulus about 1, show uniform convergence to the corresponding parameter-varying Laurent theta
$$
 \sum_{j\in\mathbb Z} e^{-A j^2/2+A\delta j}w^j,
 \qquad A=L^2/n.
$$
More explicitly the difference tends uniformly to zero on the annulus: on each fixed rescaled saddle window the coefficients have the stated relative approximation; outside a large fixed window the Gaussian bound, even multiplied by |w|^j, has uniformly small tail. Here σ=√n/L stays between positive constants, depending on a. By the triple product the two families of w-dependent factors of this theta are
$$
 1+e^{-A(k-1/2-\delta)}w,qquad
 1+e^{-A(k-1/2+\delta)}w^{-1},\qquad k\ge1.
$$
All their scalar radii are uniformly below one, because A is bounded away from zero and δ is bounded away from the endpoints. Thus the product is uniformly nonzero in a fixed annulus about |w|=1 and has winding zero on the circle. The same follows for the normalized ℋ_n by uniform approximation and homotopy. Therefore ℋ_n has exactly j₀=N_I roots of magnitude below T, none in a fixed relative band about T.

Write β_i=(1+e^v)α_i/λ as in the bulk proof. We have just obtained that exactly N_I values β_i lie below v and all β_i are separated from v by a fixed relative margin. In the same tilt, the variance is O(1). With ρ_i=v/(v+β_i), this gives
$$
 \sum_{\beta_i<v}\beta_i/v+\sum_{\beta_i>v}v/\beta_i=O(1),
$$
since each summand is at most 4ρ_i(1−ρ_i). Thus the sum of arguments of β_i−v+iπ is
$$
 \pi N_I-\frac{\pi N_I}{v}+o(1).
$$
Indeed for β_i<v subtract π and compare the residual to −π/v: the error per term is O(β_i/v²+v^{-3}) by the relative band exclusion. Its sum is O(1/v+N_I/v³)=o(1). For β_i>v the argument is O((v/β_i)/v), with sum O(1/v). This proves the phase formula with an explicit o(1), not an uncontrolled bounded phase correction.

At u=−v_- the nearest-pair phase consequently satisfies
$$
 -\Theta(-v_-)/\pi=n+1-N_I-(n+1-N_I)/v_-+o(1)
                    =n+1-N_I-H(v_-)+o(1),
$$
since I−N_I is bounded. Our choice of the fractional part of H−1/2 now gives the exact integer
$$
 \lfloor-\Theta(-v_-)/\pi\rfloor=n-N_I-N_H .
\tag{4}
$$
The nearest-pair part of the sign ladder can start at u=−v_- rather than at zero, with the same positive-side splice and integer-K endpoint j=1. Thus it gives at least n−N_I−N_H−1 distinct negative roots of magnitude below e^{v_-}.

## 6. Exact upper boundary count and conclusion

Let c_H be the constant in the verified growing high-edge estimate, shrinking it if necessary, and choose s_*=floor((c_H/2)√(n/log n)). Set v_+=n/(s_*+1). The saddle equations give
$$
 H(v_+)=s_*+1+O(1/\log n),\qquad
 I(v_+)=s_*+1+O(c_H^2)+o(1).
$$
Indeed H=(n+1−I)/v_+, while the correction to n/v_+ in I comes from log(H/λ)=O(log n) multiplied by O(n/v_+²)=O(c_H²/log n). Choose c_H small enough that both are within 1/4 of s_*+1. Both event counts at this upper cutoff are therefore s_*, and the cutoff is separated from either family's events. The first 2s_* high-edge roots lie strictly above v_+ in log modulus. To check the nearest one, use the second root of group s_*−1: its log modulus is at least
$$
 n\log(1+1/s_*)-\log(O_I(s_*))
 > n/(s_*+1)=v_+
$$
for large n, because n log(1+1/s_*)−n/(s_*+1)≥n/(3s_*²) for large s_*, which exceeds the O(log s_*) subtraction with the chosen small c_H. The verified exact high-edge rank theorem supplies all preceding roots as well.

For v strictly between the annular cuts, each of floor(I−1/2) and floor(H−1/2) increases by one exactly at its own half-integer crossing when moving toward smaller v. Thus the number of events within the annulus is the difference of these floors between the two cuts. At the upper cut both floors are s_* and at the lower cut they are N_I,N_H. Thus there are exactly (N_I−s_*)+(N_H−s_*) events between the cuts. Both cuts are a fixed distance from any event by construction, relative to the grouping disc sizes which may be reduced. Therefore the annular theorem gives that many distinct simple real roots with log moduli strictly between the cuts. Adding the distinct roots in the three disjoint ranges gives
$$
 2s_*+(N_I+N_H-2s_*)+(n-N_I-N_H-1)=n-1.
$$
The origin is a simple zero because its coefficient is positive. The degree is n, so all nonzero roots are negative and all n roots are simple. Each estimate and separation used above is uniform on the fixed compact weight interval. This establishes the stated eventual theorem and leaves the finite range below its as-yet-unquantified cutoff open.
