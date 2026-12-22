# Commuting-kernel walk inequality and almost-uniform spiders

**Theorem (commuting weighted walk bound).** On a finite probability space with positive masses μ, let B and C be nonnegative symmetric kernels (integral operators with respect to μ), and suppose BC=CB. For every integer p≥1,
\[
 \langle1,C B^p1\rangle_\mu
 \le \int (C1)(x)(B1)(x)^p\,d\mu(x).
\]
Thus the classical walk-versus-degree-powers inequality extends to a commuting nonnegative symmetric degree weight C1. No PSD assumption is made. For C=constant-kernel projection the theorem does not apply unless B commutes; for C=identity this is the ordinary Fiol–Garriga bound (a direct finite kernel identity can represent identity with diagonal 1/μ(x)). For general C the weighted source-specific condition is essential.

**Corollary (all but one arm equal).** A spider with p≥1 arms of common positive integral length a and one exceptional positive integral length b dominates its equal-edge path of length E=pa+b, for all finite hosts. In particular it dominates every odd-edge path of length m≤E, because if E even the spectral power mean applies, and if E odd the normalized odd-to-odd padded sweep applies. For even target m≤E if E odd, this last transitivity is not asserted in general, though see the stronger even-b absolute bound below.

Prior: Fiol–Garriga, Number of walks and degree powers in a graph, Discrete Math. 309 (2009), 2613–2614, https://arxiv.org/abs/1206.0860. Related classical degree-power inequality and path inequalities: Blekherman–Raymond, A path forward, https://arxiv.org/abs/2108.06377. Primary forest order context Behague–Crudele–Noel–Simbaqueba, https://arxiv.org/abs/2305.16542v2. A targeted Dec22 search of spider domination, weighted walk degree powers and commuting kernels did not find this precise commuting-weight bound or all-but-one-equal arm theorem; no external priority claim.

## Directed degree-power walk bound

Let L be an arbitrary finite nonnegative operator on a probability space (state masses ν positive), not necessarily self-adjoint. Set row and column degree r=L1 and c=L*1 (with adjoint relative to ν). Then
\[
 \langle1,L^p1\rangle_\nu\le
 \left[\left(\int r^p d\nu\right)
       \left(\int c^p d\nu\right)\right]^{1/2}
\]
for every integer p≥1. At p=1 equality because ∫r=∫c=total edge mass.

Proof for p≥2: Regard L as nonnegative edge measure η on ordered states: η(x,y)=ν(x)L_{xy} if L_{xy} denotes actual transition matrix entries, row marginal rν, column marginal cν. For i=1,…,p, let
\[
 a_i=(p-1)/(p-i),\qquad b_i=(p-1)/(i-1)
\]
(with endpoint division by zero meaning ∞, and 1/∞=0). They are conjugate. Edge-measure Hölder and then ν-Hölder with exponents p,p/(p−1) give
\[
 |\langle g,Lf\rangle|
 \le \|r\|_{L^p(\nu)}^{1/a_i}\|c\|_{L^p(\nu)}^{1/b_i}
       \|g\|_{L^{p/(p-i)}(\nu)}
       \|f\|_{L^{p/(i-1)}(\nu)}.
\]
Indeed the first bound is (∫r|g|^{a_i})^{1/a_i}(∫c|f|^{b_i})^{1/b_i}, then a_i p/(p−1)=p/(p−i), similarly for b_i. When a_i or b_i=∞, take the corresponding essential supremum first and apply the finite-factor estimate; row/column zeros cause no issue since the edge measure vanishes there. Duality bounds L from L^{p/(i−1)} to L^{p/i} with norm at most the displayed degree prefactors. Compose these p bounds from L∞ to L¹. The exponent sums are \(\sum_i1/a_i=\sum_i1/b_i=p/2\). Apply to the constant function one of L∞ norm1. This proves the directed bound.

## Commuting-square edge-state lift

Let c_C=∫ C1 dμ. If c_C=0, C is zero and the theorem trivial. Otherwise take state space \(\mathcal S=\{(x,y): C(x,y)>0\}\) with probability
\[
 \nu(x,y)=\mu(x)\mu(y)C(x,y)/c_C.
\]
Here B(x,y),C(x,y) denote kernel values, while compositions use μ. Both marginals of ν equal \(\mu(x)(C1)(x)/c_C\) by symmetry.

