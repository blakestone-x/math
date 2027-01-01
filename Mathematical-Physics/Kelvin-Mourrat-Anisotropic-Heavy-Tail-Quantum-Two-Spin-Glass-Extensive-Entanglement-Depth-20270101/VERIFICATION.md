# Verification and scope

Status: analytic theorem, independently reconstructed and reviewed. No numerical or Lean verification claimed, and no external acceptance or absolute priority claimed.

## Independently checked proof
Three nonauthor mathematical reviews (formal, broad and root) passed the frozen theorem in all principal and directional sub-Gaussian scopes. They explicitly checked:
- Uniform square integrability of centered truncations, cutoff-independent small-ball probability on a positive density of pairs, independent indicator concentration, and simultaneous rotation net.
- Bandeira–van Handel's centered bounded independent-entry estimate applied to symmetric dilations of nine scalar triangular matrices; the cutoff-independent threshold 126M is essential.
- The exact deterministic source gain and block comparison, uniform restricted norm bound and cutoff-independent gap g.
- Conditional Rademacher trace expansion and second-moment Jensen step, without assuming higher moments or commuting Pauli products. Pair-block replacement gives exact variance bound 9NU(R).
- Fixed-cutoff choice after g, variational transfer, all-block-size and sublinear conclusions, minimum energies by negation, and uniform directional sub-Gaussian mgf version.

The final manuscript spells Bandeira correctly, gives the exact variance constant 9NU(R), and defines the directional sub-Gaussian assumption explicitly; it does not conflate that assumption with almost-sure boundedness. The optional trace-free variant is not included.

## Primary sources and prior scope
- Mourrat arXiv:2612.48408v1, Dec 30 2026, [full primary text](https://arxiv.org/html/2612.48408v1). The Gaussian conclusions are prior; the proof uses the source's Lemma 3.1, Proposition 3.2 (Eq. 3.7), Eq. 5.2 and Proposition 6.2 (Eq. 6.5). Remark 3.5 discusses rotation invariance and Heisenberg obstruction.
- Bandeira and van Handel, Ann. Probab. 44 (2016), [primary PDF](https://arxiv.org/pdf/1408.6185), Corollary 3.12 and Remark 3.13 (centered independent entries).
- Al-Ghattas, Gamarnik and Kiani, [arXiv:2610.02166v2](https://arxiv.org/html/2610.02166v2), Corollary 1.5 and Theorem 1.2(ii), neighboring Gaussian entanglement and state-preparation results, not this heavy-tail two-spin result.
- The other same-source repository lane on weighted signed gate counts is distinct. Focused rolling-90-day and older literature screening did not identify an equivalent finite-second-moment dense-ellipticity theorem. This is a source-relative new proof, not a claim that no related result exists.

## Limits
The laws vary in a triangular array with uniform integrability; individual finite variance without uniform control is not a substitute. Independent pair blocks may have arbitrary internal dependence. The result excludes rank-degenerate covariance without any sufficient dense elliptic subset. Heavy-tail conclusions hold with probability tending to one, not necessarily exponentially small failure. The sub-Gaussian result assumes uniform mgf control across all unit directions. No thermodynamic limit, arbitrary p-spin theorem, unrestricted circuit-depth lower bound, or optimal depth fraction asserted.


Publication gate 2027-01-01: formal and broad nonauthor exact-final fidelity PASS; coordinator independently reconstructed A–all main conclusions and checked direct Mourrat deterministic propositions and BvH primary source. Refreshed 90-day (2026-10-03–2027-01-01) and older primary search, current canonical index and related Gaussian gate-compiler scope. Seven-page PDF compiled in three passes and visually inspected; removed incompatible font encoding package only, no mathematical changes. No numerical, formal or external-peer-review claim.
