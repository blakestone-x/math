# Stable vertex cutset counting modulo every fixed modulus: sharp planar bipartite subcubic hardness

## Abstract

For a graph \(G\), let \(\mathrm{SC}(G)\) count its independent vertex sets whose deletion leaves at least two nonempty connected components. For **every fixed integer modulus \(m\ge2\)**, deciding whether \(\mathrm{SC}(G)\) is nonzero modulo \(m\) is \(\mathrm{Mod}_m\mathrm P\)-complete on connected simple **planar bipartite** graphs of maximum degree at most three, under deterministic polynomial-time many-one reductions. At degree two the exact integer count is polynomial-time computable. This complements but does not follow from either the sharp integer counting hardness on subcubic planar line graphs [C] or our separate all-moduli matching edge cut result [M]. We prove a modular independent-set degree reduction using an even-length path with three pendant corrections, whose exact transfer is the negative of the ordinary independent-set edge matrix. A single pendant cycle and path then cancel, modulo \(m\), precisely those attachment choices which would preserve an original connected remainder. The construction counts arbitrary stable cutsets, not inclusion-minimal or minimum stable cutsets, and does not address the historically open degree-four **existence** problem.

## 1. Definitions and theorem

Let \(G\) be a finite simple undirected graph. An independent set is a vertex subset containing no adjacent pair. A stable vertex cutset is an independent set \(S\) such that \(G-S\), the induced graph on its complement, contains at least two nonempty connected components. The empty or a one-vertex remainder is not counted as disconnected. We count the actual sets \(S\), not ordered decompositions of the remaining vertices.

Let \(\mathrm{Mod}_m\mathrm P\) denote languages recognized by a nondeterministic polynomial-time machine with a number of accepting paths nonzero modulo \(m\), including composite m.

**Theorem 1.** For each fixed \(m\ge2\), deciding whether \(\mathrm{SC}(G)\not\equiv0\pmod m\) is \(\mathrm{Mod}_m\mathrm P\)-complete under deterministic polynomial-time many-one reductions, even on connected simple planar bipartite graphs of maximum degree three. For maximum degree two the exact ordinary integer count is computable in polynomial time.

Membership follows by guessing a vertex subset once and verifying it is independent and its induced complement has at least two nonempty connected components. The degree-two upper bound is the preceding exact result [C, §6]: for a path on \(n\ge3\) vertices the count is \(F_{n+2}-4\), because a stable set disconnects precisely if it includes an internal vertex; the other independent selections consist of arbitrary subsets of the two endpoints. For a cycle on \(n\ge3\) vertices it is \(F_{n-1}+F_{n+1}-n-1\), because an independent set disconnects the cycle exactly from size two onward. Paths on at most two vertices have count zero. Here \(F_0=0,F_1=1,F_{j+2}=F_{j+1}+F_j\). The subcubic existence problem itself is elementary from the known density theorem (for \(n\ge8\), \(3n/2\le2n-4\)); general degree-four existence remains open in the original literature [L,R]. It is not implied or resolved by our modular counting theorem.

The exact integer degree-three result [C] counted stable cutsets on planar claw-free perfect line graphs. That proof extracted the count of all matchings of a planar source, which is not a modular hardness result. The present proof first obtains a bipartite subcubic modular theorem and then uses a planar parsimonious source and neutral component joining in §5 to obtain the stronger planar bipartite promise for every fixed modulus. We do not claim modular hardness on the earlier claw-free/line-graph subclass.

## 2. Direct modular independent-set source, connectedness and trivial cases

We use \(I(J)\) for the total number of independent vertex sets of a graph \(J\), including the empty set. A direct modular SAT-to-independent-set count transfer was given in the separate matching-edge-cut companion [M, §2]; to make the source and connectedness restriction explicit we repeat it briefly here.

Given a CNF formula \(\Phi\), make adjacent literal vertices \(t_i,f_i\) for each variable. For each variable make a fresh clique of \(m-1\) helper vertices, every one adjacent to both its literal vertices. For each clause make another fresh clique of \(m-1\) vertices, every one adjacent to its satisfying literal vertices (the literal vertex chosen when that literal is true). There are no edges between distinct helper or clause cliques. Repeat literal occurrences make only one neighbor of the relevant type. For each independent selection of literal vertices, an auxiliary clique is blocked if a literal neighbor is selected (one extension, selecting none); otherwise it has exactly \(m\) independent choices (none or one of \(m-1\) vertices). Therefore the extension count modulo \(m\) is one exactly when all such cliques are blocked, and zero otherwise. The variable helpers force selection of one of its literals, and their mutual literal edge prevents both. Clause helpers force exactly satisfaction of the clauses. Thus
\[
                           I(J_\Phi)\equiv\#\mathrm{SAT}(\Phi)\pmod m.       \tag{1}
\]
This is a direct modular reduction, not an inference from exact #P-completeness or an assumption of parsimoniousness for another source.

