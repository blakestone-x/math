# Global prime-support restrictions on Ferris wheel numbers

Every Ferris wheel number n>1 is divisible by 6 or 10; if 3 does not divide it then it has at least eight distinct primes. With exactly three primes it necessarily has support {2,3,q}, q in {5,7,11,13}. The known support {2,3,5} is possible; the other three are unresolved. All results apply to unbounded exponents and magnitude.

- [PDF](manuscript.pdf) · [proof](manuscript.md) · [standalone LaTeX](manuscript.tex)
- Run `node verify-trace.js` for rigorous integer-scaled certificates including exact universal analytic tails, fixed-support smooth reciprocal tails and the deliberately inconclusive eight-prime majorant. [Executed output](verification.jsonl)
- Two independent proof and exact-arithmetic audits. The normalized trace and rearrangement methods are credited to Sawin and Vepir, including the prior two-prime impossibility assertion; known three-prime examples are credited to Sharky Kesa. No claim of first minimum-three result or sufficiency of the remaining supports.
- PDF rendered from manuscript.md with ReportLab and Matplotlib; standalone TeX not compiled here. SHA-256 df4fe32d13030c3d4132795a175f456a7b90b93bcc0dc8066a239e8ad75a3de8.

Internally audited, not external review or settled priority.
