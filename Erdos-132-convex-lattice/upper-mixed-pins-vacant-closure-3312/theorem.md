# Upper middle band with both original pins and missing vacant legs

Use the original weak-minimum upper band \(p-2\sigma^2\le\delta<p\) at \(n=25,26\): the top lengths are \(D>1>d\), \(p=D^2-1,\delta=1-d^2,\sigma=D-1\), the original minimum is at least \(\sqrt{D^2-1/4}-\sqrt3/2\), and the original diameter forest has \(h\ge4\) nontrivial components and a retained path of order \(R\ge8\). Keep all true original switch marks and occupied arms; no original hidden leaves. Allow both \(b\ge1\) missing vacant crossed legs and \(i\ge1\) original pins.

**Theorem.** Two original distances occur on at most \(n\) original pairs each if \(h=4\), or if \(n=25,\ R\ge9\). At either order the same conclusion holds for \(R\ge10\), \(h\ge6,\ R\ge9\), or \(h\ge7\). When \(n=26,\ R=9,\ h=5\), a possible remaining budget has \(B=4\), \(b+i=3\), no empty vacancy and at most one occupied jump, necessarily singleton if occupied. This is a scope result for the *mixed* pin and missing-vacant-leg family, not the remaining \(h\ge5,R=8\) case or unrestricted Erdős #132.

## Original combined counts, without any pin-free forest rebate

Use \(q,g,c,f,e,j,B\) for original occupied jumps, cut components, cut vertices, empty vacancies, actual singles, ordinary doubles and bare components respectively. The original unit ledger in 3202 and the actual vacancy bound give
\[
 f+b+i+(g-q)\le B-1,\quad
 j=h-q-f,\quad e=n-a-c-j-i .
\]
The pin-independent local upper slot interfaces of 3291/3297 remain valid: pins enter neither the real active/cut polygon nor the original lists and actual units of the sharp slot comparisons. A missing vacant leg affects exactly its original damage centers, not a cut strip, and its possible direct pair is budgeted separately. Thus 3297's nonpin exterior bill is \(a-\Lambda+k+b\), where \(\Lambda\ge R-4\) is the original strictly interior rebate and \(k\le\min(e,h-B-1+2b,\lfloor(e+2b)/2\rfloor)\). All unit-source and bracket tests keep the true original geometry. The strip bill remains \(c-q+q_2\), with \(q_2\) the actual singleton occupied count. For every real pin, apply only the original simultaneous two-target cap into \(A\cup C\) from 3202 §1 item 2, which holds at \(\delta\le p, D^2<2d^2\) and is independent of the low-band global statement in that source. Pay the entire original \(F\) by its ordinary diameter bound \(s\), including every internal pin pair. In particular no claim about an \(F\) forest or its number of components enters any bound here. These disjoint charges give
\[
 \mu(d)-n\le k+b+2i-\Lambda-(q-q_2).
\]
The unit and population bounds yield \(e+b+2i\le n-R-4h+2+2B-(c-q)-(g-q)\le n-R-2h\). This immediately closes \(h\ge5,R\ge10\), \(h\ge6,R\ge9\) and \(h\ge7,R\ge8\).

For \(h=4\), \(B=3,\ b=i=1,\ f=0,\ g=q\) and \(k\le2\) by the exact damage bound, so \(R\ge9\) is closed. At \(R=8\) a failure necessarily has \(q_2=q,c=2q\), as the remaining possible excess is at most one, with exact population \(e=n-19-q\). For \(h=5,R=9,B\le3\) the only feasible defect budget is \(B=3,b=i=1\) and the upper bound \(e\le2\) closes that row. At \(h=5,R=9,B=4\), \(b=i=1\) also closes since \(k\le2\). The remaining pairs are \((b,i)=(2,1),(1,2)\), with \(f=0,g=q\). For \(n=25\), \(e\le3-q-i\); \(q\ge1\) precludes failure so only no-cut enters the chart. For \(n=26\), \(e\le4-q-i\), so only \(q=0,1\) could fail, with \(q_2=q\) or the original strip rebate closes. All these populations are exact where charted: the only nonbare component is the original long path.

## Exact scoped chart without counting any pin-to-F savings

In the remaining charted cases above, all actual singles have original damaged centers (there is no true \(P_3\) in the actual population). A full column (two outside slots) needs a genuine single; a full long pivot with exactly one single is excluded by 3300's actual half-gap argument. For \(P_8\) both same-row paths still have four vertices, so its long-pivot transfer is literal, as checked in 3301. At a full bare with a unique single two damaged mate directions are impossible; the other vacant marked flank must be at a truly fully marked jump and on its narrow shore. Opposite required narrow shores at one jump cannot coexist. When that other flank is an actual filled occupied singleton, the local 3302 cut inequality saves at least one of its two actual strip contacts. This is independent of pins and applied once per such jump. None of the unique-single guards is applied to a center with multiple singles.

An unrepresented actual bare or terminal pivot costs no exterior base if neither an actual adjacent occupied jump nor a real ordinary double at that center is present. It cannot pay a pin in the nonpin count and cannot own the true leaf fallback; this idle rebate is separate from the \(R-4\) genuine strictly interior credits. At a vacancy with one missing leg and selected opposite double, a full unselected damaged center forbids the actual direct missing-leg \(d\)-pair by the original 3302 inequality \(XJ>d\) for otherwise actual \(X,J\in F\). For a double-missing vacancy the actual matched-terminal full pair obstruction or the selected double versus opposite full center obstruction of 3302 similarly saves one direct credit. Do not use any selected-double guard at an empty vacancy. These direct-flag credits are separate from idle bases and the occupied singleton rebate. Pins change neither the full column slot (whose actual paying vertex is still a single) nor the fact that actual noncut \(X,J\) cannot be farther apart than \(d\).

The integer checker enumerates the original two rows, true terminal wrap exchange, every occupied and empty subset of the genuine jumps, every allowed missing vacant leg with its complementary damaged endpoints, every exact original nonnegative single multiplicity, every potential full-column subset, and every actual selected vacant shore. It checks only the above necessary local constraints and rebates, then bounds
\[
  \mu(d)-n \le k+b+2i-(R-4)
          -\text{idle exterior bases}
          -\text{occupied strip rebates}
          -\text{vacant direct rebates}.
\]
It never places pins or removes them from \(F\). Every \(h=4\) row at \(R=8\) has zero positive chart values, as do both \(n=25,R=9,h=5\) rows. In the four remaining \(n=26,R=9,h=5\) budgets, the relaxed positive counts for \((b,i)=(2,1),(1,2)\) are respectively \(52,14\) at \(q=0\) and \(24,24\) at \(q=1\), all with upper excess only one. These counts are not realizability claims. The stated broad closure and the remaining necessary \(R=9\) budget follow.

[Immutable proof antecedents](antecedents.tsv). Reproduce the original integer charts with `node verify.js`, then compare [replay.txt](replay.txt).
