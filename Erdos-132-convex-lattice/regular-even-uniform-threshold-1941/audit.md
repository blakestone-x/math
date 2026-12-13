# Independent review of the regular even strict-lens threshold (1941)

**PASS on the stated scope.** I checked theorem.md **61589a62bcf10a70e0773f4ff03605b1511808079486389afc442a9d5749f9b1**, verify.py **93122bc30ec370b0518456c35594cecfd2e1c757eecf2e8f5d4040b643af5874**, and replay.txt **bac449d2e743a8274771fc53036f84a33708deae7890b61c818e7c2d797dfb46**. Fresh execution of the supplied verifier matched. The sparse proof uses only the contact and support arguments of §§1–2 of corrected 1938, not that theorem's occupancy bound. The high-occupancy splice uses its full corrected version, theorem SHA **e77a264172615f32fb305c45d8a2667307f2f5400bd5f1ca222b2632bc9c7d92**. The result remains conditional on the exact regular even layer and strict lens inequality, not merely the presence of many regular endpoints.

## Profiles and open bins

The contradiction hypothesis and the 1938 contact count give $L<n/2$, $i<h$ and a cut endpoint of radius different from $R$. In particular $B$ is nonempty. For $c=\cos\theta$, evaluating $x^2+cx-3/4$ at $x=1/(1+c)$ yields $(1-c)^2/(4(1+c)^2)$, **strictly positive**. Its unique positive root exceeds $t$ and lies below that test value. This gives the required strict $1-t>tc$ even in the limiting radius regime where a second-order expansion alone would not separate the terms.

If an original site is $e^{2im\theta}P$, the length $f_P(j)$ uses this actual site and $A_{m-j}$, indices modulo $k$. The representative angles stay in $[0,2\theta)$ without any reflection; a single rotation of a whole chosen gap preserves all relative angular positions and the corresponding support estimates. The $h$ values for each profile are strictly increasing, including an offset zero because $P\ne R$.

At $3\le j\le h-4$, both moving endpoints in the closed sector remain in $[6\theta,\pi-6\theta]$ from the active pin, and $\theta<1/100$ by $k\ge316$. The angular derivative has lower bound after normalization $\sin(6\theta)-\tan(2.8\theta)/(1-t)>0$. Radial monotonicity holds already for angles at least $\theta$. Lifting a $B$ point to the boundary at fixed angle and moving along that boundary to the farther end gives the strict upper inequality, as the farther ray is not included. At the nearer end a boundary point may equal $v(j)$, which is permitted. Any strictly interior $K$ point of $B$ is a cut endpoint in the **open** gap, so strict angular monotonicity against the nearer active corner and radial monotonicity at that ray prove the other lower case. Comparisons of a whole $B$ list and comparisons with a nearer corner need not use one common supporting disk; the latter is used only with cut endpoints.

The chord inequalities follow from $R c<1-R$, $\sin((j-1)\theta)\le c\sin(j\theta)$, and radial monotonicity at $2(j+1)\theta$. Thus in $[v(j),v(j+1))$ only $u(j)$ can cause an active collision. Its squared difference from a profile is a constant plus a first harmonic, positive at zero and negative at $\pi$ (since $|P+R|\le1<2R$). It has one root in each open half period, at most two overall. This costs at most one collision per profile, not one per bin. The count is indeed $(h-6)q+h-q$.

## Extra list and cancellation

For two angular arguments $\alpha\le\beta-2\theta$, if $\alpha\ge\theta$ then $\sin(\alpha/2)\le c\sin(\beta/2)$, which gives strict separation by $tc<1-t$. If $\alpha<\theta$, changing radii then moving on the smaller angular interval costs at most $2t-1+t\theta<.51\theta$, whereas the longer chord is at least $2(1-t)\sin\theta>.99\theta$. Hence overlap indices can differ by at most two possible shifts, since the permitted difference interval is **open** of width $4\theta$ with spacing $2\theta$.

At one shift the equality is $C+A\cos s+B\sin s=0$, with at most two roots in a half period unless the coefficients vanish. For two mixed profiles an identity forces equal radii and phase displacement zero modulo $2\pi$, hence the same representatives by the half-open convention. The active profile is impossible. For the same-radius list an identity would require $2\rho^2=R^2+\sigma^2$ and $\rho^2=R\sigma$, hence $\rho=\sigma=R$ by equality in the arithmetic-geometric mean. This verifies the bound four including endpoints and sparse realized subsets.

If there is no new profile, the $q$ rotation orbits are disjoint and have exactly $k$ distinct formal positions each. Among the $M$ missing sites at most $M$ belong to the chosen non-$R$ orbit. From one actual occupant, each distinct same-radius chord length accounts for at most two other occupants. This gives at least $(k-M-1)/2$ realized indices even when that expression is nonpositive. A new profile, if present, gives at least as many lengths. After the overlap debit the doubled count minus $n$ is at least
\[
  2((h-6)q+h-q)+k-M-1-8(q+1)-(k+kq-M+i)=2h-i-22q-9 .
\]
The cancellation of $M$ is exact. The integer bound $i\le h-1$ makes this at least $k/2-22q-8$, positive precisely in the claimed strict range. For $k\ge100000$ either $q\ge2000$ and corrected 1938 applies, or $44q+16\le87972<100000$. There is no uncovered boundary value.

## Separate arithmetic diagnostics

Run **python3 -IB independent.py** and compare **independent.out**. The program checks 4,550 rational local sector samples (including boundary equalities and near-antipodal bins) with square-root enclosures, 8,232 independent tangent-half-angle polynomial tests for harmonic degeneracies, all 87,369 nonempty subsets on even cyclic grids of sizes 4–16, and 23,988 endpoint budget checks. Rational sector samples test formulas, not the existence of integral $k$ at those angles. The proof is analytic and does not infer generality from sampling. This review is internal, not a formal verification or external peer review.
