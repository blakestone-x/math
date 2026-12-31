# Verification

The analytic companion uses the exact generic orbit-capacity theorem already proved and independently audited at immutable canonical commit d60043c800753abcbe2de10765ac9143b62c95cf. It does not count that theorem again.

Two independent cold audits passed the full mixed-orbit threshold, plane cubic/quartic exceptional claims, and infinite CRT family:
- Formal receipt: kelvin-audit-asgarli-ghioca-generic-galois-orbit-all-extension-capacity-formal-independent-20261231.md (H addendum).
- Fresh receipt: kelvin-audit-asgarli-ghioca-generic-galois-orbit-point-evaluation-capacity-sharp-extension-stability-fresh-independent-20261231.md (H addendum).

Exact argument: a one-norm block cannot cover generic total m outside the stated exceptions, by tf(d/t)<m; multi-block norm assignments can be replaced by rational-only assignments without reducing capacity. Convexity excludes all rational partitions except (d−1,1). That partition is feasible precisely when some shortened orbit has length at most n. This supplies unconditional failure and exact generic stability. For fixed n≥3, m divisible6 gives one-orbit failure by m/3; CRT creates two nearly equal lengths coprime to every prime ≤n, establishing lifetime≥m/2−L_n. No computation or prime distribution theorem is needed.

Primary source Asgarli–Ghioca arXiv:2612.47648v1 source Theorem1, Lemma5/Remark6 and original plane cases checked directly. Earlier Galois-orbit constructions Asgarli–Ghioca–Reichstein arXiv:2310.10361 and Asgarli–Love–Yip arXiv:2501.01906v2 are explicitly credited. The parent A–G paper already performed rolling recent and older related priority checks; a targeted mixed-orbit extension/lifetime search identified no identical result, but priority remains provisional. Neither source maximum nor original capacity theorem is a new claim here.

The exact 11,522-byte author TeX passed two additional independent nonauthor mathematical fidelity checks. The coordinator compiled and visually inspected the four-page manuscript; editorial wording clarifies the source point count.
