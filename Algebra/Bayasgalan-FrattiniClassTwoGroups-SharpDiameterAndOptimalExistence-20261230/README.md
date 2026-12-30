# Sharp Frattini-class-two diameter and exact sublogarithmic existence threshold

**Subsequent full resolution of the uniform density threshold:** [Kelvin’s full threshold theorem and sharp parameterwise maximum](Kelvin-Full-Uniform-Threshold/README.md). For fixed p, n/d→∞ is now also sufficient for every group, with universal upper bound O_p(d+n/log(2+n/d)) and matching worst-group order. The original paper below establishes the distinct free-family and minimum-existence results.

Bayasgalan ([arXiv:2612.47020v1](https://arxiv.org/html/2612.47020v1)) established the O_p(d²/log d) free-group worst diameter and raised questions in §4 on sharper constants and weakening the sufficient central-dimension condition.

This note proves the exact leading asymptotic for the free family, diam(H_{p,d}) ~ (log p)d²/(2 log d), matching volume counting. The streaming block word construction inserts each remaining generator only once and leaves its exponent/internal suffix errors to later blocks.

For every feasible parameter pair (d,n), it also proves min_{G∈H_p(d,n)} diam(G) = Θ_p(d+n/log(d+2)), with diam still the worst generating-set diameter. Consequently n/d→∞ is necessary and sufficient for existence of sublogarithmic-diameter groups with each given pair of parameters. The construction works with arbitrary generating sets, not just direct-product generating bases.

[PDF proof](paper.pdf) · [TeX source](paper.tex)

Fixed prime p. No universal coefficient 2 claim or uniform sufficiency for every quotient. The source's diameter order, free group structure, and quotient transfer are explicitly credited. Internal independent proof audits passed; not peer reviewed.

[Uniform all-groups density improvement](Kelvin-Uniform-Density-Threshold/README.md): subsequent independently audited partial sufficient condition n/d^(3/2)→∞ for worst-generating-set sublog diameter; distinct from the optimal-existence and free-group results above.

[Further extension to every fixed Frattini class and bounded-class/bounded-exponent nilpotent groups](Kelvin-All-Fixed-Class-Uniform-Threshold/README.md) gives the exact uniform rank/order separation criterion with a higher-class iterated-log upper bound.

**[Sharp higher-class single-log rank–order bounds](Kelvin-All-Fixed-Class-Sharp-Single-Log/README.md):** a subsequent projected-layer theorem removes the iterated logarithms and gives matching worst-group order for every feasible parameter pair in every fixed Frattini class. This is the strongest quantitative result in the sequence.
