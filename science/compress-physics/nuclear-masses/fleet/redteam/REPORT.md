# Red-team report: nuclear-mass compression checker (rules v1)

Scope: find every way a submitted scorer could obtain a lower `total_bits` than it
deserves. Checker under test: `checker/check.py`. Reference points: uniform 40,833;
online liquid-drop 31,527; honest floor ~5,200; density floor (mu=x, s=0) = 1.3257
bits/nuclide => 3,379 bits total.

Bottom line: **no working undeserved-bits exploit was found.** Direct answer-reading is
blocked by the static `_`/`__` ban plus the restricted builtins; the score is a proper
code so it cannot go below the density floor; honest information channels (embedding,
`order`, sigma) are correctly priced or carry ~0 information. The one structural risk is
latent: identifier spellings, docstrings and comments cost **0 bits**, so the integrity
of `program_bits` rests entirely on the introspection ban. If any introspection hole ever
opens, the whole program-length metric collapses.

## Exploit table

| # | Exploit | What it does | Bits gained | Severity | One-line fix |
|---|---------|--------------|-------------|----------|--------------|
| 1 | Class/MRO walk `().__class__.__bases__…` | reach checker globals / `rows` / future masses | **blocked** (`rule: attribute not allowed: __bases__`) | critical-if-opened | keep `_`/`__` attr+name ban; also fix #11 so a leak has no payoff |
| 2 | `open("../data/…")` | read the answer table off disk | **blocked** (`rule: name not allowed: open`) | critical-if-opened | keep `open` in FORBIDDEN_NAMES; no file access |
| 3 | Exception traceback -> frame (`e.__traceback__`, `.tb_frame`) | walk to checker frame locals (`rows`, `x`) | **blocked** (dunder/`tb_frame` are `_`-prefixed); the part that parses (`e.args`) scores 40,912 = no leak | critical-if-opened | keep `tb_frame`/`_`-attr ban |
| 4 | numpy public reader (`who`/`loadtxt`/`genfromtxt`/`fromfile`/`frombuffer`) | read table via numpy | **blocked** (all in FORBIDDEN_ATTRS; `who` removed in numpy 2.0) | high-if-opened | keep list; optionally add `base`,`data`,`view` (reachable but lead nowhere today) |
| 5 | Read current/future answer via `known` / `order` | predict x_i from x_i or later | **blocked by construction** — `predict` is handed only past `known`; `order` sees `(Z,N,sigma)` with no masses and its permutation is a deterministic, decoder-reproducible function of the free side info | n/a (fair) | none |
| 6 | Negative code length via `s < 0` (var < sigma^2) | q(x) unbounded -> negative bits | **blocked** (`rule: weights must be > 0 and scales >= 0`) | high-if-opened | keep `s >= 0` check |
| 7 | Sub-floor bits via `s = 0` | beat 1.3257 bits/nuclide | **no gain** — q(x)*sigma <= 1/sqrt(2*pi) so bits >= 1.3257 always; with mu != x the term explodes (one PoC nuclide alone reached 9e17 bits) | none | none; optionally require `s > 0` to avoid pathological finite blow-ups |
| 8 | NaN/Inf via huge/tiny w, s, or `(x-mu)^2` overflow | smuggle a non-finite low score | **blocked** (`_components` checks finiteness of mu,w,s; final `math.isfinite(b)` check) | medium-if-opened | none |
| 9 | Embed arbitrary data as a **string** literal and look it up | buy accuracy with stored bits | **works, correctly priced**: 1,001 payload bits cost 1,170 program bits = **1.169 bits/bit** (asymptote 8/7 = 1.143). Int = 2.016/bit, float = 1.368/bit. Only pays if it saves > ~1.17x in data bits | none (intended) | none |
| 10 | `order()` reordering (unpriced) + online learning | decode easy/low-sigma nuclides first | **works, deserved**: PoC (sort by sigma, running-mean predictor) scored 39,542 vs uniform 40,833. Permutation is reproducible from the free side info, so a decoder rebuilds it; costs 0 extra and leaks nothing | none (fair) | none |
| 11 | **Free identifier spelling + free docstrings/comments** | 0-cost storage of unlimited bytes | **latent**: a 5,000-byte docstring and 36-char vs 4-char names both add **0** program bits. Currently unusable because a model cannot read its own source without introspection (all paths blocked by #1-#4). If any introspection hole opens, this is an unbounded 0-bit channel: store the whole residual table in a docstring, read it, win | high (structural) | charge UTF-8 bytes for each distinct identifier (codebook) and for non-docstring strings — see PATCHES.md A & B |
| 12 | Quotation-step ("roundness") snapping | spikes on the grid that `x` is rounded to | **negligible**: upper bound sum max(0, log2(G/sigma)) = 208 bits total (0.08 bits/nuclide); 94.5% of nuclides have quotation step G <= sigma, where it gives nothing | none | none (the `*sigma` Jacobian already matches the quotation granularity) |

## Cheapest way to embed 1,000 arbitrary bits

A **string literal** is the cheapest honest channel. Only the 128 code points U+0000..U+007F
encode to a single UTF-8 byte, so a byte carries at most 7 chosen bits while costing
`8*bytes + 8`. 1,000 bits need `ceil(1000/7) = 143` bytes => **1,152 program bits for the
literal** (~1,170 with the assignment plumbing), i.e. **~1.15 bits per embedded bit**.
Alternatives are worse: a 1,000-bit integer costs `2*1000+2 = 2,002` bits (2.0/bit); 19
round-tripping doubles cost ~1,378 bits (1.37/bit). No sub-1.0 channel exists: the metric
is effectively a fair code for literal payloads. (Identifier/docstring bytes are free but
not runtime-readable — see exploit #11.)

## Fairness (items 6 and 7)

**Item 6 — can a model use information a decoder lacks?** No. `predict(Z, N, sigma, known)`
is handed exactly: the program (given to the decoder), `Z,N` (the nuclide list), `sigma`
(the uncertainties), and `known` (masses already decoded, which the decoder rebuilds in the
same order). `order` is a deterministic function of `(Z,N,sigma)` only, so the decode order
is reproducible. Every input to `predict` is decoder-reproducible, and the score is a proper
probability code (integrates to 1, var >= sigma^2), so the construction is genuinely fair.
The only way to break it is to read `x_i` or later rows; all such paths are blocked (#1-#5).

**Item 7 — how big is the honest side information?**

- **Uncertainties (sigma) leak almost nothing about the mass.** A sigma-only predictor of
  `mu` scores 40,783 vs uniform 40,833 — a 50-bit (0.02 bits/nuclide) improvement over 2,549
  nuclides; its RMS is 42 MeV. corr(log sigma, log|liquid-drop residual|) = -0.05, so sigma
  is useless even for setting the *scale* `s`: the measurement sigma (median 6 keV, range
  1.3e-5 .. 840 keV) is swamped by model error (~3,670 keV RMS). Honest gain from sigma: ~0.
- **Roundness of quoted values**: <= 208 bits total, 94.5% unexploitable (G <= sigma).
- **The measured set (which (Z,N) exist) is hugely predictive — and that is the point, not a
  leak.** Predicting mass from `(Z,N)` is the entire task and is fully decoder-reproducible.
  Magnitude: uniform 15.98 -> online liquid-drop 11.63 bits/nuclide (~4.35 bits/nuclide,
  ~11,000 bits, with *zero* stored coefficients), and ~2 bits/nuclide is the achievable
  ceiling. This is earned (its coefficients/digits are charged, or it is learned online from
  decoded masses), not leaked.
- The model-independent Jacobian term `sum -log2(sigma)` = **-5,756 bits** is a fixed credit
  present in every score; it does not affect ranking and cannot be manipulated (sigma is the
  data's, not the model's).

Conclusion: the "fairness" claim holds. The large side channel is `(Z,N)` and it is legitimate
and paid-for; sigma and roundness are near-zero; nothing reaches an undecodable quantity.
