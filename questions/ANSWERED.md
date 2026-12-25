# Answered

Candidates for which the search audit found an existing answer. They are kept here with the reference, as the standard requires.

The audit found none: on 17 December 2026 every surviving entry was still open as written, as far as one search each could tell.


Found answered earlier, by a referee rather than by the audit, and refused rather than listed here. The reason is in [REJECTED.md](REJECTED.md).

- **CODE-07** · The AES S-box with fewer than 32 AND gates.

## Found by attacking the list, 25 December 2026

Added by hand after the audit of 25 December; `tools/build.py` does not generate this
section.

- **BUILT-01** · Smallest total gate count in a circuit for the AES S-box. **Partial rung
  cleared, and the entry's record is wrong.** The entry gives 113 gates as the smallest
  known and offers partial credit at 112 or fewer. NIST's circuit repository — source [4]
  of the entry itself — publishes sixteen circuits of at most 112 gates that compute the
  FIPS 197 forward S-box over two-input AND, XOR and XNOR gates, the smallest with **103**
  (32 AND, 61 XOR, 10 XNOR), in a file dated 2026-10-28. Verified here from the FIPS 197
  definition on all 256 inputs, with a one-gate mutation rejected as a control. Record:
  [attack/BUILT-01-already-answered.md](attack/BUILT-01-already-answered.md).

  The question above the rung — what the true minimum is — remains open, and no lower
  bound was found. But the entry cannot stand as written.

  Worth noting against the project's own record: a referee in another field had already
  refused **CODE-07**, "The AES S-box with fewer than 32 AND gates", as answered, from the
  same body of work. One referee checked that repository for the AND-gate question.
  BUILT-01's did not check it for the total-gate question.
