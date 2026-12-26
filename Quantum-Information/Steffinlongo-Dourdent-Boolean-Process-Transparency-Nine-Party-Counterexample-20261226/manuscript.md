# Nontransparent Boolean process functions: a relabel-invariant nine-party counterexample to Steffinlongo–Dourdent's transparency conjecture

**Status:** independently internally audited mathematical manuscript; publication priority and external review remain provisional. No experimental, physical-realizability, quantum-gravity, or general LOSupCC impossibility claim.

## Source and scope

A. Steffinlongo and H. Dourdent, *Simulating noncausality with quantum control of causal orders*, Physical Review Research 8 (2026), 013127, DOI 10.1103/9jss-yf1c, https://journals.aps.org/prresearch/abstract/10.1103/9jss-yf1c; arXiv:2502.15579 (v1 Eq. (12), v2 Eq. (13), published Theorem 1 Eq. (12)). Direct accessible v2 primary source https://arxiv.org/html/2502.15579v2, main text around Eq. (13), and Appendix C, defines Boolean process functions through a unique fixed-point condition for arbitrary local operations. Without global past means every coordinate function is nonconstant, with own output absent. The authors' explicit conjecture following their sufficient-condition theorem asks if every Boolean process function without global past satisfies the following transparency property: there is some party i such that whenever its input w_i is 1, changing its own output between 0 and 1 leaves the entire process value unchanged.

The ordinary bit-label convention matters, because the sufficient condition singles out 1. We disprove the literal statement already for a relabeled three-party Lugano function. More substantially, we disprove the version allowing arbitrary independent local input and output relabelings by constructing a nine-party Boolean process function. Its every party has output influence at both of its possible input values. This result concerns the universality of the stated sufficient criterion, not its validity when its assumptions hold, nor the necessity of that condition for LOSupCC. It does not prove that the associated NLWE basis cannot be measured by some other LOSupCC construction.

## Definitions

All bits are in B={0,1}; write XOR as ⊕ and complement as ¬. A process function f:B^n→B^n has the defining property that for every collection of deterministic local functions h_i:B→B, there is exactly one vector a satisfying a_i=h_i(f_i(a)) for all i. Equivalently, the input vector is uniquely fixed under the process composed with local operations, because a determines the input and vice versa on every solution. A global-past party is one whose f_i is constant. A process function has no global past when none is constant.

Call i b-transparent, for b∈B, when for every a with f_i(a)=b, f(a)=f(a⊕e_i), where e_i flips only i. Non-self-signaling means f_i(a)=f_i(a⊕e_i); it follows for all process functions from the lemma below. Source transparency is existence of a 1-transparent party.

## Lemma 1 (pairwise fixed-point certificate)

A Boolean map f is a process function iff for every distinct a,a'∈B^n there is an i such that a_i≠a'_i and f_i(a)=f_i(a'). Necessity: if the condition fails then each coordinate with differing output bits has differing input bits, so both equalities h_i(f_i(a))=a_i and h_i(f_i(a'))=a'_i can be satisfied by a suitable deterministic h_i. Coordinates with equal output bits use constant h_i. This constructs two simultaneously consistent solutions, contradiction.

Sufficiency: the pairwise condition excludes two distinct solutions for any tuple h. Choose each h_i uniformly and independently from the four unary Boolean maps. For each prescribed a, the probability of being a solution is exactly 2^{-n}, since for each fixed input bit each possible output occurs in two maps. The expected number of solutions is therefore one. This nonnegative integer is at most one for every tuple; all finitely many tuples have strictly positive probability, hence each has exactly one. For neighboring a and a' differing only at i, the condition gives self-independence of f_i. This lemma is included with proof; pairwise consistency is an elementary reformulation of the established fixed-point definition, not claimed new.

## Lemma 2 (credited Lugano process)

