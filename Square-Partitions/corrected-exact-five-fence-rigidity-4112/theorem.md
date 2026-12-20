# Corrected exact-five fence rigidity: winding two and a two-case reduction for winding one

**Theorem.** On a strictly convex \(C^2\) arclength oval with a global proper fixed-length chord successor, exact period five and winding two force a disk. In winding one, a nonround example, if any, must have exactly 20 or 70 marked repeat events. No existence or exclusion of those two cases is claimed.

## The error and surviving claims

In the [historical argument and its correction](../global-exact-five-fence-rigidity-3966/CORRECTION.md), the checker variable \(\ell\) is the index of the *singleton edge*: it is the unique index at which the rank vector does not change in a double crossing. Reversal fixes this index, so on the cyclic turn word the correct reflection is \(u_i=u_{2\ell-i}\), not \(u_i=u_{\ell-i}\). The companion exact checker does show that successive singleton indices advance by \(p\) mod five. Applying that result to the reflection index instead loses a factor of two.

The arclength C² proof of the monotone successor and the [3964 rank census](../period-five-rank-monodromy-3964/theorem.md) are not affected. The unconditional exact-five disk claim of 3966 does not follow from the published rotation calculation. In particular the corresponding C² exact-five claim and any *nonround five-returns must be finite* corollary invoking 3966 should be narrowed to the winding cases justified below. The odd-order exact-or-isolated dichotomy itself, transfer proof 4091, near-equal simple/quadratic results, effective order bound, and near-disk rigidity 4102 are independent.

## Corrected geometric reflection

Assume exact five, least winding \(p=1,2\), \(C^2\) arclength, and the proper successor. As in 3966, write \(\theta_i=f^i(\theta_0)\) for lifted normals (if curvature vanishes, conjugate the arclength map by the strictly increasing normal homeomorphism), and \(\tau=\frac15\sum_{i=0}^4\theta_i\). The arclength proof makes each derivative \(x_i>0\); no two adjacent angular rates are zero by the differentiated contact law, so \(\tau\) is still a local \(C^1\) coordinate. With normalized rates, the positive eigenline of the odd product supplies the locally analytic ODE in 3966. This part does not require the faulty indexing.

Fix a palindromic event at \(\tau_0\); its singleton edge has index \(\ell\). The vertex reflection permutation is \(i\mapsto2\ell+1-i\). Its adjacent endpoint pair \(\ell,\ell+1\) exchanges, so reflect across the line through its midpoint with direction \(n(a)\), where \(\theta_i+\theta_{2\ell+1-i}=2a\). Averaging over \(i=0,\ldots,4\) gives
\[
 a=\tau_0+\pi p(2\ell-3)/5 \pmod{\pi}.
\]
The chord identities and the equal turns at paired edges propagate this reflection to all marked vertices. The normalized ODE in 3966 (using the corrected reversed index throughout) then extends it globally: reverse time \(\tau\mapsto2\tau_0-\tau\), reverse the vertex indices as above and reflect both normal angles and points. The equal turn transfers are symmetric under endpoint exchange; the reversed rates lie on the same simple positive eigenline and have the same angular normalization. The initial data agree at the mark; local uniqueness and global continuation give a physical reflection of the wall which reverses the successor.

Every rank event is a double palindrome, so every event has such a global reflection. The reflection preserves the rank-event set and reflects \(\tau\) at its own event. Consecutive spacings are thus equal, \(2\pi/N\); write \(N=10k\). As the true singleton index increases by \(p\) at each event, the corrected axis increment is
\[
 \Delta a=2\pi/N+2\pi p^2/5 \pmod\pi.
\]
Composition of consecutive axis reflections yields a physical rotation of turn fraction \((1+2p^2k)/(5k)\). In the 3964 congruences \(k\equiv2\pmod5\) for \(p=1\) or \(k\equiv3\pmod5\) for \(p=2\), so \(1+2p^2k\equiv0\pmod5\). Its reduced denominator is exactly \(k\) because it is coprime to \(k\) and \(5\) is coprime to \(k\). The axes are not parallel since \(k>1\). Thus we get commuting \(k\)-fold physical symmetry, not the order-\(5k\) rotation claimed in 3966. Commutation follows because both reflections reverse \(f\). Center the wall at the center of this finite rotation group (its fixed point).

