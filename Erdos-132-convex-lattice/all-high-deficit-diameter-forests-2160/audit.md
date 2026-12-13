# Independent internal referee report: high-deficit forest synthesis (2160)

**PASS exactly as drafted**, SHA-256 f810ad9304b315177b6de761e376dd939daeb2f946d546822201b1e0b80ddc0a, including the final newline. This review is of the case split and scope against the cited mathematical inputs. It is neither a new verification of every antecedent nor external peer review or formal verification.

The hypothesis is n ≥ 5 distinct planar sites, at least three realized distances normalized D > 1 > d, diameter forest, δ = 1 − d² ≥ p = D² − 1. All cited statements include equality and permit arbitrary isolated sites and arbitrary unit pairs between them. Each application either states the two-witness consequence or obtains it immediately: a forest has fewer than n diameter pairs, and if the unit length is not rare the rich-unit premise is met.

- One nontrivial component: 2113 corollary.md (741ca11fd0a6a139cab7a464ac4dceaf0515c1678c0e9454c421a341821d2984) concerns one **active** tree including a single edge and all induced matching numbers. Its theorem.md explicitly permits isolated sites.
- Two components: choose one edge from each; this is induced since no edges join components and each contributes two vertices. Induced matching number 2 and 3 are exactly 2131 (1aa6b83ff896ac98b6091d57b1911189dec2ef106913ae51fbc5a534dff0ed32) and 2137 (4ffe4fa928fdb49d573be663c7786bbbd193bb559ea9d6def3f43f273493fec0); at least 4 uses 2090 (1c393b1dba8602bf894c0709ac2af4b3a7938780c8de5ef52e31a07502779ce7).
- Three components: ordinary matching number at least 4 uses 2134 (b09bd5f924f6672db87d6ee42d3dd4cc99a7104af80f864919381d1690a7323c), which does not require an induced matching of four. Otherwise each component contributes exactly one to the ordinary matching number and has no three-edge path, so is a star including the single-edge case. This is precisely 2155 (theorem.md aab1b360d3d639e8b9c5b7d2419d83286762c79b836587c1bfb27b7afa527f35, full packet a030b82c5efbd75bbff07640c823471d378f58c351c1bbdf74081913241e744c; separate independent audit passed).
- At least four nontrivial components: 2081 (3fa37295bcbe9cfed64a6caf02253a3a585adb1602783b654adaa37123659159) has exactly that lower threshold and no additional shape restriction.

At least one diameter exists; in general ν ≥ ρ ≥ h by the same one-edge-per-component argument. No missing component count, matching-number value or unhandled isolated-site case remains. The conclusion requires only two different rare lengths, not a specified second witness. It does not extend to low deficit or cycles. Publication should use the audited 2155 sibling.

Signed: Forest Referee, independent internal review, 2026-12-13.
