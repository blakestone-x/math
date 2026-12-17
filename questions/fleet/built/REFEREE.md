# Referee report: machines, structures and systems

Thirteen candidates. Twelve survive, all with a change of substance; none as drafted; one is
rejected. I ran no web search. The entries that rest on arXiv papers or GitHub files
(BUILT-02, -03, -04, -05, -06, -13, and in part -01, -07, -08) were checked against the
files themselves. The entries that rest on news and Wikipedia pages (BUILT-09, -10, -11,
-12) could not be checked at all: they carry the writer's `(seen: search)` tags, and my
doubts are in `referee.jsonl` for the auditor. Sixty test cases are in `cases.jsonl`. None
has the key `NO`, because no surviving entry has a no side that can be shown.

| Entry | Verdict | Reason | Answer risk |
|---|---|---|---|
| BUILT-01 total gate count of the AES S-box | revise | — | medium |
| BUILT-02 LUT-6 count of the EPFL Sine circuit | revise | — | low |
| BUILT-03 learned macro placer ahead of annealing | revise | — | low |
| BUILT-04 unbounded proof of a Linux-capable RISC-V core | revise | — | low |
| BUILT-05 decoding the distance-7 data below 0.140% | revise | — | high |
| BUILT-06 logical qubit at one error per million cycles | revise | — | medium |
| BUILT-07 one hundred household tasks in BEHAVIOR-1K | reject | unsourced | — |
| BUILT-08 driverless vehicles and fatal crashes | revise | — | medium |
| BUILT-09 cryogenic propellant moved between spacecraft | revise | — | medium |
| BUILT-10 orbital launch with every stage reused | revise | — | medium |
| BUILT-11 ground thump at or below 75 PLdB | revise | — | high |
| BUILT-12 human-powered marathon in one hour | revise | — | medium |
| BUILT-13 fibre loss at or below 0.01 dB/km | revise | — | medium |

## Rejection

**BUILT-07.** The record to beat was not seen by anyone in this run. Partial credit is "any
score above the top private-test score on the official final leaderboard of the 2026
challenge". That leaderboard is on a host I could not open; the best figure seen is a
ninth place, 0.446 on public instances (arXiv:2611.14432). A bar without a number cannot be
checked. The checker is also in doubt: the repository's challenge pages say the organisers
scored "the top few submissions" on hidden instances once, before the November 2026
announcement, and name no service after that. To repair: read the top hidden-test score,
then either confirm a standing hidden evaluation (checker `S`) or pin the public instances
and the evaluator release `v3.9.3-post1`.

## Changes of substance

**BUILT-01.** Another field has an entry on the number of AND gates alone. This one now
says "smallest total number of gates, counting every AND, XOR and XNOR gate alike", in the
title, the Question and Counts. A circuit with inverters or constants gets no credit, and
neither does a lower bound short of the best circuit. Only the NIST README could be opened;
the number 113 rests on search summaries.

**BUILT-02.** The benchmark file is pinned by path, date and SHA-256 hash (I downloaded
`arithmetic/sin.blif` today). A public BLIF file that passes equivalence checking counts
even if the maintainers have not listed it: they update their table once a year. A count
announced without the network gets no credit. All three sources opened and confirmed.

**BUILT-03.** The bar was "the best placements held in the repository on the date of the
claim", which moves. It is now twelve fixed numbers: the routed wirelength of the annealing
and human placements in Table III of arXiv:2302.11014 version 3, which I checked against the
repository's results page. The learned placer is defined, and the flow is pinned to Genus
21.1 and Innovus 21.1.

**BUILT-04.** The writer's test, "the same stream of interactions with memory" as Sail, came
from a proof for a core with no caches and no translation buffers (arXiv:2502.04738). A core
with virtual memory walks page tables and refills caches, so its bus traffic is not Sail's.
The test is now the same effect of every instruction on registers, control registers and
memory, with those units inside the proof and assumptions only on outside signals. This
wording is mine and a specialist should look at it. "Posed by" was corrected: the source
says the Arm proofs were bounded; its "weaker guarantees" remark is about another matter.

