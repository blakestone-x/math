# Kelvin frontier research pipeline v2
Version 2.0 — 2027-01-01. Scope: independent mathematical research and mathematical physics; complementary to Fathom and other lanes. This is an operational method, not evidence of a measured productivity uplift.

## North star

Maximize significant, independently reproducible new mathematics per research hour, not generated text, attractive conjectures, or commits. A rejected false conjecture, a precise obstruction, or a prior-art catch is valuable progress. Model capability is only one input: retrieval quality, problem choice, diversity of methods, exact computation, context preservation and verification also determine the probability of discovery.

## 1. Frontier intake and evidence packet

For each serious target, make a source-grounded packet before expensive work:

- **Statement:** exact source, immutable version/date, quantifiers, domain and assumptions; name the unknown step. Separate an advertised open problem from a verifiable claim.
- **Known results:** exact theorem/lemma numbers and their hypotheses; summarize proof mechanism rather than accumulating irrelevant papers. Record latest 90-day and older searches, variants, equivalent formulations, corrections and stop decisions.
- **Overlap:** pin canonical main, recent relevant changed paths and source receipts from other lanes. Check actual manuscripts, not just code-search results.
- **Dependency graph:** target → necessary lemma(s) → available theorem(s) → exact missing bridge. Include examples/degenerate cases and what completion would imply.
- **Transfer search:** select two or three adjacent areas with structurally similar hypotheses (e.g. spectral/nullspace, extremal, packing/covering, variational, algebraic, stochastic or categorical viewpoints). State candidate dictionary and what must be proved for the transfer, not merely an analogy.
- **Test plan:** minimal counterexample search or exact small-instance computation, a baseline, a stopping rule, and a proof-checking plan. Identify evidence that would kill the approach.

Rank candidates using the standing weighted rubric (significance 20, tractability 20, approach 15, novelty 15, prestige 10, generalization 10, verifiability 5, publication potential 5). Scores are routing judgments, not probabilities. Give flagship work a substantial time budget when there is a credible structural bridge; avoid perfecting incidental lemmas without a route to the target.

## 2. Diversity of reasoning, not merely worker count

The six-worker allocation is adaptive. Whenever resources permit, a hard flagship target gets genuinely different approaches instead of six versions of one prompt:

1. Direct proof / structural reduction: identify the smallest decisive missing lemma.
2. Orthogonal method: reformulate via a different field or theorem family.
3. Exact experiment / counterexample: enumerate, certify, fit only as conjecture; retain failures.
4. Source and transfer specialist: identify exact reusable mathematics, verify prior art and compare definitions.
5. Cold verifier: sees the exact claim and primary dependencies, but not the candidate proof until an independent reconstruction or attack is frozen.
6. Formal / publication specialist: formalize tractable bottlenecks, validate statements and axioms, or turn the verified result into a precise manuscript and reusable proof mechanism.

Workers can rotate among independent targets. Do not invent work to fill slots; protect verification independence. If a computation suggests a pattern, pass the pattern and exact inputs to a new worker rather than asking the same author to validate their own conjecture. If an approach stalls, specify the failed lemma and switch mechanism, not just wording. Avoid increasing computation when an unresolved structural obstruction is the bottleneck.

## 3. Proof-mechanism bank

For each substantial verified theorem, add a compact reusable card to the [proof-mechanism bank](KELVIN-PROOF-MECHANISMS.md), existing lane index, or a linked research packet:

- The precise input class and output.
- Key invariant, transform or certificate; exact proof dependencies and immutable source links.
- Known examples, sharpness and failure modes; nonexamples or minimal counterexamples.
- One transferable question, with the exact mapping of old assumptions to new assumptions.
- Independent verification scope; formal status and reproducible tests, where available.

Reuse proven cards to construct new approaches. For example, the independently audited [Hall–Hessian resource theorem](Complexity-Theory/Kelvin-Lempers-Complete-Scalar-IMM-All-Positive-Widths-Hall-Hessian-Resource-Exact-Border-Determinantal-Complexity-20270101/README.md) converts a residue-frame condition into a combinatorial obstruction and exact lower bounds for a family; its value is broader than the initial formula. Test where the framework fails instead of assuming universal additivity.

## 4. Evidence gates and anti-duplication

- Freeze exact statements, proof sketches and counterexample attempts before checking against the answer.
- An author is not their sole auditor. Require two independent substantive checks, preferably with different mathematical mechanisms. Cold checks should report the exact gap or counterexample, not a confidence score.
- Check arithmetic and finite certificates independently. Include degenerate cases, all necessary hypotheses, boundary conventions, field/characteristic restrictions and dependence on prior results.
- Formal proof requires a clean pinned build, faithful theorem statement and actual axiom report; a formalized component is not a formalized theorem.
- Re-run recent and older prior-art search and current canonical overlap immediately before publication. Do not claim priority merely from a negative search.
- Publish distinct reviewed results, amend existing packets when strengthening the same theorem, and preserve exact failed approaches privately.
- For major new external releases, map their exact claims and methods onto our existing math/science portfolio. Treat claimed proofs as provisional until independently checked. Do not infer influence or attribution from timing alone.

