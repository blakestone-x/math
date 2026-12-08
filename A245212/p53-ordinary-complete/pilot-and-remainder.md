# A245212 v2=36, p53: two exact pilots and disjoint remainder allocation

The fixed and ordinary arithmetic preflights exhaust smallest odd prime 53 structurally, but only the **two isolated pilots** below were terminal-tested. The large disjoint remainder selectors in this note are addressable forecasts, not results.

## Fixed pilot, three fixed primes (53,131,1361)

Original fixed arithmetic row 488 in half-open review block [480,560). The exact owner tuple is [2,56,1,131,224,228,0,53,562,2456,14730]. Its first exponent fixes 1361^56, its second exponent is c=224 through 227 on 131, and remaining base is 53 with d≥562. The owner ray uses positive shifted exponent B=d+1. All four first/last action guards passed; the only terminal gate was failure of valuation magnitude, four times. The forced B values are 666,477; 106,748; 58,254; and 40,167; the corresponding |Z| bit lengths are 2,215; 2,222; 2,229; and 2,236. These B values are **symbolic** and no 53^d power is materialized. The independent Python audit derives each B from exact explicit-divisor sums and verifies the stronger lower bound 53^500>|Z| in all cases, so 53^d cannot divide the nonzero Z. Only the exact four-slot scope is excluded. Maximum actual grouped power exponent including plan checks is 583.

## Ordinary pilot, pair (53,67), frozen exponent 67^4

The exact owner record is 67,4,53,4,6,8,17,119, original ordered q67 column 110. Recovered integer candidates at D=6,7,8 are 55,829; 20,625; and 14,220 respectively. The first fails the necessary mod-r coefficient condition; the other two have proper divisors 3 and 2. No candidate in the grouped checker reaches the two terminal equality forms. The independent exact audit ignores those three gates and directly compares both signed terminal forms for all three integer bases using explicit local divisor sums. All six signed residuals are positive and the scaled form is exactly (r−1)^2 times the unscaled form. They are preserved in the canonical audit receipt.

    timeout -k 1 45 node --max-old-space-size=64 fixed-pilot.js model 53,131,1361
    timeout -k 1 45 node --max-old-space-size=64 fixed-pilot.js exact 53,131,1361
    timeout -k 1 45 node --max-old-space-size=64 ordinary-pilot.js model 67,67,4 < ordinary-q67-small-pilot-owners.csv
    timeout -k 1 45 node --max-old-space-size=64 ordinary-pilot.js exact 67,67,4 < ordinary-q67-small-pilot-owners.csv
    timeout -k 1 45 python3 pilot-audit.py fixed < /dev/null
    timeout -k 1 45 python3 pilot-audit.py ordinary < ordinary-q67-small-pilot-owners.csv

- Fixed pilot source SHA 04609f274dbeeed4e4d124d605eb77cc9b129df57c8c1365300f56c26bb5f8c7; exact receipt digest c184565b8b604a9779d960f48d3abc870273648f8c2e1df0efa4bd1174e72954; exact ray digest cc3cf03f8d11ab50d5730a6135507b4b91437a1254dafd64243a5c937c596a41.
- Ordinary pilot source SHA fbe9106d855ceba8ae24ede48c21c1763f5461405cba6af58fed168af685299b; exact receipt digest 5c5b1bb8c019ee7fea478c7b91daeda6af602a4135370aee83bbad54750c64ec.
- Independent audit source SHA 127759374085f9543657e20de5f4f43f76a252ee0f7b7ebb6b12720f74086372.
- Fixed exact invocation measured 12 ms and 38,784 KiB; ordinary 1 ms and 34,688 KiB.

## Remainder, arithmetic-only packet planning

The emitter SHA ebb789d7d8a49dcc5a733592d79e498fae1fb29c49787cc03e1e91c746f349b6 authenticates the two original arithmetic preflight sources by complete SHA-256 and changes only their catalog output. The preflight source and ordered outputs remain pinned. The Python planner SHA 02e2353b8cb7181130363d46c2ebbf07fc46ab2f473b88e4c092e87e246da89c independently validates historical raw row and support digests for fixed, and all original q's ordered column digests and expected counts for ordinary. It verifies exact gap-free ownership of the complement and never includes a synthetic pilot row.

| Complement | Original units kept | Windows | Slots | Selectors | Max units / slots | Max bit guards (Z, power) |
|:---|---:|---:|---:|---:|:---|:---|
| Fixed original supports except #488 | 1,259 | 83,387 | 2,106,146 | 41 | 80 / 54,992 | 3,360 / 36,949 |
| Ordinary whole columns except q67 #110 | 12,947 | 12,947 | 388,399 | 18 | 1,958 / 54,981 | 1,191 / 1,500 |

Fixed exported ordinals are dense original support ordinals, with explicit omission in the one selector whose half-open range crosses 488. Ordinary ordinal ranges are q-local and no selector crosses q; q67's omitted #110 is physically absent and not claimed by any range. Every emitted packet comes with complete SHA, exact width, unique range and explicit caps. Prospective fixed last exponent ≤3,359 and ordinary known local inclusive bound ≤139. Maximum fixed packet bytes 18,650; ordinary 48,069. The arithmetic-only machine read limits each catalog line, slot coverage and resource budget. The unchanged actual exponents of the preflight computations are separately guarded under 20,000 and are not confused with possible terminal exponent forecasts. Choose exact limits of 45s/64 MiB old heap/150 MiB peak RSS per separately authorized later run; no broad exact mode was exercised in producing these plans.

    set -o pipefail
    timeout -k 1 45 node --max-old-space-size=64 catalog.js fixed fixed-preflight.js > fixed.catalog
    timeout -k 1 45 node --max-old-space-size=64 catalog.js ordinary ordinary-preflight.js > ordinary.catalog
    timeout -k 1 45 python3 selector-planner.py fixed manifest < fixed.catalog
    timeout -k 1 45 python3 selector-planner.py ordinary manifest < ordinary.catalog
    timeout -k 1 45 python3 selector-planner.py fixed packet 1 < fixed.catalog
    timeout -k 1 45 python3 selector-planner.py ordinary packet 1 < ordinary.catalog

Ordinary packet stdout is CSV with original eight owner fields and without a per-line q prefix; the authenticated selector row specifies q. Fixed packet stdout is original exact NDJSON support rows, in order. Both summary/manifest modes are candidate-free. Fixed manifest SHA 3f39581fe7d21e85f6278730937a8c59eab217b8d28b7cc39cb7c9c303206bf0; ordinary SHA 35381420616220816fff8c9d4211e9b6ab6a7c82fb40ecc32e7878f34eb8511c.
