# Exact inverse design of finite rational moving-plane obstructions for periodic fish currents

Blake Stone — January 1, 2027

## Statement

Let \(n\ge2\). Choose any finite list of oriented rational unit vectors \(p_i=a_i/q_i\in S^{n-1}\cap\mathbb Q^n\), in primitive form with \(q_i>0\), \(\gcd(a_{i1},\ldots,a_{in},q_i)=1\), and \(|a_i|^2=q_i^2\), and choose for each any finite list of phases \(b_i\) modulo \(1/q_i\). Repetitions may be omitted, and the list may be empty. There is a real, smooth, unit-periodic trigonometric polynomial current \(V:\mathbb R^n\times\mathbb R\to\mathbb R^n\), divergence-free in space and with zero spatial cell mean for every time, whose complete list of tangent moving planes \(p\cdot x+t=b\) is precisely the prescribed list and its period translates
\[
                 p_i\cdot x+t=b_i+j/q_i,\qquad j\in\mathbb Z.
\]
The velocity values span \(\mathbb R^n\), and all amplitudes may be made arbitrarily small. In particular every finite subset of rational **oriented** unit directions is exactly realizable as the full nonenhancement set of one such current, with any prescribed finite allowed corrector-support phases in those directions.

By the moving-plane equivalence in the companion paper and the Cardaliaguet–Nolen–Souganidis equality criterion, "nonenhancement" here means \(\overline H(p)=1\), and physical nonenhanced advance is along \(-p\) in our convention. No equality directions with irrational coordinates or unlisted rational directions occur.

## Proof

Index the finitely many prescribed pairs \((p_i,b_i)\) by \(1\le i\le m\), repeating a rational direction for each distinct chosen phase if needed. Define the real nonnegative trigonometric polynomial
\[
 B(x,t)=\prod_{i=1}^m\sin^2\big(\pi(a_i\cdot x+q_it-q_i b_i)\big),       \tag{1}
\]
where the empty product is one. Since \(\sin^2(\pi s)\) is period-one, \(B\) is unit-periodic on spacetime. Its zeros are exactly the union of the prescribed full parallel plane families. Moreover
\[
                       B=0,\quad D_xB=0
\]
on this entire union: every vanishing squared-sine factor has vanishing gradient as well, so every term in the product derivative vanishes there. Let \(\mathcal F_B\subset\mathbb Z^{n+1}\) be its finite Fourier support.

For each \(j\in\{1,\dots,n\}\) choose any nonzero integral spatial vector \(k_j\perp e_j\), possible since \(n\ge2\). For example take the next cyclic coordinate vector. Let
\[
              J_j=\frac{e_j k_j^{\mathsf T}-k_j e_j^{\mathsf T}}
                                  {|k_j|^2}.
\]
This is a real skew-symmetric constant matrix satisfying \(J_j k_j=e_j\). Define carriers \(\theta_j(x,t)=2\pi(k_j\cdot x+L_jt)\), with positive integers \(L_j\) chosen below, and
\[
       V(x,t)=\sum_{j=1}^n \eta_j J_jD_x(B(x,t)\cos\theta_j(x,t)),
                              \qquad \eta_j>0.                \tag{2}
\]
This is a real, smooth trigonometric polynomial. Each summand is divergence-free because the contraction of a skew-symmetric constant matrix with the symmetric spatial Hessian is zero. Its spatial mean is zero at each time because it is a linear combination of spatial periodic derivatives. On every prescribed plane, \(B=D_x B=0\) and therefore \(V=0\). This proves inclusion of the required plane families.

