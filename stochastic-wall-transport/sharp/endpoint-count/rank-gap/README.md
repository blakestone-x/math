# Endpoint projector-rank and half-line gap inputs

**Status:** internally reviewed proof proposal. External specialist review
and proof-assistant verification remain outstanding.

This package proves the long-interval projector-rank inequality and the
quantitative half-line spectral gap used as D6 and D7 in the endpoint
radius-count argument.

The main correction is one of scope. The earlier abstract D6 statement
assumed only `Theta = n Delta >= 4`, but its full-rectangle proof also uses
`Delta = 2 pi / |I| <= 1`. The endpoint application has `|I| -> infinity`,
so the corrected theorem is sufficient and changes no asymptotic conclusion.
No claim is made about the broader short-interval statement.

The result discharges corrected D6 and D7 only. D1--D3, global D4a, and the
remaining localization/insertion inputs are not proved here.

Files:

- `Endpoint-Rank-Gap.tex`: editable proof.
- `Endpoint-Rank-Gap.pdf`: compiled manuscript.
- `review.md`: independent verification and objection record.
- `SHA256SUMS`: integrity hashes.
