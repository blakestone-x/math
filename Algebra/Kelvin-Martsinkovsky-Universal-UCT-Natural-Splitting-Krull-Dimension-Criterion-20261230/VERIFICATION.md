# Verification

## Independent analytic review

Two nonauthor reviewers independently reconstructed the full main theorem, the arbitrary-ring pure-extension criterion, and the separate joint-naturality criterion. Both returned full analytic PASS.

- Positive direction: flat cycles and homology of flat dimension at most one, precise Raynaud–Gruson bound and Martsinkovsky's individual splitting criterion.
- Negative direction: local prime avoidance and principal ideal theorem, annihilator localization, explicitly countable presentation and telescope, exact nonzero Tor and Ext², countable free two-term complex with flat boundary and flat next homology.
- Pure obstruction: Martsinkovsky Corollary 11.7 applies to countably presented homology over any ring, not merely countable rings.
- Arbitrary-ring criterion: universal two-term free presentation realizes all Ext² classes by pushout, and the pure-to-ordinary map is natural.
- Joint naturality: nonzero middle map with both outer maps zero; this blocks naturality in the complex alone for an appropriate fixed coefficient. Big finitistic flat dimension zero and the commutative Noetherian associated-prime characterization were checked separately.

## Prior and scope

Primary arXiv:2612.46611v1, Section 11, Theorem 11.1 and Corollaries 11.6–11.7 were directly checked. Bass (1962), Proposition 5.4, and Raynaud–Gruson (1971), II, Theorem 3.2.6 are classical; the modern Bird et al. 2024 restatements and the classical FFD formula in Zhang–Xia arXiv:2610.20060v2, Eq. (8), are expressly credited. The standard nonnaturality argument is also credited to classical homological algebra.

Targeted rolling-90-day and older searches did not identify an exact earlier ring-level UCT synthesis. The live canonical repository at revision 0d47b9807ad9aab52a56e86b091ba384eb866a34 returned only the coordination file for the exact primary ID/name and unrelated semantic matches. External priority is provisional, not a claim of novelty for the underlying dimension results.

## Build

Two successful `pdflatex -interaction=nonstopmode -halt-on-error manuscript.tex` passes, five pages, final pass without warnings or overfull/underfull boxes.

- SHA-256 manuscript.tex: `bf02bd8c71b15c2127e30549756eda6c09ca31bf87dda7ad916f4b5cb916af6c`
- SHA-256 manuscript.pdf: `032c40618ccd542866058db7ba616b17136e41739a649550418153bfc64f4d6d`

No computational or machine-formalized proof is asserted. The PDF build checks typesetting only; no external peer-reviewed acceptance is claimed.

