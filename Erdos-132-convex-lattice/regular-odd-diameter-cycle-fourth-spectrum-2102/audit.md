# Internal review: regular odd fourth-rank spectrum (2102)

**PASS** for a regular odd diameter cycle h≥7 with arbitrary isolates and strict second- and third-rank richness. No irregular-cycle conclusion. Reviewed the immutable files:

```
b52f789db740694837489f8f708caa36550ff3707c2380061da317ba82eb366d  theorem.md
1fd6b360530f9e99dba7eb17ea4fddb5f5bdb65671b1a166c1a4023a672111bc  verify.py
05a5535bb446dd8460e16be81ce496bb42cb2ac59a76af66b1aaeab48c653cf5  replay.txt
4965388a5f31de26c925f96c1cce48eeaaf79e20004be4026b76d0258fa97138  concatenation
```

I reconstructed the transfer from 2099 §§1–3 and compared the 2098 J<M inequality in squared-length notation. The two strict excesses are 2j−h−t and t−w. Thus i=h+t−j ≥ t>w and i<j, leaving a double even after the largest allowed deficit. The middle diameter offset is a single cycle, with run counts giving every integer in (3) before adding inner contributions. Inner points are in the strict interior of the larger K_L, so simultaneous placements do not add a mutual length ≥M with any isolate. This also checks multiple opposite-side B–M singles.

The unique-support boundary has a strictly increasing second-peak function with its only double at zero error. For h≥9, evaluating at c=.939 gives L²−f(.75)=.018488152; 512/3.628²<39 and 39(1−c)<1+2c. For h=7 the bracketing differences L²−f(.6) at .9009 and L²−f(.602) at .901 have opposite signs, and the upper B² bound is 1.630571888016<1.28². This gives exactly the claimed exceptional E_* ordering. In the open interval above M the next peak cannot exceed e; at E_* all h=7 singles therefore contribute exactly two. Free sites can supply any total 0 through 2k inside K_e without an intervening label. The exceptional union [2z,w+z] for z≡w mod 2 follows, discarding zero. Below that threshold odd w is impossible. Every required orbit has at least h positions, and different occupancy types cannot accidentally coincide.

At fixed h,t, any e>M gives ≤2t−2<h+t−2. At M, j<h loses at least two relative to h+t−1; equality forces j=h, largest permitted w and saturation of all contributing slots. When h=7, even t forces w=t−2, odd t permits t−1. Consequently the junction count at K_B is ceil((t+1)/2), including t=1. For h≥9 saturating singles are exactly the two reflected choices per support. This confirms the classification and universal equality condition.

Cold Python replay matched all lines, including 55,896 joint rows, 87,360 middle subsets and 84,562 simultaneous rotation checks. Interval overlap is used only to diagnose analytically known ties, not to infer exact coincidences.

Signed: internal structural referee, audit-effective lane.
