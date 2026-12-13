# Independent composition audit: PASS for batch 2078

Reviewed the separately authored theorem at SHA256 fe2cb329a6bde1db58f935b9dede6b593bca33c2b68c0b37a8b820b42c0dcd2a against the exact immutable public 2025 (074fdfcde41381bfa9f80227043af50e7267d12d) and corrected 2064 V3 (04c0de9c0a0cce3df48f9c148d44561c5608390f).

Both constituents assume precisely one two-edge diameter path, at least three further disjoint diameter edges, otherwise isolates, and put the second-largest distinct distance at one. They use the same block order for the two leaves and pivot, and the same cut-component excess on occupied pairs of gaps. The two leaf vertices are only collapsed for indexing; unordered pairs of the original set are still counted. The third distance exists in the scope of both components. No cut, support, or shortened-arm restriction from an intermediate lemma is carried into the theorem.

For delta ≥ p the first theorem gives mu(d)≤n−1−ell when mu(1)>n. For delta ≤ p the latter theorem gives mu(1)+mu(d)≤2n−ell under the same richness premise; integer multiplicity then gives exactly the common third-distance conclusion. At delta=p both apply, so the real split is complete. If the unit length is already rare it is distinct from the diameter and resolves the case without a conditional hypothesis. Otherwise the third distance is rare. The diameter is also rare since the number of diameter pairs is its number of single-edge components plus two, fewer than the number of sites. The synthesis does not infer a high-deficit sum bound, or cover smaller or larger nonmatching components.

This is a composition of the two previously audited results, not a new proof of either or a solution of the unrestricted problem.

Signed: independent internal review, 2026-12-13 UTC.
