# Why finite passive circuits also separate

## 1. Robustness against distant equilibria

Consider the two designs from [the wider contact](cap.md) and [the thin contact](thin.md). Write $D=(D_{ij})$ for the matrix of transmission probabilities, fixed in the energy coordinates of those proofs. The temperature pair is $(2,1)$ and $V$ is the same positive fixed voltage. For reciprocal probability matrices define the distance
$$
 d(D,\widetilde D)=
 \sum_{i<j}\int_{\mathbb R}(1+|E|)|D_{ij}(E)-\widetilde D_{ij}(E)|\,dE.
$$
Assume the same four terminals, one mode each, the same inventory law, and a fixed measurable unitary scatterer independent of the state. Diagonal transmissions follow from the column sums. One could also vary the temperature and voltage parameters in a sufficiently small neighborhood of their given values, keeping them fixed across the comparison.

**Proposed theorem.** For each design, every sufficiently close reciprocal device has an attracting periodic orbit at the specified zero gate with positive mean power and heat. At its own mean heat cap the orbit beats the entire closed convex hull of all steady outputs and the origin, with a power margin greater than $3\cdot10^{-13}$. For the thin contact the relative margin exceeds $0.70$ parts per million of cycle power. In each case finite symmetric rational inner scatterers with the same four ports are included. There is no effective tolerance or sufficient pole count in this theorem.

### Local part

Take a convergent sequence of transmission laws. On any compact subset of positive-temperature states and bounded lead parameters the vector fields and output functions converge in $C^1$ in the state variables. In fact the Fermi functions and their first state derivatives are uniformly bounded on the entire energy axis there, and the two inventory moments cost at most the weight in $d$. The change from inventory to physical state coordinates is smooth. Take a small transversal disk to the [hyperbolic attracting orbit](../2026-12-20-gate/cycle.md). Its return map persists in $C^1$ by finite-time continuous dependence and transversality. The fixed point continues with all transverse multipliers inside the unit circle, and the periods and both mean outputs converge.

### No maximizing sequence can escape in gate

At an equilibrium use $I_H=-I_C$, with currents positive out of the leads. Write $S=P-\kappa Q$, with $\kappa=1/4$ or $.23$ as appropriate. Entropy production gives
$$
 S\le (1-2\kappa) V I_H,\qquad
 I_H\le\min\left\{
 \int f_H\sum_{j\ne H}\widetilde D_{Hj},\
 \int(1-f_C)\sum_{j\ne C}\widetilde D_{Cj}\right\}.
$$
The first bound on current tends to zero when the gate tends to minus infinity, the second when it tends to plus infinity. Both statements follow from dominated convergence for the fixed limiting transmissions and the vanishing unweighted errors. Hence $\limsup S\le0$ along such sequences. With varying lead data use $1-\kappa/\eta_C$ in the first inequality, where $\eta_C$ is the corresponding Carnot efficiency. Its sign remains positive.

### No missing limit in probe state

Write $b$ for the positive steady bound of the appropriate design. Suppose there are equilibria with scores tending to a value strictly above $b$. Scores are bounded above by the preceding current estimate, so a violating subsequence suffices. Pass to convergent bounded gates. Replacing the transmissions by the limiting rectangular bands changes every particle and energy balance by $o(1)$, **uniformly in the probe states**, since occupations are between zero and one. The same applies to both hot observables. Furthermore delete the direct hot-to-cold term from each actual device, leaving probe balances unchanged. The reciprocal entropy inequality still holds by summing only remaining pairs. Passing to the limit gives precisely $(r-2V)X+e\ge0$ in the notation of the wider-contact proof. This avoids multiplying a small balance error by a potentially unbounded probe logit.

Pass to simultaneous limits of the finitely many band averages, currents and centered moments used by the projection. All linear balance identities hold in this limit. Monotonicity inequalities hold with weak signs. The exterior exclusions using just these quantities therefore apply unchanged, including the thin contact's upper bound on $e_Y$ from monotonicity. It remains to justify inverse logits and derivatives in the projection for the central panels and for any thin-contact exterior panels requiring subdivision.

The key property of both verifiers is that **every call to the inverse logit brackets its input strictly inside $(0,1)$**. Consider any closed panel containing the limiting inputs. For each probe average used in such a call, take points in its band hull giving the actual average along the sequence, by continuity. Pass to convergent subsequences of those points. When two limiting averages from separated bands are strictly interior, their logits are finite. Their difference divided by the corresponding energy difference gives the limit of the inverse temperature. This is finite and nonnegative. The affine logit then converges on compact energy intervals. The argument remains valid when the limit has zero slope.

The flank and $y$ averages bound the first slope, that of $B$. All ensuing derivative and centered moment estimates there pass to the limit. For $A$ use the $p,a$ averages, first tightening the $p$ bound with $x,a$ when called for. At each stage either a closed interval intersection is empty, excluding the limit, or the next logarithm has the stated strict bounds from the checker. These are finite operations on the limiting data. It is unnecessary that the approximate balances at finite indices pass a test for exact roots. In particular a zero-temperature sequence with just one partially occupied window cannot survive the two separate interior tests.

