# Rank 22: finish the five exact-girth-five terminal seeds

**Theorem.** Every connected simple cyclically four-edge-connected cubic graph of exact girth five on 16, 18, 20, or 22 ordinary vertices has a ten-edge acyclic matching after any $21-O/2$ distinct edges are subdivided once. This is a finite matching theorem within the rank-22 short-seed reduction, not the unrestricted rank-22 signature result.

The [companion structural proof](../rank22-girth-five-theta-frontier/README.md) transfers the pentagon and theta reductions using the completed rank-20 unit matching theorem. It rules out any remaining seed at ordinary order 16 or 18; exactly one order-20 isotype and four order-22 isotypes survive its structural exclusions. This packet certifies every eleven-edge marking on the former and every ten-edge marking on the latter. No additional transfer filters are applied to those five seed rows.

The authenticated scope uses the companion's `o20-replay.txt` to form `seeds20.txt`. At order 22 the [earlier exact structural census](https://github.com/blakestone-x/math/blob/4731f7a3ac5c8873cd62d41fa20f31bb4aae2ff3/Line-graph-signature/rank18-o22-girth-five-exact/README.md) gives `theta145-exhaustive-seeds.txt` with pinned SHA-256 `c323e0b883e58da153bc0382f7c00bd57cc70d9108fbab8ce00030c942af1cff`. Stripping the descriptive metadata forms `seeds22.txt`, with edge order unchanged. `check_ledger.py` independently authenticates both source and normalized lists.

## Disjoint coverage and independently audited witnesses

For each seed, split all markings by the assignment on the three highest indexed links. The eight prefixes $p=0,\ldots,7$ are disjoint and exhaustive. The fixed-weight domain for one prefix has
$
\binom{3O/2-3}{\,21-O/2-\mathrm{popcount}(p)\,}
$
marks. Summing gives $\binom{30}{11}$ at order 20 and $\binom{33}{10}$ at order 22. No undisclosed high-bit truncation or six-/eight-mark hypothesis is used.

For a currently uncovered marking the generator finds a ten-edge matching, then records a *cube*: a list of positive and negative mark literals that suffice for that same matching. An ordinary endpoint retains its seed vertex label; a selected subdivision endpoint denotes the midpoint of its seed link, even if its numeric position in a particular subdivision changes with marking. Require marks on every selected midpoint identity. Require absence of a mark on every ordinary link used in the matching. Additional positive marks can be imposed to prevent ordinary adjacencies that would close a cycle. The witness's 20 endpoints induce a forest in the supergraph allowing **every** direct ordinary adjacency outside positive literals plus **every** adjacency touching a selected midpoint. Thus in any admissible decoration its actual endpoint-induced graph is a subgraph of that forest.

The generator packs the 64 possibilities for six low link bits into one word at each high assignment. It indexes those high assignments by weight followed by colexicographic rank, and checks the accelerated rank against the direct combinadic formula for every initialized high assignment. A cube removes exactly those compatible domain bits that previously remained uncovered. The three shard-prefix bits stay fixed outside this indexing. The generator requires each newly selected marking to be removed. Its greedy builder is merely a discovery step; if a finite fallback reaches its cap or fails to find a matching the shard does not finish. In the actual run no fallback fired.

The separate auditor checks **every cube** against its declared seed and prefix. It independently reconstructs the candidate's midpoint labels, verifies distinct matching endpoints and all required edge literals, and verifies that the supergraph on the 20 selected endpoints is a forest by literal adjacency counts and flood-fill. It then independently counts the union by splitting the free bits into balanced lower and upper parts, explicitly visiting all exact-weight members of every cube, and setting one byte for each distinct decoration. Its indexing uses numeric order at fixed low weight, not the generator's colex pages or word masks. It asserts that every advertised newly covered count agrees, every chosen candidate was previously uncovered, and all bytes became set.

| Order | Representative | Distinct markings | Audited witness cubes | Literal cube memberships |
|---:|---:|---:|---:|---:|
| 20 | 0 | 54,627,300 | 134,002 | 485,985,233 |
| 22 | 0 | 92,561,040 | 89,027 | 921,437,274 |
| 22 | 1 | 92,561,040 | 88,434 | 919,051,594 |
| 22 | 2 | 92,561,040 | 88,659 | 920,562,741 |
| 22 | 3 | 92,561,040 | 88,594 | 917,643,499 |
| **Total** | **5** | **424,871,460** | **488,716** | **4,164,680,341** |

The generator used 2,036,834,040 bitmap word visits. The ledger records order, representative, prefix, distinct marking count, cube count, number of literal memberships, generator word visits, fallback count, and SHA-256 of the deterministic full cube transcript. Certification depends on the independent audits, not on the hashes. The compact ledger is enough for retention; the larger cube files are reconstructed on replay.

## Replay

Keep assertions enabled and use a fresh directory name for new cube files. Supply the companion's unmodified `o20-replay.txt` in the replay directory. The runner uses four workers, at most 175,000 KiB virtual memory and 75 CPU seconds per builder process, and 125,000 KiB and 55 CPU seconds per independent audit process. Its internal builder caps are 70 wall seconds and two million fallback nodes per shard. A shell wall cap of 260 seconds sufficed for the full run. On slower hardware the optional order, seed and prefix arguments run a single shard without changing its receipt.

```sh
set -eu
g++ -DORDER=20 -O3 -std=c++20 -Wall -Wextra -pedantic cubes.cpp -o cubes20
g++ -DORDER=22 -O3 -std=c++20 -Wall -Wextra -pedantic cubes.cpp -o cubes22
g++ -O3 -std=c++20 -Wall -Wextra -pedantic audit.cpp -o audit
python3 check_ledger.py terminal.tsv
timeout 260 python3 run.py fresh-certificates > fresh.tsv
diff -u terminal.tsv fresh.tsv
python3 check_ledger.py fresh.tsv
```

The full ledger SHA-256 is `e290b87aecc68a2cf60d6403f5678c94223160d43e688283da4dc78296a0087c`. The exact verification is independent of any lower-rank matching witness on these five types.
