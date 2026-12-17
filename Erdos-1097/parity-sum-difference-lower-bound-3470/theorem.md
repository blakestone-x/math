# A parity construction for the Katz–Tao sum–difference exponent

**Abstract.** A random affine-fiber selection in a high-dimensional integer ball gives the lower bound
\[
 C_{3b}\ \ge\ \alpha:=\log_2\sqrt{12}=1.79248125036\ldots .
\]
In particular, some sets of \(n\) integers support three-term progressions with \(\gg n^\alpha/\sqrt{\log n}\) distinct positive common differences. The proof uses only elementary counting, volume estimates, and the fact that a difference determines the parity of a sum. It does not determine the optimal exponent.

## 1. Statement and comparison

For a finite nonempty set \(G\) of ordered pairs of integers write \(P_1,P_2,P_+,P_-\) for its images under \(x,y,x+y,x-y\), respectively, and \(N=\max(|P_1|,|P_2|,|P_+|)\). The [Katz–Tao sum–difference constant][KT] \(C_{3b}\) is the least \(c\) such that \(|P_-|\le N^c\) for every such configuration over the reals. Integer examples suffice for a lower bound.

**Theorem.** For every integer \(d\ge4\) there is such an integer configuration with \(N\le2^d\), all differences distinct, and
\[
 |P_-|=|G|\ \ge\
 \frac4{243}\,e^{-3/2}\sqrt{\frac{2}{\pi d}}\,(\sqrt{12})^d . \tag{1}
\]
Consequently \(C_{3b}\ge\alpha\), even if one allows a fixed multiplicative constant in the projection bound.

As a comparison, the [optimization catalogue, entry 3b][KT] checked December 17, 2026 lists a lower bound of \(1.77898884142069\ldots\) from the Mosaic Intelligence entropy certificate, building on earlier examples including Lemm and [Georgiev–Gómez-Serrano–Tao–Wagner][AE]. Formula (1) improves the lower exponent in that table. The same improvement applies to the exponent in the general part of [Erdős problem 1097][E1097]; the more specific suggestion \(O(n^{3/2})\) was already refuted. These comparisons do not assert priority over unlisted work or settle either extremal problem.

## 2. The selection lemma

Let \(B\subset\mathbb R^d\) be a closed ball centered at zero with volume \(\theta\), where \(0<\theta<1/3\). Write
\[
 \tau_d=\frac{|\{(x,y)\in B^2:x+y\in B\}|}{\theta^2},
\]
using Lebesgue volume in the relevant dimensions. By scaling \(\tau_d\) is independent of the radius.

We claim there exist finite sets \(A_1,A_2,A_3\subset\mathbb Z^d\), each injective modulo \(2\mathbb Z^d\), such that
\[
 \#\{(x,y)\in A_1\times A_2:x+y\in A_3\}
 \ \ge\ 4^d\,\theta^2(1-3\theta)\tau_d . \tag{2}
\]

Fix \(d\ge4\), let \(p\to\infty\) through primes and set \(T=p^{1/d}\), \(U=(2TB)\cap\mathbb Z^d\). Each of the \(2^d\) parity classes has \((\theta+o(1))p\) points of \(U\), and
\[
 \#\{(x,y)\in U^2:x+y\in U\}
   =(4^d\theta^2\tau_d+o(1))p^2 .
\]
These are Riemann sums: the first uses grid spacing \(1/T\) with an offset for the parity class, the second spacing \(1/(2T)\) in \(2d\) dimensions. The boundaries have measure zero, being contained in the relevant sphere equations. All little-oh terms here are for fixed \(d,\theta\).

Choose a uniformly random linear form \(\lambda:\mathbb F_p^d\to\mathbb F_p\), including the zero form, and independently choose uniform \(a,b\in\mathbb F_p\). Write \(\lambda x\) for application after reduction modulo \(p\). Take three fibers in \(U\) given by the equations
\[
 \lambda x=a,\qquad \lambda y=b,\qquad \lambda z=a+b .
\]
In each fiber retain only those elements that are alone in their parity class **within that fiber**. These retained sets are \(A_1,A_2,A_3\).

For any fixed ordered pair \(x,y\in U\) with \(z=x+y\in U\), the event \(a=\lambda x,\ b=\lambda y\) has probability \(p^{-2}\) and implies all three fiber equations. Conditional on this event, \(\lambda\) remains uniform, because the event has the same probability for each linear form. For each required point \(v\in\{x,y,z\}\) in its designated slot, there are at most \((\theta+o(1))p\) other points \(u\) in \(U\) with its parity. Each such competitor survives the fiber equation precisely if \(\lambda(u-v)=0\), an event of conditional probability \(1/p\). Indeed \(u-v\) is nonzero modulo \(p\) for large \(p\), since its norm is \(O(T)=o(p)\). A union bound over all three slots therefore gives a conditional chance at least \(1-3\theta-o(1)\) that the tuple is retained. No independence between collisions is needed, nor need \(x,y,z\) be distinct.

