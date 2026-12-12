"""Check the non-R trapezoid witnesses on the thirteen labels."""
from ast import literal_eval
from hashlib import sha256
from pathlib import Path
import sys

def pair(a,b):return tuple(sorted((a,b)))

def witness(H,E,G,M):
 for kind,order in enumerate(((6,0,1,2,3,4,5),(2,1,0,6,5,4,3))):
    b,p,s,f,q,a,c=order
    if set(G)!={pair(b,f),pair(p,q),pair(c,s),pair(a,s if kind else p)}:continue
    if set(M)!={pair(p,f),pair(b,q),pair(c,f),pair(a,p if kind else s)}:continue
    u,v=(b,c) if kind else (f,s)
    for x in H[b]&H[p]:
        for y in H[q]&H[f]:
            if pair(x,y) in E:continue
            for o in H[u]&H[v]:
                if len({x,y,o})!=3:continue
                if [{i for i in range(7) if z in H[i]} for z in (x,y,o)]!=[{p,b},{q,f},{u,v}]:continue
                return kind,(*order,x,y,o)

raw=Path(sys.argv[1]).read_bytes()
assert sha256(raw).hexdigest()=='ab452d753a637ca3bba826cbf95d56642955b734e2051a150e76a3e744991fc5'
rows=[s for s in raw.decode().splitlines() if ' | ' in s]
assert len(rows)==13
hits=[]
for i,s in enumerate(rows,1):
    head,tag=s.split(' | ')
    n,t,body=head.split(' ',2)
    H,E,G,M=literal_eval(body.replace(')) ((', ')), (('))
    w=witness(tuple(map(set,H)),E,G,M)
    if not w:assert literal_eval(tag)==(1,)
    if w:
        print(i,w)
        hits.append((i,w[0]))
    elif '--residual' in sys.argv:print(s)
assert hits==[(i,int(i>=9)) for i in range(5,14)]
print('input, excluded, left',len(rows),len(hits),len(rows)-len(hits))