The exterior subdivisions all end by exclusion. In the central panels residuals are smooth in the four limiting logit coordinates, and any surviving limit must be an exact zero. The contraction test covers even zero slopes and in fact enforces strictly increasing logits at every such zero. The central score bound follows, a contradiction. Thus the limiting upper bound on all steady scores is at most $b$. This is also true on the closed convex hull with idling, since $S$ is linear and $b>0$. The strict margins for the two ideal cycles and continuity of their means prove the claim.

## 2. A symmetric rational family

For each of the seven bands let $e_j,a_j$ be its center and **half** width and let $X_j$ be its full four-dimensional permutation matrix (including identities on the two unused coordinates). For an even integer $n\ge4$ put
$$
 q_j(z)=1+((z-e_j)/a_j)^n,\qquad
 U_j(z)=\frac{q_j(z) I+i X_j}{p_j(z)}.
$$
Take $p_j$ to have all the lower half-plane roots of $q_j^2+1$ and the same leading coefficient as $q_j$. There are exactly $n$ such roots counting multiplicities since the polynomial is real with no real zeros. On the real axis $|p_j|^2=q_j^2+1$, hence $U_j$ is unitary since $X_j^*=X_j$ and $X_j^2=I$. The functions are analytic on the upper half-plane and tend to the identity at infinity. The maximum principle applied to scalar matrix elements between arbitrary unit vectors proves contractivity there. Define
$$
 U=U_7\cdots U_1,\qquad S_n=U^T U.
$$
The transpose uses no complex conjugation. Thus $S_n$ is rational inner and symmetric. Each $U_j$ has determinant
$(q_j+i)^3(q_j-i)/p_j^4$. Each factor $q_j\pm i$ has $n/2$ lower roots by reflection about $e_j$ for even $n$. The total determinant degree of $S_n$ is $28n$, counting multiplicities. After cancellation every determinant zero is upper and every pole lower.

On the real line ignore an overall unimodular scalar in each stage. Thus we have
$U_j\sim\exp(i\theta_j X_j)$ with $\theta_j=\arctan(1/q_j)$. Away from endpoints the angles converge to $\pi/4$ in the band and zero outside. At most one limiting angle is nonzero. The transpose product therefore tends, up to scalar phase, to $i X_j$ in band $j$ and $I$ elsewhere. A common scalar on all four ports matters here.

There is also a quantitative spectral estimate. With $u=|E-e_j|/a_j$, the absolute angular error is at most $u^n$ inside and $u^{-n}$ outside by the derivative bound for arctangent. Telescoping the unitary product twice bounds the operator error up to scalar phase by twice the sum of these errors. Each probability changes by at most twice the operator error. Thus for the six unordered off-diagonal pairs
$$
 d(D,|S_n|^2)\le 48\sum_j a_j
 \left[(1+|e_j|)\left(\frac1{n+1}+\frac1{n-1}\right)
 + a_j\left(\frac1{n+2}+\frac1{n-2}\right)\right].
$$
Here the square is entrywise in modulus. The bound tends to zero. Consequently all sufficiently high even orders in this explicit family work. No near-optimality of the degree is implied. Causality concerns the scatterer at fixed state. The dynamical model still assumes instantaneous evaluation of Fermi currents, so memory on the scale of the period is a separate physical issue.

The [exact checks](stages.py) with [transcript](stages.txt) verify the stage algebra at four even orders, six finite products with nonidentical stage angles and the weighted bounds at four orders per design. They do not measure a gain at any of those orders.

## 3. An escape lemma even for unbounded voltage

For reuse in a comparison that varies both potentials, suppose $D_n\to D$ in $d$, with the limit's off-diagonal entries integrable with finite first absolute moment. Let $T_H,T_C$ be fixed. At arbitrary equilibria with $|\mu_H|+|\mu_C|\to\infty$,
$$
             \limsup P\le0,\qquad
             \limsup(P-\kappa Q)\le0
             \quad(0\le\kappa\le\eta_C).
$$
This assertion also holds for any fixed finite reciprocal network with any number of internal reservoirs and fixed mode counts, using the corresponding summed transmissions.

Indeed write $\mu_- \le \mu_+$ for the potentials in increasing order. For positive power the lower-potential lead must emit net particles and the higher must absorb them. Thus $P$ is at most the voltage magnitude times either the occupied supply of the former or the empty capacity of the latter, weighted by the respective contact transmissions. Put $R=\max(|\mu_-|,|\mu_+|)$. Then either $\mu_-=-R$ or $\mu_+=R$. For that lead on $|E|\le R/2$ the relevant occupation or vacancy is at most $\exp(-R/(2T_H))$, while the voltage magnitude is at most $2R$. The remaining bound on the tails is at most
$$
         4\sum_{i<j}\int_{|E|>R/2}|E|(D_n)_{ij}(E)\,dE ,
$$
which tends to zero by weighted convergence. The entropy inequality gives the second assertion. The first absolute moment assumption is used here. A statement for every rational network with unrestricted tails would require another argument.
