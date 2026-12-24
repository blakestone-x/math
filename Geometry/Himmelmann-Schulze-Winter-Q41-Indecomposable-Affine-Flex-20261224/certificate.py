from itertools import combinations
P = [(0,0,0,0),(0,0,1,0),(0,0,0,1),
     (1,1,0,0),(1,1,-1,0),(1,1,0,-1),
     (1,0,0,0),(1,0,1,0),
     (0,1,0,-1),(0,1,0,0),(0,1,-1,0),(0,1,-1,1)]
def det(M):
    if len(M) == 1: return M[0][0]
    return sum((-1)**j * v * det(
        [r[:j]+r[j+1:] for r in M[1:]])
        for j,v in enumerate(M[0]) if v)
V = frozenset(range(12))
F = set()
for I in combinations(V,4):
    rows = [P[i]+(1,) for i in I]
    D = [det(rows+[p+(1,)]) for p in P]
    if any(D) and (min(D)>=0 or max(D)<=0):
        F.add(frozenset(i for i,d in enumerate(D) if d==0))
def sets(A): return {frozenset(s) for s in A}
assert F == sets([
    [0,1,2,6,7],[0,1,2,8,9,10,11],[0,1,5,6,7,8],
    [0,2,4,6,10,11],[0,4,5,6,8,10],[1,2,3,7,9,11],
    [1,3,5,7,8,9],[2,3,4,6,7,11],[3,4,5,6,7],
    [3,4,5,8,9,10,11]])
faces = {V}
for f in F:
    faces |= {g & f for g in faces}
E = {g for g in faces if len(g)==2}
T = {g for g in faces if len(g)==3}
assert len(E)==29 and len(T)==14
assert all((P[i][0]-P[j][0])*(P[i][1]-P[j][1])==0
           for i,j in E)
expected_T = sets([
    [0,1,2],[0,1,8],[0,2,6],[0,8,10],
    [1,2,7],[1,8,9],[2,6,7],[5,6,7],
    [4,5,6],[3,5,7],[4,10,11],[3,9,11],
    [3,4,11],[3,4,5]])
assert T==expected_T
C = {frozenset([0,1])}
while True:
    N = C | {e for t in T if any(c <= t for c in C)
                 for e in E if e <= t}
    if N==C: break
    C=N
assert E-C == sets([[2,11],[5,8]]) and len(C)==27
for cyc in [(0,2,11,10),(0,6,5,8)]:
    Q = frozenset(cyc)
    QE = {e for e in E if e <= Q}
    assert Q in faces
    assert QE==sets(zip(cyc,cyc[1:]+cyc[:1]))
    assert len(QE-C)==1
    # Four vertices span a plane and are not collinear:
    a,b,c,d = (P[i] for i in cyc)
    u,v,w = ([x-y for x,y in zip(p,a)] for p in (b,c,d))
    assert any(u[i]*v[j]-u[j]*v[i]
               for i,j in combinations(range(4),2))
    assert all(det([[r[i] for i in I] for r in [u,v,w]])==0
               for I in combinations(range(4),3))
print("PASS: exact face and multiplier certificate")
