# Review guide for the A369303 trial bounds

**13 December 2026 · Author’s checks**

The principal claims are Theorems 1 and 2 in [proof.tex](proof.tex), plus the example on page 10. The eight trials have not been evaluated. The lower bound concerns genuine clean starts, and the counterexample concerns artificial ones.

1. In a constant-leading-digit run, an interval of consecutive outputs in time, restricted to one interval of values, gives a difference of threshold unions. Check both endpoints and the shift by two selectors. A final digit other than the leading digit cannot create any of the forbidden or required pairs. The exact bias calculation includes the prefix join.
2. At a time maximizing $M_v-\beta v$, values above the next clipped threshold lie in at most $\lceil D_{i+1}/\beta\rceil$ terminal steps. Only the earlier answers in that same time interval, cut off in value at the threshold, use the bias bound. The ceiling fits within the spare $40$ units in the aligned-block error.
3. In (3), each larger aligned block contributes the difference between the new full-block count and the earlier smaller-block counts. A newly matched value can only raise its contribution. The error sum telescopes over successive suffix lengths. In (4) every earlier distance has a nonnegative coefficient. The checker does not need its choices of suffix lengths to be optimal.
4. During a marker level, include the at most 99 untraversed positions between the previous maximum and the level start. The zero-selector lower bound removes these and any earlier active holes. In (5), substitute the actual initial count in the time identity before replacing it by its upper bound. At the final level the only type able to pass the earlier holes is the one missing nonzero type, distinct from $d$.
5. The long markers of the previous proof only supply distant clean starts in the true histories. The short trials compare those histories from (6) by inserting repeated nines and zeros. The current marker and its predecessor must be distinct from every retained hole. Deleting positive trial intervals preserves the cutoff rule because every later fresh interval starts above every cutoff.
6. In (7) the upper endpoint is the clean record itself, hence the subtraction of $S(u-1)$. The first singleton clearing a bare value can use a selector from outside the interval. Two units of selector lag are allowed. The acceleration bound uses a slope greater than one, in contrast to the contraction argument.
7. In the example $u$ and $v$ have the same possible request words. The first singleton 8 sees them in numerical order. Swapping the endings alters the selector two steps later. Check that the largest new offset is 1881 and that each parameter change preserves every smaller contender.

The [README](README.md) gives all replay commands. These arithmetic and implementation checks do not constitute formal verification.
