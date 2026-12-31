# Technical scope and primary sources

Exact proof freeze: 16,117 bytes, SHA-256 `1b8719a3f86d5007b84ba113dcd48c1ef66ba58792352eba0be3bb752c0493be`. Independent mathematical reconstruction by three agents checked the two-counter output convention, private inert pairs and complete guard injection, all asynchronous reservation/decrement interleavings, zero branches, shared dispatch and terminal derivation invariants. All passed. The final typeset proof preserves the full mechanism.

- [Masopust 2010 author manuscript](https://users.math.cas.cz/~masopust/pubs/2010/jcss2010.pdf), §3 specifies f into signed nonterminal pairs and evaluates conditions on the entire sentential form, permitting self-tests; Theorem 2 proves unrestricted computational completeness. Concluding paragraph p11 explicitly poses injectivity of f. [Published DOI](https://doi.org/10.1016/j.jcss.2010.04.001).
- [Masopust–Meduna 2009](https://doi.org/10.1051/ita/2009002), older computational completeness result for a related per-production context model.
- [Dassow–Masopust 2012](https://apollo.inf.upol.cz/~masopust/pubs/2012/jcss2012.pdf), [published DOI](https://doi.org/10.1016/j.jcss.2011.05.008), full author manuscript inspected; treats nonerasing/string-restricted variants and normal forms, not the injective restriction.
- Classical two-counter universality (Minsky) is antecedent, and the generation form is reconstructed explicitly in the paper.

Current and historical title/author/source/related terminology searches and own repository, WRS and AIRR record searches found no matching solution of the exact signed-map injectivity question. The novelty claim is injective per-nonterminal guards with the asynchronous one-token reservation and return protocols, including the right-side length-two normalization. No claim for unsigned-target injectivity, nonerasing systems, or first ordinary two-counter computational completeness.