For states (x,y),(u,v)∈S define the nonnegative transition matrix L, not necessarily stochastic, by
\[
 L_{(x,y),(u,v)}
 = B(y,v)\mu(v)\,
   \frac{B(x,u)\,C(u,v)\,\mu(u)}{(BC)(x,v)}.
\]
When the denominator is zero put the entry zero. If C(x,y)>0 and B(y,v)>0, then (CB)(x,v)≥C(x,y)B(y,v)μ(y)>0. By commutation, the denominator is therefore positive whenever such a row transition can contribute. Conditional on x,y,v, the fraction sums to one over u whenever B(y,v)>0. Hence L1(x,y)=B1(y) and more generally
\[
 L[h(\text{second coordinate})](x,y)=(Bh)(y).
\]
It follows inductively \(L^p1(x,y)=B^p1(y)\).

The column degree relative to ν equals B1(u) at state (u,v). Indeed compute
\[
 \sum_{x,y}\nu(x,y)L_{(x,y),(u,v)}
 = \nu(u,v)\sum_x\mu(x)B(x,u)
   \frac{\sum_y\mu(y)C(x,y)B(y,v)}{(BC)(x,v)}
 =\nu(u,v)(B1)(u).
\]
The ratio equals one by commutation. For any x with B(x,u)>0 and C(u,v)>0, its denominator is positive because the sum defining BC includes term μ(u)B(x,u)C(u,v); all other x contribute zero and can be omitted. Symmetry of B identifies the last sum as B1(u).

Thus r(x,y)=B1(y), c(x,y)=B1(x), and their moments under ν coincide:
\[
 \int r^p d\nu=\int c^p d\nu=
 \frac{\int (C1)(x)(B1)(x)^p d\mu(x)}{c_C}.
\]
The directed walk bound now gives
\[
 \frac{\langle1,C B^p1\rangle}{c_C}
 =\langle1,L^p1\rangle_\nu
 \le \frac{\int (C1)(B1)^p d\mu}{c_C}.
\]
This proves the commuting-kernel theorem.

## Graph application and normalization

Let A be the probability-normalized host adjacency operator. For given arm lengths a,b set B=A^a and C=A^b, which are nonnegative symmetric and commute. Root integration in the spider gives ∫(A^b1)(A^a1)^p, whereas the E=pa+b-edge path density is <1,A^{pa+b}1> = <1,C B^p1>. Equal source/target edge count gives domination by the theorem. For odd m≤E, compare the E-path to m: even E uses the spectral absolute-power mean; odd E and odd m use the forest LP padded sweep (monotone 0..m, E−m backtracking traversals on uniformly chosen edge, uniform edge loads E/m, terminal charge−1 fits occupancy cap). Compose.

All proofs are finite exact inequalities and no numerical evidence is used. For a bounded nonnegative symmetric graphon A, the same powers conclusion follows by approximating A in L¹ by finite symmetric step kernels with common bound, since fixed finite graph densities are continuous in L¹ for uniformly bounded kernels. This uses commuting powers of the same approximant, so no need to approximate arbitrary commuting pairs while preserving commutation.

## Stronger absolute bound if exceptional arm b even

From /agent_notes/tree-fractional-walk-bound-0852.md weighted starting vector inequality, for any strictly positive f and real s≥2,
\[
 \langle f,|B|^s f\rangle\le\int f^2(Bf/f)^s.
\]
Let b=2c even, p≥2 equal arms length a, f=A^c1, B=A^a. On nonisolated support f>0 and zero-degree isolated vertices contribute zero. Then
\[
 \langle1,|A|^{pa+2c}1\rangle=\langle f,|B|^p f\rangle
 \le\int f_{a+c}^p f_c^{2-p},
 \quad f_j=A^j1.
\]
Pointwise Jensen under the stochastic row of A^c (normalized by f_c) gives \(f_{a+c}^p f_c^{2-p}\le f_c A^c(f_a^p)\). Integration and self-adjointness make the last expression ∫f_{2c} f_a^p, exactly the spider density. Thus this source dominates every path m≤E in either parity, since absolute spectral power means compare the target to absolute E-moment. The commuting-kernel proof is what covers odd exceptional arms for odd targets without requiring the absolute comparison (which is false for some heterogeneous spiders on imbalanced bipartite hosts).

No claim for >1 exceptional arm, arbitrary unequal arms, or universal linear threshold. Independent audit requested.