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
- For major new external releases, map their exact claims and methods onto our existing math/science portfolio as inputs to new results. Check only the prerequisites needed for a genuinely distinct follow-on. Treat claimed proofs as provisional; no stand-alone reproduction lane. Do not infer influence or attribution from timing alone.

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

## 7. Novelty-only frontier challenge track

Owner direction: no stand-alone reproduction of already published mathematical results, even those obtained by newer models. The purpose is new mathematics, not demonstrating that another model could be reproduced. Prior theorems are research inputs, dependencies and tools, never output quotas.

- Reserve difficult, high-significance frontier opportunities where a precise open gap or novel strengthening is identified before proof work. Ask: what would the result enable that the existing theorem does not?
- After a new external release, extract only the relevant precise claims, mechanisms and dependencies. Assign at least one genuinely distinct consequence, generalization, counterexample to an untested extension, or new bridge. Source verification is justified only to the extent needed to safely use it for our new result.
- Give workers different mathematical methods and complementary tasks. Start one worker from the precise *new* target without another worker's proof. Blind independent reconstruction and adversarial checks are for validating our own new candidates, not consuming capacity on old solutions.
- Explicitly identify the novelty delta against the existing source at target selection, before expensive proof work, and again before publication. Stop if the same result already exists; preserve the prior citation and pivot.
- Rank novelty and significance ahead of ease, raw output, or superficial variants. Track meaningful new results, rigorously rejected new hypotheses, genuine transfers and reproducible evidence. Do not inflate results by counting reproduction, routine restatement or rediscovery.

The initial local affine-clock pilot was an internal workflow check only, not a new discovery; do not repeat it as a research lane. The next priority is to convert external methods into genuinely new mathematics.

## 8. Pre-proof source-sibling and author-supplement gate (2027-01-01 refinement)

Two observed near-duplicates clarify what to inspect **before** starting expensive proof search. The Kaygorodov–Khudoyberdiyev–Yusupov binary strict-magma question had no exact indexed match in the current title/ID search, but the live algebra category had a priority-corrected manuscript and the authors' linked MBMath issues #1 and #3 already contained the relevant December 24 solutions (including Conjectures 3 and 10). A separate Radon-partition size-law candidate was superseded by Barysheva's own same-day companion arXiv:2612.35212v1, Theorem 2.11 and the proof in Section 8, despite the primary problem paper leaving the question visible. Both candidates were stopped; neither is a discovery or publication count.

**Refinement:** before allocating substantial proof time, inspect the primary paper's later versions, its authors' neighboring papers within the date window (search author plus equivalent mathematical terms rather than only title), any linked supplement, public code/results repository and issues, and the actual current canonical category tree including historical corrections. Do not rely on code-search indexing or a problem database alone. Record whether each gate was complete, unavailable, or negative; an unavailable supplement is not a negative result. If a clear equivalent answer exists, stop and choose a distinct extension. Repeat before publishing. This is an observed duplicate-avoidance refinement, not an experimentally established productivity gain. Cold checking our own novel claims remains obligatory.

## 9. Full-manuscript citation and live proof-registry gate (2027-01-01)

