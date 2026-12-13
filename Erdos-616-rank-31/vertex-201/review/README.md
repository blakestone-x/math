# Internal audit of the 201-vertex obstruction

12 December 2026 · Erdős #616, rank 31 · AI-assisted mathematical review

**Verdict.** I found no gap in the proposed implication. Under the seven-edge, 90-vertex condition, a family of 31-sets requiring seven points has union size at least 201. This review contributes an ordered census and an exact comparison of the two projection searches. The older trace verifier remains a shared input. Formal verification and independent human review remain open.

## Reduction checks

- **Minimum pairs.** Every six-set is avoidable and every triple meets. The repetition estimate for a smallest empty-intersection subfamily rules out sizes five through seven at $x=6,\delta=0$. In an empty quartet the minimum pair size is $7+p$. The disjoint requests of size $p+1$ inside that pair force $3p\le0$. Equality forces singleton companion traces, pair intersections seven with the two anchors, and mutually disjoint 18-point exteriors. These conclusions apply to prescribed companions as well as newly chosen ones.
- **The inherited exchange step.** In the full-overlap case the two paths ending in $U,W$ both retain the original edge omitting $Z$. The three edges share exactly two core points. The small-triple bound caps the $U,W$ pair at eight, already accounted for inside the core. Thus the four final edges have empty intersection and at most 90 vertices. The full-exchange trace uses the triple $A,D,F$ to bound $|D\cap F|$ by eight. The finite replay alone would not prove this mathematical step.
- **Orientation of traces.** For the pair of stars sharing $A$, the companion $F$ at $w$ has $f_7=0$ and $f_5+f_{13}=1$. This is an eligible fifth edge since it misses the old triple cell 7. The pivot incidences are $f_{13},f_{11}$, the reverse overlap is $f_3+f_{11}$, the common extra-point count is $f_9$, and the exterior overlap is $f_8$. Swapping $B,C$ and $D,F$ exchanges the pivot directions. The old test, used in both directions, excludes simultaneous omissions and forces a hit in $f_9$ on a single omission. All three orientations $(3,4),(4,3),(4,4)$ are included.
- **Budget.** Both exterior unions have size 108 and lie outside a 73-point triangle. Their loss is at most $200-73-108=19$. Disjointness inside each group makes the sum of cell losses exact. The two possible charges at one cell require opposite omissions, so the pivot test forbids counting a cell twice. An overlap-three row on the shared anchor costs three units and a marked row costs two. For the seven sorted mark triples $000,100,200,110,300,210,111$, the sums of the three integer upper bounds are $18,16,16,15,14,14,15$. Comparing with $18-\sum z$ retains exactly $000,200,111$. The bounds are all tight. Consequently the six-row count allows one additional loss, while the five-row count allows none.
- **Shared names.** A reverse projection uses at most eleven points, six already present in its central row. Thus five fresh names beyond all original points suffice. In the first search the old extra-point names occupy a fixed block following the six noncentral labels. In the second they retain their original column numbers, shifted into a separate bit range. Each comparison keeps a single alphabet across all six rows. Simultaneously renaming the fresh names realizes first-appearance order, including ties. Equal column masks are stored with multiplicity, so distinct points remain distinct. A forced reverse mark costs one per distinct reverse row, however many cells require it.
- **Compatibility and deletion.** The two three-overlap graphs on the seven shared labels must be disjoint. The uncovered pairs are exactly the common $(4,4)$ marks. At an isolated vertex the two comparisons cannot both require the five-row budget. Both programs test all relative permutations, including a projection matched to its own class. Every actual projected star has actual reverse witnesses and an actual partner. Inductively neither deleting one class at a time nor deleting a simultaneous batch can erase an actual class. Reverse witnesses only need a live class, so ignoring their other mark commitments weakens the test.

## Independent checks

[Ordered census](ordered.cpp) fixes the number of columns at the start, including zero columns. It tries each six-subset of positions in the next row, keeping the full row order throughout. The columns are lexicographically ordered by their bit prefixes. Among adjacent columns still tied, the next row must select an initial segment. Thus each ordered matrix up to column permutation occurs once. With three, two, or one rows remaining, respectively, any column still below degree one, two, or three must occur in the next row. The program also takes every input representative, checks distinctness by sorting the column masks over all $7!$ label orders, and sums $7!/|\operatorname{Aut}|$ over the representatives. The automorphisms here are row permutations preserving the multiset of columns.

| Support | Unordered classes | Ordered census | Sum of orbit sizes |
|---:|---:|---:|---:|
| 6–8 | 0 | 0 | 0 |
| 9 | 41 | 101,250 | 101,250 |
| 10 | 2,649 | 12,143,595 | 12,143,595 |
| 11 | 94 | 271,110 | 271,110 |

[Cross-check generator](cross.py) changes the first search to simultaneous local updates, then prints all surviving class indices from both searches after each pairing step. The lists agree byte for byte in every round. The populations are $235,73,31,21,17,15,9,0$. The SHA-256 of either eight-line index stream is
~~~
8bfbde1e738586524bbc51afe21ab56c77d33d77f742885af18a1cf56d77bdd0
~~~
The unmodified first search deletes classes immediately during local tests. Its successive counts $156,48,26,17,15,3,0$ are compatible with the same induction. Seven passes suffice for that schedule. The simultaneous schedule requires eight.

## Replay and negative controls

The baseline Git blobs were 95131f93430284fd3e29943a822cdb715996ddee for the verifier and 71ec6242f237b73a7441bf9d85d4852c9c220040 for the compressed events. The uncompressed digest agrees with the manuscript's instructions. All three unmodified outputs agree byte for byte, including 395,660,318 overlap assignments and 10, 7, 17 retained traces for the additional test in orientations $(4,4),(3,4),(4,3)$. The first damaged stream changes the first avoided mask from 19 to 14. The fifth edge occupies the whole of cell 14 so no outside point there can be banned. The second stream ends at byte 100,000. Both are rejected, after zero and 1,259 valid events respectively. The third test keeps the full certificate and deletes the pivot precondition only where the extra-point table is applied. After all 30,588 events the $(4,4)$ and $(3,4)$ tables still pass, but the $(4,3)$ test rejects the weakened premise. This confirms that the order of exclusions matters.

Use the main reproduction commands for the unmodified programs. The additional commands below assume this review sits in a subdirectory of the vertex-201 folder. Run from this directory with assertions enabled.

~~~sh
review=$PWD
v=$(realpath ..)
tmp=$(mktemp -d)
cd "$tmp"
c++ -std=c++17 -O3 -I "$v" "$review/ordered.cpp" -o ordered
./ordered | diff -u "$review/ordered.txt" -
python3 "$review/cross.py" "$v"
for src in simultaneous reference omit-pivot
do
    c++ -std=c++17 -O3 "$src.cpp" -o "$src"
done
./simultaneous > simultaneous.txt 2> simultaneous.ids
./reference > reference.txt 2> reference.ids
cmp simultaneous.ids reference.ids
sha256sum simultaneous.ids
c++ -std=c++17 -O3 "$v/overlaps.cpp" -o overlaps
python3 "$review/damage.py" "$v/../proof.events.gz" ./overlaps ./omit-pivot
~~~