We may require the resulting simple graph to be connected with at least one vertex of degree at least two. Starting from any CNF formula with \(r\ge1\) variables and no empty clause, append the tautological clauses
\((x_i\vee\neg x_i\vee x_{i+1})\) for \(1\le i<r\). They impose no restriction on the set of satisfying assignments. The graph of literal pairs and their variable helpers has one connected piece for each variable; every appended tautological-clause clique is attached to both pieces for its two adjacent variable indices. Every original nonempty clause clique is attached to at least one literal vertex. Thus the whole \(J_\Phi\) is connected. Each literal vertex is adjacent to its partner and its \(m-1\ge1\) variable helper vertices, so at least one vertex has degree at least two; indeed every literal vertex does. No isolated vertices arise. Repeated occurrences in appended clauses do not matter.

If the given formula includes an empty clause, its number of satisfying assignments is zero, so the final stable-cutset decision instance can be a fixed connected graph \(K_2\) with count zero. If the formula has no variables, its count is either zero (an empty clause exists) or one (the empty formula), directly decidable; for the latter use \(P_3\), whose sole stable cutset is its middle vertex. These graphs satisfy the promised bipartite subcubic restriction. In the nontrivial case the connected reduction above is available regardless of whether \(\Phi\) is satisfiable. The standard parsimonious verifier-to-CNF transformation supplies the reduction of every \(\mathrm{Mod}_m\mathrm P\) language to nonzero satisfiability count modulo \(m\): nondeterministic choices and all uniquely determined auxiliary gate variables encode each accepting path exactly once. No change of residue or extra accepting path is needed for the present stable-cutset problem.

## 3. Bipartite subcubic independent-set degree reduction over an arbitrary residue ring

We work modulo the fixed integer \(m\ge2\). The ordinary independent-set edge interaction matrix, indexed by bits 0 (unselected) and 1 (selected), is
\[
 A=\begin{pmatrix}1&1\\1&0\end{pmatrix}.
\]
For a path of length L between two fixed endpoint spins, summing over internal spin labels multiplies these transfer matrices; the conditional independent-set count is the corresponding entry of \(A^L\). This follows directly by the definition of matrix multiplication and does not require diagonalization. For \(r\ge1\),
\[
 A^r=\begin{pmatrix}F_{r+1}&F_r\\F_r&F_{r-1}\end{pmatrix}        \tag{2}
\]
by induction.

### 3.1. Equality period and a signed internal weight

The Fibonacci pair recurrence \((x,y)\mapsto(y,x+y)\) modulo \(m\) is a permutation of the finite state space \((\mathbb Z/m\mathbb Z)^2\), with inverse \((u,v)\mapsto(v-u,u)\). Its orbit of \((0,1)\) returns to its initial state in at most \(m^2\) steps. Choose an even positive multiple \(P\ge6\) of that period, e.g. six times the period. Then
\[
 F_P\equiv0,\quad F_{P+1}\equiv1,\quad F_{P-1}\equiv1,\quad
 F_{P-2}\equiv-1 \pmod m,\qquad A^P\equiv I_2.                  \tag{3}
\]
The last two Fibonacci residues follow by backward recurrence, so are valid equally for composite m. Thus a fresh even-length \(P\) path between endpoint gadgets implements exact equality **of conditional counts modulo \(m\)**: response one if endpoint inclusion bits agree, zero otherwise.

A pendant path of t fresh vertices attached at a specified existing vertex \(x\) has conditional independent-set count \(F_{t+2}\) if \(x\) is unselected, and \(F_{t+1}\) if \(x\) is selected (its adjacent new first vertex is then forced unselected, reducing the independent choices to a path on \(t-1\) vertices). For \(t=P-3\ge3\) these counts are, by (3),
\[
  F_{P-1}\equiv1,\qquad F_{P-2}\equiv-1\pmod m.
\]
Consequently this unweighted pendant path supplies the diagonal transfer factor
\[
                             D=\operatorname{diag}(1,-1)       \tag{4}
\]
for the inclusion bit of its attachment vertex, modulo \(m\). This negative entry is a residue of an actual nonnegative integer count, not a negative number of configurations.

