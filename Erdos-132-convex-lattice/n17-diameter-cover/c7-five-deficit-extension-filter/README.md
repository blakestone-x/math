# A diameter-anchor extension filter for five-deficit C7 in N17

For a 17-point counterexample to Erdős–Pach #132, start with the [40 five-deficit seven-cycle profiles](../c7-five-deficit-sharp-cluster/README.md) that survive the sharper N17 cluster pass. This next exact box procedure leaves **34 necessary profiles on 19 words**. It only applies to a 17-point extension, not to the pure seven-point core. A remaining profile is not asserted realizable.

## At most 128 extra-point slots

In diameter-star order write the fixed cycle vertices \(P_0,\ldots,P_6\). Align \(P_0=(0,0)\), \(P_1=(1,0)\), preserving the positive star turn at each step. The eight allowed squared distances are already present in the seven-point core. For a potential extra point \(Z=(x,y)\), enumerate the ordered pair of labels \(r,s\) for its squared distances to \(P_0,P_1\). They are both nonzero. Their equations force
\[
 x=(1+r-s)/2,\qquad y=\pm\sqrt{r-x^2}.
\]
For each of the eight-by-eight choices and each sign there is at most one point in a **fixed physical** core. The interval checker gives each such slot an outward coordinate box. In integer units of \(1/T\), the \(x\) interval uses outward rounding of the two extreme affine values. For \(y^2\) it computes an outward interval in units of \(1/T^2\), rejecting negative upper bounds and intersecting with zero otherwise. Integer square roots round the resulting endpoints outward. It carries both signs, even if their boxes meet at zero. A true point then has at least one available slot; only a genuine point at \(y=0\) can share the signs for a fixed physical core, and counting both is a safe overestimate.

It is safe to delete the slots exactly corresponding to known trunk vertices. For \(P_j\) the labels to both anchors follow from the given rank placement and the two-/three-edge chord formulas. The first turn gives \(P_2\) strictly above the oriented supporting line \(P_0P_1\). Every consecutive edge of the path \(P_2,\ldots,P_6\) is a diameter with endpoints disjoint from \(P_0P_1\), so crosses it properly. Thus \(P_2,P_4,P_6\) are above and \(P_3,P_5\) are below. For the precise pair of labels to the anchors of \(P_j\), this sign makes the two-circle intersection uniquely equal to \(P_j\). A slot is removed only for this verified pair and sign, never because its interval intersects the box of a trunk point.

## Validate slots and their mutual compatibility

The remaining core positions are enclosed by sums of the exact outward sine/cosine intervals for the seven prefix directions. In particular this uses the star alternating signs, and both the prefix and its complement to the full angle sum. A slot is retained only if its squared-distance interval to each of \(P_2,\ldots,P_6\) meets at least one palette-level interval. Connect two surviving slots when their mutual interval admits at least one palette level. For every physical configuration, the ten distinct extra points of a full extension must occupy ten distinct slots and every pair must be adjacent in this conservative graph. The graph deliberately allows overlaps of boxes and inconsistent level choices. These possible false positives do not produce any false negative.

Reject if there are fewer than ten slots or an exact bounded clique search proves that there is no 10-clique. Search colors each remaining induced subgraph greedily with independent color classes, yielding a clique upper bound, and branches over vertices in reverse color order without duplication. A graph with more than 55 slots skips the clique test; a search exceeding the 2,500-call budget reports inconclusive rather than infeasible. The extension gate is applied only after closure and when all normalized angle intervals have width at most \(1/20\); this is an effort cutoff, not a hypothesis about a physical solution.

## Replay

The standalone Python 3 checker verifies the input 40-key digest and revisits those keys at a budget of 600 boxes and depth 34. It visits 7,522 boxes, excludes six profiles, and keeps 34, including respectively \(1,15,5,13\) in optional gaps 2 through 5. Pass --profiles to print the canonical residual key list.