We now prevent cancellation on every other traveling plane. Expanding each cosine into its two complex exponentials, (2) is a sum of \(2n\) Fourier **clusters**, whose potential frequency supports are
\[
                \mathcal F_{j,\sigma}
                   =\mathcal F_B+\sigma(k_j,L_j),
                            \qquad \sigma\in\{-1,1\}.        \tag{3}
\]
A derivative can remove some frequencies but cannot add new ones. Choose a finite \(R\ge1\) bounding \(|k|\) for the spatial parts of all potential indices in (3); this bound depends only on \(k_j,\mathcal F_B\), not on the temporal carrier choices. Also let \(A\) bound the absolute temporal frequencies of \(\mathcal F_B\). Choose all \(L_j\) positive with \(2L_1>2R+2A\) and \(|L_j-L_i|>2R+2A\) for \(i\ne j\), for example by taking a sufficiently large arithmetic spacing and large initial value. Then any index \((k,\ell)\) in one cluster and \((k',\ell')\) in a **distinct** cluster obey
\[
                              |\ell-\ell'|>2R\ge |k-k'|.    \tag{4}
\]
Indeed their signed temporal centers differ by more than \(2R+2A\) and temporal offsets have magnitude at most \(A\); the spatial bound follows by triangle inequality. Thus all clusters are disjoint, and no two frequencies from distinct clusters can have equal projected frequencies on *any* unit traveling plane. The latter assertion follows from the Fourier restriction calculation in the companion theorem: coincidence on \(p\cdot x+t=b\) requires the signed difference of indices to be \((sp,s)\), which has equal spatial and temporal lengths.

Now fix any unit \(p\) and phase \(b\) whose corresponding traveling plane is not one of the prescribed planes. It is not entirely contained in the zero set of \(B\). To prove this, intersect it with the prescribed countable plane union. Any prescribed plane of different oriented direction has a spacetime normal \((p_i,1)\) not parallel to \((p,1)\), so its intersection, if nonempty, is an affine codimension-one subspace of the candidate plane and has zero \(n\)-dimensional measure there. A prescribed plane of the same direction but a different phase is disjoint. Since the candidate is not itself one of the prescribed planes, the countable union of these intersections has measure zero, and some point of the candidate satisfies \(B>0\).

Choose \(j\) with \(p_j\ne0\). The restriction of the positive-carrier cluster of its summand in (2) to the candidate plane is, as a complex exponential polynomial, the function
\[
   \frac{\eta_j}{2} e^{i\theta_j(x,t)}
         \big[p\cdot J_jD_x B(x,t)
                              +2\pi i\,B(x,t)\,p\cdot J_j k_j\big].
                                                                  \tag{5}
\]
The first term in the square brackets is real and the imaginary part is \(2\pi B(x,t)p_j\). At the point of the plane where \(B>0\), this imaginary part is nonzero. Consequently (5) does not vanish identically on the plane. In the restricted Fourier expansion the cluster may have internal projected-frequency coincidences, but at least one of its combined coefficients is nonzero, since otherwise its entire restriction would vanish. By (4) no other cluster has this projected frequency. Linear independence of finitely many distinct exponentials on the plane now implies that the restriction of the complete scalar field \(p\cdot V\) is not identically zero. This proves there are no additional tangent moving planes.

Finally, if the velocity values failed to span the ambient space, some unit \(p\) would have \(p\cdot V\equiv0\), making *every* phase \(b\) a tangent plane for that direction, contrary to the exact finite phase list. The span is therefore full. All \(\eta_j\) may be multiplied by any common positive factor, which preserves exactly the zero-restriction conditions and makes the current arbitrarily small in any prescribed finite collection of \(C^k\) norms.

The exact geometric equivalence \(\overline H(p)=1\) iff a tangent unit-speed plane exists, proved from Cardaliaguet–Nolen–Souganidis in the companion, now gives all the stated inverse conclusions, including the allowed phase support for the traveling corrector measures.

## Scope and antecedents

This is the converse to the finite Fourier/equality-direction classification in the companion *Moving planes are the exact obstructions to periodic strict enhancement: Fourier classification and genericity*. It uses the existing BV traveling-corrector equivalence of Cardaliaguet–Nolen–Souganidis (2011), Theorem 1.4, https://arxiv.org/pdf/1003.4160, the moving-plane obstruction of D. Burago (2026), Lemma 4, https://arxiv.org/pdf/2612.10915, and the companion's conversion to the exact geometric criterion. Existing single translating-pattern examples in both sources are acknowledged. The new scope is the arbitrary finite simultaneous rational inverse design with exact phase families and no additional barriers; we do not claim inverse realization of arbitrary complete effective Hamiltonians, infinitely many prescribed directions, or arbitrary closed phase sets.

Companion (immutable): https://github.com/blakestone-x/math/blob/9a13c182c59e7f1b5fc0fa0b58b7082d30f0eff5/Analysis/Burago-PeriodicSpaceTimeControl-UniformReachableCone-ExactOptimalFishTravel-GEquationLinearRate-20270101/ExactMovingPlaneObstructions-FourierClassification-GenericStrictEnhancement/paper.md .
