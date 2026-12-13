# Independent internal review: weighted three-anchor bound

**Outcome: PASS**, including analytic reconstruction and cold diagnostic replay. This is an internal check, not external peer review or formal verification.

SHA-256:

```
3cd9101d02f45c78d239be62017d4aa06d9ad165ecb4a3546c233efdac5e5a6b  theorem.md
0f96bf0ca6c61c7db7ad60af8d90bc960e6bad51a83ee25a88f635a8334bb8e3  verify.py
eb8b60fdba152d6616371e3a0d2e9487b4078fd5847ec8339c3360a6821b7b39  replay.txt
```

In the indicated order, the concatenation hashes to `c14c07a0d15ff8b4679f07b06d532035063024aef687db905e93c8d4bc17762f`. Cold Python replay matched 39,304 lists, 504,630 off-diagonal witnesses, both sizes of all three chain diagnostics and exact exponents. These examples test identities, not the asymptotics.

1. Upper supports place all forward chords in one acute cone. Distinct starts with a fixed horizontal increment cannot have the same vertical increment: the earlier piecewise-linear slope dominates, strictly on an initial interval. Thus one nonzero translation matches at most one ordered pair. Rank telescoping discards at most half the incidences; the retained profiles lie in at most $4D^3/q^2$ bins. Cauchy–Schwarz gives a weight at least $q^6/(16D^3)$ before averaging the reference. Each triple contributes at most once per profile.
2. For noncongruence, both difference matrices have rank two. A zero substituted polynomial would make the affine map orthogonal up to translation and take each ordered anchor to the corresponding target. Otherwise line components cover at most four sites and the nonline, noncircle case meets [Pach–de Zeeuw, Theorem 1.1](https://arxiv.org/pdf/1308.0177#page=2), which gives a uniform lower bound at degree two. The remaining weight after removing small noncongruent terms is at least $bq^2$.
3. For fixed $g,h$, the restriction $y\in X$ in $y\in gU_h$ is essential and enforces the preimage lying in $U_g$. The two Cauchy–Schwarz steps give $b^2q^3$ and $b^4q^4$ with no minimum-domain-size assumption. Subtracting at most $q^3$ on the diagonal gives the claimed pair in the nonvacuous case. Equal angles of distinct motions would translate one whole triple onto another. Thus $k$ has a unique center $w$. For each $h$, mapping a common image $y$ to $hg^{-1}y$ injects its intersection into the conjugate domain. Distinct conjugates give at most one common input because the corresponding images are translated. Hence heavy domain mass satisfies $W^2/q\le W+W^2/(4q)$ before restoring multiplicities. For any one conjugate, choose one common anchor other than $w$; its images are distinct by disjointness of the target triples, lie in the original set, and all have the same strictly positive radius about the prescribed image of $w$. This bounds that fiber by $H$. Light terms including repetitions cost at most $2q^{3/2}$.
4. Compared directly with [Davis, inverse theorem and §§1–2](https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/proof/): the quoted hypothesis $n^{1-1/4096}$ and shared setup are accurate. Davis passes to large individual domains and later averages matched images. The present weighted step and common anchor bypass those losses. This is comparison, not priority verification.
5. The two circle exponents are $12/13+4\epsilon$ and $3/4+13\epsilon$, both strictly above $3/4+6\epsilon$. The latter exponent in the conclusion uses $0<6\epsilon<1/4$, exactly admissible for [1799, Theorem (1)](../heavy-circle-shell-structure-1799/theorem.md). Its dropped imbalance is nonnegative. At $k=1$ the optional center affects only its radius; $k\ge2$ has linear slack. For $D>n$ the direct nonrare pair budget suffices. No exact $51/52$ endpoint or numerical onset follows.
