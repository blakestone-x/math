# Undecidability of recognizing graph sandwich problems that are CSPs, even with finite point-determining forbidden lists

Independent internal mathematical and source audits passed. Full negative resolution of the second question in Bodirsky–Guzmán-Pro Section 10; external priority provisional. 

## 1. Sources and statements

Manuel Bodirsky and Santiago Guzmán-Pro, *A CSP approach to Graph Sandwich Problems*, SODA 2026 conference version, latest arXiv:2510.09128v2 revised 10 December 2026, https://arxiv.org/abs/2510.09128 and https://arxiv.org/html/2510.09128v2. Section 10, physical PDF page 25, explicitly asks whether an algorithm can decide for a finite set of finite graphs F whether the graph sandwich problem for the hereditary class of F-free graphs is a CSP. It then suggests that a point-determining version of Braunfeld's undecidability theorem for joint embedding suffices. This is the exact question answered here. Their Proposition 3 gives the full equivalence: for a nonempty finite-graph class C, SP(C) is the CSP of some two-edge-coloured graph iff C is hereditary, has the joint embedding property (JEP), and is preserved under split blow-ups. Their Corollary 5 gives the sufficient condition of hereditary + JEP + point-determining minimal obstructions. We use their exact equivalence, not a complexity comparison or mere polynomial-time reducibility.

Samuel Braunfeld, *The undecidability of joint embedding and joint homomorphism for hereditary graph classes*, DMTCS 21 no.2 (2019), DOI10.23638/DMTCS-21-2-9, latest arXiv:1903.11932v4 (26 November 2019), https://arxiv.org/abs/1903.11932 and https://arxiv.org/html/1903.11932. His Theorem 4.17 proves undecidability of JEP by reduction from Berger's tiling problem. Important extra ingredient for us is his pure graph coding in Definition 4.4 and Lemma 4.13: the finite-forbidden class in that reduction has a cofinal family consisting of colored graphs encoded by freely attaching a private odd wheel W_(2i+5) to every vertex of color i, identifying its center with that vertex. The size is at least 7 rim vertices. Notation 4.15, Lemma 4.13, Lemma 4.14, and the proof of Theorem 4.17 were checked directly. We use his actual output classes and cofinality theorem unchanged.

**Theorem A.** There is no algorithm deciding whether the hereditary graph class given by a finite list of point-determining forbidden induced subgraphs has the JEP. The problem is co-recursively enumerable complete under computable many-one reductions, as for Braunfeld's more general problem.

**Theorem B.** There is no algorithm that, given a finite list of point-determining forbidden induced subgraphs, decides whether the sandwich problem of its hereditary class is the CSP of any two-edge-coloured graph, finite or countably infinite. This resolves the named source question in the negative even under its suggested restriction. No assumption such as P != NP is needed. On this restricted input, the meta-decision problem is also co-recursively enumerable complete.

The new mechanism is an effective finite-forbidden blow-up closure and the preservation of JEP using cofinal point-determining graphs. It requires no reconstruction or changes of Braunfeld's tiling gadgets, and directly answers the source's precise restriction. Braunfeld's undecidability, wheel coding, and Bodirsky–Guzmán-Pro Proposition 3 are all prior, not new results here. We make no claim about the last question in Section 10 (tractability when all forbidden graphs are connected), about existence of NP-intermediate SPs, or about a dichotomy of computational complexity.

## 2. Definitions and false-twin quotient

All graphs finite, simple, undirected except the possible infinite CSP template. F-free means no induced copy of any graph in F. A class is hereditary if closed under induced subgraphs, and has JEP if every pair of members embeds as induced subgraphs into a common member.

The source uses "twins" for distinct nonadjacent vertices with equal open neighborhoods (false twins). A graph is point-determining (PD) if it has no such twins. Adjacent vertices never have equal open neighborhoods in a loopless graph. Genuine blow-ups substitute each vertex by a nonempty independent fiber, putting complete bipartite edges between fibers precisely for edges of the original graph. This is exactly source's iterated false-twin addition. Co-blow-ups (clique fibers) are not needed here.

