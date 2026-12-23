# Riis six tight49 integer circle gates independent exact audit — 2026-12-23

Frozen source-only tar SHA256 ce10c6ca5dce54310422ee6b3ec90bc911e5d5d565cd13df9f5f5abd26e030b7, 28,431 bytes. All archive source checksums passed. Independent fresh rebuild running from private separate directory the independent fresh-build directory; no reuse of research objects. The command copied only the source tar and build.sh into a newly created directory, unset original LEAN_PATH, used official binary Lean 4.19.0 commit 6caaee842e94, and supplied only its own freshly generated build directory on LEAN_PATH. No external Mathlib dependency (only Std imports). Full replay verdict appended once completed.

## Independent exact arithmetic PASS
Independent Python source independent.py in that directory SHA256 80a2bb65ea230f5ed2e66e7cf31adab075ca67f436f63a1b1a57b043d59866a6. Output independent.log SHA256 f46e60359393a1fcd1bfbe851c5749bc48c785716ddfe4d84f9f6fc5ea72fd22. Exit zero. This checker does not use author's 768-bit interval recurrence or compressed CF candidate-pair algorithm.
* Parsed only literal tag triples from each catalog group file, compared exact tag set to all positive z,o in range 11T,T//4 satisfying 16^(z+o) <= 2^T 15^z. Count 107 for T11, 342 T18, 386 T19; duplicate-free. All values matched sorted lists with zero added.
* Used exact Fraction rational arithmetic and two-sided series remainders: log((1+x)/(1-x)) via 2sum x^(2j+1)/(2j+1) for j<k, upper additional 2x^(2k+1)/((2k+1)(1-x²)); k50 for x=1/31 = log(16/15), k90 for x=1/3 = log 2. Independent alphaRep floor(2^60·4log2/logβ) equals 49529755329949340511.
* For each positive tag use x=15^z/16^(z+o)≤1/16; exact floor of 2^60[-log(1-x)]/logβ proved identical under lower truncation sum_{j=1}^{32}x^j/j and upper additional x^33/(33(1-x)), with opposite-sided bounds for denominator. All 835 representative floors agree.
* Exhaustive direct integer circular distance d=min(r,2^60-r) where r=(m AF+a-b) mod 2^60. Enumerated full product including every signed integer m in [-M,M], omitting exactly m=0,a=b. Both thresholds g and exact minima agree, as follows (B,E,M,g,min):

85,5,23,36028797018963993,45869368145079457
85,13,23,140737488355353,159156020980997
85,22,23,274877906969,341189594851
50,5,14,36028797018963984,45869368145079457
50,12,14,281474976710672,535051341619356
50,22,14,274877906960,341189594851

Also checked exactly (g−M−2)·2^E≥2^60 and g≥M+2 in each case. Distinct minima all strictly exceed required g.

## Formal statement scope
RiisDirectCircleWitnessFormal.lean defines DirectCircleWitness with alphaRepCheck, exact natural subtraction gapBound, and universally quantified integer circle for a∈A,b∈B, |m|≤M, a,b in [0,2^60), and m≠0 or a≠b. These are finite catalog INTEGER statements. The hom case proves full range through mValues_coverage; one/two use compressed soundness theorem. Its near_filter bound uses Qg+M|Q AF−P DD|, with Q176,P7561,U25,T1074 satisfying PU=1+TQ; scans sorted rows and exact checked pair inverse, not a guessed candidate list. The direct independent full product above checks the conclusion without any of that compression. RepCatalog proves exact validity, expected mask equality and strict order, with values_eq linking literal lists. Consequently the exact six statements are genuinely about the named integer circle, including negative shifts and identical-representative exception as intended. No claim about real log conversion is made by the formal integer packet; our independent rational calculation corroborates concrete interpretation but is not a Lean proof of real transfer. No H49/H85 or original Q2 proof follows from this package alone. No external priority or publication claim.

## Final independent clean Lean replay — FULL PASS, 12:54 UTC
Command completed exit 0. Exactly 43 PASS markers and 43 fresh .olean objects, every source checksum OK. All six final actual circle theorems passed: RiisTight49Direct85.circleHom and RiisTight49Direct50.circleHom depend only on [propext, Quot.sound]; both namespaces circleOne and circleTwo depend only on [propext, Classical.choice, Quot.sound]. Across all printed dependencies, only those standard axioms occur. The only warnings are unused variables in generic modules; no errors, no custom axioms, no sorry/admit/native_decide. Exact replay log SHA256 40cd1599b0435893a852f2f689cc0a4f8e5f9976c977d8ae979fad6eb8782e64. Final source and object hashes, both objects match author's bytes independently:
* RiisTight49Direct85.lean 6356631fdea0d81dcc7f4c9eb927c5dea593df30bdb10b421286f4829efde0ad; .olean 0e7b1b616049fad35d0216dee2c343154dae49df435c2e49701180f4bfe939bb.
* RiisTight49Direct50.lean 8b256794b7a340786e35648af0234df6ba85ed298bd80a8cfc04fbfbcf65b079; .olean fd9f13b681cca8f5608f9e00b0f3ce64b6bc177aa6353d62f229b3523b0c47fd.
Verdict FULL INDEPENDENT CLEAN KERNEL REPLAY PASS for all six integer circles and 43-module source-only Std closure, including exact 835 representative rows, corroborated by the independent rational/direct enumeration checker. This is a freshly unpacked immutable source archive replay, not a claim of clean public Git checkout until the source package is published and replayed there. Scope remains integer circle gates only: no real-gap, H49/H85 or full Q2 conclusion.

