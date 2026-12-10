"""Exact rank-only convex-hull exclusion.

All pair labels are in 1..8 (increasing lengths). A 5 in an input row
represents the entire interval [1,5]; 6,7,8 are exact.
"""
import itertools as it
import json
import sys

N = 9
P = tuple(it.combinations(range(N), 2))
I = {(a,b):i for i,(a,b) in enumerate(P)}
I.update({(b,a):i for (a,b),i in tuple(I.items())})
Q = tuple((I[a,c], I[b,d], x, y)
          for a,b,c,d in it.combinations(range(N),4)
          for x,y in ((I[a,b],I[c,d]),(I[a,d],I[b,c])))
T = {(a,b):[(x,I[a,x],I[b,x], int((x-a)%N < (b-a)%N))
             for x in range(N) if x != a and x != b]
     for a,b in I}
# If both diagonals' ranks are componentwise <= those of opposite sides
# after sorting, their sum of actual positive lengths cannot be larger.
def possible(a,b,c,d):
    return min(a,b)>min(c,d) or max(a,b)>max(c,d)
def support(a,b,c,d):
    return next((x for x in range(a,b+1) if possible(x,c,*d)), 9)
def top(a,b,c,d):
    return next((x for x in range(b,a-1,-1) if possible(*c,x,d)), 0)

def propagate(L,H):
    while True:
        old = tuple(L),tuple(H)
        for a,b,c,d in Q:
            if not possible(H[a],H[b],L[c],L[d]): return False
            L[a]=support(L[a],H[a],H[b],(L[c],L[d]))
            L[b]=support(L[b],H[b],H[a],(L[c],L[d]))
            H[c]=top(L[c],H[c],(H[a],H[b]),L[d])
            H[d]=top(L[d],H[d],(H[a],H[b]),L[c])
        def fixed(a,b):
            return [(x,L[i],L[j],s) for x,i,j,s in T[a,b]
                    if L[i]==H[i] and L[j]==H[j]]
        groups=[[e for i,e in enumerate(P) if L[i]==H[i]==k] for k in range(1,9)]
        for g in groups:
            for z,(a,b) in enumerate(g):
                F=fixed(a,b)
                for c0,d0 in g[z:]:
                    for c,d in ((c0,d0),(d0,c0)):
                        M=[[],[]]
                        for x,r,s,h in F:
                            for y,u,v,j in fixed(c,d):
                                if (r,s)==(u,v): M[h^j].append((x,y))
                        for group in M:
                            for (x,y),(u,v) in it.combinations(group,2):
                                if x==u or y==v: return False
                                i,j=I[x,u],I[y,v]
                                lo,hi=max(L[i],L[j]),min(H[i],H[j])
                                if lo>hi: return False
                                L[i]=L[j]=lo
                                H[i]=H[j]=hi
        if old==(tuple(L),tuple(H)): return True

def check(R):
    L=[R[a][b] if R[a][b]>5 else 1 for a,b in P]
    H=[R[a][b] for a,b in P]
    visits=leaves=0
    def search(l,h):
        nonlocal visits,leaves
        visits+=1
        if not propagate(l,h): return
        v=[i for i in range(len(P)) if l[i]<h[i]]
        if not v:
            leaves+=1
            return
        i=min(v,key=lambda j:(h[j]-l[j],-l[j],j))
        for k in range(l[i],h[i]+1):
            a,b=l.copy(),h.copy()
            a[i]=b[i]=k
            search(a,b)
    search(L,H)
    return visits,leaves
if __name__=='__main__':
    o=json.load(open(sys.argv[1]))
    rows=([o] if isinstance(o[0][0],int) else o)
    unresolved=0
    for i,r in enumerate(rows):
        v,n=check(r)
        unresolved+=n
        print(i,v,n)
    if unresolved: sys.exit(1)
