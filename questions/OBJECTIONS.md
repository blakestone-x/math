# Objections from the blind readers

The precision test scores whether a reader reaches the verdict the entry's own text gives.
An entry can pass that test and still leave a reader uneasy: the text decided every case,
but only because the reader settled something the text did not say outright.

This page keeps those objections. They are not failures of the test — every entry listed
here passed it — and they are not disagreements about what a result earns. They are the
places where a careful reader had to do work the wording should have done, and they are
the first thing to fix in a second batch. Each is in the reader's own terms, shortened.

Readers see only the Question, Counts as an answer and Checker paragraphs, and the test
cases. They do not see the key, each other, or anything else in this folder.

## Where a threshold is inclusive on one side and strict on the other

- **MIND-13.** The yes clause is inclusive ("0.43 or more") and the partial clause is
  strict ("above 0.38"), so a score of exactly 0.38 earns nothing at all. If partial
  credit was meant to start at 0.38, the clause needs "0.38 or more".
- **LAW-10.** The partial floor of "39 or more" denies all credit to a verified plan with
  38 districts, even though such a plan would beat every plan whose file is published —
  which cuts against this standard's own rule that a new record earns partial credit. The
  floor was set one above the top of a range that the entry itself describes as read off
  a figure, with no plan file and no stated population-deviation parameter. The reader
  followed the text and gave that case nothing, and flagged the clause to revisit.

- **SOCIETY-09.** The repaired wording puts a floor under everything: a share correct
  above the larger of the share that replicated and the share that did not. The third
  reader worked all five cases out and then pointed at what the floor does. A method
  right on 80% of 125 claims clears the entry's headline threshold of 78% and still earns
  nothing, because 83.2% of those claims failed to replicate. And a method exactly on the
  floor drops out of the partial band, while one a single claim above it stays in. Both
  follow from the text, and both are the kind of outcome an author may not have priced
  in. The floor is right — beating the base rate is the whole point of the question — but
  the entry should say that the floor outranks the 78%, rather than leaving a reader to
  find it out.

## Where a condition sits in the wrong paragraph

- **CODE-11.** The requirement of p < 0.01, and its waiver "for pure systems speedups",
  sit in the Checker paragraph, and "pure systems speedup" is never defined. Whether a
  rewrite accepted with three runs and no significance test qualifies turns entirely on
  reading that waiver.
- **EARTH-07.** The condition that no streamflow observation of a held-out basin may
  enter training, tuning or model input sits among what the entry "either needs" rather
  than among the conditions that earn nothing, so a model that scored 0.80 while feeding
  the target basin's own streamflow would fall outside the yes, the partial rung and the
  stated exclusion alike. This entry drew no disagreement, so it was not among the seven
  that were repaired, and it still wants the same one-sentence fix.

## Where a term of art is not pinned

- **CODE-02.** "A complete public proof that is not merged" does not say whether proof
  scripts "available on request", with no code released, are public. Both readers read
  them as not public, and both said the clause is on the edge.
- **CODE-05.** The text never says in one place that the count N includes only outputs
  meeting every listed criterion. The stricter reading has to be assembled from two
  sentences; both readings happen to agree here, and would diverge at a different split.
- **EARTH-10.** Whether one spring of a two-spring run satisfies "the same in at least one
  spring". Not closed by the repair, which reaches shortfalls and not this.
- **EARTH-01.** The partial clause says "whatever the simulation tests show", which does
  not say whether a model whose simulation tests were never run still qualifies. Also not
  closed: the sentence that would have said so did not fit inside the word limit, and
  cutting into the yes conditions to make room would have been the worse trade.

## Found by the third reader, after the repair

The seven repaired earth entries were read again and every one of the nineteen shortfall
cases landed where its author intended, so the repair did its job. The same reader then
named two places where it did not reach far enough, and one of style.

- **EARTH-03.** The partial rung, "the same agreement between two laboratories using one
  route", can be read as both laboratories using the same route, or as only one of the
  two required routes being present between them. A case with one heat-pulse laboratory
  and one resistivity laboratory disqualified for using the ideal Lorenz number turns on
  which reading is taken: the first gives nothing, the second gives partial credit. The
  reader suggests "two laboratories agreeing within 20 W/m/K by the same route".
- **EARTH-13.** The partial rung, "the same within one season or at one site", does not
  say whether the requirement of four or more site-seasons carries over when a result is
  narrowed that way. A three-site-season result inside a single season would not be
  decided by the text as it stands.
- **EARTH-06, EARTH-08 and EARTH-13** close with "Anything that meets neither of these
  earns nothing", where three sentences precede "these". It decided every case, but the
  wording used in the other four — "Anything short of the partial rung earns nothing" —
  is tighter, and that is how all seven should read.

## Where the negative side is unreachable, so near-misses have no slot

Several entries pair an explicit "No: cannot be shown" with clauses saying what "earns
nothing". A result that engages the bar and falls short of it then belongs to neither.
Both readers of the earth field said so independently, and every one of their nineteen
disagreements with the referee was this: the key said NOTHING, they said NO. Both labels
grant no credit, so they never disagreed about what a result earns. The scoring rule was
changed to say so (standard v1.2, which records that the change came after the results),
and the seven affected entries were repaired and read again.

Two readers of the code field reported the same shape without it producing a single
disagreement: every entry there defines "No" as a demonstration of impossibility, so a
result that merely fails a threshold is a wrong-kind-of-object NOTHING, and both readers
reasoned their way to that independently.

- **CODE-01.** "A bug report, not an answer" sits inside the "No:" clause, leaving the
  choice between the two no-credit labels to that phrase alone.
- **EARTH-03.** "There is no 'no' side" leaves two valid laboratories disagreeing by
  25 W/m/K, and a pairing whose electrical value used the ideal Lorenz number, with no
  slot. Repaired.
- **EARTH-11.** The partial clause covers only "the same result not yet reproduced", so a
  reproduced result that fails a stated condition falls outside yes, partial and the
  stated exclusion alike. Repaired.

## Where partial credit's conditions are not stated to be independent

- **CODE-03 and CODE-01.** A case that omits the challenge file's status line is fine for
  partial credit but not for a full answer. That is what the text implies, but the entries
  never say outright that the partial rung is status-independent.
- **EARTH-04.** The route through ejecta names a confirming second laboratory and the
  route through dating names none, while the Checker describes a laboratory re-dating
  splits, so whether one section's paired measurements are already a full answer is open.
