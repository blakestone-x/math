# Seven-color \(3\times2\) rectangle: bounded rational angular classification

Use the unit-circle core \(\{t^{-1},1,t,ut^{-1},u,ut\}\), whose anchor squared-distance palette is assumed to have size seven. As in the generic reduction, let \(a=t+t^{-1}\), \(b=u+u^{-1}\), \(c=tu+(tu)^{-1}\), \(q=(c-a)/(b-2)\).

**Scope.** This note covers the 87 rational \(a\) strictly between \(-2\) and \(2\) whose reduced denominators are at most 8, and **all rational \(q\)** over them, with no denominator bound on \(q\). The previously verified generic theorem controls parameters outside its exceptional ledger. This note exhausts the rational parameters within the stated slice of all 24,674 ledger pairs. It does not settle irrational \(q\) or larger \(a\)-denominators on the ledger.

**Result.** The global off-circle cap in this slice is 3, attained only in the inversion class
\[
(a,q)=(-5/3,-4/3)\quad\text{or}\quad(-5/3,-1/3).
\]
The [three-outside witness](erdos132-six-circle-rectangle-seven-chord-three-witness.md) is independently checked in \(\texttt{verify_six_circle_rectangle_seven_chord_three_witness.py}\). It attains three even when the two angular generators are independently non-torsion modulo roots of unity. Outside this class all slice fibers have at most two outside points. In fact if \(t,u\) are multiplicatively independent modulo roots of unity, every other slice fiber has at most one: the only two-cap ledger fibers and the only two-cap generic curve have \(a=1\), forcing \(t^2-t+1=0\) and \(t^6=1\).

No set in this slice has at least 17 points and at most eight distances. Otherwise at least 14 points would lie on the original circle, so the [nine-circle theorem](nine-concyclic.md) would make the entire set a regular 17-gon. Then \(t\), a ratio of distinct vertices on the same circle, would have order 17. Its rational trace \(a\) would be a rational algebraic integer in \((-2,2)\), thus one of \(-1,0,1\); the quadratic equations at those traces give roots of unity of orders 3, 4, and 6 instead.

## Exact exceptional projection

For each ledger pair \(f(a,q)=g(a,q)=0\), substitute each allowed rational \(a=a_0\). If \(f(a_0,q)\) is nonzero, enumerate all its rational roots by exact ground-field factorization and retain those satisfying \(g(a_0,q)=0\) as well. If the first specialize is identically zero, use the rational roots of the second specialization. They cannot both vanish identically because the rational factor \(a-a_0\) would then divide both, contrary to the ledger's coprimality. Enforce seven positive, distinct old squared colors.

Replacing \(t\) by \(t^{-1}\) reverses both anchor rows with the same point set, preserves \(a,b\), and sends \(c\) to \(ab-c\). Consequently \(q\) is replaced by \(a-q\). The checker keeps the smaller \(q\) in each such orbit after testing ledger membership. The physical ledger yields 86 ordered pairs and 43 representatives. This projection performs no real or algebraic root approximation.

## Exact geometry and the single shared new color

Use the rational coordinates \(X=2\operatorname{Re}(w)\), \(Y=2\operatorname{Im}(t)\operatorname{Im}(w)\). With \(H=4-a^2\), the squared-norm metric in these coordinates is \(X^2/4+Y^2/H\). At least four of the six anchor radii of every noncentral candidate are old. Using the three already verified pin triples and their reflections, enumerate seven old choices for each of three radii, solve the two difference equations and norm guard, and inspect the actual six radii in the exact metric. Restore reflected points and remove geometric duplicates. Keep only points needing at most one additional squared color, and treat the center separately. All calculations use rational numbers.

For a fixed global new color, vertices are exactly the candidates whose anchor radii fit that palette; an edge is allowed only when its squared length is old or the same shared new color. It suffices to test all new values required by a vertex, 1 (allowing for the center or an unused value), and all mutual squared lengths between two vertices requiring no new anchor color. The last category includes center–pin edges when the center radius 1 is old. If an extra color does not occur at an anchor, any use of it must be on one such edge. The exact clique number is the number of jointly possible outsiders. No prime or reduction assumption is involved.

The 43 ledger representatives have this histogram:
\[
\begin{array}{c|r|l}
\text{cap}&\text{number}&\text{representatives when cap}>1\\\hline
1&39&\\
2&3&(1,-2),\, (1,-1/2),\, (1,1/3)\\
3&1&(-5/3,-4/3)
\end{array}
\]
The recomputed generic shared-color clique census identifies \(a=1\) as the unique generic cap-two curve. Every cap-one ledger fiber attains one via the center (which costs at most one extra color). For explicit higher-cap attainments, use these \((X,Y)\) coordinates:
\[
\begin{array}{c|l|c}
(a,q)&\text{outside coordinates }(X,Y)&\text{new squared color}\\\hline
(1,-2)&(25/7,-15/14),\,(5/7,-3/14)&4/7\\
(1,-1/2)&(16/7,-12/7),\,(-4/7,3/7)&13/7\\
(1,1/3)&(1/7,-9/14),\,(0,0)&1/7\\
(-5/3,-4/3)&(-14/15,-11/45),\,(8/15,22/45),\,(-1/5,11/90)&44/45
\end{array}
\]

## Replay

Keep \(\texttt{verify_six_circle_rectangle_seven_chord_reduction.py}\) (the frozen generic checker) in the same directory as \(\texttt{verify_six_circle_rectangle_seven_chord_rational_slice.py}\), then run the latter with Python/SymPy. The exhaustive replay asserts the 86/43 count, the \(39,3,1\) histogram, the complete higher-cap list, and the unique generic cap-two curve. Run \(\texttt{verify_six_circle_rectangle_seven_chord_rational_slice_witnesses.py}\) for an immediate independent rational check of every displayed attainment, plus a bounded-slice cap-one example at \((-5/3,-2)\).
