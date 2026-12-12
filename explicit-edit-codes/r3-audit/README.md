# Explicit edit codes — R3 audit and finite integration

**12 December 2026 · public research record · external review pending**

This update continues the explicit edit-code project while correcting its evidentiary scope. It contains a complete low-rate finite implementation, independent verification of the short reversible-seed codec, two restricted obstruction theorems, an adversarial audit of the earlier fixtures, and a fresh priority/parameter analysis.

Nothing here resolves the two principal open problems: a general systematic construction with leading coefficient \(2t-1\), or a unique two-binary-deletion code with leading coefficient below three. The asymptotic construction remains a proof proposal awaiting independent expert review.

## Results in this update

### 1. A complete finite two-edit code

`finite-code/` implements an injective encoder and decoder for 262,144 messages. Its codewords have length 10,180 and correct every combination of two binary insertions, deletions or substitutions. The implementation includes the irregular prefilter, closure, non-enlarging rules, witness extraction, a 16-to-15-bit reversible failed-seed codec, retry framing, protected tags and decoding.

The verifier checked all 262,144 message round trips, every compressed-record membership for the six-payload catalogue, 393,216 payload/seed cases, and a proved quotient covering all two-edit decoder observations. It counted 62,916,428 observation classes with multiplicity. This is an end-to-end implementation of the mechanism, but it is deliberately low rate and its catalogue has only six payloads. It does not verify the asymptotic redundancy or universal sparse projection.

### 2. Short reversible seeds: independent checks

`short-seed-verification/` checks the abstract first-dependence codec independently of the edit-code proof. Eighteen unbounded SMT obligations passed. Exhaustive GF(256) checks found no collisions, false accepts or false rejects, and the independent closure implementation round-tripped 144 packets, including dependencies inside a 1,024-equation block and nonzero root indices.

These checks are conditional on the documented field algebra, canonical root selection, echelon inversion and witness interface. Lean was unavailable. They do not formalize the full edit-code theorem.

### 3. Exact-moment obstruction for a broad checksum class

`systematic-obstructions/Exact-moments.md` proves a restricted impossibility theorem. Its alternating-product moment pair is due to Grigorescu, Sudan and Zhu (2020); the note now cites that prior work explicitly. The proposed extension constructs more pairwise-confusable systematic payloads than the available extra colours while tying:

- every exact raw-bit positional moment through that order;
- every unweighted binary substring count through a chosen length; and
- an arbitrary finite family of bounded-degree checks over one prime field.

All payloads have distinct windows at an explicit length and share one two-deletion output. The proof uses Prouhet-type alternating blocks and a polynomial support bound; the finite checker verifies moments through order seven and a length-4,096 instance. This rules out a broad architecture, not general systematic codes.

### 4. Lower bounds internal to the reversible-seed architecture

`systematic-obstructions/Seed-threshold.md` gives two additional proof candidates. Under its stated rejection tests and literal or equivalent per-pair seed-and-label accounting, irregular records force redundancy at least

\[
(2t-1)\log_2 n+\log_2\log_2 n-O_t(1),
\]

and regular two-deletion triangles force \(3\log_2 n-O(1)\). These are architecture-specific lower bounds. They are not lower bounds for arbitrary systematic codes and do not show that coefficient three is optimal.

### 5. Adversarial correction to the earlier fixture evidence

`adversarial-audit/fixture_gap.py` shows that all nine earlier closure fixtures contain a one-symbol change invisible to every fixture seed. Consequently their forced closure rejections fail the authentic irregular-first protocol before reaching closure. The fixtures remain useful component tests but are not end-to-end evidence.

`adversarial-audit/regular_bridge.py` supplies the positive complement: a finite parameter example in which an irregular pass and a later closure failure coexist with positive probability. It proves feasibility of that ordering, not a complete encoder.

### 6. Priority and parameter reanalysis

Eyal En Gad already proved the explicit fixed-parameter leading coefficient \(2t-1\), with a Lean formalization. The note in `priority/` derives, under review, an alphabet-independent lower-order coefficient \(674t+3\) by reparameterizing and recounting his ternary construction. It also sketches a simultaneous growing-alphabet extension. These are not stated or Lean-certified in the cited work and have not received independent review.

This reanalysis means the project's previously advertised alphabet-independent coefficient should not be presented as a major separation from En Gad's method. The reversible-seed proof may still be an alternative construction, but priority and significance must be judged conservatively.

## Reproduce

All programs require Python 3.10 or newer with assertions enabled. The finite code and the obstruction checks need no external packages. The symbolic seed checks use the system's Z3 shared library through Python `ctypes`; see their report for exact assumptions.

Run the principal checks from their directories:

```text
python3 -B verify.py
python3 -B moment_check.py
python3 -B threshold_check.py
python3 -B fixture_gap.py
python3 -B regular_bridge.py
```

Recorded outputs and SHA-256 manifests are included. Finite experiments support the stated mechanisms; they do not prove asymptotic theorems.

## Status

The finite implementation is reproducible and internally verified. The abstract short-seed codec has strong machine-assisted evidence. The exact-moment obstruction and architecture-specific threshold bounds are new proof candidates requiring independent mathematical review. The full asymptotic edit-code construction remains under review, and the two headline open problems remain open.