For a graph G, let Q(G) be the quotient graph on equivalence classes of equality of open neighborhoods. Each fiber is independent and across any two fibers adjacency is complete or absent, so Q(G) is well-defined. Choosing one representative per class gives an induced copy of Q(G) in G, and G is a blow-up of Q(G). Moreover, Q(G) is point-determining: if two different fibers had equal open-neighborhood classes in the quotient, the original open neighborhoods, each a union of whole fibers, would be identical, contradiction. Empty graph is handled by empty quotient.

For any induced embedding of a PD graph A into G, composing with the quotient map G→Q(G) gives an induced embedding of A into Q(G). Indeed if two distinct images merged into the same false-twin fiber, their adjacencies to every vertex in the image would agree, and the originals would be false twins in A, contradiction. With distinct fiber images all adjacency and nonadjacency is preserved because cross-fiber edges are exact all-or-none.

For a hereditary class C, define its blow-up closure C^↑ as the class of all independent-fiber blow-ups of members. Then

    G belongs to C^↑ iff Q(G) belongs to C.

The forward direction follows by choosing one representative of every ultimate twin fiber in a base graph (distinct original false twins may merge further), so quotient is an induced subgraph of the base. More explicitly if G is a blow-up of H∈C, every nonempty fiber of H maps to a single quotient vertex, and distinct quotient fibers have distinct representatives in H; thus Q(G) embeds into H. The reverse follows since G a blow-up of quotient. The empty case is harmless. The closure is hereditary because an induced subgraph of a blow-up is itself a blow-up of an induced subgraph of the base (delete empty fibers); preserved under blow-ups by composition.

## 3. Effective finite point-determining forbidden list

The following lemma gives the entire effective construction.

**Lemma (small PD completion inside a PD host).** Let P be a PD graph containing a specified induced subgraph F of order f≥1 (F itself need not be PD). Then P contains a PD induced subgraph H of order at most 2f−1 which contains an induced copy of F.

Proof. Start with S equal to the f vertices of the given F. Restrict the adjacency rows of those f distinguished vertices to coordinates S; partition them according to equal restricted rows. If two distinct distinguished vertices have equal restricted rows, their full neighborhood rows in P differ because P is PD. Choose any vertex w of P distinguishing them. It lies outside S, since all S coordinates agreed. Adjoin w to S. This refines the partition of distinguished rows and splits at least one block; it never merges blocks. After at most f−1 steps, all f distinguished vertices have distinct adjacency rows on S. Thus |S|≤2f−1. Take the false-twin quotient Q(P[S]), which is isomorphic to an induced subgraph of P[S] (one vertex per fiber). It is PD and the f distinguished vertices belong to distinct fibers, so choose those exact f distinguished vertices as representatives of their fibers. Their mutual induced graph is unchanged. With representatives of other fibers arbitrary, the resulting induced subgraph is the required H. Note that added witness vertices need not themselves initially have distinct rows; taking the quotient only AFTER all original F vertices are distinguished is what avoids any issue with new false twins. QED.

Now let F={F_1,...,F_m} be a finite forbidden list with all f_i=|V(F_i)|≥1. Define the finite computable list P(F) as all PD graphs H of order between 1 and 2f_i−1 for at least one i, which have an induced copy of that same F_i. More formally, take the union over i of the finite lists of all PD graphs of order ≤2f_i−1 containing F_i induced. One may enumerate labeled simple graphs and test PD and induced embeddings by finite brute force; canonical labeling or duplicate removal is irrelevant. This is an effective computable transformation; no polynomial bound on list construction is claimed or needed for undecidability.

**Proposition.** For C=Forb(F), Forb(P(F))=C^↑.