### 3.2. Even-path interaction equals the original edge interaction up to a unit

Consider a path of length four between two endpoints, with its three internal vertices each bearing a disjoint pendant path of \(t=P-3\) fresh vertices as above. For fixed endpoint bits, internal choices and pendant selections give the exact conditional matrix modulo m
\[
             A D A D A D A=-A.                                \tag{5}
\]
For explicit verification, \(A D A=\bigl(\begin{smallmatrix}0&1\\1&1\end{smallmatrix}\bigr)\), and multiplication by \(D A\) gives \(-D\). Multiplying once more by \(D A\) yields \(-A\) since \(D^2=I\). All these are ordinary integral matrix identities after substituting D, so they apply in every target ring including even moduli.

This realizes precisely the original independent-set edge constraint (forbid both endpoint bits one, allow all others) up to the common residue factor \(-1\), while the physical path connecting the endpoints has **even** length. All three internal interaction vertices have degree three (two path neighbors and one pendant-path neighbor); pendant vertices have degree at most two. Endpoints each receive only one incidence from this interaction, not three. The graph of this gadget is a tree, and its fresh pendant and internal vertices can be assigned the alternating bipartition given equal fixed bipartition sides for the two endpoints.

### 3.3. Constructing the connected subcubic bipartite source H

Take the connected simple source \(J=J_\Phi\) from §2, and for each of its vertices \(u\) of degree \(d\ge1\) create a path of d distinct copies, one copy per incident source edge. Consecutive copies are connected by an equality path of length \(P\) from §3.1. All internal vertices of different equality paths are fresh. For each labeled original edge \(uv\), connect its two designated occurrence copies by the decorated length-four interaction path of §3.2, again with all internal and pendant vertices fresh.

Each occurrence copy has at most two incident equality paths and exactly one incident interaction path, hence degree at most three. Equality-path interior vertices have degree two, and the decorated edge gadget is already subcubic. The graph \(H\) is connected because every copy path for an original vertex is connected and all of the original intervertex incidences have connecting paths. All copies, not just copies of a common variable, can be placed on the same fixed side of the graph's bipartition: all equality paths have even length \(P\) and all interaction paths have even length four. Pendants extend this bipartition by alternation. Thus \(H\) is simple, connected, bipartite and subcubic, even if \(J\) was not bipartite. The source \(J\) has a degree at least two vertex, so its copy network contains an equality path with a degree-two internal vertex \(h\); choose such a vertex and retain its identity for the attachment in §4. It has at least one original neighbor, in fact exactly two in \(H\). The construction is of polynomial size for fixed m because \(P\le6m^2\), and the number of occurrence copies, equality paths and decorated edge paths is linear in \(|E(J)|+|V(J)|\).

To compute its residue, condition on all occurrence-copy bits. The count of choices of the remaining vertices factors over the disjoint equality and interaction paths with their pendants. Modulo \(m\), the equality paths force all copies of each original vertex to have the same inclusion bit, with conditional count one by (3). For such common bits, every original source-edge interaction contributes its entry of \(-A\) by (5). The zero entries vanish exactly for source-edge endpoint bits both one; all other entries equal \(-1\). The surviving assignments are exactly original independent sets, and each has one common unit factor \((-1)^{|E(J)|}\). Thus
\[
                        I(H)\equiv (-1)^{|E(J)|} I(J)\pmod m.         \tag{6}
\]
Multiplication by \(-1\) or \(1\) is invertible for every modulus \(m\ge2\), so this preserves the nonzero predicate. The proof uses modular zero weights arising from actual counts; it does not assert that illegal occurrence assignments are impossible over the integers. In particular no nonunit divisions are used.

## 4. A pendant cycle cancellation gadget for stable cutsets

It remains to transfer \(I(H)\bmod m\) to the stable-cutset count of a single graph while preserving both the degree and bipartite promises. We give an exact identity that also explains why a pendant path suffices for parity.

Let \(H\) be connected with a marked vertex \(h\) of degree two, such as the graph from §3. Write \(I_0(H,h)\) and \(I_1(H,h)\) for the numbers of independent sets of \(H\) not containing, respectively containing, \(h\). Let \(d_0(H,h)\) count stable cutsets of \(H\) avoiding \(h\). Take a fresh simple cycle \(C_k\) with marked vertex \(w\), and connect \(h\) to \(w\) by a path of length L≥1 with \(L-1\) fresh internal vertices. Call the resulting graph \(G\). No other edges join the old and new vertex sets. The attachment consists of \(C_k\) plus the \(L-1\) connecting vertices outside \(H\). For a fixed independent set of \(H\), let \(M_0(L)\) or \(M_1(L)\) be the total number of ways to choose an independent subset of the attachment, depending on whether \(h\) is absent or present in the old selected set. We will choose \(k\) even and at least four.

