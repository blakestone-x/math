# Verification and prior-art scope

## Mathematical scope

The paper addresses the three questions in the actual latest source, arXiv:2611.32927v2 (December 2, 2026), §6 lines 630–633. Definition 14 is the weighted configuration objective; the source's Theorem 12, Lemma 11 and Construction 6/Lemma 7 are credited for the unweighted dichotomy, the 2K2 hardness antecedent and the incidence transition-path reduction. The matching method credits Szeider (2003) and the Gutin–Kim SP-gadget and path/cycle matching theorem (arXiv:0805.3901, Sections 3–4). The model-checking theorem is Mählmann et al., arXiv:2610.05263v1, Theorem 6.3, printed p.44 (PDF p.46), with exact fixed symmetric irreflexive admissible relation Z. We do not assert novelty of those antecedents.

The weighted theorem uses explicitly encoded rational weights; the hardness uses integer binary weights. The logic theorem requires connected bounded-size switch supports, bounded simple-support degree and bounded Hadwiger number in addition to the on-switch budget. It does not claim FPT by the on-switch budget alone on arbitrary graphs. The incidence subdivision handles repeated edge occurrences, and the duplicate cap preserves the exact family of realizations, including disconnection properties. Its logic can express configured graph predicates in FO+conn, not arbitrary MSO.

## Independent proof checks

The frozen weighted proof (12,385 bytes) received separate mathematical audits from two independent research lanes, checking the normalization, exact configuration/path equivalence, every matching-gadget state, signed charges, cycle removal, and fixed-shape hardness transfer. The connected-switch theorem was frozen separately (15,517 bytes) and audited for the duplicate cap, palette and exact logical switch membership, minor-model projection, complete deleted-off list, bounded on jumps, structural translation and witness recovery. The external logic theorem was checked against the actual primary PDF.

The exact current own-repository source-ID lookup and direct WRS14,045 registry lookup returned zero matches for arXiv:2611.32927 and its topic. The focused historical search found the cited generic matching and forbidden-transition antecedents, not the source-specific weighted shape characterization. The new logic application expressly credits its October 2026 antecedent.

## Reproducible finite diagnostics

Run using Node.js:
```sh
node verify.js
```

The committed output is [verification.log](verification.log). It exhaustively checks every local gadget interface subset for set partitions of up to five incidences, with a terminal or nonterminal hub condition, using exact recursive perfect matching. It also compares exhaustive configurations to the weighted compatible-simple-path objective on deterministic random small instances with signed integer weights, duplicate/empty positions and triangles. The second diagnostic compares exact realized graph families before and after duplicate capping, validates same-color switch recovery, and checks off-baseline deletion plus on-jump reachability against direct connectivity, including deletion of an original vertex. These finite checks support but do not replace the mathematical arguments.
