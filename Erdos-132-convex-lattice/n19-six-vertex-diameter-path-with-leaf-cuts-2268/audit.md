# Independent internal audit: a six-site path, a leaf and cuts

**Verdict: PASS for batch 2268.** Signed by the independent forest
referee (AI, 2026-12-13 UTC). This is not peer review or formal verification.

The theorem concerns nineteen sites, with one six-vertex path and one
additional leaf at an internal path vertex as the entire nonisolated
diameter graph, and **at least one** unit cut after normalization.
It treats the original seven active sites. It does not by itself
handle no cuts, a different active graph or the full conjecture.

## Reviewed SHA-256 digests

```
2c745d3314a13473292422fbfd5851635d5a84d775a77d1f3f8389d967395344  theorem.md
5479ed8a377853e18501dce4e237efce9061e94ae10d092a5897f14d36777ddf  verify.py
db50bfec9ba4e39577a8f80cad586c9d2818b152c4a8a68a1c2518d75fadea14  replay.txt
```

I reproduced the author's exact transcript and checked the six direct
repository references against their pinned blobs.

## Adversarial checks

* The middle angular mate is a leaf even if one of the two original
  terminal leaves must be renamed. The short arc makes every
  inactive disk strict at the removed middle direction. On the
  retained path the four possible seams are therefore genuine
  two-support opportunities; no fictitious projection on the middle
  leaf is counted. The defect ledger uses one occupied jump with
  four outer slots even for a single cut, and one repeated single
  step. The independent two-chain enumeration recovers both lists
  of three possible marks.
* The active separation argument in 2106 is local to the pair in
  question. I left the terminal sibling available at and below the
  short threshold. The counts are at most 18 if the minimum is below
  the diameter excess, and at most 38 pairs in the entire short
  range otherwise. A selected seam then forces strict excess,
  removing the equality case. With the strict one-sixth bound, an
  entire boundary cycle would need fourteen sites. Full support
  permits at most 19 minimum pairs including the sibling. Only
  the central split with one unsupported site needs saturation of
  all active vertices. No such conclusion is imposed at the terminal
  split.
* I checked the turn-product and scale bounds, including the use of
  the terminal split angle in addition to the two marked-turn sums
  (the sums need only the lower hinge bound). The strict lower bound
  on each retained turn in the proposed large-minimum branch uses
  the increasing function of the adjacent span through one. The
  central upper bound instead follows from the two overlapping
  hinge products. Both regimes give the strict one-sixth inequality.
* For the central split the first three selected pivots project on
  one circle after the bisection is forced. With the paper's notation
  the normalized hinge defect is $y^2(2c-1)$ and the projected scale
  is $1-2cv_0$. Comparing $2cv-v^2$ at $v=y^2/(2c)$ is strict because
  $2c^2<1+c$. This puts the projected diameter below the three-step
  chord. Conversely $t(t-(1-y^2)^2)>v_0^2$ puts it above the
  single-projected chord. The short chord to the middle leaf
  from the nonleaf is not a sibling exception.
* For the terminal split I rebuilt the actual reversed subpath
  ending at the middle leaf. On the equal branch its third
  projection is the original fourth pivot's, so the additional
  distance lies strictly between the last two entries. On the
  unequal branch the original second pivot projects against the
  **two extreme** mates; the new distance to the leaf uses the
  angle $|x/2-y|$, not a projection against the leaf itself.
  Its deficit ratio is strictly between zero and $c$. This handles
  both orders without requiring the sibling to exceed the minimum.

## Independent diagnostic

Run `python3 -IB diagnostic.py` and compare with
[diagnostic.txt](diagnostic.txt). This checker does not import the author's
code. It tests fan orders, potential marks, relaxed incidence budgets and
all weak orders via insertion of a new rank. In the central three-selection
test an omitted turn equal to the selected one is initially permitted.

For an additional diagnostic, direct coordinate arithmetic checks the
eight witnesses with 32 central, 23 equal-terminal and 418 unequal-terminal
local samples. Angles use rational unit vectors; normalized minimum
displacements use the smaller root of a quadratic. Squared lengths are
compared by exact rational signs after reduction modulo that quadratic.
These are checks of local identities and inequalities, **not** realized
nineteen-point configurations or a sampling proof of the continuous bounds.
