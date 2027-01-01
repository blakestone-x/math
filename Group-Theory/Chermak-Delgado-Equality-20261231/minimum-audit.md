# Review packet for the noncyclic minimum

**Blake Stone · December 31, 2026 · Research preprint awaiting independent review**

[Paper](minimum.pdf) · [Source](minimum.tex) · [Minimum test](minimum.g) · [Partition test](packets.g) · [Related equality paper](manuscript.pdf)

Theorem 7.1 now extends the prime-power result to all noncyclic nilpotent groups of prescribed order. Theorem 1.1 proposes the least number of **individual** subgroups outside the Chermak–Delgado lattice at each noncyclic prime-power order. It gives a unique isomorphism type at every order. At $p^2$ the minimum is $p+2$. At order eight it is one. At every other order $p^a$ with $a\ge3$ the proposed minimum is $(a-2)(p+1)$. There is no noncyclic group of prime order.

## Priority and overlap

[Burrell, Cocke and McCulloch](https://arxiv.org/abs/2211.14910) study this deficit, including the small cases. [Liu and Qu](https://doi.org/10.15672/hujms.1936953) classify groups up to $p^2+p$ omissions. See also the [earlier three-author preprint](https://arxiv.org/pdf/2307.13946#page=2). That threshold reaches the proposed modular minimum exactly when $a\le p+2$. The order-eight case is counted directly. The value on the modular examples and the exclusions within the known threshold should receive prior credit. The new claim of the present paper is the exclusion of **every** competing isomorphism type for arbitrarily large $a$, in particular $a>p+2$.

[Aivazidis and Müller](https://arxiv.org/abs/1905.10153) minimize the total number of subgroups among noncyclic groups of fixed prime-power order. Subtracting the size of a lattice that varies with the group is a separate step. For example, $C_{16}\times C_2$ and the modular group of order 32 each have 14 subgroups, with respectively one and five maximizers. Their deficits are 13 and nine. [Meng and Lu](https://doi.org/10.1007/s11587-021-00584-2) treat total subgroup counts at mixed nilpotent orders. Theorem 7.1 uses the prime-power total-count theorem together with the prime-power **deficit** minimum. Its mixed-order score depends on both numbers. At $2^{15}5^2$ the two winners have 132 and 128 subgroups respectively, and five and one maximizers. These different total counts lead to the same deficit. The [conjugacy-class problem](https://arxiv.org/abs/2504.14347) uses a different count. The [divisor paper](../Chermak-Delgado-Divisor-Bound-20261231/manuscript.pdf) and the [equality paper](manuscript.pdf) are earlier stages of the same project.

Searches covered the exact deficit, noncyclic minimization, cyclic maximal subgroups, Chermak–Delgado lattices of metacyclic groups, small-deficit classifications and total subgroup minima. No matching unbounded exclusion was found. This is a scoped search. Priority, independent refereeing and the full Lean proof remain open.

## Points for an independent referee

1. **Initial reduction.** In Section 3 two cyclic maximizers can be nested. At two, the dimension of the span of the order-four maximizers modulo the center can be one. The count includes this possibility and handles $|D|=4$ separately at order 16. A count starting at dimension two would need another argument.
2. **Partition in Proposition 4.1.** Fix $X$ of largest *maximizing* cyclic order. It can be smaller than a largest cyclic subgroup. Partition by $\langle X,z\rangle$, before counting the generators of any omitted cyclic subgroup. In a part containing a maximizing generator, check that $B\cap K$ lies in the unique maximal subgroup of $K$ containing $X$. This is why no fraction of that part is lost. The argument never assumes $X$ normal in $K$.
3. **Lifting in equation (3).** Vary only the exponent of $x$ with the exponent of $y$ fixed. Check the initial power in the layer $D_m$ and the error after each further power. The last $e-t$ layers are cyclic. The proof requires linear powers on the first layer only in the stated cases. The raw element count must be divided by $\varphi(p^t)$ after verifying the order is exactly $p^t$.
4. **Binary commutator.** The central indices in equation (1) agree even for factors of unequal order. This excludes the leading $x^2$ term. The leading $y^2$ term gives only half the generic estimate. At $r=2$ the paper allows this loss explicitly and uses three overgroups in the centralizer when $h=3$. Simply applying the full estimate here would leave a gap.
5. **Choice of the first step.** In Lemma 5.1, the extension lies in $C_P(X)$ when $r>0$. If $r=0$ and $X^p$ maximizes, it must be chosen as $C_P(X^p)$ for the argument about the exotic binary action. Count all omissions inside this step before counting cyclic subgroups outside.
6. **The two tight indices.** At order 32 the additional quaternion subgroup $\langle x^2,xy\rangle$ meets $H$ differently from the other two. At order 128 the product with $X$ has index eight over $X$ and a maximizing cyclic factor contains $W$. This forces order 16 and the odd parameter in its square. The calculation in $B/B'$ alone yields a square of order at most four. The action on both $c$ and $b$ is needed to improve that to order at most two.
7. **Nilpotent extension.** Check both factors in $\delta(A\times B)=\delta(A)|\mathcal{CD}(B)|+|L(A)|\delta(B)$. If two Sylow subgroups are noncyclic, the one being replaced by a cyclic group must have order different from eight. With only one noncyclic factor left, the unique deficit minimizer simultaneously minimizes the total count by Aivazidis and Müller. This is enough even at order 16 where the latter minimum has additional ties.

The most useful independent report would identify a first unsupported inference or confirm these seven points with explicit page and equation references. The checks here were conducted within this project. They are not an independent report.

## Reproduction

Tested using GAP 4.14.0 and SmallGrp, with the transitive-group package loaded. From this folder run

~~~sh
set -e
pdflatex -halt-on-error -no-shell-escape minimum.tex
pdflatex -halt-on-error -no-shell-escape minimum.tex
gap -q -A -b -r -T --quitonbreak minimum.g </dev/null > actual-minimum.txt
diff -u minimum.txt actual-minimum.txt
gap -q -A -b -r -T --quitonbreak packets.g </dev/null > actual-packets.txt
diff -u packets.txt actual-packets.txt
gap -q -A -b -r -T --quitonbreak mixed-screen.g </dev/null > actual-mixed.txt
diff -u mixed-screen.txt actual-mixed.txt
gap -q -A -b -r -T --quitonbreak mixed-minimum.g </dev/null > actual-full-mixed.txt
diff -u mixed-minimum.txt actual-full-mixed.txt
cut -d' ' -f1-4,6- actual-mixed.txt | diff -u actual-full-mixed.txt -
python3 tie-search.py > actual-ties.txt
diff -u tie-search.txt actual-ties.txt
~~~

[Minimum output](minimum.txt) covers **59,390 records at 20 orders**. Columns are order, first and last SmallGroups index, predicted deficit, cyclic groups skipped, strict exclusions from the center alone, further strict exclusions from conjugacy classes of elements, further strict exclusions by full subgroup enumeration, ties, and the indices of all ties. The calculation at 256 was split into consecutive ranges of 10,000 indices with a shorter final range. The five count columns add across ranges. For example the first range can be reproduced with

~~~sh
echo 'PartsOnly:=true;; Read("minimum.g");; RangeMin(256,1,10000); QUIT;' | gap -q -A -b -r -T --quitonbreak
~~~

The first screen uses $m^*\ge |P||Z(P)|$. The second uses also the largest cyclic measure, with each element weighted by the reciprocal of the number of generators of its cyclic subgroup. Each screen rejects only once a lower bound strictly exceeds the target. Every possible tie reaches a full measure calculation with subgroup conjugacy classes weighted by their sizes. Equality candidates are checked by their orders, exponents, centers and noncommutativity or by the small exceptional case. The exact isomorphism identification uses Section 2.

[Partition output](packets.txt) lists order, eligible groups, choices of $X$, parts, parts with a maximizing generator, and such parts with $t\ge2$. The eight orders give **53 groups, 287 choices, 2,232 parts, 1,620 parts with a maximizing generator, and 241 of those with $t\ge2$**. Zero rows mean no eligible group. This test works directly with closures and centralizers, independently of the power calculations. It checks the inequality separately on each part at $B=X$, which also tests the bound for every $B$ containing $X$ since such a $B$ removes whole parts. It does not certify that every branch of the case analysis occurs.

[Mixed-order output](mixed-screen.txt) covers every one of the 185 mixed orders from 2 through 255, including 83 with a nonempty class of noncyclic nilpotent groups. All 713 eligible groups were tested. The screen excluded 602 by a strict lower bound from cyclic subgroups. The other 111 received full subgroup counts, and all potential winners were checked against the predicted Sylow structure. Columns are order, eligible groups, least deficit, number of winners, exclusions by the screen and the indices of the winners. The dash marks an empty class. The [second run](mixed-minimum.g) bypassed the screen and measured every subgroup class in all 713 groups. The [full results](mixed-minimum.txt) agree in every row, with the screen column removed.

The [integer sieve](tie-search.py) checks the score formula at every order through one million with two or more eligible primes. It finds [two ties](tie-search.txt), at 614,400 with deficit 223 and 819,200 with deficit 127. In both cases the winning primes are 2 and 5. These statements about large orders are conditional on Theorem 7.1. The sieve does no group enumeration. Its columns give the order, prime factorization as pairs, least score and winning primes.

## Further material for review

The [counting guide](lean/Counting.md) records the earlier two-case reduction. On January 1, 2027 the [unrestricted proof](lean/Verification.md) closed both cases of Question 1. The exact noncyclic minimum is a stronger separate claim. The strict outside count covers arbitrary finite quotients. The new [short note](center-loss.pdf) is a separate mathematical test of a proposed strengthening of the internal count. Its assertion is that the internal count can fail by $r-1$, including for solvable groups. It does not challenge the global divisor bound.

For the note, verify the constraint on projections of a maximizing subgroup and its centralizer into the permutation group of the factors. If one projection acts nontrivially, the other subgroup cannot contain a full coordinate of the base. For an intermediate subproduct both projections must therefore act trivially, and equality of measures forces both projected orders to be $|A|$. This step rules out extra maximizers. Compare the chain and cube constructions of [An, Brennan, Qu and Wilcox](https://arxiv.org/abs/1307.0353) and the direct product argument of Brewster and Wilcox. The point of this example is the difference between internal and ambient deficits at the largest nilpotent maximizer. No claim of priority for the lattice shape is made.

~~~sh
pdflatex -halt-on-error -no-shell-escape center-loss.tex
pdflatex -halt-on-error -no-shell-escape center-loss.tex
gap -q -A -b -r -T --quitonbreak center-loss.g </dev/null > actual-loss.txt
diff -u center-loss.txt actual-loss.txt
gap -q -A -b -r -T --quitonbreak kernel-examples.g </dev/null > actual-kernel.txt
diff -u kernel-examples.txt actual-kernel.txt
~~~

The [loss calculation](center-loss.g) uses permutation groups. The multiplier permutation is inverted to implement the displayed presentation with GAP's right action convention. An initial run without inversion failed the presentation test at $(p,r)=(2,2)$. The script retains the assertion. The [output columns](center-loss.txt) give $p,r,d$, group order, maximum measure and number of maximizers for the metacyclic factor, predicted maximum measure for the full group, number of candidates whose measures were checked, and the number of ambient omissions in $A$. The factor search is exhaustive. The full-group computation checks the listed subgroups and all subgroups of $A$. The exclusion of other maximizing subgroups in $G$ is by proof. The [additional examples](kernel-examples.txt) instead enumerate all subgroup classes and are explained at the end of the proof guide.

## Next structural question

What is the exact minimum at fixed order when every cyclic subgroup has index at least $p^2$? The present proof gives a strict lower bound in this class. It loses information by using only a uniform cap on orders outside the first extension and by discarding possible additional noncyclic omissions. A useful first comparison is between groups with cyclic subgroups of index $p^2$ and those with no such subgroup.
