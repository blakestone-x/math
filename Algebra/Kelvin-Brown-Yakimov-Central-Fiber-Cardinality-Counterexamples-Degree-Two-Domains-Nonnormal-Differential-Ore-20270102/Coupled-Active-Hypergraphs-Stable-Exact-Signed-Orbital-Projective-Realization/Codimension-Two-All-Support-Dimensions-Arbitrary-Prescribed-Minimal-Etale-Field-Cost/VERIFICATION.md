# Verification

Frozen proof note: exact 18,908 bytes; dual independent cold PASS (source and surface lanes) and parent mathematical PASS reported January 2, 2027. Final manuscript staged exact 19,155 bytes, pending final-source independent reviews and compile. External review remains pending.

## Mathematical gates

- Polynomial T^N−T−z₁ primitive irreducible by quotient domain and Gauss; derivative never identically zero, root at zero simple. Extension degree N, arbitrary characteristic.
- Deck maps preserve the unique pole at infinity, hence affine, and finite since distinct deck functions are different roots of degree-N equation. Generic affine translation/scaling excludes all finitely many forbidden stabilizer equalities, including characteristic two and non-Galois extensions.
- Exact projective-orbit stabilizer fixes precisely K₀(t), not merely field-of-moduli inclusion. Explicit table and pointed étale neighborhood attain the field and prove existence independently.
- Every algebraic element of F over K₀ is separable, by rescaling to an element integral over normal R then identifying the algebraic part of the completion with D₀^h (Stacks 0A1W). Thus radical descent works for all finite algebraic subfields in multivariate F, without trace padding.
- Reflexive hull and annihilator descend under completion; generic support quotient determinant necessarily gives its projective orbit over the support field of any hypothetical model, arbitrary generic Brauer class. Galois stabilizer then forces containment of K₀(t). Fixed scalar maps and support cost only; no claim every neighborhood with a sufficient field gives an integral model.

## Diagnostic execution

Exact standalone JavaScript executed in the V8 tool runtime January 2, 2027. Reproduce with `node diagnostics.js`. It tests N=2,…,15 in GF(4), GF(9), GF(5), GF(7), GF(11), GF(17), GF(23), GF(31): 27,496 affine deck comparisons; 490 finite-field configuration cases, 487 with an admissible pair from their field; 109,478 admissible affine parameter pairs total; 3,472 coefficient identities for truncated simple-root power series through degree30. All asserted checks pass. The three cases lacking parameters over those finite fields are not defects: the theorem assumes algebraically closed k, and its finite-line avoidance argument uses infinitude. For parameters and constants in a finite field, a forbidden affine conjugate would force the deck map to be over that same field; hence finite-field deck checks are exact for those parameters. Diagnostics do not replace the general proof or measure abstract field extension cost.

## Prior and source gate

Main read exact 2b1742beb5474d4d1d52ac28101ba6dc40f78727 and current program folder; predecessor pins 2928426e, 1c9bb074, 6a5ab444 cited. Rolling Oct 4 2026–Jan 2 2027 plus older web searches for formal order algebraization, field-of-moduli, exact extension degree, pencil/étale configurations found no exact competing all-cost order family. Corrected Poonen author primary PDF and Stacks 0A1W checked. Classical ingredients credited. Search finite, not priority certificate. No GitHub writes or PDF compile by author lane.

Final integrator: two independent cold theorem PASS (surface and source), root PASS; two final exact19,155-byte source fidelity PASS (source and surface). Final display alignment and bibliography link/heading wording only, no theorem change. Final source SHA256 a0027790e137fea8354c04891d55278f9cca862de9637e3f905a087752a07cd0, PDF 855bd338eb8f544b22b73140f77496cab9560b9b9d7bb3ad1857b5a7d148ad16, eight pages, all rendered and root visual inspection complete; only underfull bibliography lines. Root Node replay byte-identical. Repeat rolling and historical searches returned classical field-of-moduli/deck/étale antecedents, no exact matching minimum support-field cost construction. External priority provisional.