## An odd-order rigidity criterion with commuting rotational symmetry

Let an exact odd-\(q\) proper successor of reduced winding \(p/q\in(0,1/2)\) commute with a physical rotation of order \(k\), center at the origin. Put \(U=2\pi p/q\), \(D=2\pi/k\), \(a_0=\lfloor kp/q\rfloor\), \(r=kp\bmod q\). The canonical normal mean \(\tau=q^{-1}\sum_{i=0}^{q-1}\theta_i\) is a strictly increasing homeomorphism conjugating \(f\) to addition of \(U\). It conjugates the physical rotation by \(D\) to addition by \(D\) in the canonical coordinate as well: commutation on the circle lifts exactly (iterate \(k\) times to kill a possible \(2\pi\) multiple), so each \(\theta_i\) increases by \(D\). If \(r=0\), \(f\) is addition of \(U\) in the original normal coordinate, and the constant-turn chord law gives disk. Otherwise, the order in the canonical coordinate bounds every normal turn by \(a_0 D<u_i<(a_0+1)D\). Thus \(u_i=a_0D+v_i\) with \(0<v_i<D\) and \(\sum_i v_i=rD\).

The support function \(h\) is \(C^1\) in normal coordinates because a strictly convex oval has a unique continuously varying support point \(X(\theta)\), and the envelope derivative is \(h'(\theta)=X(\theta)\cdot T(\theta)\). No strictly positive curvature is needed. It is \(D\)-periodic by rotational symmetry. Projecting the chord law on its midpoint normal annihilates the chord right side and gives the exact identity
\[
 h'(\theta_i)+h'(\theta_{i+1})
   =\cot(u_i/2)\,[h(\theta_{i+1})-h(\theta_i)] .
\]
Here \(X=h\,n+h'\,T\) and the two tangent coefficients are \(+\sin(u_i/2)\) and \(-\sin(u_i/2)\). The odd alternating sum around the actual exact orbit gives
\[
 |h'(\theta_0)|\le \frac12\sum_i v_i\cot((a_0D+v_i)/2)\ \|h'\|_\infty .
\]
Indeed each \(h\)-difference can be measured on the interval of length \(v_i\) after discarding \(a_0\) full periods. For \(z=(a_0D+v)/2\), the second derivative of \(v\cot z\) is \(\csc^2z[-1+(v/2)\cot z]<0\) on the allowed proper range, since \(z\cot z<1\). Jensen and the mean turn yield \(\frac12\sum_i v_i\cot(u_i/2)\le(rD/2)\cot(U/2)\). Hence **if \(k>\pi r\cot(\pi p/q)\)** the support function is constant, giving a disk.

## Consequences for exact five

In winding two the corrected symmetry has \(k\equiv3\pmod5\), \(k\ge3\), hence \(r=1\). The criterion holds since \(\pi\cot(2\pi/5)<3\). Alternatively \(a_0/k\ge1/3\) gives the direct contraction \(\pi/(3\sqrt3)<1\). Thus exact-five winding TWO still forces disk under the C² arclength assumptions (with the existing C² upgrade of the 3964 rank hypotheses).

For winding one the corrected symmetry has \(k\equiv2\pmod5\), \(r=2\). For \(k\ge12\), \(a_0/k\ge1/6\); the direct contraction is at most \(\pi\sqrt3/6<1\), or use the general criterion. A hypothetical nonround exact-five successor in winding ONE must therefore have \(k=2\) or \(7\), i.e. \(N=20\) or \(70\). The described argument does not rule these out. This is not a construction of either wall, not a denial of the original conjectured rigidity, and not a claim about nonexact five-return sets.
## Regularity and verification

The C² arclength carryover of the rank census is checked without curvature derivatives: 4072 gives an increasing C¹ arclength successor, so the arclength velocities are positive and the normal rates are nonnegative. The nonvanishing comparisons in 3960 and 3962 require only these signs (the middle-edge sum is positive; the singleton gives equal positive rates on its endpoints; and the winding-two strict comparison already rules out the zero numerator). For equal turns use 4084. The rank enumerations and actual singleton-index shifts were replayed independently. The corrected axis formula, the support-function contraction, and the use of strict inequalities were checked separately. No external peer review or claim for arbitrary shares.
