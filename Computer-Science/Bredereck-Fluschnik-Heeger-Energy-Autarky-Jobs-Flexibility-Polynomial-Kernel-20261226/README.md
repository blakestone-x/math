# Energy Autarky: polynomial kernel in number of jobs and flexibility

**Status:** Two independent internal mathematical audits passed on exact original SHA-256 05f870ad845613195e1a1f0651e6608d9f1987eb58f0fa4db05f79baf8329867. Direct WRS gate and exact internal source comparison performed; priority provisional. No external peer review or Lean claim.

Affirmative source ESA §9 kernel question for full rational model. Deterministic block compression and Frank–Tardos sign preservation yield polynomial-size NP compression, composed with source NP-complete language reduction for same-problem kernel. O(p^8) intermediate bit length, not claimed exact final exponent.

[Proof](manuscript.md) · [PDF](paper.pdf) · [Checksums](SHA256SUMS). Separate audit receipts and exact checker in directory.

Reproduce the exact block checker with Node: `node -e 'global.text=console.log; require("./Bredereck-Fluschnik-Heeger-Energy-Autarky-Jobs-Flexibility-Kernel-Exact-Block-Checker-20261225.js")'`. The output helper preserves the original exact checker unchanged.
