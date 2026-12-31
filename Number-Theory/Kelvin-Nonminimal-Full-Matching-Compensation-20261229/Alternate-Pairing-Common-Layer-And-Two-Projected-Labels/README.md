# Rank-three zero-sum residuals: alternate pairings, common layers, and two labels

This paper establishes two complete structured compensation families beyond the previously solved complete-complement-matching case.

- **Alternate pairings:** after deleting two parity-independent indices, pair the remaining terms with projected sums equal to a generator of twice the quotient. The entire inverse image of an index-two subgroup is covered, even if the old complement matching has arbitrary deficiency.
- **Common cyclic-generator layer:** all binary label multiplicities, including four labels and arbitrary imbalance, are compensated. The all-even binary profile is the previously established complete-matching case; the other profiles are new here.
- **Two projected labels:** for arbitrary projected cyclic heights, shortest projected zero block at least the cyclic exponent, unequal lifts allowed, the projected span is index two and its entire inverse image is covered.

Two explicit infinite examples have unbounded original matching deficiency. Both proofs passed two independent nonauthor analytical reviews and exact supplementary diagnostics.

The precise setup is a cyclic kernel, quotient C2²⊕C_c, exponent dividing c, a residual of length c+2 and enough repeated kernel terms to leave one omitted point per single lift. The work contributes to [Geroldinger–Wang–Yang, arXiv:2609.17127v2](https://arxiv.org/abs/2609.17127v2), but does not resolve unrestricted rank three, flag extraction, shorter blocks, or general mixed-layer residuals. Later eventual fixed-rank homocyclic results and previous compensation work are credited.

- [Six-page proof](manuscript.pdf)
- [Manuscript source](manuscript.tex)
- [Verification record](VERIFICATION.md)
- Run `node prior_checker.js` and `node fresh_checker.js` for independent exact arithmetic diagnostics.
