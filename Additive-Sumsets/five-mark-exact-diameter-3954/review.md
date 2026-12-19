# Exact replay and independent review

The shared anchor program was cold-audited and independently checked against fixed-parameter witnesses and a second exact clipping implementation. An earlier draft's hard-coded comparison denominator was rejected before publication and corrected. The final program uses the input denominator for both diagonal and polarized inequalities, the requested depth as a fail-closed guard, and complete exact integer geometry and rational clipping. Its scope is the four positive inputs used in this proof, not acceptance of any arbitrary shape or lower bound. On all four, the plus/minus raw tuple counts are 829,536/416,832 and the representatives are 17,422/2,316. The final sectors are 491/2,175, with 161,757 initial mixed coefficients.

| Exact anchor | Visits | Passing leaves | Maximum depth | Result |
|---:|---:|---:|---:|---|
| 1/12288 | 13,424 | 8,045 | 25 | strict bound; matching independent replays |
| 1/36864 | 14,856 | 8,761 | 27 | strict bound; matching separate exact replays |
| 1/110592 | 16,204 | 9,435 | 29 | strict bound; matching independent replays |
| 1/331776 | 17,676 | 10,171 | 31 | strict bound; independently audited exact execution |

The independently rerun strict endpoint checker passes with 152 plus and 665 minus inflated sectors, maximum correction multiplier 15, 5,465 visits, 359 local and 2,782 strictly passing determinant leaves, maximum depth 24. The exact local argument was separately checked, including the widened physical basis radius 11/800. All three mechanisms are necessary for the proof as packaged: endpoint geometry and localization, the rational anchors and interval inclusion, and the reduction from integral relations. The cover arithmetic and the discrete reduction (including the floor-plus-one strengthening and the previous primitive full-sequence construction) were independently reconstructed. No external or Lean review is claimed.
