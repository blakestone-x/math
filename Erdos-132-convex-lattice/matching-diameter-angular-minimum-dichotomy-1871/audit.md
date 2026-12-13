# Independent review of the angular matching dichotomy

**Verdict: PASS at the following SHA-256 digest values.**

- theorem.md c1ea6de99ab8a96d9be7c4b8febf43f4f0c39c13a376a7eee3c5fa9a0efa92f4
- verify.py 827871751b23c032ebac251fc28778f9bfd64f23db53a4f4a4cddf858ab9845b
- replay.txt 7a14939d99ec2497fad06c4245d70cdbf20842275bae59a9e74d44ec8806df5e

I checked the complete analytic proof and reran Python 3 with assertions
enabled; the transcript matched byte for byte (4,950 ray checks,
29,511 polygon subgraphs, 43 and 467 integer examples off threshold,
507 examples with inactive sites).

The statement assumes the entire diameter graph is a matching with
at least three edges, plus isolated sites. In this proof H includes
both endpoints A and all other unit-supported vertices B. The diameter
angle bound D≤2/√3 and the all-H perimeter cutoff n≥13 check out.
For m<1/2 and p below p₀, the lower-lens maximum is at the corner;
the T>1 inclusion is strict. The arbitrary farthest point of the
inner-angle neighbor cannot be the forward anchor. In the two
exceptional diameter placements at x in B I independently recovered
the alternatives γ≥θ or γ≤θ−π and the endpoint
2 sin(φ+ω)<1 from 5π/6<φ+ω<π. These require no restriction
on which unit neighbor realizes the exposing disk. For p above
p₀ the endpoint cone is strictly narrower than 60° and shortest
pairs within B are polygon sides by the normal-turn argument.
The bound on pairs touching I counts at most six per site minus
the internal overcount.

At p=p₀, the extension requires excess *inside H*, not just in
the full set. It is not a claim of rarity on this threshold.
The projection bound excludes A–A minima; repeated apices would
force diameter partners separated by 2ℓ. Isolated marked sides
consume one component deficit each. At the 300° endpoint the
extra unit neighbor has vertical component >1/2; its distance
to the original partner exceeds D because √3 m<1/2.
The extension is necessary, not sufficient. The argument generalizes
the off-critical rare-minimum conclusion beyond maximal second
multiplicity without requiring a fixed number of distances. The
full-set rarity assertion does not follow from this argument in
the presence of arbitrary points in I, outside the m range, or
with a nonmatching diameter graph. This is an internal mathematical
review, not external peer review or machine formalization.
