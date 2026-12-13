# Proof and verification ledger

## Mathematical sources

- F. C. Clemen, A. Dumitrescu and D. Liu, [On multiplicities of interpoint distances](https://doi.org/10.1007/s10474-025-01562-y), *Acta Math. Hungar.* **177**, 231–245 (2025). [Publisher PDF, page 3](https://link.springer.com/content/pdf/10.1007/s10474-025-01562-y.pdf#page=3): Proposition 1.5, its $9/8$ consequence and Problem 1.6. The construction is in §2.3 and credits Vesztergombi. The question concerns ranks by distinct **length**, not ranks by frequency.
- [K. Vesztergombi (1987)](https://www.sciencedirect.com/science/article/pii/0012365X87900276), the upper bound $3h/2$ for the second-largest distance of an arbitrary $h$-point planar set, restated in [Clemen–Dumitrescu–Liu §2.2](https://arxiv.org/pdf/2505.04283v5#page=5). Both long ranks, including every pair at those ranks, survive restriction to $H$. See also [Vesztergombi (1996)](https://www.sciencedirect.com/science/article/pii/0012365X95002028).
- Brass’s bound with $v$ hull vertices, $3k-2v+4$, is recorded on [Pach’s printed p. 10](https://math.nyu.edu/~pach/publications/chap1.pdf#page=8); see also [Brass–Moser–Pach, §5.7](https://doi.org/10.1007/0-387-29929-7). We use it separately on the two parts when $m<D-1$. This separation also appears in [Cinna Davis’s note](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/middle-separation/).
- [J. Pach, problem session, Oberwolfach Report 1/2026, p. 69](https://ems.press/content/serial-article-files/53597#page=65) gives the distinct all-orders question posed with Erdős. A large minimum and second-largest multiplicity do not rule out other rare lengths.

## Transfer from fixed revisions

The review draft retains the hypotheses and conclusions of the following texts. Hashes below are SHA-256 of the source files, not Git object IDs.

| Manuscript | Pinned source | SHA-256 |
|---|---|---|
| §2 | [1863, theorem](https://github.com/blakestone-x/math/blob/c74b291a60b9cd3e90e020938a0fe57f2635b8a3/Erdos-132-convex-lattice/simultaneous-shortest-second-longest-nine-sevenths-1863/theorem.md) | `91247c37a7e639986a13d1c87c41a4898a6d23ce8a50b1998d2c01219f5d930c` |
| §§3, 5, 6 | [1872, upper bound](https://github.com/blakestone-x/math/blob/beb10345e2bea3f4c099ffd5d5621a1a2ea37be8/Erdos-132-convex-lattice/joint-shortest-second-longest-multiplicities-1872/theorem.md) | `a70cc4de9767d4791eaa60312a673df8940c3b949bceb18b3527e6205dc7ba28` |
| §4 | [1872, contact deficit](https://github.com/blakestone-x/math/blob/beb10345e2bea3f4c099ffd5d5621a1a2ea37be8/Erdos-132-convex-lattice/joint-shortest-second-longest-multiplicities-1872/leaf-charge.md) | `23089427aec296972917fe7e0ee9714e9aade5e880fe4ffe8780f4bafda77eb8` |

The lower proof writes $s,J,m$ for the source’s ring size, rounding scale and minimum. Its unused third-rank comparison is omitted. In the upper proof $S,E,V$ mean the source’s $l,r,v$: singles, cut endpoints and doubles not meeting cuts. The two uses of $q$ (patch size in §2, occupied gap pairs in §4) are local. Figure 1 depicts a cyclic order and an enlarged tilt, not a metric realization.

Important boundaries: $m=D-1$ enters the tile proof, $p=m/2$ enters the common-partner case, and zero angular offset is a matching. A nonleaf of mixed degree three can use its full charge. The exceptional tiles cost $O(\sqrt n)$ only for $H$ sites; all $U$ sites throughout are charged at most three outgoing edges each. The proof keeps every long partner even when shortest edges are discarded.

## Local checks and prior internal reviews

Run the four files in the [README order](README.md). Their concatenated stdout is [replay.txt](replay.txt). These files are exact copies, including where renamed.

| Local copy | Pinned original | SHA-256 |
|---|---|---|
| [lower.py](lower.py) | [1863 audit.py](https://github.com/blakestone-x/math/blob/c74b291a60b9cd3e90e020938a0fe57f2635b8a3/Erdos-132-convex-lattice/simultaneous-shortest-second-longest-nine-sevenths-1863/audit.py) | `fd7734420919dc7934faa2b4e2c5d13488998cb91eeed284bb74d751104cc8ab` |
| [upper.py](upper.py) | [1872 verify.py](https://github.com/blakestone-x/math/blob/beb10345e2bea3f4c099ffd5d5621a1a2ea37be8/Erdos-132-convex-lattice/joint-shortest-second-longest-multiplicities-1872/verify.py) | `1fbbf053beeaa1a285502a64af8143437440f11b819a1b24fbc70ea03d69be65` |
| [cross.py](cross.py) | [1872 cross.py](https://github.com/blakestone-x/math/blob/beb10345e2bea3f4c099ffd5d5621a1a2ea37be8/Erdos-132-convex-lattice/joint-shortest-second-longest-multiplicities-1872/cross.py) | `25c7fb0833266d103fd4f2102b9859249c170db2f2148ef0cf5ae0e5b22f86e1` |
| [exact.py](exact.py) | [1872 exact.py](https://github.com/blakestone-x/math/blob/beb10345e2bea3f4c099ffd5d5621a1a2ea37be8/Erdos-132-convex-lattice/joint-shortest-second-longest-multiplicities-1872/exact.py) | `805d33a95da03bed097f1e337134dd5085040efcf13cef9c3c066879b6f257eb` |

The lower replay checks polynomial and interval identities and all growing partial patches through 67,951 sites, including comparisons beyond what is needed here. The upper checks use two encodings of the cyclic diameter order, test candidate unit edges and cuts, and check finite leaf counts and lifted forests. These are stress tests, not an exhaustive enumeration of point sets.

Internal reviews of the [construction](https://github.com/blakestone-x/math/blob/c74b291a60b9cd3e90e020938a0fe57f2635b8a3/Erdos-132-convex-lattice/simultaneous-shortest-second-longest-nine-sevenths-1863/audit.md), [full upper proof](https://github.com/blakestone-x/math/blob/beb10345e2bea3f4c099ffd5d5621a1a2ea37be8/Erdos-132-convex-lattice/joint-shortest-second-longest-multiplicities-1872/audit.md) and [leaf deficit](https://github.com/blakestone-x/math/blob/beb10345e2bea3f4c099ffd5d5621a1a2ea37be8/Erdos-132-convex-lattice/joint-shortest-second-longest-multiplicities-1872/leaf-audit.md) pertain to the respective pinned texts. No statement of external review, certified novelty or formal verification is intended.