Proof. If G contains a member H of P(F), the PD embedding projects injectively into Q(G); H contains some F_i induced, so Q(G) contains F_i and is not in C. Therefore G not in C^↑. Conversely if G not in C^↑, its PD quotient Q(G) contains some F_i induced. Apply the small completion lemma to P=Q(G), obtaining a PD H of order ≤2f_i−1 with F_i induced. Thus H belongs to P(F) and embeds into Q(G), hence into G by choosing representatives. So G is not P(F)-free. This proves both directions.

The exceptional list F empty gives all graphs, trivially already blow-up closed; if F contains the empty graph, Forb(F) is empty and can be handled separately. Our undecidability family has nonempty canonical members, hence no empty forbidden graph occurs. P(F) consists solely of point-determining graphs and its hereditary class is preserved by independent-fiber blow-ups as required.

## 4. Cofinality makes JEP invariant under blow-up closure

Say the PD members of a hereditary class C are cofinal if every A∈C embeds into a PD A^+∈C.

**Lemma.** If PD members are cofinal, C has JEP iff C^↑ has JEP.

If C has JEP and G,H are blow-ups of A,B∈C respectively, take a common induced supergraph D∈C of A,B. Blow up each vertex of D into an independent fiber large enough for corresponding fibers of both G and H (sum of their sizes suffices). The resulting graph belongs to C^↑; it contains G and H as induced subgraphs, indeed disjoint copies can be chosen if desired, by mapping each original fiber into the respective target fiber. Within A and B the D embeddings are injective and induced, so this is valid. Thus C^↑ has JEP, without cofinality assumption.

For converse assume C^↑ has JEP. For any A,B∈C, choose PD extensions A^+,B^+∈C by cofinality. They also belong to C^↑. Jointly embed them into some G∈C^↑. The quotient Q(G) belongs to C, and each PD extension projects to Q(G) by an injective induced embedding as proved in Section 2. Composing A,B embeddings into their extensions gives the desired common C member. Thus C has JEP.

Cofinality matters: for arbitrary hereditary C blow-up closure may lose constraints on false-twin multiplicities, so this lemma does not claim unrestricted preservation of JEP. The source reduction below, however, has precisely the cofinality required.

## 5. Braunfeld's actual output classes have PD cofinality

Use Braunfeld arXiv:1903.11932v4, Section 4. For a tiling instance T, Theorem4.17 constructs effectively a finite list F_T defining a nonempty hereditary pure graph class C_T whose JEP is equivalent to existence of a tiling. The mechanism is explicit: start with a finite-unary-predicate graph class from Proposition3.2, add a dummy color and forbid uncolored vertices as in Theorem4.17, and use Definition4.4 to encode each colored vertex by an attached private wheel G_i=W_(2i+5). These wheels have an odd rim of length at least 7, their centers are the basepoints, and their non-base vertices are adjacent only within that wheel.

Lemma4.13 states that every graph in the pure forbidden class neg(hat G union H_1 union H_2) embeds into a wheel-encoded member of hat(neg G); Lemma4.14 and Theorem4.17 use exactly this class, with the chosen wheel antichain in Notation4.15. In particular, every A∈C_T has an extension in C_T of the form hat A' as in Definition4.4. This is the exact cofinality property needed; it follows from the stated lemma without modifying any of Braunfeld's finite constraints or deciding the tiling.

We verify that every such encoded graph is PD. In a wheel W_m with m≥7, every rim vertex has degree 3, consisting of its center and the two adjacent rim neighbors. Two distinct rim vertices of the same wheel have different rim-neighbor pairs: in a cycle of length m≥5, two distinct vertices cannot have identical neighbor pairs (the two pairs would form an entire four-cycle, impossible). Rim vertices in different attached wheels have different private neighbors, so cannot be twins. A center has degree at least m≥7, hence cannot be a twin of a rim vertex of degree3. Distinct centers have disjoint private rim sets, each adjacent to its own rim and not the other's, so have distinct neighborhoods. These cases exhaust all vertices. (The empty graph, if among members, is PD trivially.) Thus hat A' is point-determining. Every A∈C_T has such a PD extension: PD members are cofinal.

