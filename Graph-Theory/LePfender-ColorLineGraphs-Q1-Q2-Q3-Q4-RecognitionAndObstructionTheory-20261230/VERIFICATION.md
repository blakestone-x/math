# Verification record

The exact frozen Q1 (12,248 bytes), Q2/Q4 (12,157 bytes), and Q3 (9,294 bytes) proofs each received two independent mathematical audits. The audits checked the Fano forcing equations, linear occurrence splitting and Latin lift, ordinary as well as proper three-label rigidity, complete root construction, forced high-degree class extraction and original-graph final recognition, vertex-cover identity and local Krausz clique counts, and stable large-class obstruction compression including the exceptional deleted vertex.

The primary source was the final journal preprint arXiv:1511.01025v2, §6, including its Theorem 7, Lemma 1 and Theorem 1(D). Exact current and historical searches, own repository and the live 14,045-entry WRS index found no matching resolution of the four targets in the stated scopes. Skums–Suzdal–Tyshkevich's linear-hypergraph intersection-graph recognition theorem, ordinary line graph recognition, Schaefer's exact-one SAT, and Alimonti–Kann's cubic Vertex Cover result are credited. The new hardness is specifically the endpoint/color-label typing constraint even when a linear hypergraph intersection model is already given.

Run `python verify.py` with Python 3. The exact diagnostics check all 128 assignments of the zero gadget; 384 lifted clauses with 1,152 distinct variable pairs; 5,752 labelled triangle-free subcubic graphs on up to six vertices with explicit constructed proper colored roots; and 15,093 recovered high-degree classes in seeded proper roots. These finite checks are supplementary to the general proof, not a substitute for it. The captured output is in verification.log.

Six-page paper, two clean TeX passes, all pages visually checked.
