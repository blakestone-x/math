# A lower bound of log₁₀ 50 for the four-slope Katz–Tao exponent

**Abstract.** We construct integer pairs with at most \(10^n\) distinct values of each of \(x,y,x+y,x+2y\), but at least a constant times \(50^n/\sqrt n\) distinct values of \(x-y\). The proof uses an even-coordinate condition on half the coordinates, a nearly orthogonal pair of vectors, and random affine fibers. The key fifth coordinate is the companion to the difference in an integer matrix of determinant five.

## 1. Result

For a finite nonempty graph \(G\) of ordered pairs in \(\mathbb R^2\), let \(N(G)\) be the largest of the four projection cardinalities under \(x,y,x+y,x+2y\). The [four-slope sum–difference exponent][KT] \(C_{3c}\) is the least \(c\) such that
\[
 |\{x-y:(x,y)\in G\}|\le N(G)^c
\]
for all such graphs.

**Theorem.** For each integer \(n\ge2\) there is a graph \(G\subset\mathbb Z^2\) with \(N(G)\le10^n\), all differences distinct, and
\[
 |G|\ \ge\ \frac{50^n}{8192\sqrt{2n}} .
 \tag{1}
\]
Consequently
\[
 C_{3c}\ \ge\ \log_{10}50=1.698970004336\ldots .
\]

The [optimization catalogue, entry 3c][KT], checked December 17, 2026, lists lower bounds reaching \(1.67489421130711623\ldots\) through entropy constructions, with the latest listed witnesses involving products of two different laws. Our lower bound improves on those listed values. It does not give an upper bound, determine the exact exponent, or resolve the arithmetic Kakeya conjecture. No priority over unlisted work is asserted.

## 2. The balanced lattice and a decoding identity

Work in \(d=2n\) dimensions. For a radius \(R\) to be chosen, take all ordered pairs of integer vectors \(s,t\) with
\[
 \|s\|,\|t\|\le R,\qquad |s\cdot t|\le R^2/d,
 \qquad s_i\equiv t_i\pmod2\quad(1\le i\le n).
 \tag{2}
\]
Norms are Euclidean. Set \(x=s-t,\ y=t\). The four test projections are
\[
 s-t,\quad t,\quad s,\quad s+t .
\]
The last and first have their first \(n\) coordinates even, and their norms are at most \(R\sqrt{2+2/d}\). The parity restriction cancels the main volume increase \((\sqrt2)^d=2^n\).

Write
\[
 D=x-y=s-2t,\qquad W=2s+t.
\]
Then
\[
 W=2D+5t,\qquad W-D=s+3t .
\]
Thus \(D\) determines \(W\) modulo \(5\) in every coordinate and modulo \(2\) in the first \(n\). In other words, it determines a coset of
\[
 \Lambda=(10\mathbb Z)^n\times(5\mathbb Z)^n
\]
containing \(W\). Once \(D,W\) are both known, the pair \(s,t\) is unique since the defining matrix has determinant five. Also \(\|W\|\le R\sqrt{5+4/d}\) by (2).

## 3. Counting the candidates

Fix \(n\ge2\), set \(\theta=1/32\), and let \(p\) tend to infinity through primes. Choose \(R\) by
\[
 \omega_d R^d=\theta p\,10^n ,
\]
where \(\omega_j\) is the volume of the unit ball in dimension \(j\). In particular \(R=O_n(p^{1/d})=o(p)\). All asymptotic errors below are for fixed \(n\) and \(p\to\infty\).

We use the following elementary counting rule: the number of integer points in a fixed bounded region dilated by \(R\), restricted to one coset of a fixed full-rank rectangular sublattice, equals the volume of the dilated region divided by the index, plus \(o(R^m)\) in ambient dimension \(m\), provided the boundary has measure zero. This is the Riemann-sum formula on the corresponding grid. The same conclusion holds for unions of finitely many such cosets by summation. All regions below have boundaries contained in finitely many nontrivial polynomial zero sets. Uniformity over the residue classes used below follows from their finite number at fixed \(n\).

Let \(q_d\) be the fraction of ordered pairs of points in the unit ball with \(|s\cdot t|\le1/d\). For each first point, the slab of second points with component of magnitude at most \(1/d\) along the first direction is admissible (choose any direction if the first point is zero). Thus
\[
 q_d\ge\frac2d\frac{\omega_{d-1}}{\omega_d}
 (1-1/d^2)^{(d-1)/2}\ge\frac1{4\sqrt d}.
\]
Indeed \(\omega_d/\omega_{d-1}=\int_{-1}^1(1-u^2)^{(d-1)/2}du\le\sqrt{2\pi/(d-1)}\) by the Gaussian integral, while the last power is at least \(1-(d-1)/(2d^2)>1/2\) by Bernoulli's inequality. Here \(d\ge4\).

