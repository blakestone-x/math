#!/usr/bin/env python3
"""Supplementary exhaustive prime-field replay; no proof dependency."""
from itertools import product, combinations

def rank(rows, p, n):
    m = [list(row) for row in rows]
    r = 0
    for j in range(n):
        h = next((i for i in range(r,len(m)) if m[i][j]), None)
        if h is None: continue
        m[r],m[h]=m[h],m[r]
        q=pow(m[r][j],-1,p)
        m[r]=[(q*x)%p for x in m[r]]
        for i in range(len(m)):
            if i!=r and m[i][j]:
                q=m[i][j]
                m[i]=[(a-q*b)%p for a,b in zip(m[i],m[r])]
        r+=1
    return r

def sub(a,b,p): return tuple((x-y)%p for x,y in zip(a,b))

def examine(p,n):
    points=list(product(range(p),repeat=n))
    directions=[v for v in points if next((x for x in v if x),0)==1]
    bases=[]
    for B in combinations(range(len(directions)),n):
        if rank([directions[i] for i in B],p,n)!=n: continue
        inv={}
        for x in points:
            y=tuple(sum(directions[B[i]][j]*x[i] for i in range(n))%p for j in range(n))
            inv[y]=x
        bases.append((B,inv))
    decomposable=classes=dir_checks=0
    for mask in range(1,1<<len(points)):
        W=[x for i,x in enumerate(points) if mask>>i&1]
        r=rank([sub(x,W[0],p) for x in W],p,n)
        admiss=[]
        for i,v in enumerate(directions):
            sizes=[sum(rank([v,sub(y,x,p)],p,n)==1 for y in W) for x in W]
            if sizes[0]>=2 and len(set(sizes))==1: admiss.append((sizes[0],i))
        B=[]; value=1
        for m,i in sorted(admiss,reverse=True):
            if rank([directions[j] for j in B+[i]],p,n)>len(B):
                B.append(i); value*=m
        accepts=len(B)==r and value==len(W)
        actual={}; all_dirs=set(); record=None
        for B,inv in bases:
            Q=[inv[x] for x in W]
            S=[{x[i] for x in Q} for i in range(n)]
            prodsize=1
            for s in S: prodsize*=len(s)
            if prodsize!=len(W): continue
            active=tuple(i for i,s in zip(B,S) if len(s)>1)
            actual[active]=tuple(sorted(map(len,S)))
            all_dirs.update(active)
            if record is None: record=(B,inv,S)
        assert accepts==bool(actual),(p,n,mask)
        if not actual: continue
        decomposable+=1; classes+=len(actual)
        assert len(set(actual.values()))==1
        if r!=n: continue
        _,inv,S=record
        for i,direction in enumerate(directions):
            v=inv[direction]
            I=[j for j,c in enumerate(v) if c]
            j=min(I,key=lambda h:len(S[h]))
            invj=pow(v[j],-1,p)
            condition=all((x+(a-b)*v[h]*invj)%p in S[h]
                          for h in I if h!=j for a in S[j] for b in S[j] for x in S[h])
            assert condition==(i in all_dirs),(p,n,mask,i)
            dir_checks+=1
    return p,n,(1<<len(points))-1,len(bases),decomposable,classes,dir_checks

if __name__=="__main__":
    print("p n nonempty_subsets ambient_direction_bases decomposable_sets active_basis_classes full_dim_direction_checks")
    for p,n in [(2,2),(3,2),(2,3)]:
        print(*examine(p,n))
    print("PASS")
