# Independent skeptical cold audit: sharp MMFG component threshold

Auditor: Geometry lane, 25 December 2026; no authorship or prior derivation of this proof.

Exact source: Kumar-Majumdar-Sharma-MMFG-Sharp-Component-Threshold-P4-Perfect-Forcing-Matching-NP-APX-Completeness-Prior-Gated-v2-Review-20261225.md, 13,376 UTF-8 bytes, SHA256 59cfe52fac4389703a185a482806d5b915368b00530e6a7595e900f156b9e83d independently recomputed. Associated checker SHA256 0c6def1c07207dd0286a9911a882e39b05b856dced78273a2d46af94c3822c63.

Verdict: mathematical PASS, including always-feasible NP-hardness, exact optimum, APX-completeness and both polynomial component boundaries. No external acceptance or unconditional priority claim. Theorem source is a recent posted preprint rather than established journal publication; say "newly posted preprint" instead of "freshly published" if desired.

## Independent proof reconstruction

Every maximal matching of a path of four vertices is exactly its middle edge (size one) or both outer edges (size two). Positive coverage constraints are increasing under adding edges, so arbitrary feasible matchings can be completed to such a local pattern. For type A or type B, the designated true and false literal ports are distinct and exactly complementary. Linking false port i to true port i+1 enforces implication x_i<=x_(i+1), with every port used once. Cyclic implication forces all truth values equal, including the single-copy case where both ports belong to the same P4 but are nevertheless distinct vertices of H.

Reconstruct the group for each vertex of an arbitrary simple graph F with d independent A copies and d+1 B copies. Each degree incidence receives one spare positive port on its own A copy; enforcing a pair for each source edge is precisely the clause x_i or x_j. All other spare ports are B negatives. Old copy groups have nonempty sizes 2d+1, so no zero-degree problem. The sum of local sizes is d(1+x)+(d+1)(2-x)=3d+2-x, hence 6m+2n-|C| overall. On any cover, selecting the corresponding patterns is feasible. In particular, all-true is always feasible.

Exactly 2m+n original spare B ports remain isolated. One dummy P4 per isolate e, with H pairs (e,f) and (g,h), makes every original and new H vertex have degree one; the pair (g,h) is legal because these are distinct G edges even though adjoining in G. Choosing its two outer edges f,h always satisfies both constraints and is locally largest. Restricting a padded solution to the original graph does not invalidate any original pair. Therefore padded maximum is precisely 10m+4n-tau(F), not merely bounded. All graphs are finite simple; total 6m+2n copies makes a linear-size construction. No weights. The input Vertex Cover budget k'=10m+4n-L translates both ways exactly for 0<=L<=n, and easy yes trivialities can be returned separately. NP membership immediate.

## Approximation and tractability

The cited Alimonti–Kann source is the original 2000 Theoretical Computer Science 237 paper, pp123–134, verifying APX-complete minimum vertex cover even for cubic graphs. On subcubic graphs without isolated vertices, every vertex lies in the closed neighborhood of the cover, so tau>=n/4; m<=3n/2 implies padded OPT<=19n<=76 tau. A feasible approximate matching may be completed on original P4s; any dummy midpoint may be replaced by both outers because f,h alone satisfy their pairs. Mapping the resulting normalized matching to the cover produces absolute objective gap no larger than input maximum-matching gap. This is exactly a valid L reduction across min and max, constants 76 and 1, all constructed instances feasible.

Feasibility is the 2-SAT formula excluding adjacent G edges and requiring one endpoint for every H edge. A maximal extension is feasible and has size >= half unconstrained optimum (each edge of maximum matching incident to a chosen maximal edge, at most two distinct such edges per chosen edge). Thus a polynomial factor-2 approximation on all feasible instances. Feasible promise can be checked before the APX algorithm. No weight analogue presumed. If H edgeless, ordinary maximum matching. If every G component has <=3 vertices, each nontrivial component has matching number one even if triangular, so any feasible matching can be filled to the unconstrained maximum; this remains true for arbitrary H because coverage is preserved. Both component cutoffs therefore sharp.

## Primary source and prior scope

Direct read https://arxiv.org/html/2612.38699v1 lines25–31,38–56,107–109 confirms 23 Dec 2026 preprint definitions, Theorem 1 primary and forcing component bounds 4 and 3, Lemma 1 feasibility. Original Lemma 5 lines654–660 also already contains a half-size feasible maximal extension mechanism; manuscript credits feasibility and presents approximation membership as a standard consequence. No novelty should be assigned to general 2-approximation. Its new contribution is APX-hardness on the significantly sharper class.

Direct read https://optimization-online.org/wp-content/uploads/2009/10/2422.pdf §7 Thm12 pp12–13 verifies prior strong NP-hardness with forcing 2-ladder and weighted matching threshold involving n^2 and n, genuinely weighted. Opposite polarity conflict variant in §6 distinct. Original paper's general NP hardness explicitly credited; author WRS gate recorded, supplementary conventional search found these not matching refinement; priority provisional. Direct original APX paper https://www.sciencedirect.com/science/article/pii/S0304397598001583 confirms min vertex cover cubic APX completeness.

## Regression

Exact supplied JavaScript run from source exit0: 1,099 graphs; 39,374 unsynchronized normalized combinations; 33,866 synchronized assignments; PASS. Independently reconstructed the literal-port graph in Python using different indexing and enumerated all actual local P4 matching masks {0,1,2,4,5}, including empty and nonmaximal choices, for every graph on at most two vertices. Exact optimum matched 10m+4n-tau in every case. Also checked perfect pairing inventory for all graphs on up to three vertices. These finite tests supplement the general proof, not substitute.

No mathematical changes needed. Optional prose-only clarification: preprint, not journal publication; original Lemma 5 already implicitly supplies factor-2 approximation. Distinct restriction and APX-hardness are the claimed new results.
