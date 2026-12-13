# Independent replay and analytic audit: translation packing

**Internal review: PASS** for the two-hypothesis displacement and
energy lemma. This is not a transfer of a rare-distance exponent,
a priority determination or an external review.

```
60412b69576b23427ae5bc264dc451a782228263a8e639e9f432c98e7add79ce  theorem.md
d59ff479883e1b74b2fe1a65bb58c47cebb8319a2741c5e2f420273ac49f4ccf  verify.py
1950e497ecb6f5a8cbda6bc09960cd04dba599989979dded713c3fbbf703fb26  replay.txt
```

I reproduced the transcript with `python3 -IB verify.py`.
Checks include 148,599 active columns, 55,102 translated width
comparisons, 426 individual energy checks, 4 occurrences of only
one short connector, 1,484 reversed connector orders and 5 tied
rank comparisons. These tests are diagnostics; the following are
the substantive proof checks.

1. **Switch.** Equal long vectors with a coincident start or end
   are identical. Distinct equal long vectors cannot have their end
   equal to the other start: both connectors would then be long.
   Their two ordered nonzero connectors determine the original
   pair of pairs. Whether or not the two connector index orders
   agree, at least one is short, so twice short times total is
   an upper bound. The diagonal costs at most m². In the specific
   1703 pool the lexicographic order is translation invariant, and
   the strict secant inequalities apply on the four sides if both
   connectors were long, regardless of interlacing.
2. **Columns.** Grouping bases by side and residue gives at most
   6g groups per test. The closest possible pair of indices in
   successive neighborhoods is separated by at least g+2, and
   all are at least g from the test. Thus the global column list
   has size at most 6gmn. It is independent of the translation
   pair being compared. All translations in a fixed finite family
   receive bits everywhere, even if not active at the base.
   For a common base every differing cut is counted exactly once,
   while equal ranks incur no differences.
3. **Packing.** The disk arrangement has at most 14 regions on
   four coordinates, including repeated or coincident disks.
   The weighted one-bit-edge argument via integer thresholds and
   the leave-one-position-out expectation apply to repeated
   samples. For t=⌈12/ξ⌉ the estimate gives at most
   2(t²+2)≤342/ξ² representatives; an empty alphabet costs one.
4. **Multiplicity.** Each ordered rank pair fixes up to two
   translated vectors, including tangency. Each occurrence of
   either is a long pair fixing the particular test and base.
   Solving the inequality in §3 gives the explicit bound
   32gn/m+√3072 gn√(ξ/m) on the number of common bases.
   Thus C₀=12 and c₀=1/65536 suffice in §4, including ξ=1.
   This calculation retains the unit term for subunit widths.
5. **Powers.** Summing the incidences within one class costs
   at most 2m memberships by the stated Cauchy–Schwarz count.
   Balancing mgR with m³g⁴n⁴/R⁷ gives R proportional to
   m^(1/4)g^(3/8)n^(1/2). The increasing dyadic mR terms
   sum to O(m²), and mg² is absorbed for g≤m≤n. Comparing a
   short translation against zero uses the same columns but
   counts long pairs k→i without repetition. Taking the cube
   root gives the second term m^(−1/4)n^(5/6)g^(19/24),
   hence the power 47/48 at a=1/2 and sublinearity for
   fixed a<10/19, not at the endpoint.