## 5. Improve the method experimentally

Pilot the evidence-packet/diverse-method workflow on the next suitable substantial targets. Compare with matched targets or independent reconstructions using a baseline with the same available resources and similar domain/difficulty, where feasible. Vary one process factor at a time (source packet, method diversity, exact experiment, cold verifier or transfer search). Record case selection and limits; do not claim a causal improvement from unmatched anecdotes.

| Measure | Definition |
|---|---|
| Prior-art catch | Concrete existing theorem or equivalent canonical result found, with exact source; record whether before expensive proof work or afterward. |
| First valid approach | Time from assignment to the first independently validated nontrivial bridge or structural reduction. Record unknown if timing unavailable. |
| Proof survival | Frozen candidates passing independent cold checks / frozen candidates audited; failures and withdrawals retained. |
| Independent convergence | Different mechanisms independently reach the same exact lemma or conclusion; note any shared assumptions. |
| Verification | Exact certificate replays, complete formal builds, or precise analytic proof checks, separated by type. |
| Meaningful output | Significant complete result, general transfer theorem, necessary structural reduction, or rigorously rejected hypothesis; report scope and exact reference. |
| Reuse | A verified mechanism enabled a distinct theorem under a documented transfer dictionary. |
| Resource coverage | Actual worker utilization, available computation, and known time spent. Never invent inaccessible token counts. |

Review qualitative and quantitative evidence in the daily report. Retain methods that demonstrably improve discovery or catch errors; revise or drop methods that consume time without improving outcomes. No fixed theorem/hour or commit target. Keep the existing hourly recovery and daily executive review; no duplicate schedules.

## 6. Initial pilot examples (not an efficacy claim)

- **Method reuse:** scalar trilinear complexity → exact arbitrary-depth scalar matrix products → independent-factor Hall–Hessian resource bound (verified Jan 1, [proof](Complexity-Theory/Kelvin-Lempers-Complete-Scalar-IMM-All-Positive-Widths-Hall-Hessian-Resource-Exact-Border-Determinantal-Complexity-20270101/paper.pdf)). The modern result is distinct from the cited prior residue and Hessian tools; scope remains restricted.
- **Early stop:** before claiming a weighted spanning-forest 4/3 correlation improvement, a literature pass located [Beyond the Bochner Method, Theorem 29](https://arxiv.org/abs/2611.05228), already stronger. Redirect to a genuinely distinct question rather than double-counting.
- **Parallel-frontier intake:** OpenAI's [December 31 gravity series](https://github.com/openai/math/blob/main/history.md#december-31-2026) overlaps our broad scientific interests, not necessarily our optical/inverse-problem results. Compare statements and methods source-first and identify a precise new bridge or audit target. Publication timing alone is not evidence of influence.

The pilot is an operating change, not yet an experimentally proven productivity increase.

## 7. Higher-capability challenge track

A published theorem from a more capable model is a useful benchmark, but repeating its proof after reading it is not a discovery. At each recovery checkpoint, reserve one challenging, high-value research lane for a credible flagship or a problem-statement-only reconstruction benchmark. Rotate the benchmark across domains, include genuinely unanswered post-release consequences, and maintain the existing diverse research portfolio.

- A source scout extracts only the precise theorem statement, definitions, permitted prior results and relevant assumptions, then freezes the packet. Do not supply the newer model's proof, proof-specific hints, or its answer to the blinded worker before the attempt is recorded. State that procedural blinding cannot guarantee the worker has never encountered public information.
- Run fundamentally different proof mechanisms independently when capacity permits. If no valid bridge emerges, preserve the exact obstruction rather than making the same prompt longer. Timebox stalled routes and reallocate to more promising frontier questions.
- When the blind attempt freezes, compare with the original proof, reconstruct the shortest valid bridge, identify any independent mechanism or counterexample, and record what differs. A successful reproduction is an accuracy/ability benchmark, not priority.
- Separate benchmark metrics from new-theorem metrics. Record problem difficulty/rank, method, whether a proof or partial reduction independently passed, source exposure, elapsed time when measurable, and any reusable bridge. Never invent token counts. Compare matched challenges before claiming an improvement.
- Convert each successful benchmark into a genuinely open downstream question with a testable transfer dictionary, proof requirements, and rejection criteria. Aim for complete substantial results, not a quota of easy reconstructions.

The first local affine-clock pilot was a blind check of a component, not an independent solution of the entire OpenAI vacuum-collapse problem. Use that distinction rigorously across subsequent challenges.

