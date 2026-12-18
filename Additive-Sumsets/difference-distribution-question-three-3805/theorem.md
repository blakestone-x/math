# The local and global distribution of differences in random iterated sumsets

Addresses both the local counting and distributional parts of [Awan, Miller, Nguyen, Senger and Wong, §5.2 Question 3](https://arxiv.org/html/2611.07303v2), for fixed \(h\ge2,k\ge3\). The already-solved Question 4 about multiplicities is distinct. Independently cold audited. No priority or external-review claim.

Write \(D_h=\{v\in\mathbb Z^k:\sum_i v_i=0,\ 0<d(v):=\sum_i v_i^+\le h\}\), and let \(U_h\subset D_h\) be the primitive vectors, **with both signs**, where primitive means \(\gcd(v_i)=1\). Let \(P=\{x\in\mathbb R^k:0<x_1<\cdots<x_k<1\}\), and set
\[
 S_u(y)=\frac{\operatorname{vol}_{k-1}(P\cap\{x:u\cdot x=y\})}{\|u\|_2}.
\]
For every integer \(t\ne0\), uniformly in \(t\) and \(q\ge k\), the source's count satisfies
\[
 N_{h,k}(t;q)=q^{k-1}
 \sum_{u\in U_h}
 \sum_{\substack{1\le c\le \lfloor h/d(u)\rfloor\\ c\mid t}}
 S_u\!\left(\frac{t}{cq}\right)+O_{h,k}(q^{k-2}).
\]
At \(t=0\), replace the inner sum by one term at \(y=0\) and retain one sign representative of every primitive line. The open simplex convention matters at zero.

**Proof.** The possible differences of distinct weak compositions are exactly \(D_h\), since any nonzero balanced vector of allowed degree may be padded by a common weak composition. For each \(v=c u\), the equation \(v\cdot a=t\) admits integer solutions only when \(c\mid t\), and then its vectors lie in an affine translate of \(\Lambda_u=\{a\in\mathbb Z^k:u\cdot a=0\}\). Primitivity gives an integer translator via Bézout, and the covolume of \(\Lambda_u\) in its hyperplane is \(\|u\|_2\). For \(t\ne0\) all planes from this signed list are distinct, even parallel ones, since a different positive multiplier for a fixed primitive normal has different nonzero offset. At zero deduplicate as stated. Distinct nonparallel planes have \(O(q^{k-2})\) common points in the integer box \([1,q]^k\) by solving linearly for two coordinates. Thus union versus sum costs \(O_{h,k}(q^{k-2})\).

For a fixed section, count using cells of the affine lattice, of fixed diameter. The only discrepancy between \(q^{k-1}S_u(t/(cq))\) and the section count comes from cells intersecting its boundary and cells on the optional face \(x_k=q\). Each section's boundary facets lie in intersections with the finitely many fixed simplex facet hyperplanes scaled by \(q\), giving a boundary strip of volume \(O_{h,k}(q^{k-2})\) in the section plane, uniformly in translating the section; for distinct parallel facet and slice their intersection is empty. A slice could coincide with a simplex facet only at \(t=0\) and when \(u\) is an adjacent equality normal (balanced \(u\) cannot be parallel to the exterior faces at \(x_1=0\) or \(x_k=q\)); the counting and open section both vanish in this case. If the slice is lower dimensional at an extreme, its count is \(O(q^{k-2})\). This proves the uniform formula.

Each \(S_u\) is piecewise polynomial of degree at most \(k-1\). One way to compute it is to slice the closed ordered simplex, then omit faces wholly excluded by strict ordering. Between successive values of \(u\cdot x\) at the simplex vertices, the section's vertices are affine functions of the slice parameter, found by intersecting the edges; triangulate its constant combinatorial type. All candidate breakpoint values are the integers \(0,\sum_{i=j}^k u_i\), including repeats. For nonzero \(y\) the section volume is continuous, including at breakpoints: an endpoint jump in section volume would require an entire parallel facet, impossible here away from zero (interior continuity also follows from Brunn concavity of section volume). All formulas are finite for fixed \(h,k\).

## Local residue profiles, universal failure of the unconditioned limit

Let \(L=\operatorname{lcm}(1,\ldots,h)\), \(0<|\sigma|<h\), and \(t_q=\lfloor\sigma q\rfloor\). On any infinite subsequence with \(t_q\equiv b\pmod L\), the normalized counts \(q^{-(k-1)}N_{h,k}(t_q;q)\) converge to the displayed sum with \(c\mid b\) and slice arguments \(\sigma/c\). These conditional profiles are piecewise polynomial. The unconditioned normalized sequence does **not** converge at any such \(\sigma\).

For irrational \(\sigma\), residues of \(\lfloor\sigma q\rfloor\) hit every class modulo \(L\) infinitely often, by density modulo one of \(\sigma q/L\). For rational \(\sigma=u/v\) in lowest terms, residues recur periodically with period \(vL\), and residue zero occurs. Some residue is not divisible by \(h\), either since \(0<|\sigma|<h\) when \(\sigma\) is integral, or since the increments take two consecutive values when it is not integral. Compare residue zero with a residue not divisible by \(h\): all terms are nonnegative, all are present at zero, and a strictly positive term for \(c=h\), \(u=\pm(e_k-e_1)\) with sign of \(\sigma\) is lost in the other residue (its slice corresponds to \(0<x_k-x_1=|\sigma|/h<1\)). The loss from this one term is at least \((1-|\sigma|/h)(|\sigma|/h)^{k-2}/(k-2)!\), obtained by integrating the free first coordinate and the ordered interior coordinates at fixed span. Thus the two limits differ. The method also gives fixed-nonzero-\(t\) limits via the corresponding one-sided slices as \(t/q\to0^\pm\), with zero separate.

## Random difference point measures and their expectations

For a uniform \(k\)-set \(A\subset[q]\) write the scaled counting measure of distinct differences as \(\mu_q=\sum_{s\in hA-hA}\delta_{s/q}\). Let \(U\) be the increasing order statistics of \(k\) i.i.d. uniform variables on \([0,1]\). Then as random finite measures in the weak topology,
\[
  \mu_q\ \Rightarrow\
  \delta_0+\sum_{v\in D_h}\delta_{v\cdot U}.
\]
Indeed the normalized order statistics converge (by grid Riemann sums, or by sampling independently from the grid and conditioning on no repeats). For any two vectors in \(D_h\cup\{0\}\), coincidence of their dotted values cuts a hyperplane, and hence has probability zero for \(U\) and probability \(O_{h,k}(1/q)\) for the integer sample by solving for one coordinate. Outside the finite union of exceptional events, each vector contributes one distinct atom. The map from \(U\) to the displayed finite sum is continuous when using multiplicities, so convergence follows. Expected measures converge too, by the uniform bound \(|D_h|+1\). Apart from the atom at zero, the limiting expected measure has density \(k!\sum_{v\in D_h}S_v(y)\) (use the same section definition for any nonzero \(v\)); this is the coarea formula for the order-statistics density \(k!\) on \(P\). The local arithmetic nonconvergence therefore persists even though the distributional measure converges.

Prior-art search: source gives an \(O(q^{k-1})\) upper bound but asks these dependences. Targeted December 18 check found earlier Question 4 answers [Nistal](https://nist.al/projects/conjecture-lab/) and [Gadagkar](https://aixiv.online/abs/2612.03488), not the Question 3 result stated here. Techniques are standard fixed-dimensional lattice counting, and no historical priority is asserted.
