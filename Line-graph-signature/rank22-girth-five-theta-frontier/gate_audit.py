"""Exhaustive local independent-set polynomials, without a six-mark cap."""
from collections import Counter
from itertools import combinations
def check(name,inside,ports,move,expected):
    # Here nonempty port names are fresh degree-one vertices.
    edges=inside+[("p"+str(i),x) for i,x in enumerate(ports)]
    adj={v:set() for e in edges for v in e}
    idx={}
    for i,(a,b) in enumerate(edges):
        adj[a].add(b);adj[b].add(a);idx[a,b]=idx[b,a]=i
    # Arbitrary canonical direction and root; only conflict-set union matters.
    cyc=set()
    def dfs(path):
        if len(path)==5:
            if path[0] in adj[path[-1]]: 
                cyc.add(min(tuple(q[k:]+q[:k]) for q in (path,path[::-1]) for k in range(5)))
            return
        for z in adj[path[-1]]-set(path): dfs(path+[z])
    for v in adj: dfs([v])
    F=set()
    for C in cyc:
        s=[idx[C[i],C[(i+1)%5]] for i in range(5)]
        t=[idx[C[i],(adj[C[i]]-set(C)).pop()] for i in range(5)]
        for i,j in combinations(s,2): F.add(tuple(sorted((i,j))))
        for i in range(5):
            for j in [i,(i+1)%5,(i+3)%5]:
                F.add(tuple(sorted((s[i],t[j]))))
    n=len(inside) if move else len(edges)
    bad=[(1<<a)|(1<<b) for a,b in F if max(a,b)<n]
    hist=Counter(mask.bit_count() for mask in range(1<<n) if all(mask & pair!=pair for pair in bad))
    assert [hist[k] for k in range(n+1)]==expected+[0]*(n+1-len(expected))
    print(name,n,len(cyc),len(F),sorted(hist.items()))
def parse(s):return [tuple(e) for e in s.split()]
ring=parse("AB BC CD DE EF FA AX DX")
check("233/5",ring,list("BCEFX"),False,[1,13,39,42,21,5])
check("233/4",ring+parse("BY EY"),list("CFXY"),False,[1,14,34,24,9,2])
t144=parse("UV UA AB BC CV UD DE EF FV")
check("144/6",t144,list("ABCDEF"),True,[1,9,10])
check("144/5",t144+parse("BX EX"),list("ACDFX"),True,[1,11,23,12,2])
check("234/6",parse("UX XV UA AB BV UC CD DE EV"),list("XABCDE"),True,[1,9,20,18,7,1])
check("145/7",parse("UV UA AB BC CV UD DE EF FG GV"),list("ABCDEFG"),True,[1,10,29,37,22,5])
