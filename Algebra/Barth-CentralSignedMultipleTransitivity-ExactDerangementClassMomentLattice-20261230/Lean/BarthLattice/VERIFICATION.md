# Build receipt

On December 30, 2026, all four frozen modules were independently rebuilt using the official pinned Lean release and Mathlib cache. The 29, 17, 28 and 5 source axiom reports matched their separate importers byte for byte. Only propext, Classical.choice, Quot.sound were reported; no errors, warnings, sorryAx or native_decide. See the included logs. The exact source definitions (class gcd and polynomial vector coordinates) were compared with Barth's original Section 6, pages 6–7. The final theorem is source_v_previous_w, not the stronger converse lattice-basis equality.
