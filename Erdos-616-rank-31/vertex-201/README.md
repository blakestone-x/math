# Six points suffice on 200 vertices at rank 31

12 December 2026 · Blake Stone math project · Computer-assisted proof proposal

[Manuscript](proof.pdf) · [Editable source](proof.tex) · [Earlier rank-31 reduction](../README.md) · [Erdős #616](https://www.erdosproblems.com/616)

**Theorem.** Let a family consist of 31-element sets. Suppose every nonempty subfamily of at most seven sets whose union has at most 90 vertices has a common point. If the entire family has no transversal of size at most six, its union has size at least **201**.

This raises the [previous minimum of 199](../exteriors.md). It includes mixtures of the two surviving companion types. The unrestricted value remains $6\le t(31)\le7$. There is no claim of an example on 201 vertices or a resolution of the numbered problem.

## What changes

Choose seven companions at a minimum pair $A,B$. Each of the two [projections](../catalog.md) consists of seven six-sets. For a given companion $C$, compare the star at $A,B$ to the star at $A,C$, keeping $B$ in that second star. The two lists of six remaining companions have disjoint exteriors within each list. On at most 200 vertices, each comparison has at most 19 units of loss from the maximum possible exterior overlap.

The [pivot test](../forced-34.md) prevents two opposite omissions and forces a common extra point when one occurs. An [additional trace test](overlaps.cpp) restricts the number of common extra points whenever two exteriors share three points. Calling the overlaps of the two rows with their respective central rows $p,t$, exactly one common extra point is required unless $p=t$. For $p=t=3$ a second point is allowed, and for $p=t=4$ zero is allowed.

Track the same extra-point labels in all six rows. Comparing all three pairs of stars around $A,B,C$ limits the counts of $(4,4)$ rows to permutations of $(0,0,0),(2,0,0),(1,1,1)$. The corresponding costs leave either one extra loss or none. Both original projections must give the same graph of marked $(4,4)$ pairs, with an additional compatibility test at each isolated vertex. The [proof](proof.pdf) explains why deleting a class cannot remove an actual star.

## Checks

The following commands run in this folder with C++17, gzip, and assertions enabled. The uncompressed certificate has SHA-256 digest `d67a2eaeceae609ada9c2200aa5291331d36594d7bcf32c4e7d1ea7070b219e3`.

```sh
c++ -O3 -std=c++17 overlaps.cpp -o overlaps
gzip -dc ../proof.events.gz | ./overlaps > actual-overlaps.txt
diff -u overlaps.txt actual-overlaps.txt
c++ -O3 -std=c++17 stars.cpp -o stars
./stars > actual-stars.txt && diff -u stars.txt actual-stars.txt
c++ -O3 -std=c++17 audit.cpp -o audit
./audit > actual-audit.txt && diff -u audit.txt actual-audit.txt
```

- [Trace replay](overlaps.cpp) includes the older [verifier](../check.cpp), repeats the [pivot calculation](../pivots.cpp) and adds the new trace test. Its [output](overlaps.txt) includes the 395,660,318 first-phase overlap assignments.
- [First search](stars.cpp) tries missing label sets and uses ordered first appearances for the new extra points. It updates classes during a pass, constructs candidate marked graphs, and checks the opposite projection under all relabelings. [Output](stars.txt)
- [Second search](audit.cpp) enumerates kept label sets, works in the original column coordinates and tests every pair of eligible projections up to relative permutation. It obtains the marked graph directly as the pairs uncovered by either graph of three-overlaps. It updates the list only between rounds. [Output](audit.txt)

A check during development caught a necessary qualification. Applying the new trace table before the pivot exclusion fails for traces missing both prescribed points. The final replay first proves that those traces are impossible, then explicitly skips them in the new table. The projection searches also exclude both omissions at the outset.

The programs share the [seed census](profiles.hpp), adapted from [the prior enumeration](../catalog.cpp), and the same geometry and trace tests. The second implementation independently checks the new projection recursion. It does not check the old certificate independently. The two deletion schedules differ, so the intermediate counts need not agree. Both reach zero.

## Scope and next question

The [exchange lemma](../argument.md) is an input to the baseline certificate. In its full-exchange step the original edge omitting $Z$ stays on both relevant paths, so the two final edges have no common point outside the core by the small-triple bound. For the displayed forced trace the eight-point upper bound uses $A,D,F$. The replay retains this mathematical input. No formal certification or independent human review is claimed.

Allowing 201 vertices changes the upper bound on each loss to 20, and the short list of mark triples no longer follows. A next test would require witnesses for the reverse stars to preserve their full marked neighborhoods as well as the unmarked projection class. The present argument uses a necessary condition at each reverse star. It does not establish global compatibility of any surviving local choices at larger sizes.