### 4.1. Exact connectivity accounting

If \(h\) is not selected and the old remainder \(H-S\) is disconnected, then the full remainder cannot be connected: every new path from the attachment to the old graph passes through the single retained vertex \(h\), and thus cannot join the other old components. All \(M_0(L)\) attachment choices give a stable cutset.

If \(h\) is not selected and \(H-S\) is connected, then the full remainder is connected **exactly** for the following k attachment choices: select no connecting-path vertex, select no \(w\), and select none or a single one of the other \(k-1\) cycle vertices. To see necessity, selecting any internal path vertex separates the far end from \(H-S\); its next neighbor along the path toward the cycle survives because the set is independent, including the case that the next is \(w\). If \(w\) itself is selected, its cycle neighbors survive and the entire retained cycle remainder is disconnected from the old graph. Thus no path vertex or \(w\) may be selected. With these vertices retained, the cycle still attached at \(w\) must have a connected induced remainder. In a cycle deleting an independent set of at least two vertices creates at least two nonempty path components (the selected vertices are nonadjacent, hence all intervening portions are nonempty). Deleting no vertex or just one retains a connected cycle or path containing \(w\). These are precisely the stated k choices, which are all independent and connected to \(h\). No other connectivity constraints arise across the attachment. Consequently exactly \(M_0(L)-k\) of the choices produce stable cutsets in this case.

If \(h\) is selected, at least one original neighbor of \(h\) survives, since \(H\) has \(d_H(h)=2\) and the old set is independent. Also the first vertex of the attached path (or \(w\) when \(L=1\)) survives. With \(h\) deleted no edge joins the two retained parts; hence every one of the \(M_1(L)\) attachment choices produces a stable cutset. Both sides are nonempty, so this does not rely on any convention about empty disconnected graphs.

Combining these mutually exclusive cases gives the exact integer identity
\[
 \begin{split}
 \mathrm{SC}(G)
 &= d_0 M_0(L)+(I_0-d_0)(M_0(L)-k)+I_1 M_1(L)\\
 &=(M_0(L)-k) I_0 + k\,d_0 + M_1(L) I_1 .
 \end{split}                                                        \tag{7}
\]
This is a single output graph, not a subtraction of several unknown residues. We will choose parameters so the unknown \(d_0\)-coefficient vanishes and both independent-set coefficients become one modulo m.

### 4.2. Exact choice of cycle and path length

Take the same even period \(P\ge6\) from (3). Let \(k=mP\), so k is even, at least four, a multiple of \(m\), and a multiple of the Fibonacci period. In particular \(F_{k}=0,F_{k+1}=F_{k-1}=1\) modulo \(m\). The independent-set count of the cycle is \(F_{k-1}+F_{k+1}\): condition on \(w\) unselected (path of \(k-1\) vertices, count \(F_{k+1}\)) or selected (its two neighbors forced absent, leaving a path of \(k-3\) vertices, count \(F_{k-1}\)). The count when \(w\) is forbidden is \(F_{k+1}\). Hence for direct bridge length \(L=1\),
\[
        M_0(1)=F_{k-1}+F_{k+1}\equiv2,\qquad
        M_1(1)=F_{k+1}\equiv1\pmod m.                         \tag{8}
\]
Increasing the connecting path length by one inserts a fresh first vertex adjacent to \(h\), between \(h\) and the previous first attachment vertex. With \(h\) unselected this new vertex may be unselected (then the old attachment has \(M_0(L)\) choices) or selected (then the old attachment has \(M_1(L)\) choices). With \(h\) selected the new first vertex is forced unselected and the old attachment has \(M_0(L)\) choices. Therefore exactly
\[
                    (M_0(L+1),M_1(L+1))
                       =(M_0(L)+M_1(L),M_0(L)).              \tag{9}
\]
From (8), modulo m this gives \((M_0(L),M_1(L))=(F_{L+2},F_{L+1})\) for all \(L\ge1\) (the indexing starts at \(F_3=2,F_2=1\)). Set \(L=P\). Then
\[
                M_0(P)\equiv1,\qquad M_1(P)\equiv1,\qquad
                k\equiv0\pmod m                            \tag{10}
\]
by (3). In (7) these residues give the **exact congruence**
\[
                         \mathrm{SC}(G)\equiv I_0+I_1=I(H)\pmod m.     \tag{11}
\]
This proves the desired modular cancellation even if there are exponentially many stable cutsets already inside \(H\); no assumption about them was made.

