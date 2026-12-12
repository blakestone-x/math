# Row 34: three more strict endpoint seam exclusions

Start with the previously frozen row-34 circular census and the
two earlier strict endpoint exclusions. This is a separate purely
structural refinement, not a full score computation. It excludes
three new **linear** addresses: **cut 12 / slot 1**, **cut 13 /
slot 32**, and **cut 26 / slot 33**. Together the two certificates
exclude five of 1,122 linear candidates. They do not exclude any
entire circle, identify the maximizing circle, or compute a row-34
winner.

## The other two-max endpoint orders

For old cut 12 the old word is $(33,Q)$, and for old cut 13 it
is $(Q,33)$, where $Q$ is the exact row-32 greedy winning word.
Its known distinct nonempty linear-pattern score is
$C(Q)=3{,}253{,}746{,}652$. Inserting the old maximum 33 at an
endpoint can create at most $C(Q)+1$ novel patterns: any pattern
using it is uniquely determined by the standardized pattern
remaining after deleting it, including the empty pattern. Thus
the old scores at these two cuts are at most $2C(Q)+1$.

Now place 34 next to 33 so that the two labels occupy the first
two or the last two positions. Every novel child pattern must
use both labels. It must use 34 by novelty; if it did not use
33, one could replace 34 by 33 without changing its
standardization, since their values and their positions are
adjacent. A pattern selecting both reduces, upon deleting both,
to a pattern of $Q$ or the empty pattern. This is an injection
on standardized patterns: the two largest entries were a
fixed ordered block at a fixed endpoint, so the reduction
uniquely determines the original pattern. This gives a uniform
upper bound
$3C(Q)+2=9{,}761{,}239{,}958$,
strictly below the preceding certified feasible score
$9{,}991{,}928{,}073$ by at least **230,688,115**.

This directly excludes the new forms $(33,34,Q)$ and
$(Q,34,33)$, addresses (12,1) and (13,32). It also strengthens
the two earlier numeric bounds for $(34,33,Q)$ and $(Q,33,34)$,
without altering the earlier certificate.

## A different endpoint dominance at cut 26

For a linearly ordered old word $P$, let $F_s$ and $F_e$ be the
families of continuation patterns, including the empty one,
after taking the maximum off an already realized pattern with
its maximum first or last respectively. For maximum-first
patterns, $F_s$ is the union of pattern sets of the suffix
subwords containing only labels smaller than each pivot:
the pivot is the first entry of the pattern. For maximum-last,
$F_e$ is the corresponding union of smaller-label prefix
subwords. The number of new patterns on prepending or
appending the new maximum is respectively
$C(P)+1-|F_s|$ or $C(P)+1-|F_e|$:
the full candidate set at either endpoint is in bijection
with old patterns and the empty pattern by deleting the
new maximum. The respective $F$ is precisely its intersection
with patterns already present in $P$.

At cut 26 the old word ends in 32. Let $R$ be its prefix at
that pivot with values below 32; it is the old word with labels
32 and 33 removed, of length 31. Every maximum-first source
suffix is a literal subword of $R$ except the one using pivot
33. That remaining source is

    12 25 4 17 30 9 22 14 1 27 6 19 32

and the following explicit subword of $R$ has the same
standardization:

    11 24 8 21 26 10 23 15 7 25 9 22 27

Consequently $F_s$ is contained in the pattern set of $R$,
which is contained in $F_e$ by using final pivot 32.
Containment is strict: the longest first-source subword has
length 24, whereas $R$ itself has length 31. Thus prepending
strictly wins over appending. This excludes slot 33 at cut
26 in favor of slot 0 at the same cut, without a numerical
comparison between different circles or any profile scoring.

## Replay

    python3 -B replay.py

The replay checks the exact row-32 score premise, the earlier
feasible row-34 bound, all endpoint words, the single literal
embedding witness and the strict length gap. Use --lowk and
--row32 for alternative locations of the antecedent directories.
