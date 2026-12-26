# Independent audit of the stable critical law

26 December 2026. I reviewed the 485-line power-tail version of
stable.tex with SHA-256
bf868b786d0cf9620880c1aabae83c96a7acc03bb2bc1dfc1e740a129d3d96f8
before the extension to regularly varying truncated moments. The line
ranges below refer to this version. I checked the stable law, the endpoint,
the largest-child estimate, the lattice limit and the tree.
I found no blocking gap. My own contribution renewal.tex needs separate
independent review. Its finite product identities are among the checks
in [check-stable.py](check-stable.py).

## Prior results and comparison

* Chen and Shi, [arXiv:2006.06140](https://arxiv.org/abs/2006.06140),
  Theorem 1.1, assume a critical fixed integer arity, a positive chance of
  an initial value at least two, and tilted masses asymptotic to
  \(c k^{-\alpha}\) with \(2<\alpha<4\). They prove two-sided order
  \(n^{\alpha-2}\) for the product with exponent \(m-1\) over \(0\le j<n\).
  They credit Collet et al. for most of this prediction and earlier partial
  proofs. Theorem 1.2 imposes an exponential moment beyond \(m\). Neither
  theorem gives the local limit here. The upper bound in Lemma 5.1 is
  \(C_m n^2/\sum_{k=2}^{3n} k^3 f_0(k)\), applicable at criticality.
  The proof uses their (5.1), so this audit relies only on its critical
  application. This gives the upper order at the logarithmic endpoint.
* In Chen, Hu and Shi,
  [arXiv:2306.12717](https://arxiv.org/abs/2306.12717), proof of
  Lemma 2.3, (2.10)–(2.12), differentiation gives exactly the nonincreasing
  normalized derivative combination required for the truncated law.
  The lemma is stated for a subcritical mixture with a fixed positive part.
  Applying the displayed derivative inequality directly avoids any need
  for uniform constants in the mixture statement.
* Chen, Dagard, Derrida and Shi,
  [arXiv:2001.00853](https://arxiv.org/abs/2001.00853), (34)–(47),
  predict the same equation, Bessel representation, relation
  \(\alpha=1+\sqrt{1+2V(0)}\), and the same normalization just before
  (68). Their conclusion items (i) and (ii) explicitly ask for a proof
  of positivity for \(2<\alpha<4\) and of the observed convergence.
  Equations (68)–(72) predict the nonuniform branching mechanism.
  The argument here proves the lattice claim for fixed arity. This
  comparison leaves convergence of arbitrary solutions of their
  continuum PDE open.
* Derrida and Shi, [arXiv:2005.10208](https://arxiv.org/abs/2005.10208),
  Section 8, state the survival prediction with constant
  \(\alpha(\alpha-2)/2\). I checked the PDF and TeX source. Their (38)
  includes an additional factor four conflicting with this prediction
  and with (39). Their section allows \(\alpha=4\), though the product
  estimate in (42) is supported by the cited Theorem 1.1 only on the
  open interval. At \(\alpha=4\) the upper bound in Chen and Shi Lemma 5.1
  already rules out order \(n^2\) for this power tail. These comments
  concern the arXiv version.
* The latest fixed-arity paper located in the arXiv searches was
  [arXiv:2612.25036](https://arxiv.org/abs/2612.25036), Theorem 1.3,
  which assumes an exponential moment beyond \(m\) and obtains two-sided
  bounds for survival. I also checked searches using “coalescence equation”
  and “stable Derrida”. The random-arity, continuous-time and solvable
  models located there have different dynamics. This search cannot rule
  out all earlier proofs of profile positivity, Bessel identities or
  parallel work on the lattice limits.

## Product and entrance, lines 47–181

Writing \(g=g_j\), the critical identity \(a M_{1,j}=g\) bounds
\(g\le m^{1/a}\) by applying Jensen to \(m^{-X_j}\) under the tilted law.
At \(r=2\) deleting values above \(n\) changes the defect by \(O(n^{-2})\).
The product bound keeps the truncated defect \(O(1/\log n)\) up to time
\(n\), giving a positive lower bound for its first tilted moment.
In lines 65–67 both subtracted terms in the cited derivative recursion
are nonnegative by \(ma\bar G_j'(m)\le\bar g_j\). The third factorial
moment controls the ordinary tilted third moment away from 1 and 2,
which cost at most a constant. Hölder gives
\(\bar M_1^3\le(\bar g_j-\bar p_j)^2\bar M_3\).
Taking differences of the square root of the product gives the lower
order \(n^2/(1+\log n)\). On a dyadic time interval the product ratio
bounds the sum of the \(h_i\), hence the one-sided growth factors.
Averaging and the exact recursion for \(h_i\) give both remaining bounds.

For \(u=(D-sg)/(aN)\), expanding
\(e^{s/N}((g+u)^m-p_j^m)/m+p_j^m\) gives \(g^aD\) after compensation.
The quadratic numerator is
\[
 g^{a-1}(D-sg)^2+2s g^a(D-sg)+(a/m)s^2(g^m-p_j^m)
 =g^{a-1}D^2-s^2g_{j+1}.
\]
The remainder after rescaling is uniformly \(O_s(N^{-2})\) since
\(D\le sg\). No moment beyond the first tilted moment is used.
The two-frequency subtraction cancels the entire \(g_{j+1}\) term.
The sign follows from monotonicity of \(D(s)/s\). The initial integral
after interchanging positive integrals gives
\(\Gamma(2-r)\int_0^1 v^{r-1}(1-v)dv=\Gamma(2-r)/(r(r+1))\).
At the endpoint the cubic coefficient is \((s-d)/6\), the fourth-order
error costs \(O(N^{-2})\), and the tail does too. For \(j\le N\)
the sum of the divided remainders times \(b(N)\) tends to zero,
including at \(r=2\) where \(\sum_j1/P_j<\infty\).

The difference of the two compensated functions divided by \(x\)
is strictly positive and tends to \(1/d-1/s>0\) at infinity.
This justifies the tail estimate at \(R\) using \(N=R\).
Backward integration drops a positive quadratic with the correct sign.
For \(r=2\), \(P_j/P_N\lesssim w^2(1+\log(1/w))\lesssim w\) and
\(P_j N^{-1}\sum_{i\ge j}1/P_{i+1}\lesssim w\), \(w=(j+1)/N\).
For \(r=1\) the single logarithm is essential. Squaring leaves an
integrable error at zero after division by the product. The separate
one-frequency argument requires \(r<1\), as stated.

## String and profile, lines 183–303

In the single-frequency case \(W=D/B\), \(A=B\). At \(1\le r\le2\)
integrate \((E_s/B)'=(s^2E_s^2-1)/(2B)\) backwards.
For \(r=1\), \(E_s\) has order \(t\log(1/t)\). For \(r>1\), it has
order \(t\). In both cases \(E_d/E_s\to1\) since \(E_d-E_s=O(t^r)\).
Differentiating \(\log A\) gives \(U_d-H\) almost everywhere.
Consequently \((U_s-U_d)/A\) solves the required Riccati equation with
parameter \(\lambda=s^2-d^2\). Each fixed \(d>0\) gives every
\(\lambda>0\). Both \(A\) and \(1/A\) are integrable at zero, including
the borderline \(A\asymp1/(t\log^2(1/t))\). At infinity \(A\ge d^2 B\)
puts the entire half-line in the string coordinate.

In [Kwaśnicki and Mucha, arXiv:1707.02475](https://arxiv.org/abs/1707.02475),
Theorem 3.1 requires a nonnegative locally integrable string density
including at zero. With \(dx=A\,dt/2\) the density \(A^{-2}\) qualifies.
Exponentiating minus the integral of the nonnegative Riccati function
gives a positive normalized nonincreasing solution with right derivative
\(-W(0+,\lambda)\) and nonnegative limit at infinity. Uniqueness up to
null sets suffices since \(t(x)=2\int_0^x\sqrt\rho\) recovers time.
For equal \(A\), two possible \(U_d\)'s differ by a constant times
\((B_1B_2)^{-1/2}\). Both are \(o(t^{-r})\) even at \(r=1\), giving zero
difference. Homogeneity yields the claimed self-similar solution. The
one-sided time estimate upgrades integral convergence of \(H_N\) to local
uniform convergence and gives \(nq_n\to0\).

The limiting transform is continuous at zero because \(0\le D(1,s)\le s\).
The Riccati equation yields \(F-F'=(C_r-F-F^2/2)/s\). Laplace uniqueness
after an exponential weight gives the measure identity. Its density
becomes continuous once absolute continuity is known. A first zero
would have negative derivative, impossible for a nonnegative solution.
The decaying solution is \(\sqrt t K_\nu(st/2)\). I obtained the same
small-argument coefficients, including \(-s^2\log s/2\) at \(\nu=1\)
and \(D_*(s)=s^2/(s+2)\) at \(\nu=3/2\).
The entry condition gives \(1/(ac)\) and \(3/(2ac)\) in those two cases.
For \(r\ne1,2\), gamma duplication gives
\(2^{-r}\sqrt\pi\,r(r+1)/(\Gamma((r+1)/2)\Gamma(1-r/2))\) divided by
\(ac\). These constants use the power-tail normalization. Changing
to \(b(x)=x^2/(1+\sum_{k\le x} k^3 f_0(k))\) multiplies the product
constant by \(c/(2-r)\) for \(r<2\) and \(c\) for \(r=2\).

## Largest-child proof, lines 305–425

* The shifted block \(l\le j+1<2l\) includes zero. All labels at level
  \(j\) are at least \(j+1\). Frozen labels in \([l,2l]\) are bounded
  by \(Cq_{v-1}\), and the active ones at time \(2l\) have bounded
  first moment after translation since the translated mass costs
  \(O(l/l)\). The cutoff \(R\ge4l\) ensures \(R-2l\ge2l\).
* For a fixed positive parent value \(x\) the tilted recursion is
  \(1/m\) times the input product summed over all tuples of sum \(x+1\).
  On each tuple the tie weights over maximal coordinates sum to one.
  Symmetry assigns exactly \(1/m\) of the full sum to the first
  coordinate, including ties. Integrating the \(a\) siblings divides
  by \(g_j^a=P_{j+1}/P_j\), giving the conditional identity by backward
  iteration. An intermediate \(z_j\le0\) has zero weight. The terminal
  value is \(K-n\) and the initial one \(K-\sum S_j\).
* Reading backward through the first crossing, every selected index
  satisfies \(C_j\) with strict inequality, including the crossing.
  If a block carries at least \(e_lK\) and its largest summand is below
  \(e_lK/2\), twice the sum over distinct unordered pairs is at least
  \((e_lK)^2/2\). The dyadic sum of \(e_l\) can be made less than
  \(1/2\), and both large thresholds exceed \(4l\) for small fixed
  \(\delta\).
* Conditioning at time \(j\) leaves later vectors fixed. Selection and
  the maximum rule force \(z_j\ge(K-j-\sum_{i>j}S_i)/m\ge K/(3m)\).
  For \(d\ge1\) positive siblings the sum of labels is
  \(K+dj-\sum_{i>j} S_i\). In the coupled array of later vectors the
  right side increases by \(d+S_{j+1}>0\). Each tuple occurs at most
  once per block for each fixed \(d\). The different conditional sums
  may be evaluated on the same full array by linearity. The later sum
  multiplying the second mark is bounded pointwise by the sum over the
  whole block in this array, even though the time-\(j\) vector was
  integrated out of its conditional sum. No independence between the
  conditional sums is assumed.
* The first mark uses two distinct tail envelopes. The second uses
  one tail, a bounded sibling first moment and the outer mean
  \(\mathbb E\sum_{i\in I_l}S_i=|I_l|\le l\).
  Relative to \(1/(K^2 b(K))\), the costs are
  \(O((l/K)^{r/2-(1+r)\theta})\) and \(O((l/K)^{1-2\theta})\).
  Both exponents are positive. For later times the characteristic
  argument costs \(O(l^{-2})\) on each block, giving \(O_\delta(K^{-2})\).
  With general regular variation one can replace \(1+r\) by
  \(1+r+\eta\) in the first estimate using Potter bounds and shrink
  \(\theta\). The assumption \(f_0(K)\lesssim1/(K^2 b(K))\) is used
  for the small total shift. Irregular inputs need an additional
  argument at this step.

## Lattice and tree, lines 427–485

The early bound is uniform since \(P_{\lfloor\epsilon n\rfloor}/b(K)\)
is \(O(\epsilon^{r/2})\) for \(K\ge n\) in the limit. For fixed positive
cutoff the higher arities cost \(O_\epsilon(n^{-3})\). In arity two each
pair fixes exactly one interaction time. The omitted terms in a strip of
mesh \(\gamma\) cost \(O_\epsilon(\gamma^2)\) after rescaling per block.
The coefficient after restoring normalization is \(1/2\).
Differentiating \(t^{-2}V_r((z-t)/t)\) gives
\((v_t*v_t)(z-t)/2\). The weak limit and point estimate bound
\(V_r(x)\) by \(C(1+x)^{-2-r/2}\), enough to discard the lower endpoint.
The case \(K/n\to1\) includes the site one, and \(K/n\to\infty\) has
the required uniform decay. Summing \(m^{-k}\) gives \(1/a\), hence
the survival normalization \(a^2 n^2 q_n\).

For the conditioned tree the ratio of the two-child product to the
parent mass has coefficient \(\binom m2/(ma)=1/2\).
The rate vanishes at zero and is continuous on compact ranges of
positive remaining time and bounded mass. For positive mass the
conditional distribution converges by Riemann sums to the normalized
product density. The zero-child and higher-arity estimates in the
finite-moment proof use only uniform upper and lower profile bounds on
such compact sets.

## Finite checks and scope

Run `python3 check-stable.py`. It uses exact rational arithmetic on
nonconstant critical three-point laws. It compares direct recursion
with enumeration of all sibling arrays, including ties, and verifies
the two product-derivative inequalities. It checked 12,960 arrays for
\(m=2,n=5\), 72,900 for \(m=3,n=3\), and 13,824 for \(m=4,n=2\).
These are finite algebra checks. The limiting assertions rely on the
mathematical argument. There is no machine-checked proof or guarantee
of priority.
