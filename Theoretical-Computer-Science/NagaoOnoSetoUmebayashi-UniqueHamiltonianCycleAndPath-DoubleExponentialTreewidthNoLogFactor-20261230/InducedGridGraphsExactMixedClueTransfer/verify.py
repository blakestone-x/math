"""Exact finite cluster certificate for the parsimonious grid transfer.
No external dependencies. The corridor lemma and global reduction are proved separately.
"""
from itertools import combinations

E={(x,y) for x in range(4) for y in range(4)}-{(2,2)}
EP=[(1,0),(3,0),(2,3)]; EQ=[(0,0),(3,1),(1,3)]
O={(x,y) for x in range(6) for y in range(5)}-{(0,0),(3,0),(1,2),(4,2),(5,4)}
OP=[(2,0),(5,3),(4,4)]; OQ=[(3,0),(5,4),(5,4)]
D=[(0,-1),(1,0),(0,1)]

def add(v,d,k=1):return (v[0]+k*d[0],v[1]+k*d[1])
def adjacent(a,b):return abs(a[0]-b[0])+abs(a[1]-b[1])==1

def attachments(V,P,Q,even):
    # first 20 rows of each outward strip; subsequent infinite rays only diverge
    strips=[{add(a,d,k) for a in (p,q) for k in range(1,21)} for p,q,d in zip(P,Q,D)]
    for i,S in enumerate(strips):
        links={(u,v) for u in V for v in S if adjacent(u,v)}
        expected={(P[i],add(P[i],D[i]))}
        if even:expected.add((Q[i],add(Q[i],D[i])))
        assert links==expected and not V.intersection(S)
    for S,T in combinations(strips,2):
        assert not S.intersection(T) and not any(adjacent(u,v) for u in S for v in T)

attachments(E,EP,EQ,True); attachments(O,OP,OQ,False)
counts=[]
for name,V,P,Q in [('E',E,EP,EQ),('O',O,OP,OQ)]:
    A={v:sorted(u for u in V if adjacent(u,v)) for v in V}
    for i,j in combinations(range(3),2):
        words=[];calls=[0]
        def dfs(path,seen):
            calls[0]+=1
            if path[-1]==P[j]:
                if len(path)==len(V):words.append(path)
                return
            for u in A[path[-1]]:
                if u not in seen:dfs(path+[u],seen|{u})
        dfs([P[i]],{P[i]});assert len(words)==1
        if name=='E':
            k=3-i-j;assert any(set(words[0][t:t+2])=={P[k],Q[k]} for t in range(len(V)-1))
        counts.append(calls[0])
        print(name,i,j,'count',len(words),'calls',calls[0],'path',' '.join(f'{x}{y}' for x,y in words[0]))
assert counts==[231,164,215,2301,3258,2927]
print('All six local path counts, three required return edges and two attachment layouts pass.')
