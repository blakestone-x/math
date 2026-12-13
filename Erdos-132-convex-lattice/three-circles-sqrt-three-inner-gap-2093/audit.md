# Independent internal referee report — 2093

**PASS** for three occupied concentric circles, n≥19, inner radial separation at least √3 times the minimum; if center present the least positive radius must exceed the minimum. This does not cover equality of that radius with the minimum when the center is present. Reviewed SHA-256:

```
9181b950fc224b0ddfb583504439e71754027b3754d7819df7688722cc4fce01  theorem.md
a1c2726be473693f0437ee15be72b76130f542a51e1560237e2f29b3f44a92a4  verify.py
e2289c7d4b6e9eaae54c184e565860f1c2e01be764a4ad1a73aff6e2a206528a  replay.txt
4d36cde05555f2e294b1037cb875649390e56cd6aa95a8b69b1b1b79d76a53fa  concatenation in that order
```

I checked both directions of the low-label transfer against 2088. For 1<t<√3 with selected center, one low label alone can be contaminated, but two- or three-label pools need strictly more than 2s or 3s active pairs: own C low edges are consecutive and center pairs add at most c once. Pooling a proposed unmixed second low label with 1 thus suffices. The one-label test is only necessary in the uncontaminated cases or the outer-equality amendment: at t=y a doubled slot would require γ=6°, excluded by the strict upper bound on u, and Q/2>f covers the possible C pairs not at the center. At the inner equality the mixed triple-slot argument requires only the valid two-label lower bound, so works even at h=Y. The 15° profile indeed now has just one C site. The 2088 ledger leaves b=12 and six active apices as the only high-order option. Twelve active mixed 75° pairs plus at most four C pairs do not suffice; the 180° B chord is strictly longer.

I reconstructed the enlarged interval [√3,h] when t≥1: α>3γ/2 ensures the necessary mixed-angle span, and the own span on B follows from h's angle 4γ. A B sign toward a B unit neighbor with a mixed contact in the interval forces the mixed target's separation from that neighbor to be γ. That unit pair fixes the preceding B and sign. The 2P double-base signs are missing by the forbidden chord at 2γ. Subtracting Q+max(2e_B−Q,2P) from the signed capacity and using Q≥2P gives (3), and a single Y loses the full 2P signs even for own contacts. The enlarged interval has no third label by the pooled counts, not by reversing an outer-shell packing rule. For G<Y, (5) has strict end inequality since u−Y<t. For G=Y the B angles really can be 0 and ±η; the radial term must not be discarded.

At G=t=Y with selected center, the unit matching on C follows from Y<h_C<h, and the count gives c≤7. The identity sin(30°−2γ)=1/4 excludes a full B unit cycle. For aligned C endpoints, writing z=cos γ, the strict lower bound on T(λ−η) follows from (2z−1)²−cos²(λ/2)=4(1−z)>0. Each aligned edge costs two distinct missing B signs, so r≤f+g. For h_C=Y separately, the monotone bracket gives 8.8°<γ<9.2°, c≤7, and a full B cycle is excluded by the nearest-site comparison at 9°. The own count reduces to c−1 since f≥1 breaks the cyclic unit run. At G=h_C=Y the signed charges are still distinct even for adjacent aligned edges (opposite signs at the shared pin), yielding 2r≤c+f+g. Therefore the residual bound n−2+floor((c−g−f)/2) is at most n.

I cold-ran python3 -IB verify.py; stdout matched replay.txt exactly, including 464 amplitude tests, 384 centered rows and 86,870 cyclic masks. The computations support the margins and finite ledger; the geometric proof is analytic.

Signed: internal structural referee, audit-effective lane.