By linearity of expectation some choice retains at least
\[
 4^d\,\theta^2(1-3\theta)\tau_d-o(1)
\]
pairs. Retained counts are integers bounded by \(4^d\) because each retained set has at most \(2^d\) elements. Thus passing to the limit gives (2) for some finite choice.

## 3. Differences and the ball estimate

For the pairs in (2) the difference \(x-y\) determines the parity of \(x+y\), and hence \(x+y\) itself by parity injectivity of \(A_3\). Sum and difference determine the ordered pair in \(\mathbb Z^d\). To obtain integers, apply
\[
 f(w)=\sum_{i=1}^d w_i M^{i-1}
\]
with a positive integer \(M>2\max_{x\in A_1,\ y\in A_2}\|x-y\|_\infty+1\). This additive map is injective on the differences: equality of codes gives equality of the first coordinates by reduction modulo \(M\), and then of all the others by division and repetition. The projections \(f(x),f(y),f(x)+f(y)\) have at most \(2^d\) values each. Use the graph of these encoded pairs as \(G\).

It remains to bound \(\tau_d\). Rescale to the unit ball, with volume \(\omega_d\). For each input \(x\) in it, choose a unit vector \(e\) in the direction of \(x\) (arbitrarily if \(x=0\)). The successful second inputs include the cylinder
\[
 y=-x/2+te+w,\qquad |t|\le 1/d,\quad w\perp e,\quad
 \|w\|^2\le 1-(1/2+1/d)^2 .
\]
Indeed both \(y\) and \(x+y\) then have norm at most one. Hence
\[
 \tau_d\ge\frac2d\,\frac{\omega_{d-1}}{\omega_d}
 \big[1-(1/2+1/d)^2\big]^{(d-1)/2}.
\]
Slicing the ball gives
\[
 \frac{\omega_d}{\omega_{d-1}}
 =\int_{-1}^1(1-t^2)^{(d-1)/2}\,dt
 \le\sqrt{\frac{2\pi}{d-1}},
\]
by comparison with the Gaussian. The bracket is at least \((3/4)(1-2/d)\), and for \(d\ge4\)
\[
 (1-2/d)^{(d-1)/2}\ge e^{-(d-1)/(d-2)}\ge e^{-3/2},
\]
using \(\log(1-u)\ge-u/(1-u)\). Combining, and using \(d-1\ge3d/4\), gives
\[
 \tau_d\ge e^{-3/2}\sqrt{\frac{2}{\pi d}}\,(\sqrt3/2)^d .
\]
Taking \(\theta=2/9\) in (2), so \(\theta^2(1-3\theta)=4/243\), proves (1). Taking logarithms and dividing by \(d\log 2\) gives the exponent claim. \(\square\)

For a finite-scale comparison, \(d=2048\) already gives \(|G|>2^{3654}\) with \(N\le2^{2048}\). Indeed \(e<3,\ \pi<4\) give \(e^{-3/2}\sqrt{2/\pi}>1/8\), so the prefactor in (1) exceeds \(2^{-15}\) since \(\sqrt{2048}<64\). Also \(3^{1024}=(3^{12})^{85}3^4>2^{19\cdot85+6}=2^{1621}\), so \(12^{1024}>2^{3669}\). This is an existence proof by averaging, not a list of the pairs.

## 4. Three-term progressions

Take \(S=2P_1\cup P_+\cup 2P_2\), with \(2P_i\) denoting dilation. For each encoded pair \((u,v)\in G\) the triple \(2v,u+v,2u\) lies in \(S\) with common difference \(u-v\). Omitting zero and identifying opposite signs leaves at least \((|G|-1)/2\) positive differences. Since \(|S|\le3\cdot2^d\), choosing \(d=\lfloor\log_2(n/3)\rfloor\) and adjoining arbitrary extra integers gives an \(n\)-element set with \(\gg n^\alpha/\sqrt{\log n}\) distinct positive common differences, for all sufficiently large \(n\). A translation makes all elements positive if desired.

[KT]: https://teorth.github.io/optimizationproblems/constants/3b.html
[AE]: https://arxiv.org/abs/2511.02864
[E1097]: https://www.erdosproblems.com/history/1097
