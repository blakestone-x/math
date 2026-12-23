# Third-party source attribution and modification notice
 
This supplement adapts S{ø}ren Riis's software for *Which coins admit cyclic races?*, arXiv:2612.33153v1, 20 December 2026. Technical companion and computational certificates version 1.0.0: DOI 10.5281/zenodo.25448693, https://github.com/SR123/which-coins-admit-cyclic-races. Copyright © 2026 Søren Riis. Upstream LICENSE.md states that software (Lean sources, generators, verifiers, build scripts) is Apache License 2.0, and manuscripts/explanations/data are CC BY 4.0. Include LICENSE-APACHE-2.0.txt in any redistributed software package and retain this attribution notice.
 
Unmodified algorithms in this packet: profiles.py, links.py, gates.py, polynomial.py, crossing.py (all Riis, source directory checks/six/checks). 
Modified files: sweep.cpp (arrays widened 35→36 and 71→73; length guard 33→35), prepare.py (length guard 33→35), refine7.py (derived from refine.py; length extension, threshold seven rather than six, removed old source positive controls and old cuts.py call, printed residual components). Add a prominent comment to each modified file: "Derived from Søren Riis, version 1.0.0, Apache-2.0; modified December 2026 by Blake Stone's research project to extend this exact census to lengths 34 and 35 and seven distinct profiles." This comment-only addition changes source SHA256, not computational content. finish7.py is the new adaptation of exact crossing-order enumeration (source crossing.py/orders.py), with mutual reachability SCC tests, and explicit terminal exclusion assertions. constants.py is new, verifying analytic numerical extensions exactly. No claim of ownership of source proofs, software or the positive 36-bit construction; our contribution is the extended finite exclusions and consequent sharp minimum. 
Upstream file blob IDs (read from public repository):
- sweep.cpp: b8a3e2203e19c342abe39459895a3e4dc20dc3b9
- profiles.py: a655e76f978a3099a47cfffbe2b81f886ce7c930
- prepare.py: ac0e4d39a9004b47e2cb63467170e2bcefc9ec9a
- links.py: d5dac947cc1f9230d54e724865aa24474be6feae
- gates.py: 51bbf4261f679f4ae6355d7e91f9bf9bac095a17
- polynomial.py: d1881fe48022d59143affc48ec502be928b243a4
- refine.py: 9c79e5839b7a8aeeddcfd1eeeb2c7c1b737660b9
- crossing.py: f51a0a128345f6e2dded3493e2f8cde7681894d2
- orders.py: b9a27625a227bc0a1e8de9244196e6ea33b1ab3e
 

