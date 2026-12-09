# Verification ledger for the ordinary all-degree proof

- Both [the close-interaction checker](verify_annular_interaction.js) and [the sign-ladder checker](verify_annular_sign_ladder.js) were reproduced independently, byte for byte. They are uniform rational bounds, not an extrapolation from computed rows.
- The audit checked the two cut floors, ordering of every wide-gap and close-pair sample, exact coincidence, and the first group when a nominal pair straddles the lower cut. The proof deliberately takes no sign at the lower cut. The auxiliary model brackets have their own domain-free tail bound, independent of whether a test lies in the annulus.
- The published lower count supplies distinct sign-changing roots. The upper count supplies simple negative roots, so they also change sign. Counting at least (n-2) distinct sign-changing negative roots plus a simple origin leaves no space for a conjugate pair or for multiplicity three at one of the counted roots. Positivity at positive arguments makes the last real root negative. Thus the degree accounting establishes simplicity as well.
- The [exact finite check](exact-window-1536.md) covers all rows through 1536; the new [annular argument](annular-sign-ladder.md) together with the two cut counts covers every row from 1121 onward. This overlap is the all-degree conclusion.

Independent in-team audit and exact reproducible certificates are not the same as external refereeing or a formal proof assistant check.