Define the standard Lugano function L(x,y,z)=(¬y z,x¬z,¬x y), source Eq. (2), rotating coordinates cyclically. It is a process function. Indeed its output has Hamming weight at most 1: any two simultaneous ones would require a bit and its negation. For a,a' differing at one coordinate use own independence. For a,a' differing exactly at coordinates 1,2, the third coordinate z is unchanged; if z=0 the first input is identically zero and if z=1 the second input is identically zero. The other coordinate pairs follow by cyclic rotation. If a,a' differ in all three, their L outputs cannot differ at all three because both have weight at most 1. Thus Lemma 1 applies. All three components are nonconstant, and each output coordinate influences another input: at (0,0,0), L=0, and flipping bit j makes L=e_{j+1 mod 3}. This is the classical Lugano function, not a new example in itself. The unique fixed-point property is invariant under complementing any prescribed subset of output coordinates of the function f (these are *local input* relabelings), because each h_i is correspondingly precomposed with NOT. It is also invariant under independent local output relabeling (input coordinates of the function), by reparametrizing a and composing h_i at its output.

## Theorem 1 (literal counterexample)

The map v=1⊕L (complement every component) is a three-party process without global past. It satisfies v(0,0,0)=(1,1,1), and for each j flipping the jth output from all zeros changes another component of v. Hence all three parties fail 1-transparency. This refutes the literal source conjecture, but alone this proof does not exclude a suitable relabeling of local inputs.

## Theorem 2 (composition lemma)

Let F:B^m→B^m be any Boolean process function, and for each group i let k_i≥1 and let G_{i,0},G_{i,1}:B^{k_i}→B^{k_i} be two Boolean process functions. Let q_i:B^{k_i}→B be any deterministic outgoing summary. For a grouped output a=(a^{(1)},...,a^{(m)}), put b_i=q_i(a^{(i)}), t=F(b) and define the grouped input map

    V^{(i)}(a)=G_{i,t_i}(a^{(i)}).

Then V is a Boolean process function on Σ k_i parties.

Proof. Fix arbitrary local deterministic functions h_{ij}:B→B for every internal party. For each fixed group i and external bit u∈B, the defining property of G_{i,u} provides exactly one internal output vector c^{(i)}(u) satisfying c_j=h_{ij}(G_{i,u,j}(c)). Let H_i(u)=q_i(c^{(i)}(u)), a deterministic unary function. Because F is a process function, there exists exactly one macro output b satisfying b_i=H_i(F_i(b)) for all i. Set t=F(b) and a^{(i)}=c^{(i)}(t_i). These satisfy q_i(a^{(i)})=b_i and every internal fixed-point equation. Conversely any global solution a has macro output b=q(a), and by inner uniqueness its a^{(i)} must be c^{(i)}(F_i(b)), so b satisfies the macro fixed-point equations. Macro uniqueness gives b and inner uniqueness gives all a^{(i)}. Therefore existence and uniqueness hold. This theorem permits arbitrary deterministic local functions, not merely reversible local gates or constant/identity functions.

For the stronger conclusion used below, assume every F_i is nonconstant and all q_i surjective. Let G_i be a fixed process function with the property that every internal output j influences the whole G_i at some output vector x (that is, G_i(x)≠G_i(x⊕e_j)), and take G_{i,u}=G_i⊕u·1. Then for each internal coordinate j, pick its sensitivity witness x. Keeping group i fixed at x, use the independent surjectivity of q_l for l≠i and the non-self-signaling/nonconstancy of F_i to arrange t_i=0 or 1 as desired. Thus V_{ij} can equal either bit at a sensitivity witness. Changing output a_{ij} alters no t_i because F_i does not depend on its own macro output q_i; it therefore preserves the chosen inner influence even if other macro group inputs change. In particular no party is b-transparent for either b∈B, and every component is nonconstant. This proves absence of global past for V.

## Theorem 3 (nine-party counterexample invariant under local relabeling)

Use m=3, k_i=3; let outer F=L, all inner G_i=L, q_i(x,y,z)=x. Equivalently, for i,j∈{1,2,3},

    b_i=a_{i1},
    t_i=L_i(b_1,b_2,b_3),
    V_{ij}(a)=L_j(a_{i1},a_{i2},a_{i3})⊕t_i.

The composition lemma establishes consistency for every local operation. The hypotheses follow directly from Lemma 2. There is also an explicit common witness: for party (i,j), set its own group's three outputs to zero; arrange F_i(b)=u by choosing other groups' first outputs, possible because F_i depends nontrivially only on those two bits. Then V^{(i)}(a)=(u,u,u), and flipping a_{ij} changes the successor component of V^{(i)} by 1 while preserving t_i. Thus party (i,j) fails u-transparency for both u=0 and u=1.

