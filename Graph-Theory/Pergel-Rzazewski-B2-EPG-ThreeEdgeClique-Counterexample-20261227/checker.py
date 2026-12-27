# Exact finite certificate; Python 3 standard library only.
from itertools import combinations
P = [[[2,4],[2,1],[1,1],[1,4]],[[5,3],[4,3],[4,1],[0,1]],[[4,3],[4,2],[1,2],[1,1]],[[4,0],[4,2],[1,2],[1,0]],[[5,3],[2,3],[2,2],[0,2]],[[1,2],[4,2],[4,1],[0,1]],[[5,3],[1,3],[1,1],[3,1]],[[1,4],[1,3],[4,3],[4,1]],[[4,5],[4,1],[2,1],[2,4]],[[4,4],[4,2],[1,2],[1,4]],[[5,3],[2,3],[2,2],[4,2]]]
def edges(path):
    out=set()
    for (x,y),(a,b) in zip(path,path[1:]):
        assert (x==a) != (y==b)
        if x==a:
            out.update(('V',x,j) for j in range(min(y,b),max(y,b)))
        else:
            out.update(('H',j,y) for j in range(min(x,a),max(x,a)))
    assert len(out)==sum(abs(x-a)+abs(y-b) for (x,y),(a,b) in zip(path,path[1:]))
    return out
E=[edges(p) for p in P]
assert all(len(p)==4 and p[0][0]==p[1][0] and p[1][1]==p[2][1] and p[2][0]==p[3][0] or len(p)==4 and p[0][1]==p[1][1] and p[1][0]==p[2][0] and p[2][1]==p[3][1] for p in P)
assert all(a&b for a,b in combinations(E,2))
U=sorted(set.union(*E))
assert len(U)==24
cover=lambda S:sum(bool(set(S)&a) for a in E)
assert max(map(cover,combinations(U,3)))==10
assert cover([('V',2,2),('H',1,1),('V',1,1),('V',4,2)])==11
print("PASS 55 pairs; 2024 triples; exactly 4 edges")
