# Common stable matchings under changed preferences
## Fixed-parameter algorithms and explicit Birkhoff posets

**Scope.** For arbitrary explicit strict complete balanced stable marriage profiles, let p men and q women differ globally from the base profile. The paper proves decision and additive rational-cost optimization in (1+max(p,q))^min(p,q) times polynomial input size, and enumeration without repetition with the same delay (including startup/termination). Thus it is FPT in p+q and polynomial for bounded min(p,q), even with unbounded changes on the other side. It solves the explicit one-changed-worker Birkhoff construction problem (Gangam–Mai–Raju–Vazirani, Remark 28 in their 2026 consolidation) and constructs exact Birkhoff posets whenever the common matching family is a sublattice. It also recognizes the sublattice property or outputs two explicit common matchings giving a closure violation in squared parameter-dependent time.

**Mechanism.** Guess only the changed–changed pairs. A lattice desire lemma forces a suffix-record condition on remaining changed agents' stable partners, making all permitted partner orders agree in every profile. Rotation selection then obeys positive implications and units. Reachability, weighted minimum cuts, and universal implication compression yield the algorithms.

**Credit and limitations.** Source arXiv:2304.02590v3 and arXiv:2601.07959v1 already prove XP via guessing all changed agents' partners, including polynomial time for (2,2). The stale Q057 listing is not a new priority claim. The newer source leaves (1,1)/(1,n) Birkhoff construction open; its growing p+q polynomial-time question remains unresolved for both unbounded sides. No arbitrary ties/incomplete preferences, general lattice guarantee, or human-expert acceptance claimed. The proof has independent internal mathematical review; it is not Lean-formalized or peer-reviewed. Archive priority checks remain provisional.

- [Paper (PDF)](paper.pdf) and [TeX source](paper.tex)
- [Prior-work record](PRIOR-ART.md)
- [Supplementary Python replay](check.py) and [output](replay.txt): 1,500 profile ensembles, 2,210 enumerated base stable matchings, 494 common matchings, 252,556 desire tests. Finite tests supplement the general proof; they do not implement the full rotation algorithm or constitute a proof.
- [SHA256 manifest](SHA256SUMS)
