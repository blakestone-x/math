# A shorter geometric test for the remaining tree instance

Let A,B,C be points on a circle of radius R centered at O, with B and O strictly on opposite sides of chord AC. **If XA=XC=r<R then XB<r.** This does not assume that X is on the same side of the chord as O. To see it, put the midpoint of AC at the origin with AC horizontal and O=(0,h) above the chord. Then X=(0,k) with |k|<h, and B has height b<0. Subtract squared distances:
   
    XB² − XA² − (OB² − OA²) = −2(k−h)b < 0.

Since OA=OB, the claim follows.

For the tree 03,04,14,15,16,26,27,38 the baseline checker leaves a single coupled instance at d-mask 115 and t-mask 29. Its first surviving profile requires an inner X with X4=X6=t and X5=d. But the marked diameter edges 14,15,16 put 4,5,6 on a circle with center 1; convex hull order places 5 and 1 on opposite sides of 46. The lemma forces X5<t, not d.

The first profile need not be the only profile within its coupled instance. For that reason the independent verifier also applies the lemma to every exact candidate profile in every one of the 304 coupled instances at d-mask 115. For each triplet of equal-length hull neighbors of a hull center it tests the separating chord in cyclic order. All fail: 128 hull t masks, 53 attachment lists, 16 single-site passing masks, 304 coupled instances, 28,071 nodes, 229 complete leaves, zero satisfying assignments. This second-stage check does not use the general ray bisector test, the Grassmann–Plücker relations, a shared radial signature across pairs, or the mixed-polygon filter. It combines with the full 99-mask baseline from the companion packet. Run `node arc-filter.cjs` and `node arc-controls.cjs`.
