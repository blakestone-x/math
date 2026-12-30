"""Exact finite diagnostics for oriented feedback-arc-one reduction."""
from itertools import combinations, product
from collections import Counter

def make(n,edges,h):
    m=len(edges);K=2*n+m+h+3
    # Tail vertex numbering is a topological order of the DAG.
    b=0; c=list(range(1,m+1));v=m+1
    w=list(range(m+2,m+2+n));z=list(range(m+2+n,m+2+2*n))
    a=m+2+2*n; f=(a,b)
    B=[(b,x) for x in c+w+z]+[(ci,v) for ci in c]
    B+= [(ci,w[j]) for ci,e in zip(c,edges) for j in range(n) if j not in e]
    B+= [(v,w[j]) for j in range(n)]
    B+= [(w[j],z[j]) for j in range(n)]+[(z[j],a) for j in range(n)]
    target={a:K-1,b:K-2,v:K-1-h}
    target.update({x:K-2 for x in c})
    target.update({x:K-1 for x in w+z})
    d=Counter(x for x,y in B+[f]);P=[];nxt=a+1
    for x,deg in target.items():
        assert d[x]<=deg
        for _ in range(deg-d[x]):P.append((x,nxt));nxt+=1
    arcs=B+P+[f]
    assert len(arcs)==len(set(arcs))
    assert all((y,x) not in arcs for x,y in arcs)
    assert all(x<y for x,y in B+P)
    assert (b,z[0]) in B and (z[0],a) in B
    return K,B,P,f,nxt,(b,c,v,w,z,a)

def reach(order,N):
    R=[1<<i for i in range(N)]
    for a,b in reversed(order):R[a]|=R[b]
    return max(x.bit_count() for x in R)

def order_from_side(B,P,f,pre):
    rank=lambda e:(-e[0],e[1])
    return sorted([e for e in B if e in pre]+P,key=rank)+[f]+sorted([e for e in B if e not in pre],key=rank)

counts=Counter()
# Exhaust every candidate cover and all thresholds on labeled simple graphs n=1..4.
for n in range(1,5):
    E=list(combinations(range(n),2))
    for mask in range(1<<len(E)):
        es=[e for j,e in enumerate(E) if mask>>j&1]
        for h in range(n+1):
            K,B,P,f,N,(b,c,v,w,z,a)=make(n,es,h)
            vals=[]
            for ss in range(1<<n):
                S={j for j in range(n) if ss>>j&1}
                pre={e for e in B if e[0]==b or (e[0] in c and e[1]==v)}
                pre|={(v,w[j]) for j in S}
                mx=reach(order_from_side(B,P,f,pre),N)
                covered=all(S.intersection(e) for e in es) and len(S)<=h
                assert (mx<=K)==covered,(n,es,h,S,K,mx)
                vals.append(mx)
                counts['canonical']+=1
            vc=any(all({j for j in range(n) if ss>>j&1}.intersection(e) for e in es) and ss.bit_count()<=h for ss in range(1<<n))
            assert min(vals)==K+(not vc)
            counts['instances']+=1
# Exhaust all before/after assignments of base arcs for n<=2 (padding pre).
# Reverse-topological ordering within gaps never creates any new path.
for n in (1,2):
    E=list(combinations(range(n),2))
    for mask in range(1<<len(E)):
        es=[e for j,e in enumerate(E) if mask>>j&1]
        for h in range(n+1):
            K,B,P,f,N,_=make(n,es,h)
            best=10**9
            for bits in range(1<<len(B)):
                pre={e for j,e in enumerate(B) if bits>>j&1}
                best=min(best,reach(order_from_side(B,P,f,pre),N))
                counts['all_gap']+=1
            vc=any(all({j for j in range(n) if ss>>j&1}.intersection(e) for e in es) and ss.bit_count()<=h for ss in range(1<<n))
            assert best==K+(not vc),(n,es,h,best,K)
            counts['exhaustive_instances']+=1
print('Labeled VC instances incl thresholds:',counts['instances'])
print('Canonical orders checked:',counts['canonical'])
print('Exhaustive gap-assignment instances:',counts['exhaustive_instances'])
print('All gap assignments checked:',counts['all_gap'])
print('All exact optima agree with K vs K+1; PASS')
