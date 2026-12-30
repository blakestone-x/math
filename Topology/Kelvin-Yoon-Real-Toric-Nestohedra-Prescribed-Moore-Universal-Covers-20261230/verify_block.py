#!/usr/bin/env python3
from collections import defaultdict, deque
from math import gcd
def block(m,q):
    b=lambda i:i%4
    d=lambda j:4+j%(4*m)
    c=4+4*m
    faces=[]
    for j in range(4*m):
        i=j%4
        faces += [(d(j),d(j+1),b(i+1)),(d(j),b(i),b(i+1)),(c,d(j),d(j+1))]
    faces=[tuple(sorted(t)) for t in faces]
    n=c+1
    for _ in range(q-3):
        faces=[t+(v,) for t in faces for v in (n,n+1)]
        n+=2
    return faces,n
fixtures=top=rows_total=dual_edges=exceptional_rows=deletions=0
for q in range(3,8):
    for m in range(2,13):
        F,n=block(m,q)
        assert len(F)==len(set(F))==12*m*(2**(q-3))
        rows=defaultdict(list)
        for ix,t in enumerate(F):
            assert len(t)==q
            for j in range(q):
                rows[t[:j]+t[j+1:]].append((ix,(-1)**j))
        # Ordinary codim-1 rows: each links exactly two oriented top faces.
        # Exceptional rows are one base polygon edge joined to all suspension tips.
        adj=defaultdict(list); ex=[]
        for r,cols in rows.items():
            old=[v for v in r if v<4+4*m+1]
            exceptional=len(old)==2 and all(v<4 for v in old)
            if exceptional:
                assert len(cols)==m
                ex.append(cols)
            else:
                assert len(cols)==2
                (i,a),(j,b)=cols
                adj[i].append((j,-a*b));adj[j].append((i,-a*b))
                dual_edges+=1
        signs={0:1};queue=deque([0])
        while queue:
            i=queue.popleft()
            for j,ratio in adj[i]:
                s=ratio*signs[i]
                if j in signs:assert signs[j]==s
                else:signs[j]=s;queue.append(j)
        assert len(signs)==len(F)
        coefficients=[sum(a*signs[i] for i,a in cols) for cols in ex]
        assert len(coefficients)==4*(2**(q-3))
        assert all(abs(x)==m for x in coefficients)
        assert gcd(*coefficients)==m
        # Every vertex belongs to a top face: removing a vertex destroys full-support cycle.
        vset=set().union(*(set(t) for t in F))
        assert len(vset)==n and vset==set(range(n))
        deletions+=n
        fixtures+=1;top+=len(F);rows_total+=len(rows);exceptional_rows+=len(ex)
print('fixtures',fixtures,'top faces',top,'boundary rows',rows_total,'two-face constraints',dual_edges,'exceptional rows',exceptional_rows,'single-vertex deletion certificates',deletions)