The graph \(G\) remains connected and simple. At the sole old attachment vertex \(h\), degree increases from two to three; the cycle vertex \(w\) becomes degree three; all newly inserted path vertices have degree two; all other old and new vertex degrees are unchanged. Thus the maximum degree is at most three. The cycle is even and the new connecting component is joined at a single old vertex, so choosing its bipartition consistently along the connecting path extends the old graph's bipartition. Both \(k,L\) depend only on fixed \(m\), so its size is polynomial. We make no new planarity or claw-free claim for this attachment applied to the source from §3.

### 4.3. Smaller parity-only check

For \(m=2\), a smaller sufficient attachment is just a pendant path of three new vertices. If \(h\) is not selected, there are \(F_5=5\) independent choices on the attachment, exactly two of which (none selected or only the final leaf) leave its remainder connected to \(h\). If \(h\) is selected, the first new vertex is forced absent from the independent selection, giving \(F_4=3\) attachment choices, and every one disconnects the old and new remainders as above. The analogue of (7) is then
\[
                 \mathrm{SC}(G)=3I_0+2d_0+3I_1
                              \equiv I(H)\pmod2.
\]
Also the ordinary independent-set matrix obeys \(A^3=I\) modulo two, allowing undecorated length-four interaction paths (A^4=A) and even length-six equality wires in §3, so a particularly elementary parity construction exists. The full proof uses the cycle-period cancellation (7)–(11) and the signed internal weights (3)–(5) to treat every fixed composite or prime modulus uniformly. No separate parity-only result is needed.

## 5. Strengthening to planar bipartite subcubic graphs

The preceding construction with a general connected CNF source already proves the fixed-modulus bipartite theorem. We now prove the sharper **planar** promise without inferring modular hardness from an integer #P-hard planar count. This uses a parsimonious planar formula source, planar realization of the independent-set interactions, and an exact unit-weight connector to make the final graphs connected.

### 5.1. Parsimonious planar positive exact-one source

Hunt–Marathe–Radhakrishnan–Stearns [HMRS] prove in their Theorem 3.2 a parsimonious reduction from 3SAT to planar 3SAT (via explicitly parsimonious crossover gadgets), and in Theorem 3.8 planarity-preserving parsimonious reductions from 3SAT to a list of exactly-one variants including their \(1\)-Ex3MonoSat (positive exactly-one-in-three satisfiability). Their Corollary 3.11 explicitly includes the planar positive exactly-one count. The original actual theorem states parsimoniousness, not merely #P-completeness. Composing the two parsimonious reductions supplies the appropriate planar source from every \(\mathrm{Mod}_m\mathrm P\) verifier's exact CNF count, using the usual preliminary 3SAT encoding. Consequently the nonzero count modulo \(m\) of satisfying assignments requiring precisely one true variable in each positive three-literal clause, with planar variable–clause incidence graph, is \(\mathrm{Mod}_m\mathrm P\)-hard. We do not assume the formula is connected; connectivity is handled in §5.3.

Let \(\Psi\) be such a planar positive exactly-one instance. Its incidence graph has a planar embedding (one can obtain one by a polynomial-time planarity algorithm if not supplied). Put one independent-set variable vertex for each Boolean variable. In a small disk for each clause, put three distinct occurrence vertices at its three entering incidence ports, the edges of their triangle, and an extra center adjacent to all three. This is a planar \(K_4\) with the three occurrence vertices on the outer face of its disk, in the cyclic order of the incident formula edges. To the center attach a pendant path of \(P-3\) new vertices, drawn in one internal triangular face. By (4), the two conditional counts of its pendant path are respectively one and minus one modulo \(m\) depending on the center's selection bit. Connect each occurrence vertex to its associated variable vertex along the respective incidence corridor by a fresh equality path of length \(P\), whose transfer is \(A^P=I\) modulo m by (3). All such corridors and clause/variable disks can be disjoint except for their designated endpoints. If a clause notation permits repeated occurrences of the same variable, use distinct occurrence ports and parallel close incidence corridors, still planar after subdivision; exactly one true occurrence still has the same interpretation. The cited reduction can use three distinct literals and fresh auxiliary variables as in its construction.

