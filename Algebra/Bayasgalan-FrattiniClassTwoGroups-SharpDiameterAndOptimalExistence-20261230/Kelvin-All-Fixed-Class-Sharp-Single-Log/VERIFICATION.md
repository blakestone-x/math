# Verification

## Independent analytic checks
The projected-joint single-log upper theorem was independently reconstructed and passed by three internal nonauthor reviewers. The parameterwise matching MAX lower was independently reconstructed and passed by two. The reviewers checked:

- Exact scope of arbitrary linear projections V_j(G)→U, including zero rank, bounded density, j=1, and arbitrary generating sets via Burnside basis.
- Classical strong-central containment and the well-defined power operation, with the p=2, j=2 case used only modulo bracket span. Bounded word-length basis lifts.
- High/low greedy rank marginals, dual-union failure bound for the shared spanning dictionary, weighted bad-rank alteration, exact reverse elimination in actual output spaces.
- The direct-power induction: componentwise lower exponent-p layers, generator count td, independent coordinate-copy metric and a **single** surjective linear projection to the actual good contribution. Its rank K≤N; coordinate word lengths sum, with no hidden multiplier t. Exact bracket and high correction and all density branches.
- Global layer corrections and the fixed ordinary nilpotency class/exponent corollary, including CRT isolation of Sylow coordinate words.
- Finite relatively free lower-p-class group order bounds, independent degree-c monomials in truncated tensor algebras (including p=2), all feasible (d,L) parameters, additive product basis metrics, signed word-volume lower and ambient-normal kernel chains for exact order. No pointwise matching lower.
- Primary source §4 and distinction between the source class-two question, earlier exact class-two MAX, previous iterated-log higher-class result, and new quantitative result.

No new numerical tests were needed or executed for this theorem. Earlier finite layer checks and rectangular-map diagnostics are separate supporting artifacts in the prior manuscripts, not evidence for the asymptotic estimates. The new proof is analytic, using the previously independently audited arbitrary rectangular bilinear synthesis theorem.

## Source and overlap gate
Direct latest Bayasgalan arXiv:2612.47020v1 (submitted Dec 29, 2026; v1 only on Dec 30) §4 lines 207–211 asks the class-two density question. The canonical repository current main 899fd143503d8536718f013d8b173268293ad4aa was inspected directly, with entries 371 and 374 recording the exact class-two result and iterated-log higher-class criterion respectively. The earlier higher-class rank-based estimate is also prior. The new arbitrary projected-layer single-log upper and all-feasible-parameter fixed-class MAX lower are distinct. This note quantitatively supersedes the iterated-log result; it does not represent an independent source count.

The rolling 90-day and older search included [Eberhard–Maini–Sabatini–Tracey, arXiv:2604.15303v3](https://arxiv.org/html/2604.15303v3), Dec 17 revision, with general soluble exponent-dependent polylogarithmic bounds and §7 class-two section estimates; Babai–Seress 1990 diameter and volume arguments, Abért–Babai uniform logarithmic diameter, and random-generator nilpotent Cayley graph results. None identified the exact rank/order projection estimate or higher-class parameterwise MAX. The classical filtration is explicitly credited to the Stallings series, as reviewed by [Suciu arXiv:2107.05148](https://arxiv.org/abs/2107.05148), §5.3 Eq. (36). The essential rectangular synthesis theorem is cited from the existing full class-two proof, not re-claimed as new. Priority is provisional, not a comprehensive search guarantee.

## Rendering
The seven-page LaTeX manuscript was compiled twice with pdflatex; the final log had no overfull boxes, undefined references, or LaTeX warnings. All pages were rendered and inspected visually. No external peer review, Lean formalization, computation or leading coefficient claim is made. All constants may depend on fixed p,c (or fixed c,M in the nilpotent corollary). No varying class, varying prime, fixed-exponent matching MAX, or algorithm runtime claim.
