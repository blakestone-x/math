# Internal referee report: 2110

**PASS**, only under the regular odd active polygon hypothesis h≥7 and simultaneous strict richness at the second and third distinct lengths. This is not a universal eight-rank assertion. Verified files:

```
42cb93abb551d553e0ddbe917d3775b649f80496108e1347c2e4d65ff9f9ab14  theorem.md
862018a7c87b924cfa3eb04608da7b4f90b3889acd882db0807b0e897f981ae5  verify.py
5bdc35c2df427cfb5be9f8c6481094f03411cde4bb45b2115c561d240a6cce66  replay.txt
68a338ee48b71739ba3b00ecbac4e50e91e1b5910865cfdd2e11a168d842080b  concatenation
```

I used the 2099 layer reduction and 2098 length order (not the fourth-spectrum extension). The k+j≥h+1 inequality supplies both the same-ray r−q and shifted H witnesses. For H²−K² the denominator replacement is in the correct strict direction by q<r². The coefficient −12c³+2c²+7c−1 is negative and decreasing on [.9,1], so replacing r by x in the reduced G gives a strictly smaller, positive expression. The cap bound (3) holds by the positive shifted coefficients at .939 and the separate h=7 guards; x>.76 at h≥9 yields sqrt(1+3x²)>1.5, as needed.

At K itself no other outer or middle background class can coincide. Any noncentral inner site giving three contacts must be on a symmetry ray, and any middle target in the interval has error <2α. The two possible axes then force error α or 0. In the former case the 3α comparison is strictly positive by (1−r²)(1−y), and even at h=7 the 5α comparison uses 1+y−2x>1+.264−1.25>0. For the zero-error case, the two endpoint signs at h=7 are opposite; at h≥9 the .033 ratio bound gives 1−2r²+.132r<0, already negative at .75 and decreasing. Thus no axial overlap creates a third contact. A center contributes at s=1 only for h=7, when no noninner background equals one. The same strict count h+2i<n therefore covers all interleavings.

The minimum is below K; middle-inner minimum pairs can only be aligned double contacts, at most k. For i≥3 noncollinear the k exposed q-radius sites are hull vertices, so Euler bounds the straight-line noncrossing minimum graph by 3i−3−k even with additional collinear hull sites. For collinear or smaller sets the path bound suffices. Adding the aligned edges leaves <3i<n. The diameter, the five consecutive ranks, and this distinct minimum therefore give seven distinct rare labels.

Cold Python/SymPy replay matched, including 13 identities, 87,360 middle subsets and 739,466 simultaneous double-index tests. These support, not replace, the analytic comparisons.

Signed: internal structural referee, audit-effective lane.