The resulting undirected unweighted intermediate graph \(J\) is simple and planar, although it need not be bipartite or subcubic yet. Its conditional count argument is exact. Condition on the variable vertices' inclusion bits. The equality paths enforce the occurrence bits of their variables with coefficient one modulo \(m\). The triangle at each clause permits at most one selected occurrence. If exactly one is selected the center is forced unselected, with pendant weight one. If none is selected the center is optional, giving total weight \(1+(-1)=0\bmod m\). Thus each clause has residue one exactly if the assigned positive variables satisfy the exactly-one clause, zero otherwise. Clause center/pendant choices and occurrence-wire choices are independent once the variable bits are fixed. We obtain
\[
                         I(J)\equiv\#\mathrm{1Ex3MonoSAT}(\Psi)\pmod m.      \tag{12}
\]
There is no division by a count of truth assignments or unproved multiplicative factor. Isolated Boolean variables, if present, are isolated graph vertices and contribute their factor two through the same conditional count identity. A formula with no clauses can be handled directly by computing \(2^r\bmod m\) and returning the fixed yes-instance \(P_3\) or no-instance \(K_2\) of stable-cutset nonzero decision. Thus for the construction below assume at least one clause, so some component of \(J\) has edges and a vertex of degree at least two.

### 5.2. Planarity-preserving degree reduction

Apply §3.3 to each connected component of \(J\) that has an edge. To see that planarity is preserved, at each original vertex take a small disk in its planar embedding with marked incidence positions ordered cyclically. Put one occurrence copy at each incidence position inside the disk. Draw the consecutive equality paths close to the boundary in that cyclic order, using a path rather than closing a cycle, and connect each copied incidence to its original exterior corridor. These paths can be made mutually disjoint except for consecutive endpoints; all original incidences reach their corresponding copy without crossings. For each original edge, draw the decorated length-four replacement path within its original corridor, and draw its three pendant paths in disjoint narrow strips or small local disks along that corridor. Adding pendant paths preserves planar embeddability. The replaced graph is simple because every path has fresh internal vertices and each incidence uses a separate copy. As already proved, all copies can be placed on the same bipartition side, and every equality/interaction path has even length; pendant paths extend this bipartition. Its maximum degree is three. Isolated vertices of \(J\) are retained as isolated one-vertex components. The modular identity (6) applies componentwise, including isolated vertices (which retain their own independent-set factor). Thus for the possibly disconnected union \(H_0\),
\[
                              I(H_0)\equiv(-1)^{|E(J)|}I(J)\pmod m.          \tag{13}
\]

We record two useful geometric degree facts about these planar components. In a component with some edge, there is an original edge on the outer face of the chosen planar embedding. Its length-four decoration has a pendant path at each interior vertex, of length \(P-3\ge3\). These pendant paths can be laid out on either adjacent side of the edge corridor, since none connects to another vertex outside its own point of attachment. Choose one pendant path on the exterior side of this outer edge. Its final leaf lies on the outer face, has degree one, and can later receive at most two additional connector edges. An isolated component itself consists of a degree-zero vertex, also on its outer face. In the component arising from a clause there is an intermediate original vertex of degree at least two. Its copy network contains a fresh length-\(P\) equality path whose internal vertices have degree two. Reserve one such internal vertex \(h\) for the final stable-cutset attachment, independently of the exterior connector leaves. If desired choose the middle equality-path vertex, which is not a pendant leaf. No reserved attachment vertex is spent in the connectivity operation below.

### 5.3. Neutral modular joining of components

We cannot simply join components by ordinary edges: for modular counting, especially composite moduli, multiplying unknown independent-set residues or changing them by connectivity constraints would not supply the desired single many-one reduction. Instead connect the components by a two-terminal gadget with unit conditional count for **every** pair of endpoint bits.

Take two endpoints and connect them by a length-two path with one fresh middle vertex. At that middle vertex attach a pendant path of \(P-1\) new vertices. Its conditional weights are \(F_{P+1}\equiv1\) if the middle is unselected and \(F_P\equiv0\) if selected. Therefore the effective transfer matrix on its two endpoints is
\[
              A\operatorname{diag}(1,0)A
                         =\begin{pmatrix}1&1\\1&1\end{pmatrix}
                               \quad \pmod m.                               \tag{14}
\]
Every endpoint pair has weight exactly one modulo m, including simultaneous selection of both endpoints. This is possible because there is no direct edge between the endpoints. The middle vertex has degree three, and its pendant vertices degree at most two. The length-two connecting path requires the endpoint vertices to be on the same side of the graph's actual bipartition, which can be arranged by independently flipping each component's bipartition.

