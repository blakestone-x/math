#!/usr/bin/env python3
"""Exact finite-field checks of private-absorber and smooth degree projections."""
import itertools, random, json

def rref(rows,p,n):
    a=[[x%p for x in row] for row in rows];r=0;piv=[]
    for j in range(n):
        i=next((i for i in range(r,len(a)) if a[i][j]),None)
        if i is None:continue
        a[r],a[i]=a[i],a[r];inv=pow(a[r][j],-1,p)
        a[r]=[(v*inv)%p for v in a[r]]
        for i in range(len(a)):
            if i!=r and a[i][j]:
                z=a[i][j];a[i]=[(x-z*y)%p for x,y in zip(a[i],a[r])]
        piv.append(j);r+=1
    return a[:r],piv

def ker_comp(rows,p,n):
    a,piv=rref(rows,p,n)
    ker=[]
    for j in range(n):
        if j in piv:continue
        v=[0]*n;v[j]=1
        for i,r in enumerate(piv):v[r]=-a[i][j]%p
        ker.append(v)
    comp=[[int(i==j) for i in range(n)] for j in piv]
    return ker,comp

def mono(*names):
    e={}
    for name in names:
        s=-1 if name.startswith('/') else 1
        v=name.lstrip('/')
        e[v]=e.get(v,0)+s
    return tuple(sorted((v,x) for v,x in e.items() if x))

def mul(a,b,p):
    out={}
    for u,x in a.items():
        for v,y in b.items():
            e=dict(u)
            for var,n in v:e[var]=e.get(var,0)+n
            key=tuple(sorted((var,n) for var,n in e.items() if n))
            out[key]=(out.get(key,0)+x*y)%p
    return {k:v for k,v in out.items() if v}

def linear(polylist,basis,p):
    mons=sorted(set().union(*(f.keys() for f in polylist),basis))
    return len(rref([[f.get(m,0) for m in mons] for f in polylist],p,len(mons))[1])

def project(f,basis):
    return [f.get(m,0) for m in basis]

def poly(vec,ms):
    return {m:x for m,x in zip(ms,vec) if x}

rng=random.Random(12345)
tot=0;products=0;smoothed=0;all_degree1=0;noninjective=0;injective=0
for p in [2,3,5]:
    for case in range(36):
        A,B,C=range(2),range(2),range(2)
        X={(a,b):[f'X{a}{b}{i}' for i in range(rng.randint(1,3))] for a,b in itertools.product(A,B)}
        Y={(b,c):[f'Y{b}{c}{i}' for i in range(rng.randint(1,3))] for b,c in itertools.product(B,C)}
        orig=['t']+sum(X.values(),[])+sum(Y.values(),[])
        targets={}
        for a,c in itertools.product(A,C):
            ms=[mono(x,y) for b in B for x in X[a,b] for y in Y[b,c]]
            N=len(ms);nr=(case+a+c)%(N+1)
            rows=[[rng.randrange(p) for _ in ms] for _ in range(nr)]
            ker,comp=ker_comp(rows,p,N)
            extras=[f'Z{a}{c}{i}' for i in range((case+a+c)%3)]
            z=f'z{a}{c}' if ker else None
            fs=[poly(v,ms) for v in ker];gs=[poly(v,ms) for v in comp]
            orig.extend(extras)
            if z:orig.append(z);noninjective+=1
            else:injective+=1
            targets[a,c]=ms,fs,gs,z,extras
        H1=[{mono(v):1} for v in orig]
        for ms,fs,gs,z,extras in targets.values():
            if z:H1.extend(mul(f,{mono('/'+z):1},p) for f in fs)
        assert linear(H1,set(),p)==len(H1)
        all_degree1+=len(H1)
        for ms,fs,gs,z,extras in targets.values():
            deg1=[{mono(v):1} for v in ([z] if z else [])+extras]
            # The degree-two part of m L consists precisely of these products.
            pr=[project(mul(a,b,p),ms) for a in deg1 for b in H1]
            products+=len(pr)
            K=[project(f,ms) for f in fs];G=[project(g,ms) for g in gs]
            assert len(rref(pr,p,len(ms))[1])==len(K)
            assert len(rref(pr+K,p,len(ms))[1])==len(K)
            assert len(rref(pr+G,p,len(ms))[1])==len(ms)
            # Smooth-center variant, after multiplying fractional ideal by t.
            H1poly=[{mono(v):1} for v in orig]
            tms=[list(mono('t'))+list(m) for m in ms]
            tms=[tuple(sorted(m)) for m in tms]
            smooth_deg2=fs+[ {mono('t',v):1} for v in extras]
            assert linear(smooth_deg2,set(),p)==len(smooth_deg2)
            p2=[project(mul(a,b,p),tms) for a in smooth_deg2 for b in H1poly]
            smoothed+=len(p2)
            assert len(rref(p2,p,len(ms))[1])==len(K)
            assert len(rref(p2+K,p,len(ms))[1])==len(K)
            assert len(rref(p2+G,p,len(ms))[1])==len(ms)
            tot+=1
print(json.dumps(dict(status="PASS",fields=[2,3,5],fixtures=108,target_maps=tot,injective=injective,noninjective=noninjective,degree_one_generators_checked=all_degree1,private_absorber_products=products,smooth_projection_products=smoothed),indent=2))
