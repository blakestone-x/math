# 4. Can optimal prediction depth serve as a clock?

**Finding.** For a particular reversible law, one can recover the number of compositions from a property of the endpoint transformation alone. The proof uses no background spacetime. The property survives a large class of changes of computational primitives. The identification fails in general, even for finite versions of the very same law.

The starting object is a map on possible inputs. The integer \(k\) counts factors in a composition. It has no assigned duration. A separate object, a circuit, is a finite directed acyclic graph with inputs and outputs. Depth measures the longest chain of charged gates. We minimize over **all** circuits for the requested function, including circuits that bear no resemblance to the stipulated factorization. A lower bound concerns alternative predictors. It says nothing by itself about which events occurred.

## A reversible law with a sharp bound

Take \(r\) complex numbers of absolute value one. They are data values, with no interpretation as spatial locations. For an integer matrix \(A\) with determinant \(+1\) or \(-1\), define

\[
  F_A(z)_i=\prod_{j=1}^r z_j^{A_{ij}},\qquad
  F_A\circ F_B=F_{AB}.
\]

The inverse is \(F_{A^{-1}}\). The input distribution is independent uniform phase in every coordinate, equivalently normalized Haar measure. This distribution is invariant because the map is a group automorphism. Write \(M(B)=\max_i\sum_j |B_{ij}|\).

**Model P.** Allow constants, copying, affine combinations and complex conjugation for free. Charge one layer for each binary multiplication on a path. Width is unrestricted. No division, branching or transcendental gates are supplied. Circuits can be specialized to the entire requested matrix \(B\) in advance. For randomized predictors, coins are independent of the inputs and every realization must obey the depth budget. Require each output coordinate to have root mean square error at most \(\varepsilon\), averaging over inputs and coins. Denote the minimum depth by \(D_\varepsilon(F_B)\).

**Theorem 1.** For every \(0\le\varepsilon<1\),

\[
 D_\varepsilon(F_B)=\left\lceil\log_2 M(B)\right\rceil .
\]

*Proof.* A character \(\chi_v(z)=\prod_j z_j^{v_j}\) has frequency vector \(v\in\mathbb Z^r\). At depth zero every term has \(\|v\|_1\le1\). Affine combination takes unions of frequency supports, conjugation negates them and multiplication adds vectors. Thus every term at depth \(d\) has \(\|v\|_1\le2^d\). Choose a row \(v\) of norm \(M(B)\). If \(2^d<M(B)\), orthogonality of distinct characters makes the squared error of any candidate output \(p\) equal to

\[
 \mathbb E_z|p(z)-\chi_v(z)|^2=1+\mathbb E_z|p(z)|^2\ge1.
\]

The inequality holds separately for every choice of coins. In the other direction, compute each row by a balanced product tree of copies of the inputs or their conjugates, padding with ones. All rows can run in parallel. This proves equality. The threshold is sharp since constant zero achieves RMS error one. \(\square\)

This is a depth result. Even the product trees need not be stored at exponential size. Split a list of repeated factors into dyadic blocks, or share identical subtrees. With identical factors grouped together, only \(O(r)\) subtrees per level of a single padded tree can meet a boundary between runs. Each remaining subtree is a repeated power of a single factor and can be shared.

## Allowing arbitrary nonlinear gates

**Model L.** Wires take values in the closed unit disk. Allow *any* binary gate with Lipschitz constant at most two in the maximum of the two input chord distances. Charge one layer per gate. Constants, copying and nonexpanding unary gates are free. Complex multiplication is admissible because \(|uv-u'v'|\le |u-u'|+|v-v'|\) on the disk. This model allows functions far beyond polynomial arithmetic and restricts amplification. It is an alternative to Model P.

**Theorem 2.** For the same input distribution and errors, the minimum depth in Model L satisfies

\[
 \max\{0,\lceil \log_2((1-\varepsilon)M(B))\rceil\}
 \ \le D^{L}_\varepsilon(F_B)\le \lceil\log_2 M(B)\rceil .
\]

Thus exact prediction has the same optimum, and any fixed RMS tolerance below one changes the bound by at most a constant independent of the matrix.

*Proof.* The circuit output \(p\) for a maximizing row \(v\) is \(2^d\)-Lipschitz for each choice of coins. Put \(c=\mathbb E[p(z)\overline{\chi_v(z)}]\), including coins in the average. Cauchy–Schwarz gives \(|1-c|\le\varepsilon\). Rotate input \(j\) by \(h\,\mathrm{sign}(v_j)\) and call the rotation \(R_h\). Haar invariance gives

