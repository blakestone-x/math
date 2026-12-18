# Sharp obstruction to latent de-correlation in K8

For full integer boxes, exact recovery through the weighted K8 rows cannot recover a nonconstant latent variable. In the dependent binary family, removing the exceptional correlation exactly costs 16ε log₂(1/ε)+O(ε) in raw row recovery, whereas the original mutual information is only order ε². This rules out a specific proof strategy, not the K8 inequality or approaches that exploit other slack.

- [Main theorem and proof](theorem.md); [independent internal audit](audit.md)
- [Sharp leading coefficient](sharp-leading-constant.md); [independent supplement audit](sharp-leading-constant-audit.md)
- `node check.js`: finite exact binary support-graph replay; not the proof.
- `sha256sum -c 3622.sha256`: verify the release.

The binary common-entropy optimization in the supplement is known; the sharp weighted K8 recovery cost is the separate conclusion. No external peer review or formal verification is claimed.
