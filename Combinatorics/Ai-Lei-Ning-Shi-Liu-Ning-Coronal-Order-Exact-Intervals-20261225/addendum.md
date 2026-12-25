# Exact separation of integer independent joins from arbitrary ordinary joins — coronal addendum

This is a small exact addendum to the Ai–Lei–Ning–Shi / Liu–Ning coronal order theorem, not a separate claim to resolving the original question. It passed two internal independent mathematical audits (director and Taranenko3); no human external peer review or priority adjudication is claimed.

Use the already proved base graphs G0=20K2+K4 and H0=20K1+8K3, order44, whose coronals' difference has positive sign above the larger Perron root except between the two crossings x=5 and x=6, where it is negative. Their common independent blowups by t=10 have order440, larger Perron root30, crossings x=50,60. Adding 649 isolated vertices to each graph yields G,H of equal order1089 and leaves the coronal difference and its sign unchanged (the same additive term 649/x). At x=50, the base blowup coronal of G is exactly 12, and at x=60 it is 28/3. Direct calculation: χ_G0(x)=40/(x−1)+4/(x−3), and χ_{G0[10]}(x)=χ_G0(x/10). Thus χ_G(50)=12+649/50=1249/50 and χ_G(60)=28/3+649/60=1209/60. 

For a common independent set of s vertices, the Perron root x_G(s) is the unique root x/χ_G(x)=s on x>30, monotonically increasing. The strict reversal interval is therefore (2500/1249,3600/1209), strictly contained in (2,3) (each inequality follows by integer cross multiplication). At every positive integer s the order is strictly preserved, including s=2 and s=3. The original λ_G>λ_H also holds.

For the ordinary common graph F=K2, the root x satisfies χ_G(x)·2/(x−1)=1, equivalently x/χ_G(x)=2x/(x−1). The former expression x/χ_G is strictly increasing, the latter strictly decreasing for x>30. At x=50 the right-hand side is100/49>2500/1249; at x=60 it is120/59<3600/1209. Consequently the unique crossing root lies in (50,60), where χ_G<χ_H, so λ(G∨K2)<λ(H∨K2). This gives an explicit finite simple-graph witness separating preservation under all positive integer independent-set joins from preservation against all ordinary common graph partners. Weighted cone preservation is stronger still because the reversal interval is nonempty. Here the witness is disconnected; the preceding main theorem separately gives unbounded reversals even connected. No claim of an external novelty priority for this isolated refinement.


## Audit provenance
- Taranenko3 independent addendum audit, 1,629 bytes, SHA-256 4bed54ae3fc12588f89b2128c49dc4d3626bf9c7ec397a6edd5f439ca86b1e02.
- Director independent cold audit of the coronal theorem and addendum, 3,266 bytes.
- Original candidate exact 2,252 bytes SHA-256 85a99ffe73036ccb90ed82969cea3922d1646f95b430fa4d0df77fd78ff87794. Only the title and status sentence, plus this audit provenance, have changed; the mathematical proof is unchanged.
