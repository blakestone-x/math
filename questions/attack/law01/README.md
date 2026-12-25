# LAW-01 — a record, on a corrected question

**Claim.** Under PolicyEngine US for 2026, a fall in `household_net_income` of
**$74,138.10** when one adult earns 1,000 dollars more.

| | |
|---|---|
| Adults | two, both aged 64, in one marital unit |
| Children | three, all aged 17 |
| State | Wyoming |
| Base income | the head earns 149,601 dollars of employment income; the spouse earns 0 |
| The rise | the head, 149,601 → 150,601 |
| `household_net_income` 2026, before | **199,245.91** |
| `household_net_income` 2026, after | **125,107.80** |
| **Fall** | **74,138.10** |

The entry's record started empty, so its partial rung — "a fall above 0 and above every
fall published before it for this family and version" — is cleared. The end of the record,
the true maximum over the whole family, is **not** claimed: see Limitations.

## This earns nothing under the entry as published

The entry's Checker says to install `policyengine-us==2.235.2`. That version was never
published to PyPI, which holds 2.235.0 and 2.235.1 and 2.235.4 from 17 December 2026 and
nothing between, and the project has no version tags, so there is no commit to install
from either. The entry gives no partial credit for other versions. This result was computed
on **2.235.4**, the nearest released version above the pin, and is therefore a record for a
corrected question.

The two releases in the gap are, by their own changelog, a cache fix for food-assistance
supplements and a Georgia child-credit fix. Neither touches the premium tax credit, the
poverty guidelines or Wyoming, so the number is very likely stable across the gap — but
that is an argument, not a run.

## Why this household

The engine's own variables, before and after the rise:

```
household_net_income                   199245.91    125107.80    -74138.10
household_market_income                149601.00    150601.00     +1000.00
household_refundable_tax_credits        74841.60         0.00    -74841.60
household_tax_before_refundable_credits 25196.70     25493.20      +296.50
household_benefits                          0.00         0.00         0.00
aca_ptc                                 74841.60         0.00    -74841.60
aca_magi_fraction                           3.97         4.00        +0.03
```

−74,841.60 + 1,000.00 − 296.50 = −74,138.10 exactly. It is the **ACA premium tax credit
under §36B ending at 400 per cent of the federal poverty guideline** — the pre-ARPA subsidy
cliff, in force again for 2026 in this model. The threshold is 150,600 = 4 × 37,650, the
prior-year guideline for a family of five, which is what §36B uses. The optimum sits at
150,600 − 999 = 149,601: the smallest income whose 1,000-dollar step crosses the line, and
so the one with the largest credit still standing.

The household maximises the loss because the credit tracks the benchmark premium, which is
a sum of age-rated factors: the age curve peaks at 3.9216 at age 64, so both adults are 64;
only the three oldest children under 21 are premium-rated, and the factor rises with age,
so three children of 17. A fourth child adds no premium but raises the poverty guideline by
5,500, lifting the threshold by 22,000 — which is why four children scores lower
(71,946.91) than three.

## Verification

Three code paths agree: the search, a whole-dollar refinement, and a from-scratch checker
run from a different directory with no shared code. A fourth check was then run by the
coordinator, independently of all three —
[independent_check.py](independent_check.py), which refuses the input file if any person
sets anything but `age` and `employment_income` or any group anything but `members` and
`state_code`, then builds two simulations and subtracts. It printed 199,245.91 →
125,107.80 → 74,138.10 and the decomposition above.

The engine's own `cliff_gap` variable was checked against two explicit simulations on eight
households and matched to the cent wherever the fall was positive. It reads 0 where the
fall is negative, because it is clamped at zero, and it is computed only for the
highest-earning adults — so it is not a drop-in measure for "an arbitrary adult", which the
entry's Known paragraph rather oversells.

## Coverage

Complete over state and shape: all 51 jurisdictions × {one adult, married couple} ×
{0,1,2,3,4} children, income swept 0 to 300,000 at exactly 1,000-dollar spacing, which
makes every consecutive pair an admissible step — 153,000 real steps. Variant passes over
child ages 0 and 3 and adult ages 30 and 45. The top fifteen cells were then refined at
one-dollar resolution.

Nothing larger hides between grid points: a cell's true maximum exceeds its grid maximum by
at most the largest net gain over a sub-1,000 rise plus any fall in the next interval, which
the grid itself measures. The largest adjacent pair of positive grid falls anywhere in the
scan sums to 10,000.18, three orders of magnitude short. Under that bound only one cell can
hold the global maximum, and it was searched at one-dollar resolution.

## Limitations

- **The age dimension is not enumerated.** Only adult age 64 and child age 17 were swept
  over the whole space; other ages were spot-checked, and a full child-age sweep was run at
  the winning configuration. **Mixed ages within a household were never tried.** The policy
  argument that the uniform oldest ages are optimal is strong, but it is an argument.
- Children's employment income was held at zero throughout. The entry does not say what it
  should be.
- This is PolicyEngine's model of 2026 law, not a measured fact about any real household.
