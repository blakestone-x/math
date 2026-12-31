# An improved explicit dimension threshold for q-Steiner triple systems

A source-relative refinement of Cui–Feng–Liu–Xu–Yu–Zhao [arXiv:2612.48301v1](https://arxiv.org/html/2612.48301v1). The source constructs \(S(2,3,v)_q\) for every admissible \(v\ge10(q^2+q+1)\). Retaining its hole dimensions, external-cover constructions and incidence exchanges, we reduce its leading explicit sufficient threshold.

Put \(Q=q^2+q+1\). For prime powers \(q\ge7\), define

\[
s=\left\lceil ((5q+7)/2+1/q)/\log q\right\rceil.
\]

The reparameterized source proof yields every admissible \(v\ge9Q+2s+111\), equivalently \(9Q+5q/\log q+O(1)\). The actual residue-specific initial dimension is \(h_i+12\lceil(h_i+24+s)/6\rceil\), with the source's original hole dimension \(h_i\).

The paper also gives a sharper computable sufficient criterion for each individual \(q\), including exact fractional arithmetic examples such as \(q=23\) starting dimensions \(5041,5037\) versus the source's \(5533,5529\). For \(q=4\) the residue \(3\pmod6\) initial dimension improves from \(213\) to \(201\). It records the incomplete extension and subsystem-embedding consequence from the same source partition. The asymptotic \(9Q+5q/\log q+O(1)\) is sharp **within the specific source numerical sufficient gate (7.7) with the original hole dimensions**, not a necessary lower bound on q-Steiner existence.

**Scope:** The result depends on the correctness of the source's external covers, lifts and trades. It independently verifies the improved parameter inequalities and their sufficiency in the source proof, not every underlying geometric construction. Keevash–Sah–Sawhney's general sufficiently-large existence theorem and source prior are explicitly credited. No binary improvement is claimed.

- paper.tex: proof and parameter audit.
- check_threshold.py: exact rational sufficient-gate checker (24 cases, including unchanged small-source parameters).
- check_threshold.out: expected exact verification output.
- VERIFICATION.md: limitations and independent review.