**BUILT-05.** The split is now by shot number in each data file, the score is a point value
from the supplement's fit, and fitting may use any data in the record except the scored
shots. The checker now admits its limit: the data have been public since 2024, so nothing
stops tuning against the scored halves. The Zenodo record itself could not be opened.

**BUILT-06.** A yes or a partial now needs raw data from which a second group has recomputed
the figure, as in the standard's own example of a replication rule. Partial has a number
(below 1.43 × 10^-3 and below every earlier result under the same rules). A cycle is one
round of syndrome extraction. Known gained a 2026 toric-code result that I opened
(arXiv:2606.04079) and lost a sentence whose source I could not open.

**BUILT-08.** Counts and mileage run to a stated cut-off date, and the human benchmark must
come from a method published before that date, so the benchmark cannot be picked after the
result. The interval is two-sided. A result against one system leaves the question open.

**BUILT-09.** The wording no longer leans on one programme: any two separately launched
spacecraft, any independent body with the telemetry, any stated mass. Liquids other than
oxygen, methane and hydrogen get no credit. No source could be opened.

**BUILT-10.** Each stage must have flown before "in the same position in the stack"; the
earlier flight need not have reached orbit, but a hop by one stage alone does not count.
Partial is any flight that meets the yes conditions except that the first stage is new or no
orbit is completed. No source could be opened.

**BUILT-11.** The candidate asked whether the X-59 meets its own design target: one
programme's scheduled milestone. The entry now asks whether any crewed aircraft in steady
level flight at Mach 1.4 or faster has a measured under-track mean at or below 75 PLdB. The
price: a result above 75 PLdB for the X-59 no longer settles anything. Dives, slower flight
and uncrewed vehicles are excluded so that a weak boom cannot count. No source could be
opened, and results may already be public.

**BUILT-12.** The candidate's Partial, a flight "at a higher average speed than any such
flight before it", had no number and no record behind it; it is gone. The yes condition is
the Society's ratification alone. I removed the list of forbidden power sources because
nobody read the rules in this run. The rules are pinned by date, and the entry is to be
withdrawn if the competition has closed. No source could be opened.

**BUILT-13.** Partial asked for cutbacks and reflectometry "agreeing within their stated
confidence levels". It now asks for the mean of at least four cutbacks with the
reflectometry value inside their 95% confidence band, as in the record measurement
(arXiv:2503.21467), and the end point must be measured the same way. A review of July 2026
(arXiv:2607.06877) still names 0.091 dB/km as the latest record.

## Labels

- **Kind of BUILT-08 and BUILT-11.** Both are `exists`. BUILT-08 ranges over all driving
  systems and a no cannot be shown. BUILT-11, once any aircraft counts, is the same.
  `effect` needs one stated system and a test registered in advance; `value` needs a
  tolerance, not a threshold. Neither fits.
- **Checker `P` with a commercial tool.** BUILT-03 needs Cadence Genus 21.1 and Innovus
  21.1; BUILT-04 will probably need a commercial formal tool, as the nearest result did. The
  Checker paragraphs and the cost tags now say so. The label stays `P`, with that limit.
- **Programme milestones.** BUILT-09, -10 and -11 are worded so that any operator's result
  counts. Their "Why it matters" paragraphs now say what is hard. Those sentences, and the
  one in BUILT-12, are general knowledge and not from a source opened in this run.

## For the auditor, highest risk first

1. BUILT-11: acoustic validation was due to end in 2026; measured values may be public.
2. BUILT-05: no search for newer decoders on this dataset has run.
3. BUILT-10 and BUILT-09: scheduled events around the turn of the year.
4. BUILT-13: a manufacturer's claim near 0.05 dB/km (my memory only; length and method
   unknown).
5. BUILT-01: a circuit below 113 gates may exist in a 2019 paper (my memory only).
6. BUILT-12: the competition may be closed, and its rules were never read.
7. BUILT-06, BUILT-08: a newer record, or a published interval for fatal crashes.