\[
 |e^{ihM(B)}-1|\,|c|
 =\left|\mathbb E[(p(R_hz)-p(z))\overline{\chi_v(z)}]\right|
 \le 2^d |h|.
\]

Divide by \(|h|\) and take the limit at zero. Then \(M(B)(1-\varepsilon)\le2^d\). The product tree again supplies the upper bound. \(\square\)

The amplification bound has mathematical content independent of \(k\). If a gate may instead evaluate \(u\mapsto u^n\) for arbitrary \(n\) at unit charge, every fixed-dimensional endpoint above has bounded depth by parallel powering and multiplication. Such gates have unbounded amplification as \(n\) grows. Charging for the bit length of exponents or finite-precision arithmetic would pose different questions.

## What can be recovered from an endpoint?

Define the stable exact prediction depth of a transformation by

\[
 s(G)=\lim_{n\to\infty}\frac{D_0(G^n)}n .
\]

For exact circuits closed under composition the sequence is subadditive, so the limit equals its infimum over positive \(n\). To see this, partition \(n\) into blocks of any fixed length \(b\) and a bounded remainder. The limsup is at most \(D_0(G^b)/b\) for every \(b\). In the two models above the spectral radius formula for a matrix norm gives

\[
 s(F_A)=\log_2\rho(A),\qquad
 s(F_A^k)=k\log_2\rho(A)\quad(k\ge0).
\]

Indeed \(\|A^n\|_\infty=M(A^n)\), and its \(n\)-th root tends to the maximum eigenvalue modulus. The ceiling contributes at most one layer. Both error bounds give the same limiting rate at fixed \(\varepsilon<1\). In exact computation, any fixed reversible change of coordinates \(H\) whose encoding and decoding have finite depth changes the depth of \(G^n\) by at most \(D_0(H)+D_0(H^{-1})\), by composing in either direction. The stable rate therefore survives these changes.

**Conditional recovery.** If an unknown endpoint *map* \(G\) is promised to be a nonnegative power of a specified \(F_A\) with \(\rho(A)>1\), then

\[
 k=\frac{s(G)}{s(F_A)}.
\]

The right side makes no use of a supplied history. It assigns additive length on that cyclic semigroup. Access to the transformation on possible inputs is essential. One observed pair of states can carry no such information, as when all inputs are one. The choice of generator fixes the unit. Nothing here establishes that nature executes the optimal circuit, or that a composition has a particular duration in seconds.

For example, \(F(z,w)=(zw,z)\) is reversible, with inverse \((z,w)\mapsto(w,z\bar w)\). With \(f_0=0,f_1=1,f_{n+2}=f_{n+1}+f_n\), its matrix powers have maximum row sum \(f_{k+2}\) for \(k\ge0\). Thus the exact optimum in both models is

\[
 D_0(F^k)=\lceil\log_2 f_{k+2}\rceil
 = k\log_2((1+\sqrt5)/2)+O(1).
\]

No predictor in either model has sublinear depth at fixed allowed error. The optimum still beats the literal \(k\)-layer implementation at some horizons. For instance \(k=3\) and \(k=4\) both cost three layers. The inverse powers have the same maximum absolute row sums, so this depth cannot distinguish the two directions. The map preserves uniform measure throughout.

## Three obstructions to a universal clock

**1. Finite resolution changes the asymptotic answer.** Restrict every coordinate to the \(q\)-th roots of unity for an integer \(q\ge2\), with uniform input. This is an exactly invariant finite subset, not a model of arbitrary roundoff noise. In Model P the exact formula, also valid for the same RMS tolerances, is

\[
 D_{\varepsilon,q}(F_A^k)=\left\lceil\log_2
 \max_i\sum_j\min_{a\in\mathbb Z}|(A^k)_{ij}-aq|\right\rceil .
\]

Characters now coincide precisely modulo \(q\) in each component. The minimum in the formula chooses the least costly representative, so both parts of Theorem 1 apply. Invertibility modulo \(q\) ensures every row has nonzero norm in this formula. Depth is bounded by \(\lceil\log_2(r\lfloor q/2\rfloor)\rceil\) and returns to zero whenever the permutation returns to the identity. At fixed \(k\) the continuum formula holds for sufficiently large \(q\). Hence for \(\rho(A)>1\),