A December 3 primary result by Zixuan He, [WRS-P002626-v1](https://worldresearchstate.com/research/papers/WRS-P002626/v/1/), resolves the universal retained-width question in orthogonal-quotient polarization. A January 1 candidate independently reached the same width and substantially the same proof. The current canonical same-source paper's **full TeX bibliography**, not its README, revealed this prior. The registry listing alone did not establish the scope; the direct primary manuscript was then read through the live website. No duplicate research was released or counted. The distinct follow-on question concerns loss of lower Lipschitz stability for the full orthogonal group under arbitrary fixed lower-width probe laws, rather than the known special-orthogonal noninjectivity obstruction.

Before expensive proof search and again before publication, inspect full relevant canonical manuscripts (including citations, priority corrections and footnotes), current external proof registries by source name, equivalent terminology and exact claimed conclusion, and the primary proof where available. If a registry page is not available through search, use an authorized read-only live browser when practical; otherwise mark the scope inaccessible and conservatively hold any potentially overlapping claim. A related README, empty search response or a source statement labeled open is not enough. Stop reproductions immediately on a matching primary result; test the exact remaining novelty delta, not a cosmetic proof change. Record whether the gate succeeded, what time it ran and what it saved or failed to save. This is an observed process failure caught before release, not evidence of an improved discovery rate yet.

### Operational gate clarification — January 1, 2027, 15:10 UTC

Before expensive proof search, retrieve the unversioned primary arXiv abstract or publisher record and its version history, then pin and read the newest relevant full text. A versioned HTML search hit can be stale even if it is the first relevant result. On January 1, the v3-only Sarkar marginal-invariance issue was already corrected explicitly in v4; the candidate was stopped rather than published as a correction.

A transport error, oversized response or truncated recursive repository tree is a failed gate, not an absence result. Fetch the exact nonrecursive Git tree for each relevant category, inspect the complete returned child list, and descend relevant directories at their immutable SHAs; split large categories into smaller trees. Compare actual filenames and full relevant manuscripts even when text indexing misses them. The complete Probability directory's 1,546 child entries revealed the existing December 28 Sarkar domain-and-curvature theorem after the recursive call failed and index searches missed it. Its entire mathematical scope was retired as a duplicate. No standalone reproduction or claimed productivity lift. This complements the 90-day, older and registry checks, and must be repeated at release.

### Mandatory direct canonical reservation gate — January 1, 2027, 21:40 UTC

Observed failure mode: the live text index missed actual prior work, and queued candidates began on Bayrami, Zhang and Zuo–Peres scopes already present in the repository; direct canonical checks caught them before release. A fourth candidate, Burnette's sparse factorial allocation phase, reached a complete proof before the **actual** Probability category list exposed an existing canonical theorem. The exact primary manuscript comparison stopped the overlapping macroscopic claim; only a genuinely distinct critical-window and microscopic law may proceed. No reproduction counted.

**Required reservation receipt before substantial proof work:** immutable current main, complete directly retrieved `KELVIN-RESEARCH-INDEX.md` (scan exact arXiv/DOI/registry ID, all author spellings, equivalent mathematical terms and scope), exact relevant nonrecursive category and historical archive trees, recent changed paths, and full text of potentially related manuscripts. Source-sibling latest version, rolling 90-day and older literature/registries remain separate mandatory gates. Check concurrent lane reservations; if a candidate overlaps, send the concrete mechanism to its owner rather than opening another proof lane. If a direct gate is unavailable or truncated, defer the candidate or use a distinctly unrelated target; do not treat failure as absence. Recheck before publication. This is now an admission rule, not a suggestion, with no unsupported measured speedup claim.




### Demonstrated live-category priority catches — January 1, 2027, 22:40 UTC

The mandatory direct source-reservation gate remains required. In this cycle, the actual Geometry category exposed a stronger Pafis–Tziotziou polynomial increment already on canonical main despite missing index text; Komendarczyk exact nested theorem, Brown nonabelian classification, and Burnette finite-size companion were located and corresponding overlapping starts stopped. Li's 2000 primary paper also already gave the prime reduced Fibonacci classification. A new nonoverlapping extension must be formulated against the full existing theorem, not merely the source question title. Record each stop and redirect; no reproduction output and no fabricated measured speedup.

### 23:46 UTC operational refinement

Index or source-ID absence alone is insufficient: an exact full category tree revealed a live result omitted from the Kelvin index. Check actual related folders and all archive branches before costly mathematics, use a recent 90-day and historical primary gate, and use foreign proof registries as bounded evidence, not novelty certificates. Ambiguous older overlaps narrow the claimed theorem or stop the assignment. Do not turn standard methods or previously solved examples into separate “results.” Distinguish genuine new theorem scope from source-adjacent applications and attributable inputs.


### January 2, 00:40 UTC — use stronger external work as an input, not a deliverable

For each new AI-assisted or conventional proof, first pin and read the actual theorem and identify a specific remaining mathematical bottleneck. Admit a new claim only with a measurable strengthening, a new regime/error/optimality theorem, an independent counterexample to an explicit open claim, or a demonstrably distinct application with broad consequences. Exact reproductions, renamed equivalent theorems, and reproofs solely to demonstrate model capability do not advance the research catalog. See the Móricz sparse lift in the [pilot log](KELVIN-PIPELINE-PILOT-LOG.md) for a concrete observed source-strengthening rather than a model comparison. The latest canonical full-path example (Nagel), missed by a title/index-only search, reinforces full archive and category admission gates. Record failures and redirects without manufacturing commits. Maintain actual proof/checker distinctions, independent nonauthor cold checks, and source-specific limitations before any release. If any category source or proof registry cannot be reached, resolve via exact smaller trees or hold potentially overlapping claims; never interpret transport failure as absence.


## Operational refinement — January 2, 2027

The numbered index is segmented near the GitHub 1 MiB contents retrieval boundary. Search **all** `KELVIN-RESEARCH-INDEX-ARCHIVE-*.md` files, the active index, coordination and actual live category trees; a filename/source-ID search alone is insufficient. Archives preserve numbered entries verbatim and are verified for exact sequence and no loss before nonforce publication. Do not confuse repeated companion entries with distinct discoveries.

This cycle validated a concrete method improvement: build complementary candidate mechanisms in parallel, then let a fresh cold proof discover the stronger scope before publishing. The degree-two separator candidate was withheld when an independent companion mechanism generalized it to every modular size; the narrower publication was superseded, with exact finite diagnostics retained as tests. This is a verified workflow event, not a causal productivity estimate. Continue to report actual completed audits and stop evidence rather than imply new model capability.
