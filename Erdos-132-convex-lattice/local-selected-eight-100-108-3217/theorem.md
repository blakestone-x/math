# Local twelve-rank selected eight-paths at inverse displacement 10 to 10.8 (3217)

Let \(S\) be a planar set of \(n=25\) or \(26\) distinct sites. A realized length is rare if at most \(n\) original unordered pairs realize it. Normalize the second-largest realized distance to one. Take eight consecutive vertices on the original extreme-mate retained path of an edge-bearing diameter component. Here the retained path suppresses only strictly intermediate original true fan leaves in the description; no points are removed from \(S\). Suppose an original diameter isolate \(Y\) is unit from the two actual retained diameter neighbors \(L,R\) of an internal vertex \(U\) of these eight. Put \(q=|UY|\), \(M=1/q\).

**Theorem.** If the full original set realizes exactly twelve distances and \(10\le M\le54/5\), then \(S\) has two distinct rare distances. No count of other edge-bearing components is assumed. The theorem neither requires nor rules out a longer retained path.

**Proof.** In a failure [2199][forest] gives the original forest, the rare diameter and the third-rank deficit condition, so all eleven nondiameters are rich. Use the original radial and signed-slot necessary tests of [3103 §§2–5][eight] with the twelve-label implementation of [3194][localnative]. These tests concern the marked eight-site subpath with both actual supports and the original radial population. Their physical scale premises are valid here: the bounds used in those sections hold for \(M>6.5\), before any final component-count angular bound. At least 23 sites lie outside \(U,Y\) and at least 21 signed-clique sites outside \(U,Y,L,R\), for *either* order by [3192 §1][monotone]. They are minima, not counts that require trimming points or rank multiplicities. [3196][ten] already uses the identical local source without requiring the extra component in the final theorem of [3194][four]. None of those final angular implications is invoked here.

Compile the same literal source with LO10=100 and HI10=108. The retained initial scale is exactly the closed interval \([10,54/5]\), with outward-rounded search boxes. The exhaustive 149,226 original radial words produce 16,643 retained word records and 447,447 indexed roots. Every root closes using the inherited necessary tests, at maximum depth 31. The two replays used different disjoint interval partitions of the indexed roots; the ordered full word and root streams agree byte-for-byte by the canonical hashes in [replay.txt](replay.txt). The independent replay also regenerated the word and root enumeration and checked range endpoints and per-root rejection totals. Consequently the actual selected configuration would have no root; this contradicts the necessary tests. \(\square\)

**Reproduction.** Fetch the exact [native source][localnative] as verify.cpp and verify its SHA-256 from [antecedents.tsv](antecedents.tsv). Use a C++20 compiler with assertions enabled and the Python standard library:

```sh
g++ -std=c++20 -O3 -fsanitize=undefined -fno-sanitize-recover=undefined -DLO10=100 -DHI10=108 verify.cpp -o native
mkdir -p cover
python3 -IB - <<'PY'
from hashlib import sha256
from pathlib import Path
from subprocess import run
assert sha256(Path("verify.cpp").read_bytes()).hexdigest() == "ee8d0896155b1a705c36b7e149cd9b71a1d818b34d0f8d2b75f175a060d72db5"
N, K = 447447, 227
for i in range(K):
    a, b = N*i//K, N*(i+1)//K
    p = Path(f"cover/r-{a}")
    with p.with_suffix(".log").open("wb") as out, p.with_suffix(".err").open("wb") as err:
        run(["./native",str(a),str(b)], stdout=out, stderr=err, check=True)
    assert p.with_suffix(".err").stat().st_size == 0
PY
python3 -IB check-join.py band100 100 108 447447 16643 cover/*.log | diff -u replay.txt -
```

[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[eight]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[monotone]: https://github.com/blakestone-x/math/blob/273d843e0c18a95e4f6db9ab5955dead7cc7123b/Erdos-132-convex-lattice/order26-connected-monotone-transfer-3192/theorem.md
[four]: https://github.com/blakestone-x/math/blob/4744fd44cfe3f0d00b843439ed2b039df4e3a297/Erdos-132-convex-lattice/disconnected-actual-selected-eight-orders25-and26-3194/theorem.md
[localnative]: https://github.com/blakestone-x/math/blob/4744fd44cfe3f0d00b843439ed2b039df4e3a297/Erdos-132-convex-lattice/disconnected-actual-selected-eight-orders25-and26-3194/verify.cpp
[ten]: https://github.com/blakestone-x/math/blob/8108ce354ee00705b1e644ea3fadd38210dcce71/Erdos-132-convex-lattice/connected-ten-order25-and26-3196/theorem.md
