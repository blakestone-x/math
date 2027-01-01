# Six inequalities for greedy permutation rows 32 through 37

1 January 2027 · Blake Stone math repository · AI-assisted research with Codex

**Finite result.** All six inequalities below hold for $32\le m\le37$, in both permitted orientations. One child of row 37 has $221{,}557{,}306{,}785$ distinct patterns including the empty one. Thus row 38 has **at least** that many, which proves the [doubling inequality](https://lefttosolve.com/p/oeis-a371823.R2.H2) at $m=37$ with at least $1{,}573{,}255{,}987$ to spare. These are computer-assisted results. The six universal assertions and the full [A371823 problem](https://lefttosolve.com/p/oeis-a371823) remain open in this note.

The input words in [rows.json](rows.json) are the previously determined greedy rows of [A371822](https://oeis.org/A371822). They are justified in the comparisons for [32](../row-32-global/README.md), [33](../row-33-final-shadow/README.md), [34](../row-34-global/README.md), [35](../row-35-global/README.md), [36](../row-36-global/README.md) and [37](../row-37-global/README.md). The present certificate checks the six statements on these words. The individual comparisons give their optimality.

## Translation of the six statements

Let $P(w)$ be the set of patterns of subsequences of $w$, including the empty pattern, and $C(w)=|P(w)|$. Ranks in increasing value order are a representative of each pattern since all letters are distinct. Any encoding with the equivalence property in the problem induces a bijection on the classes in use. This preserves all the intersections, differences, products with cut indices and cardinalities below.

Put $w=\operatorname{row}(m)$. Rotate it to end in $m$ and remove that letter. This gives $x$ in the forward case. Reverse $x$ for the other case. The two words exhaust the rotation hypotheses because there is only one maximum. Write $x=zr$ with $z$ one letter. Use juxtaposition for concatenation. Abbreviate

$$d=C(w),\quad a=C(x),\quad b=C(r),\quad h=C(mx),\quad e=C(xm),\quad s=C(zmr).$$

Here $s$ always uses $m$ **after** the first letter. Reversing the whole word preserves $C$.

**[A · intersection](https://lefttosolve.com/p/oeis-a371823.R2.H3.R1.H1).** Let $J$ count distinct patterns of $x$ with the first letter selected. Their union with $P(r)$ is $P(x)$, so the intersection in the step has size $b+J-a$. The tested inequality is $s+b+J-a\le d$.

**[B · ranks](https://lefttosolve.com/p/oeis-a371823.R2.H3.R1.H1.R1.H1).** Let $T$ be the subsequences $u$ of $r$ for which the pattern of $mu$ occurs in $r$. Set

$$R=\#\{\operatorname{pat}(zu):u\in T\}.$$

The target is $R\le 2(2a-h)$. Indeed $2a-h$ counts patterns of $x$ beginning with their maximum, by including or omitting the new first letter in $mx$. The tail of every such occurrence in $x$ lies entirely in $r$. Thus the same intersection is obtained if the inserted-maximum side uses tails from $r$. Also $2b-C(mr)$ counts the **unprefixed** pattern classes represented in $T$.

**[C · three densities](https://lefttosolve.com/p/oeis-a371823.R2.H3.R1.H1.R1.H2).** This is $2s+4a\le d+3h$.

**[D · a rotation witness](https://lefttosolve.com/p/oeis-a371823.R2.H3.R1.H2).** Let $v$ be a rotation of $w$ or its reversal. The number of distinct patterns of $v$ beginning with their maximum is at most

$$A(v)=\sum_i 2^{\#\{j>i:v_j<v_i\}}.$$

This counts all occurrences, by the unique position of their maximum. We prove the stronger strict inequality $2e+d+A(v)<2C(v)+2a$. Use the smaller of $A(v)$ and $A(v^{\mathrm{rev}})$, taking $v=w$ except for row 35, when $v$ is the rotation dropping 19 leading letters to the end.

**[E · first two positions](https://lefttosolve.com/p/oeis-a371823.R2.H3.R2.H1).** In this step the count is of actual subwords of $x$, before identifying their patterns. Each subword has a unique position set. Its largest selected letter $x_i$ may have no predecessor or one smaller predecessor. Hence the exact number is

$$N=\sum_i (1+\#\{j<i:x_j<x_i\})\,2^{\#\{j>i:x_j<x_i\}}.$$

The inequality is $2s+N+e\le 2d+2a$.

**[F · a cut witness](https://lefttosolve.com/p/oeis-a371823.R2.H3.R2.H2).** If $w=AB$, let $w'=A(m+1)B$. The inequality simplifies exactly to $2d+e<C(w')+2a$. To see this, use $X,Y,Z,W,U$ as defined in the step. $Y$ is the parent pattern set and $X$ is the pattern set after deleting $m$. $Z$ is the child pattern set after deleting $m$.

A pattern of $w'$ using the inserted maximum is specified by the pattern remaining on removal of its maximum and the position of the insertion. The cases where the remaining pattern is outside $X$ are counted exactly by $W$. They cannot belong to $Y$, because deleting the maximum of any nonempty parent occurrence leaves a subword avoiding $m$. They cannot belong to $Z$ for the same reason. Of the other inserted patterns, exactly the ones outside $Y\cup Z$ form $U$. This proves

$$C(w')=|Y\cup Z|+|W|+|U|.$$

The identity works at every cut of every permutation. It makes the check independent of the choice of encoding.

## Certificates

For each inequality the next table gives the **smaller margin over the two orientations**, right side minus left side. For D the margin already uses the upper bound on the left side. The gap index $g$ is the number of letters of $w$ preceding the insertion in F. All cuts use the literal greedy word with no preliminary rotation.

| $m$ | A | B | C | D | E | F | $g$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
|32|38,621,341|1,529,686|29,944,842|50,713,339|47,012,670|2,873,846|1|
|33|72,397,795|7,002,953|53,851,324|74,603,823|69,473,456|120,604,197|20|
|34|282,243,930|24,869,404|233,793,323|294,769,098|317,185,951|199,532,652|31|
|35|50,284,903|5,633,815|14,038,036|63,789,407|132,273,454|570,837,754|14|
|36|662,690,076|97,273,682|492,450,360|548,134,850|605,544,001|989,389,659|23|
|37|590,609,222|195,600,648|254,435,782|1,151,749,417|84,022,907|1,961,204,878|34|

For the last cut, insert 38 after 25 and before 4 in the unrotated row 37. Its score including the empty pattern gives

$$221{,}557{,}306{,}785-2\cdot109{,}992{,}025{,}399=1{,}573{,}255{,}987.$$

The row-32 cut illustrates why F and doubling differ. Its score is $6{,}498{,}372{,}846$, below twice the parent by $9{,}120{,}460$, yet it satisfies F in both directions. The actual maximizing child is covered by the separate row-33 comparison.

### Counting distinct ranks in B

For each pattern of a subsequence $u$ of $r$, all embeddings give the same tail pattern. Prefixing the letter $z$ gives one distinct pattern for every possible value of $\#\{y\in u:y<z\}$. A tail qualifies as soon as one embedding has a larger letter available before it. For an embedding starting at position $i$, test that all its letters are below the largest letter in the prefix strictly before $i$. For the empty tail, qualification follows from $r$ being nonempty.

[tails.cpp](tails.cpp) builds the classes by length. A class stores **all** its embeddings as bitmasks. To extend on the right, append every possible later position to every embedding. Separate the children according to the rank of the appended letter among the existing letters. The parent pattern and that rank determine the child pattern, and both are recovered uniquely by deleting the last letter. Retain a class if any embedding passes the larger-letter test. This is safe because deleting a letter from a qualifying pattern always yields a qualifying pattern. Within each retained class count the set of possible ranks of $z$ over **all** embeddings, including those without a larger predecessor. Summing gives $R$.

The second traversal extends on the left, so the inverse operation deletes the first letter. The two traversals agree for every length, on the numbers of classes, prefixed patterns and occurrences. The class totals also agree with $2b-C(mr)$ from the independent score calculation. For row 37 the forward calculation has $409{,}015{,}514$ tail classes with $570{,}470{,}360$ prefixed patterns. In reverse the counts are $386{,}228{,}357$ and $580{,}297{,}134$.

Bounding the number of additional ranks by the excess across **all** tails gives a much weaker estimate. For example, the forward row-37 bound $2b-C(mr)+J-b$ exceeds the target by $1{,}166{,}332{,}777$. Restricting to the qualifying classes is essential for this approach.

### Density and the forced first letter

In [counts.tsv](counts.tsv), `score` denotes the number of pattern classes lost when the largest value is erased. Thus $C$ is one plus the sum of the contributions on the restrictions to the first $1,\ldots,n$ values. The `fixed` mode counts distinct patterns represented using the maximum, even if they also have an occurrence omitting it. To count $J$, standardize $x$, invert the permutation and complement its values. This maps the original first letter to the largest value. The transformation acts bijectively on patterns at every length, so `fixed` gives exactly $J$.

[count.cpp](count.cpp) uses the [least-occurrence calculation](../row-34-global/README.md). Represent a subword by its mask of values and choose the smallest mask for each pattern. With `score` all masks omitting the maximum come first. With `fixed` compare only masks containing the maximum. In either mode count the unmarked masks containing the maximum.

For completeness, two equal patterns have a unique matching preserving position and value order. At the largest differing value the larger mask contains a donor $z$ sent to $j<z$. Higher selected values are fixed. A matched pair sweeps the closed interval between its endpoints on each coordinate axis. An extra common fixed letter can be inserted outside the union of these intervals. A selected donor inside that union has to be matched and cannot be fixed. Starting with $z\mapsto j$, enumerate further selected donors inside the growing union, matching each subject to both orders. At each stage mark all masks containing the matched donors and avoiding the other swept letters. Every marked mask has a smaller matching mask. Conversely, following a true matching until no selected donor in the union remains unexamined marks every nonminimal mask. Additional matches outside the union can be replaced by fixed letters. In `fixed` the largest differing value must be below the maximum. The always-selected maximum is then required to be outside the swept union.

The bitmap may be split by fixing the top few bits below the maximum. A required donor swept into the union must be matched next. A forbidden one cannot be selected. A required value above the largest differing value must stay fixed. This partitions the masks and leaves the count unchanged.

## Reproducing the checks

Use Python 3.10 or later with assertions enabled. The compiled modes use C++20. Set `CXX` to your compiler name if `c++` is unavailable.

```sh
python verify.py tables
python verify.py test
python verify.py ranks
python verify.py scores
```

[verify.py](verify.py) checks all 473 contribution records and 12 rank records for use and consistency in tables mode. The test mode compares the two score modes, sliced and unsliced, to direct pattern sets in 2,196 cases. It also compares both rank traversals to direct sets on 66 short words. Ranks mode recomputes every rank count in both orders. Scores mode recomputes every contribution from the literal words. Use `all` to combine the full checks.

The scores replay is the long part, requiring hours of CPU time. The default bitmap is at most 1 GiB, with some overhead. Use `--log-memory -1` to halve the largest bitmap, or `--length 25` for a shorter run restricted to contributions on at most 25 letters. The latter is only a partial replay. The rank code is intended for the listed greedy words. It aborts on an embedding class larger than $2^{22}$ to bound the space for any one class.

## Why the greedy hypothesis matters for B

There is no such rank bound for arbitrary permutations, even at the requested lengths. For $m=33$ take $z=16$ and let $r$ begin with 32 followed by the increasing list of $1,\ldots,31$ omitting 16. The relevant word is $x=zr$. The qualifying tails are precisely the increasing patterns of lengths 0 to 30, because an initial selected maximum must leave only increasing letters after it. All 31 lengths occur after 32. The first-maximum patterns in $x$ give exactly those same 31 tails. Thus the right side of B is 62. But the increasing run can supply any $i$ letters below 16 and any $j$ letters above 16 for $0\le i,j\le15$. The resulting prefixed patterns recover $i$ from the rank of 16 and $i+j$ from the length. This gives $16^2=256$ distinct patterns. The singleton tail consisting of 32 adds no new pattern.

This counterexample concerns only the extension to arbitrary words. A proof of B for all greedy rows would need to use more structure than the rotation description alone.