\[
 \lim_{q\to\infty}\lim_{k\to\infty}\frac{D_{\varepsilon,q}(F_A^k)}{k}=0,\qquad
 \lim_{k\to\infty}\lim_{q\to\infty}\frac{D_{\varepsilon,q}(F_A^k)}{k}=\log_2\rho(A)>0.
\]

The order of limits matters. Sustaining \(d\) layers in this example requires \(q>2^d/r\) for \(d\ge1\). This is a necessary precision condition, not a sufficient guarantee of depth.

**2. Stable depth need not add across distinct laws.** The two integer shears

\[
 U=\begin{pmatrix}1&1\\0&1\end{pmatrix},
 \qquad V=\begin{pmatrix}1&0\\1&1\end{pmatrix}
\]

each have powers of maximum row sum \(k+1\), so each has zero stable rate. Yet \(UV\) has spectral radius \((3+\sqrt5)/2>1\). Conversely, appending \(F^{-1}\) to \(F\) can erase the entire endpoint cost. A history with any number of such pairs and an empty history have identical endpoint maps. No function of the endpoint map can be strictly increasing under all allowed extensions of these histories. A physical record of the pairs would change the state under discussion.

**3. Even a finite, exactly irreducible prefix can unwind.** Consider \(2^m\) bits indexed by binary words of length \(m\), with \(m\ge1\). Let \(S_j\) replace the bit of each word with zero at position \(j\) by its XOR with the partner obtained by flipping that position, leaving the partner unchanged. The \(S_j\) commute across positions and each is an involution. Let \(R\) cyclically permute the index positions and take one fixed rule \(T=R S_1\).

In circuits of arbitrary binary Boolean gates, with wiring and fanout free, put \(a=k\bmod 2m\). The minimum depth for predicting the full state is exactly

\[
 D(T^k)=\min(a,2m-a).
\]

For \(0\le k\le m\), moving rotations through the product leaves a permutation and \(k\) shears on distinct axes. The all-zero word's output is the parity of \(2^k\) independent input positions. Any binary circuit of depth below \(k\) misses at least one of them. Under independent fair input bits its success probability for that output is then exactly one half, even with independent random coins. The \(k\) shears attain the bound. Since \(T^m=\prod_j S_j\), \(T^{2m}=I\). The inverse rule likewise sweeps distinct axes in its first \(m\) applications, giving the descending half of the formula. This example trades an exponentially large input for a length-\(m\) interval of exact depth growth. Even there, the all-ones index always retains its own bit, so predicting just that observable costs zero.

## Prior work and what follows for physics

- [Hasselblatt and Propp, *Degree-growth of monomial maps*, Theorem 6.2](https://arxiv.org/pdf/math/0604521) obtain log spectral radius for the algebraic entropy of projectivized monomial maps. The calculation here uses an explicit predictor cost and a different finite-step norm. The spectral growth mechanism is established prior work.
- [Moore, *Quasi-Linear Cellular Automata*](https://arxiv.org/abs/adap-org/9701001) constructs parallel shortcuts for particular cellular automata. [Israeli and Goldenfeld, *On computational irreducibility and the predictability of complex physical systems*](https://arxiv.org/abs/nlin/0309047) study predictable coarse descriptions of cellular automata. Both motivate specifying the rule, the observable and the permitted operations.
- [Doron-Arad and Mossel, *The Three-Body Problem is Computationally Hard*, Theorem 1 and Corollary F.3](https://arxiv.org/pdf/2612.22767) report PSPACE-hardness for approximating a pairwise distance with rationally specified Newtonian data. The paper includes planar collision-free instances at a fixed prediction time, with instance-dependent mass ratios. A general polynomial-time algorithm for the stated task would imply P = PSPACE. The parameter here is input bit length. The result provides neither an unconditional lower bound linear in elapsed seconds nor a typical-case claim about astronomical systems. Newtonian time already enters the equations.

**Conclusion.** The positive theorem recovers an additive count in a specified family with a specified set of operations. A geometric or experimental argument would still have to identify a persistent physical record, justify the allowed operations and the precision limit, and show that independent clocks agree along comparable histories. No physical metric, universal rate, causal orientation or progression of a present moment follows from these prediction bounds alone.
