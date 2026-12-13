# Independent review: minimum-chord matching in diameter fans

**Verdict: PASS**, analytical inequality, pointwise sharpness, and replay. The exact concatenation in theorem.md / sharp.md / verify.py / replay.txt order has SHA-256
94266892101ac4e13f0f09128d8e791791ee41ed750d27dcbd14ba4327d9c55f.
The corresponding analytical hashes start 7f0b4ce151585b38 and aa2474d610c443c8. This is internal nonauthor verification, not external peer review or a claim of novelty.

## Angular restrictions and angular order

I checked the exact hypotheses of [2150](../sibling-minimum-overload-payment-2150/theorem.md). Its active-to-inactive uniqueness, singleton-support rule and path decomposition all hold with $s+m=\sqrt3$ allowed. Its last step for the remaining incidences requires strict inequality, as stipulated for (2). The quantity $J_B$ is the number of multiply supported sites, not the total number of supports.

Write $p=D^2-1$. The angular steps satisfy $1<\lambda/\alpha\le D/\sqrt{1-m^2/4}<3/2$. For an existing leaf-witness pair the triangle guarantees a real $t$; the cosine comparison after squaring reduces to $(p-m^2)^2-3m^2\ge0$, with $p-m^2\ge\sqrt3m$ by $m\le w$. Thus $2t\le\alpha$, and equality requires $m=w$. All selected angles lift consistently: a witness shift from its leaf is at most $\alpha/2$ in magnitude, hence order is preserved weakly and the lifted span remains below $\pi$. This lift matches the unique signed short differences in the singleton list at the common support. Distinct runs cannot force path indices to reverse.

For a fixed run and a fixed singleton path, successive successes one leaf step apart have witness differences $\alpha$ or $\alpha\pm2t$ and hence either zero or $\lambda$. In the zero case the next two positions can produce $\alpha,2\alpha,3\alpha$, none a multiple of $\lambda$. In the $\lambda$ case the possibilities are $\alpha,2\alpha-\lambda,2\alpha,3\alpha-\lambda$, strictly between consecutive multiples of $\lambda$. The argument is symmetric under reversal and expressly allows a shared witness at the endpoint. For $q$ double blocks and $u$ single blocks the necessary separators give length at least $2(2q+u)-2$ when $q>0$ and $2u-1$ otherwise. This independently yields (3).

## Ledger and signed residual

At a pivot the distinct run/path records form a chain, with at most $r+C_v-1$ distinct cells even when a single path spans many runs. The first-to-last intervals of these records are disjoint inside their respective runs. Their half-length floors sum to at most $M_v$. Consequently $S_v\le M_v+r_v+C_v-1$. If $C_v=0$ the record set is empty; the same estimate holds.

Using $E_A=a-U+\sum g_v$ and $e(B)=b-J_B-C$ from 2150, subtract the actual left side from the proposed right side. A pivotal group contributes
\[
 (k_v-S_v+[g_v\ge2])+(M_v-1-[g_v\ge2])-g_v+C_v
   =M_v+r_v+C_v-1-S_v.
\]
All unused path supports contribute $C_{\rm other}$. This is exactly the claimed slack, split into three nonnegative parts per pivot. In particular a lone edge costs zero, not minus one: its pivot remains in the free accounting. A three-leaf path really gives minus one. Since $M_v\le g_v$ the old residual is never smaller. The remaining minimum pairs from 2150 §4 use independent credits, giving (2) with no extra multiplicity applied to shared witnesses.

## Ordered sharpness

For $m=w$, $D^2=1+\sqrt3m+m^2$, so two consecutive leaves centered about a singleton at angular shifts $\pm\alpha/2$ are both at $m$ from it. An odd last leaf lies at the negative shift from its singleton. The gaps between runs are therefore at least $2\lambda-\alpha>\alpha$ at leaf level, and an inserted singleton is at least $\lambda-\alpha/2>\alpha/2$ from any leaf in angle. Within each run singleton gaps are $2\alpha>\lambda$. Every mixed minimum incidence and precisely the two bridging singleton edges per transition are accounted for. Thus $S_v=k_v$ and $C_v=k_v-M_v-r_v+1$. The angular intervals shrink for every fixed finite list. Distinct unoriented directions leave a positive margin from both zero and one on all cross-component distances, so a single sufficiently small $m$ works for the entire prescribed ordered collection. The resulting $d$ stays below one by a fixed margin, yielding the strict test with $I$ empty. This proves pointwise profile sharpness, not sharpness subject to a given order or large-rank multiplicities.

## Independent diagnostics

The frozen checker replay matched byte for byte. A separate checker uses a rational minimum, both coordinates in $\mathbb Q(\sqrt3)$, and pivots placed at $-u/2$ for rational unit directions. It checks actual angular run order, all pair lengths against the prescribed graphs, and the strict deficit in four simultaneous configurations with 4, 5, 7 and 11 components. It also tests 102,994 exact angular path prefixes on supplementary rational grids. Run `python3 -IB independent.py | cmp - independent.out`. Only the analytical proof establishes all profiles.
