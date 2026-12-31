# Mathematical and source checks

Frozen proof: 11,089 bytes, SHA-256 95bc3ae025ae93d40eb0e13d682d23c7d381003a899c9364bf12dc224827795a. Three independent cold reconstructions (coordinator, prior review and combinatorics review) passed: legal single-write-phase stack scans, length and prefix tests, modular address wrap, exact first occurrence, carry law on first-cycle bits, canonical smaller-width rejection, padding, and general capped-configuration regular-language lower bound.

Primary source: Ibarra, Jirásek, McQuillan, Prigioniero, IJFCS 32(6) (2021), 801–823 DOI10.1142/S0129054121420090, arXiv:2212.00891v1. Actual Definition1/§2.1, §3 and §7 examined. Proposition16 uses the classical invalid-computation-tableau mechanism of Hartmanis 1967, credited. Our result is the exact truncated-address counter, not generic tableau verification.

Jirásek, *Complexity Aspects of Stack Automata* (University of Saskatchewan, 2026), primary indexed full thesis: Definition4.1.2 uses the nondecreasing weak-space measure, Section4.9 p88 conjectures a nonconstant square-root lower gap and discrete orders; Theorem4.5.1 proves general SA weak O(n), credited in parent work. There is no regular-language exclusion in the conjecture.

Independent historical/current rolling-90-day search on checking stack automata, weak space, double-logarithmic gap and counter constructions found no matching exact result. Adjacent two-way pebble/Turing and auxiliary automata models, and classical automata tableau checks, are different models or claims. Own/WRS/AIRR exact source checks from the parent study found no competing result before publication.

Compilation: two clean pdfLaTeX passes, 5 pages, visual montage inspected. No numerical or computational theorem dependency.