Place the planar components of \(H_0\) in disjoint disks along a line, using their exterior-face connector leaves (the isolated vertex itself when needed) as ports accessible from the exterior. Choose their order arbitrarily and connect consecutive components by the gadget (14), all new vertices fresh. At an interior component of this chain two such new paths may meet its **same** chosen exterior leaf. This is harmless: each attachment adds one incident edge, so an original degree-one leaf becomes degree at most three (or an original isolated vertex degree at most two). The graph remains simple and bipartite since these length-two paths join distinct components, all chosen ports can be on one common bipartition side by component flips, and the middle pendants each extend the alternation. It is planar: the chosen port lies on the exterior face of its component and can be accessed from two disjoint exterior directions for the two neighboring disks; place the disjoint chain corridors outside the disks with no crossings, and each new pendant path in a small neighborhood of its middle vertex. If only one component exists no connectors are used. The resulting graph \(H\) is connected and subcubic. The reserved equality-path vertex h remains of degree two.

For fixed independent-set bits on every vertex of the old components, the connector internal choices are disjoint and their conditional residues are all one by (14). Thus summing over independent choices of the old components introduces no restriction and multiplies their original total residues exactly as before. We obtain the single graph identity
\[
                             I(H)\equiv I(H_0)\pmod m.                        \tag{15}
\]
This holds also with any isolated variables and with any number of connected components, and does not require the residues of their separate counts to be units. In particular the argument avoids invalid inference from testing disconnected components individually for nonzero residue modulo a composite modulus.

Finally attach the length-\(P\) path and even cycle \(C_{mP}\) of §4 at the reserved degree-two vertex h, using any face incident to h and fresh vertices inside a small free subregion of that face. This adds a planar connected structure through a single vertex, so planarity is preserved as well as the previously checked subcubic and bipartite promises. The exact identities (11)–(15) give
\[
           \mathrm{SC}(G)\equiv(-1)^{|E(J)|}
                   \#\mathrm{1Ex3MonoSAT}(\Psi)\pmod m.                      \tag{16}
\]
The multiplier is a unit independently of modulus primality. All path lengths and pendant-cycle sizes are constants for fixed m, and the planar embedding manipulations and component chain are polynomial-size graph constructions. The resulting many-one reduction uses the parsimonious planar positive exactly-one SAT source and preserves its nonzero count. It proves the full planar bipartite promise in Theorem 1. We do not infer this stronger class from the earlier nonplanar modular SAT helper-clique source or the exact integer planar line-graph theorem.

## 6. Completion, complexity and prior scope

For a nontrivial modular verifier instance, construct the connected simple source \(J\) of §2, then the bipartite subcubic \(H\) of §3 and final graph \(G\) of §4. Equations (1), (6), (11) give
\[
                 \mathrm{SC}(G)\equiv(-1)^{|E(J)|}
                                  \#\mathrm{SAT}(\Phi)\pmod m.
\]
The multiplier is a unit for every modulus, so nonzero residue is preserved exactly. The direct trivial branches of §2 preserve the predicate too. This is a deterministic polynomial-time many-one reduction for each fixed modulus, not a rational interpolation or multiple-query residue reduction. The independent planar construction (12)–(16) strengthens it to planar bipartite graphs, completing Theorem 1 including all even and composite moduli.

[C] *Exact counting of matching cuts and stable cutsets: sharp subcubic hardness despite polynomial decision*, January 2, 2027. Mathematical core 28,840 bytes, frozen integrated parent 31,976 bytes. It establishes exact integer #P-completeness for stable cutsets on connected planar claw-free perfect subcubic line graphs by a different arbitrary-disconnecting-matching bridge theorem plus rational interpolation. Immutable https://github.com/blakestone-x/math/blob/bc91010f808102e8eadc9362443273d80d451c93/Graph-Theory/ChvatalLeMoscaMuller-XiaZhangZhao-MatchingCutStableCutsetCounting-SharpSubcubicHardness-BipartitePlanarLineGraphs-20270102/proof.md . We reuse only its elementary degree-two upper bound.

