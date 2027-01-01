# Exact three-sphere degree minima 10–13

The minimum number of vertices in a triangulated three-sphere admitting a simplicial map to the four-simplex boundary is:

| Degree | Arbitrary / non-degenerate | Polytopal |
|---|---:|---:|
| 10 | 14 | 14 |
| 11 | 15 | 15 |
| 12 | 15 | 15 |
| 13 | 15 | not determined here |

Degrees 10 and 13 also have simultaneously vertex-minimal and facet-minimal all-positive maps, with 50 and 65 tetrahedra respectively. The degree-13 witness is a PL sphere, not claimed polytopal.

The lower bound comes from the established singleton/two-vertex colour-fibre argument in our [immutable degree 7–9 companion](https://github.com/blakestone-x/math/tree/d54dac2a78e033bd1379699270f66b93940270f2/Topology/Kelvin-Laughing-Bear-Wang-Exact-Simplicial-Three-Sphere-Mapping-Degree-Seven-Eight-Nine-20270101). It covers arbitrary simplicial maps, including degenerate ones. The upper witnesses are explicit integral 4-polytopes for degrees 10–12 and a 199-move exact PL certificate for degree 13.

This follows the source [Laughing Bear–Wang arXiv:2612.47738v1](https://arxiv.org/html/2612.47738v1) and related earlier work. Basak–Gupta–Trivedi already showed existence of all-positive maps for these larger degrees; the contribution here is simultaneous attainment of the **exact vertex minimum**, with polytopality for 10–12 and absolute facet minimum for 10 and 13.

- degree10-13-companion.tex / degree10-13-companion.pdf: theorem and complete integral coordinates, facet lists, PL certificate.
- checker-degree10.py: exact 130 bistellar moves (secondary certificate) and 10,010 hull determinants; all orientation counts.
- checker-degree11-13.py: exact 199 moves for degree 13 and 30,030 hull determinants for degrees 11 and 12; all orientation counts.
- degree10-13-VERIFICATION.md: actual exact replay and prior/independent review scope.

Run both Python 3 checkers; only the standard library is needed. Numerical optimization merely suggested integer coordinates, all supporting-facet checks use exact integer arithmetic. No exhaustive sphere enumeration, universal higher-degree formula, or claim of externally peer-reviewed acceptance.
