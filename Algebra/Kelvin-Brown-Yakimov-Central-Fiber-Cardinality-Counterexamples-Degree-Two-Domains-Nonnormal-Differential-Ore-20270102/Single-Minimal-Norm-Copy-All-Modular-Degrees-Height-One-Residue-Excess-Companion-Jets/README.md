# Single-minimal-copy trace-residue excess in every modular PI degree

**Independently audited mathematical research; external peer review and priority remain provisional.**

For every prime $p$ and degree $n$ divisible by $p$, this paper constructs affine PI domains with genuine purely inseparable residue-field excess in a **single minimal norm copy**.

Let $F$ have characteristic $p$, let $E/F$ be finite purely inseparable of height one ($E^p\subseteq F$), and choose $c\in F$ so that $X^n-c$ is irreducible over $E$. Set $L=E(w)$ with $w^n=c$. Write $n=p^h q$, with $p\nmid q$.

The constructed domain has:

- ordinary rational central residue field $F$;
- exact ordinary semisimple fiber $L$;
- exactly one actual trace-center point of residue $E$;
- exact trace-fiber semisimple quotient $L$;
- specialized coefficient field $K=F$;
- the single minimal norm law of $L/E$, of degree $n$, with separable degree $q$ and inseparability power $p^h$.

Thus strict excess occurs whenever $E\ne F$, with no degree bound on $[E:K]$ at fixed modular degree across these examples, even over a fixed suitable field of infinite $p$-rank. This includes mixed separable and inseparable norm centers.

The construction uses a noncommuting cubic companion-matrix jet and a family of scalar separators built from the $p$-basis derivations. The proof is a complete word computation and a generic split-marked domain lift; the finite diagnostics supplement it but do not substitute for it.

**Scope:** height-one $E/F$ and the stated irreducible binomial center; no unrestricted single-copy arithmetic realization, arbitrary higher-height excess, non-binomial single-copy centers, or arbitrary Brauer classes in the single-copy regime. Prior two-copy norm constructions and established norm/generic matrix results are explicitly credited.

- [Complete proof (PDF)](paper.pdf)
- [Editable proof](paper.tex)
- [Exact degree-two diagnostic](check_jet.js)
- [General companion finite diagnostic](check_companion.py)
- [Verification and prior-art scope](VERIFICATION.md)