[M] *Counting matching edge cuts modulo every fixed modulus: sharp modular hardness on bipartite subcubic graphs*, January 2, 2027. Frozen integrated mathematical/source packet 24,604 bytes. It supplies the direct modular SAT-to-independent-set helper-clique argument (also re-proved in §2) and a different modular hardness theorem for **matching edge cuts crossing a bipartition**, not arbitrary disconnecting matchings or stable vertex cutsets. Immutable https://github.com/blakestone-x/math/blob/bc91010f808102e8eadc9362443273d80d451c93/Graph-Theory/Chvatal-MatchingCutModularCounting-AllFixedModuli-SharpSubcubicBipartiteHardness-FibonacciPeriodCenterPath-20270102/proof.md . Its modulo-two parity antecedent is subsumed there. We do not infer any stable-cutset count theorem from that cut relation.

[L] Van Bang Le, Raffaele Mosca and Haiko Müller, *On stable cutsets in claw-free graphs and planar graphs*, Journal of Discrete Algorithms 6 (2008), 256–276, DOI 10.1016/j.jda.2007.04.001, actual https://www.sciencedirect.com/science/article/pii/S1570866707000329 . They give polynomial existence algorithms for claw-free maximum-degree-four graphs and planar line graphs, and explicitly leave unrestricted maximum-degree-four existence open. The current given result is modular counting, not this decision problem.

[R] Johannes Rauch, Dieter Rautenbach and Uéverton S. Souza, *Exact and parameterized algorithms for the independent cutset problem*, Journal of Computer and System Sciences 148 (2025), 103598, DOI 10.1016/j.jcss.2024.103598, actual https://www.sciencedirect.com/science/article/pii/S002200002400093X . They expressly distinguish the long-standing degree-four decision problem and credit Chen–Yu's density theorem. We do not claim to solve it.

[HMRS] H. B. Hunt III, M. V. Marathe, V. Radhakrishnan and R. E. Stearns, *The Complexity of Planar Counting Problems*, SIAM J. Comput. 27 (1998), 1142–1167, DOI 10.1137/S0097539793304601, actual https://arxiv.org/pdf/cs/9809017 . Their Theorem 3.2 (PDF pp.5–6) explicitly gives parsimonious planarization, Theorem 3.8 (PDF p.10, lines 471–473 in the retrieved text) explicitly gives planarity-preserving parsimonious reduction to positive exactly-one Ex3MonoSat, and Corollary 3.11 names the planar count. We use the actual parsimonious statements to obtain modular hardness, not an integer count theorem alone. Their planar crossover and positive formula transformations are credited.

The independent-set path transfer matrix and Fibonacci sequences, periodicity over a finite ring, and the elementary pendant conditional counts are classical individually. The new combination is the signed decorated even edge interaction preserving the bipartite subcubic promise for modular independent-set counts, the cycle/path cancellation converting it by one graph query to stable-cutset nonzero-residue decision, and the resulting sharp every-fixed-modulus threshold. No claim about ordinary degree-four decision, line-graph or claw-free modular hardness, moduli growing binary-encoded with input, minimum/inclusion-minimal cutsets, or first independent-set complexity is made. Fresh current focused stable/independent cutset modular count queries and live full-record WRS 14,045/AIRR 5,353 (05:59 UTC) found only adjacent decision/kernelization/optimization work, not fixed-modulus nonzero count hardness. The Director's broad current own canonical StableCutset parity/modular gate found zero matching paths. Exact planar source [HMRS] and both published own parents are expressly credited. The previously known planar or degree-three existence algorithms are not duplicated.

The exact standalone diagnostic StableCutsetAllFixedModuli-SignedTransferAndCycleCancellation-ExactRegression-20270102.js (2,588 bytes) independently evaluates signed decorated-path edge entries, neutral connector entries and exact-one clause tables using direct spin/pendant dynamic programs and counts actual small pendant-cycle stable-cutset graphs by exhaustive subsets. All PASS: 119 moduli 2 through 120, 476 signed edge entries, 476 neutral connector entries, 952 clause configurations, and 18 exact enumerated attachment identities. This supplements the complete proof, not replaces it.

Prior and discovery independently cold HARD reconstructed the 24,618-byte full bipartite modular proof and separately the integrated 37,609-byte planar delta. Their audits verify integer/ring signs and periods, the connectivity cancellation identity, exact parsimonious planar source, clause K4 terminal layout, degree split disks, exterior leaves and neutral component chain, and final planar pendant attachment. Director final cold pending.


Director independently reconstructed the complete theorem and exact class promises on January 2, 2027; canonical full-tree gate at bc91010f808102e8eadc9362443273d80d451c93 checked before release.