There is also a direct narrower verification of the reverse implication without full cofinality: all finite restrictions of Braunfeld's canonical colored models, after full private wheel attachment, are PD; any common blow-up quotient must jointly embed each pair, and first-order compactness gives joint embedding of both complete canonical models, from which his Section3.6 extracts a tiling. The cofinality lemma above is stronger and avoids this additional compactness argument.

## 6. Final undecidability transfer

Given tiling instance T, compute Braunfeld F_T. Compute P(F_T) by Section3, a finite list of PD forbidden induced subgraphs. Then, by Sections3–5,

    Forb(P(F_T)) has JEP
    iff C_T^↑ has JEP
    iff C_T has JEP
    iff T admits a tiling.

This computable many-one reduction proves Theorem A. Plane Wang tiling is co-r.e.-complete (the standard Berger domino problem; see also Jeandel, [The Periodic Domino Problem Revisited](https://members.loria.fr/EJeandel/publis/undec.pdf), p.9, proof sketch of Theorem 5 and footnote 2, and the direct [Wang tiling source overview](https://edemaine.github.io/translation-tiling-paper/paper.pdf), §2, p.3). Existence of a quadrant tiling and a plane tiling are equivalent by translation and finite compactness, and Wang edge-color rules encode directional adjacency constraints effectively. Braunfeld Section 2 explicitly notes the co-r.e. property; hence hardness is co-r.e.-complete under computable reductions. Membership in co-r.e. on finite forbidden lists: to refute JEP enumerate all finite A,B in the class; any common induced supergraph has an induced subgraph on the union of their images, of size at most |A|+|B|, still in the hereditary class. Therefore nonexistence of a joint embedding for a specified finite pair is decidable by finite exhaustive graph enumeration. Non-JEP is r.e. by searching all pairs. If one prefers to avoid relying on the co-r.e.-completeness refinement of ordinary plane tiling, the unconditional undecidability conclusion follows solely from Braunfeld Theorem2.1 and remains unchanged.

Now let C'=Forb(P(F_T)). It is nonempty, hereditary and blow-up closed by construction, thus split-blow-up preserved in the source's sense (choose all independent fibers). By Bodirsky–Guzmán-Pro Proposition3, SP(C') is a CSP iff C' has JEP. Equivalently use their Corollary5 in one direction, and closure of CSPs under disjoint unions of partially prescribed complete colored graphs to force JEP in the other. No need for a finite or omega-categorical template: their proposition characterizes any two-edge-coloured graph template, and countable universals are available whenever finite hereditary C' has JEP. Consequently

    SP(Forb(P(F_T))) is a CSP
    iff T admits a tiling.

This proves Theorem B and the co-r.e. characterization on the restricted lists. The source meta-question allows arbitrary finite forbidden lists, so the negative answer on this more restrictive subclass answers it in full. Exact interpretation of "CSP" is source equality as languages of partial red/blue edge constraints, not just complexity equivalence; source Proposition3 ensures that distinction.

## 7. Prior and exact limits

This proof is a synthesis of two named prior results with a finite closure lemma and exact cofinality observation, not a new proof of tiling undecidability, Braunfeld's JEP theorem, or Bodirsky–Guzmán-Pro's structural equivalence. The original Braunfeld classes intentionally include finite non-PD obstructions from their gadget constraints; we do not assert those lists were already point-determining. The explicit P(F) construction supplies a new effective replacement list and uses wheel-PD cofinality to preserve JEP. No claim of preserving JEP for arbitrary hereditary C without cofinality. The transformation may have extremely large list size; undecidability requires only computability.

Latest arXiv:2510.09128v2 clearly retains the question in §10. Direct source-ID and author-keyword targeted recent searches for a point-determining Braunfeld solution and indexed specialist archives, and live user-repository code query for '2510.09128 Braunfeld sandwich', found no exact competing solution. Registry coverage is incomplete; priority provisional. No Lean, external review or priority claim.  or contact.
