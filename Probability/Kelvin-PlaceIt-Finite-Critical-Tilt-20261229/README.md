# A finite critical tilt and fixed-deficit asymptotics in PlaceIt

For the normalized value V(n,b)=binom(n,b)P(n,b), the deficit U(n,s)=V(n,n-s) is at most [6(n+8)/(n+16)]^s. Fixed-deficit limits L_s exist, and P(n,n-s)~s! L_s n^{-s}. The endpoint pressure critical tilt is finite, u_c∈[L_1,6] with strict certified 5.146328156<L_1<5.146365025. Equality u_c=L_1 and the minimizer-convergence conjecture remain unproved.

- [PDF](manuscript.pdf) · [proof](manuscript.md) · [standalone LaTeX](manuscript.tex)
- `node verify-barrier.js`: 28,919 exact finite induction-base checks. [Output](barrier-output.txt)
- `python verify-limit.py`: exact rational enclosure and strict endpoints. [Output](limit-output.txt)
- Two independent mathematical and exact computational audits. Existing shape-limit/pressure/cut and one-deficit recurrence directly credited to the original source and author's [placeit-lean repository](https://github.com/Halil-Ekici/placeit-lean); no claim of rediscovering its results.
- PDF from ReportLab/Matplotlib, standalone TeX not compiled here. SHA-256 66af32825a4769105514dac017f1ed8e03aa02904f14e7e120cf206190976719.

No external referee acceptance, machine formalization of the new bound, or priority claim.