To see invariance, independent local input labels are permutations π_i of B and output labels permutations σ_i of B. Under V'(a)=π(V(σ^{-1}(a))), where π,σ act coordinatewise, the fiber for a selected input label b′ corresponds bijectively to the old fiber V_i=b=π_i^{-1}(b′). Since any bit permutation commutes with flipping its bit, an influence witness in each old fiber maps to an influence witness in each new fiber. Relabeling the parties themselves merely permutes witnesses. No such relabeling can create a transparent party. In fact the composition lemma gives arbitrary groups and inner maps under its stated assumptions; independent products of this nine-party example yield counterexamples on all multiples of nine. We make no claim about the smallest possible relabel-invariant counterexample.

## Exact finite reproducible check (independent of the constructive consistency proof)

The following Python (standard library only) enumerates all 512 possible nine-bit output vectors; for every pair it tests Lemma 1 and finds explicit witnesses for both input values at every party. Bit position 3i+j corresponds to a_{i+1,j+1}, least significant first.

```python
def L(a):
    x,y,z = (a&1), ((a>>1)&1), ((a>>2)&1)
    return ((1-y)*z) | ((x*(1-z))<<1) | (((1-x)*y)<<2)

def V(a):
    b = sum(((a>>(3*i))&1)<<i for i in range(3))
    t = L(b)
    return sum((L((a>>(3*i))&7) ^ (7*((t>>i)&1)))<<(3*i)
               for i in range(3))

v = [V(a) for a in range(512)]
flags = [[None,None] for _ in range(9)]
for a in range(512):
    for c in range(a+1,512):
        assert (a^c) & ~(v[a]^v[c]), (a,c)
    for j in range(9):
        c = a^(1<<j)
        assert ((v[a]^v[c])>>j)&1 == 0
        if v[a]!=v[c]:
            u=(v[a]>>j)&1
            if flags[j][u] is None:
                flags[j][u]=(a,c,v[a],v[c])
assert all(all(row) for row in flags)
print("PASS: 130816 pairwise consistency certificates and 18 witnesses")
print(flags)
```

Actual independent JavaScript enumeration of the same formula (not a claim of Python execution) returned zero failures over 130816 pairs and recorded these first witnesses (a,a',V(a),V(a')) in decimal, for u=0 then 1:

    1: (0,1,0,58),     (4,5,1,57)
    2: (0,2,0,4),      (64,66,135,131)
    3: (0,4,0,1),      (64,68,135,134)
    4: (0,8,0,464),    (1,9,58,42)
    5: (0,16,0,32),    (1,17,58,26)
    6: (0,32,0,8),     (1,33,58,50)
    7: (0,64,0,135),   (8,72,464,336)
    8: (0,128,0,256),  (8,136,464,208)
    9: (0,256,0,64),   (8,264,464,400).

All computations are exact integers, no optimization or numerical tolerances.

## Prior art / publication boundary

The source's own prior references establish the classical Lugano process, deterministic process function theory, and associated NLWE bases (Baumeler and Wolf, New J Phys 18, 035014 and 013036 (2016); Kunjwal and Baumeler, Phys Rev Lett 131, 120201 (2023); Tobar and Costa, Class Quantum Grav 37, 205011 (2020)). These are credited, not treated as new. We have not established priority for process substitution more generally in the classical-causality literature; the elementary composition proof here is self-contained. The exact named transparency conjecture is explicitly stated in the 2026 paper and the claimed robustness under relabeling is distinct from merely complementing the Lugano function.

Direct GitHub default-branch searches, 2026-12-26, repository blakestone-x/math, queries arXiv ID 2502.15579, DOI 10.1103/9jss-yf1c, author names Steffinlongo Dourdent, and exact title, returned zero indexed results each. This is a duplicate-screen, not proof of absence. Ordinary current web searches for exact source title, author plus transparency conjecture, counterexample and process functions found the primary source / versions and discussion, no exact prior refutation. We have not performed a comprehensive specialist archive search; priority remains unconfirmed. Internal mathematical audits passed; no external peer review or settled priority claim.

Theorem 3 is a mathematical disproof even after local labels are allowed to change. It does not invalidate Theorem 1 of the source, which has the transparency condition as an explicit *sufficient* hypothesis. Nor does failure of that condition imply failure of all possible quantum-control constructions. The operational question of noncausal process realizability remains separate, and no laboratory or physical causal loop is demonstrated.