The joint parity condition in (2) costs a fraction \(2^{-n}\) of the residue classes modulo two. Hence the number of candidate pairs is
\[
 (q_d\theta^2 50^n+o(1))\,p^2 . \tag{3}
\]

For each of the four test projections take its full candidate region, namely the integer ball of radius \(R\) for \(s,t\), and the ball of radius \(R\sqrt{2+2/d}\) with even first \(n\) coordinates for \(s\pm t\). Each region has at most
\[
 (2\theta\,10^n+o(1))\,p \tag{4}
\]
points: for the longer projections the volume multiplier after imposing parity is \((1+1/d)^{d/2}\le e^{1/2}<2\).

For any fixed coset of \(\Lambda\) the number of possible companions \(W\) in the ball of radius \(R\sqrt{5+4/d}\) is at most
\[
 (2\theta+o(1))\,p . \tag{5}
\]
In fact \([\mathbb Z^d:\Lambda]=50^n\), and dividing the ball volume by this index gives
\[
 \frac{\theta p\,10^n(5+4/d)^{d/2}}{50^n}
 =\theta p\,(1+4/(5d))^{d/2}\le \theta p\,e^{2/5}<2\theta p .
\]

## 4. Selection, size control and injectivity

Choose a uniform random linear form \(\lambda:\mathbb F_p^d\to\mathbb F_p\), including zero, and independent uniform \(a,b\in\mathbb F_p\), independent also of \(\lambda\). Application to integer vectors means reduction modulo \(p\) first.

Keep candidate pairs only when \(\lambda s=a,\ \lambda t=b\). Thus our four test projections have respective labels \(a-b,b,a,a+b\) and the companion has label \(2a+b\). For each test projection count the points of its full region from (4) having its prescribed label. **Discard the whole graph** if any of the four counts exceeds \(10^n\). In the remaining graph keep a pair only if its companion \(W\) is the sole point with label \(2a+b\) within its coset of \(\Lambda\) in the ball from (5).

The remaining differences are distinct: equality of \(D\) forces the same coset for \(W\), hence the same \(W\) by the last test, hence the same pair by the decoding identity.

To estimate the number retained, fix any candidate pair \(s,t\) from (2). The event \(\lambda s=a,\ \lambda t=b\) has probability \(p^{-2}\), and conditional on it the linear form remains uniform, since each form has the same probability of meeting the two random labels. Each of the five required labels now equals the image of the designated vector. For any other vector in the corresponding region, the conditional chance to match that label is \(1/p\): their difference is nonzero modulo \(p\) for large \(p\), since all norms are \(O_n(R)=o(p)\).

By (4), each of the four test-region counts has conditional expectation at most \(1+2\theta\,10^n+o(1)\). Markov's inequality and the union bound give conditional probability at most \(4\cdot10^{-n}+8\theta+o(1)\) of discarding the graph. By (5) the conditional chance of a different companion in the same coset with the prescribed label is at most \(2\theta+o(1)\). Therefore the conditional retention probability is at least
\[
 1-4\cdot10^{-n}-10\theta-o(1)>\tfrac12
\]
for all sufficiently large \(p\). This argument needs no independence among the five tests.

Multiplying (3) by \(p^{-2}/2\) bounds the expected retained count from below. Since \(\theta=1/32\) and \(q_d\ge1/(4\sqrt d)\), the limiting lower bound is \(50^n/(8192\sqrt d)\). Counts are integers bounded by \(10^{2n}\) after the size tests, so some finite choice attains at least this bound.

## 5. Integer encoding

The selected pairs currently have vector coordinates \(x,y\). Apply the same additive map \(f(v)=\sum_{i=1}^d v_i M^{i-1}\) to each coordinate, with integer \(M>2\max\|D\|_\infty+1\) over the selected differences. Equality of two difference codes implies equality of their first coordinates by reduction modulo \(M\), and the remaining coordinates agree by repeated division. Hence all differences stay distinct, and no test projection cardinality increases because \(f\) is additive. This proves (1). Taking logarithms, dividing by \(n\log 10\), and letting \(n\to\infty\) proves the exponent bound. \(\square\)

[KT]: https://teorth.github.io/optimizationproblems/constants/3c.html
