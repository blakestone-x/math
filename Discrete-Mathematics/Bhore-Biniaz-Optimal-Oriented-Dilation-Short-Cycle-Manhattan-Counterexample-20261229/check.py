"""Exact finite certificate for an L1-plane oriented-dilation counterexample.
Python 3, standard library only. All calculations integer; no solver.
"""
from itertools import combinations, permutations

P = [(0,3),(8,7),(9,1),(12,7),(2,0),(4,0),(12,3),(3,0)]
N = len(P)
PAIRS = list(combinations(range(N), 2))
d = [[sum(abs(a-b) for a,b in zip(p,q)) for q in P] for p in P]
assert len(set(P)) == N
assert all(d[i][j] <= d[i][k] + d[k][j]
           for i in range(N) for j in range(N) for k in range(N))
T = {e: min(d[e[0]][e[1]] + d[e[0]][r] + d[r][e[1]]
            for r in range(N) if r not in e) for e in PAIRS}

# A cycle is encoded by its vertices in order, last returning to first.
def cycle(s): return tuple(map(int, s))
def edges(c): return list(zip(c, c[1:] + c[:1]))
def weight(c): return sum(d[i][j] for i,j in edges(c))
def orientation(c): return {tuple(sorted((i,j))): i < j for i,j in edges(c)}

# Bit k=1 means i -> j on pair PAIRS[k]=(i,j), otherwise j -> i.
MASK = 105948529
witness = {e: bool((MASK >> k) & 1) for k,e in enumerate(PAIRS)}
WITNESSES = {
    (0,1):"01574", (0,2):"072", (0,3):"013", (0,4):"074",
    (0,5):"0574", (0,6):"062", (0,7):"074",
    (1,2):"1362", (1,3):"136", (1,4):"1574", (1,5):"157",
    (1,6):"136", (1,7):"157",
    (2,3):"236", (2,4):"2574", (2,5):"257", (2,6):"236",
    (2,7):"257",
    (3,4):"364", (3,5):"2536", (3,6):"136", (3,7):"25736",
    (4,5):"457", (4,6):"456", (4,7):"457", (5,6):"256",
    (5,7):"457", (6,7):"2576",
}
assert set(WITNESSES)==set(PAIRS)
for e,s in WITNESSES.items():
    c=cycle(s)
    assert 3<=len(c)<=N and len(set(c))==len(c) and set(e)<=set(c)
    assert weight(c)==T[e]
    assert all(witness[k]==b for k,b in orientation(c).items())
print("Witness tournament: every pair attains its minimizing triangle perimeter.")
print("Pair   minimum   directed cycle")
for e in PAIRS:
    print("".join(map(str,e)), T[e], WITNESSES[e])

# Enumerate all directed cycles of length 3 or 4 with exact weight T[e].
# Least vertex at start removes rotations; both traversal directions kept.
opts={e:[] for e in PAIRS}
for k in (3,4):
    for S in combinations(range(N),k):
        for p in permutations(S[1:]):
            c=(S[0],)+p
            w=weight(c)
            for e in combinations(S,2):
                if w==T[e]: opts[e].append(c)

# Global reversal permits fixing 4 -> 5. The following implications
# exhaust each pair's remaining compatible tight short cycles and force
# all their arcs. This is a deterministic local certificate, not a search.
forced=[
    ((4,5),"457"), ((0,4),"074"), ((0,5),"0574"),
    ((1,7),"157"), ((1,4),"1574"), ((2,5),"257"),
    ((2,4),"2574"), ((0,2),"072"), ((0,6),"062"),
    ((2,3),"236"), ((1,3),"136"), ((0,3),"013"),
    ((0,1),"012"),
]
assign={(4,5):True}
def compatible(c):
    return all(e not in assign or assign[e]==b for e,b in orientation(c).items())
print("Forced pair / unique compatible directed short cycle")
for e,s in forced:
    c=cycle(s)
    remaining=[z for z in opts[e] if compatible(z)]
    assert remaining==[c], (e,c,remaining)
    assign.update(orientation(c))
    print("".join(map(str,e)),s)
assert not [z for z in opts[1,2] if compatible(z)]
print("Contradiction: pair 12 has no compatible perimeter-minimal short cycle.")
print("PASS: explicit dilation-one tournament; no dilation-one tournament has all pairs witnessed by cycles of at most four edges.")
