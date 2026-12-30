# Verification

Two independent nonauthor analytical reviews passed the complete integral-parameter theorem, covering the p-adic integrality restriction, signed-deficit reduction, all sign cases and cyclic binary patterns, the finite parameter box, orbit formula verification, and sharp point-count overlaps. Internal mathematical verification is not external journal acceptance.

The author checker `check.py`, independently replayed with SHA256 `0ed8bc731212f57b64f650bb1836b6da14c6ca3815c9b25754c369a1137492b0`, returned:

```
PASS 100 small parameter-sign cases 16900 small states 61 small cycles 131 small periodic points 54 tail coefficient-sign cases 11664 tail triples 10 tail cycles 22 tail periodic profiles
```

The independent checker `check-independent.py` (SHA256 `78251df6a84e4893869b8b2d1117f7cec11e381ae5bcd60fc8f238b4f840c23c`) iterates separately from all 16,900 small-box states, without shared traversal pruning. It returned:

```
PASS {'cycles': 61, 'points': 131, 'states': 16900} maxima -1:4,+1:7; unique seven at T=1
```

Both use Python 3 standard library. The finite bounds are proved analytically: M≤6 forces −1≤T≤48, and M≥7 yields the complete six-symbol coefficient classification. No floating-point extrapolation, arbitrary rational parameter enumeration, or unrestricted conjecture resolution is claimed.
