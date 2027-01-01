#!/usr/bin/env python3
"""Exact diagnostics for active-label gluing DP and incidence cancellation."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
import random

def bits(s):
    return [i for i in range(K) if s >> i & 1]

def submasks(s):
    a=s
    while True:
        yield a
        if a==0: break
        a=(a-1)&s

def partition(labels, blocks):
    par={i:i for i in labels}
    def root(i):
        while par[i]!=i:
            i=par[i]
        return i
    for b in blocks:
        b=list(b)
        for i in b[1:]: par[root(i)]=root(b[0])
    out={}
    for i in labels: out.setdefault(root(i),[]).append(i)
    return tuple(sorted(tuple(sorted(b)) for b in out.values()))

def restrict(pi,F):
    parts=[tuple(i for i in b if F>>i&1) for b in pi]
    return tuple(sorted(b for b in parts if b)),sum(not b for b in parts)

def leaf(label):
    bit=1<<label
    return Counter({(0,0,(),0,0):1,(bit,0,(),1,1):1,
                    (bit,bit,((label,),),1,0):1})

def union(A,B):
    out=Counter()
    for (P,F,pi,a,b),v in A.items():
        for (Q,H,tau,c,d),w in B.items():
            active=F|H
            if active&P!=F or active&Q!=H: continue
            sig=partition(bits(active),pi+tau)
            out[P|Q,active,sig,a+c,b+d]+=v*w
    return out

def join(A,i,j):
    out=Counter()
    ij=(1<<i)|(1<<j)
    for (P,F,pi,a,b),v in A.items():
        if P&ij!=ij:
            out[P,F,pi,a,b]+=v
            continue
        if F&ij!=ij: continue
        merged=partition(bits(F),pi+((i,j),))
        for keep in submasks(ij):
            target=(F&~ij)|keep
            sig,retired=restrict(merged,target)
            out[P,target,sig,a,b+retired]+=v
    return out

def relabel(A,i,j):
    out=Counter()
    def image(mask):
        return ((mask&~(1<<i))|(1<<j)) if mask>>i&1 else mask
    for (P,F,pi,a,b),v in A.items():
        G=image(F); Q=image(P)
        # F is precisely occupied-label preimage of G.
        pre=(G&~(1<<i))&P
        if G>>j&1 and P>>i&1: pre|=1<<i
        if pre!=F: continue
        blocks=[tuple(j if h==i else h for h in b) for b in pi]
        sig=partition(bits(G),blocks)
        out[Q,G,sig,a,b]+=v
    return out

def brute(labels,edges):
    n=len(labels);out=Counter()
    for mask in range(1<<n):
        U=[i for i in range(n) if mask>>i&1]
        P=0
        for i in U: P|=1<<labels[i]
        for F in submasks(P):
            active=[[i for i in U if labels[i]==h] for h in bits(F)]
            comps=partition(U,[e for e in edges if all(v in U for v in e)]+active)
            sig=[]; closed=0
            for comp in comps:
                used=tuple(sorted({labels[v] for v in comp if F>>labels[v]&1}))
                if used: sig.append(used)
                else: closed+=1
            out[P,F,tuple(sorted(sig)),len(U),closed]+=1
    return out

rng=random.Random(781)
K=4
checks=0
def test(A,labels,edges):
    global checks
    assert A==brute(labels,edges)
    checks+=1

def build(n):
    if n==1:
        h=rng.randrange(K);L=[h];E=set();D=leaf(h)
    else:
        a=rng.randrange(1,n)
        A,U,H=build(a);B,V,J=build(n-a)
        L=U+V;E=H|{(i+a,j+a) for i,j in J}
        D=union(A,B);test(D,L,E)
    for _ in range(rng.randrange(1,6)):
        i,j=rng.sample(range(K),2)
        if rng.randrange(2):
            D=join(D,i,j)
            E|={tuple(sorted((u,v))) for u,x in enumerate(L) for v,y in enumerate(L) if x==i and y==j}
        else:
            D=relabel(D,i,j); L=[j if h==i else h for h in L]
        test(D,L,E)
    return D,L,E

for n in range(1,9):
    for _ in range(35): build(n)
print("PASS",checks,"exact comparisons of complete auxiliary state tables")

def qeval(n,edges,x,y):
    total=Fraction(0)
    for mask in range(1<<n):
        U=[i for i in range(n) if mask>>i&1]
        pi=partition(U,[e for e in edges if all(v in U for v in e)])
        total+=x**len(U)*y**len(pi)
    return total

def zeval(n,edges,q,z):
    return sum((z**len(A)*q**len(partition(range(n),A))
                for m in range(len(edges)+1) for A in combinations(edges,m)),Fraction(0))

checks2=0
for n in range(1,4):
    possible=list(combinations(range(n),2))
    for mask in range(1<<len(possible)):
        E=[e for k,e in enumerate(possible) if mask>>k&1]
        for t in range(1,4):
            # Original vertices, one private leaf each, t new vertices per edge.
            edges=[(i,n+i) for i in range(n)]
            v=2*n
            for a,b in E:
                for _ in range(t):
                    edges.extend(((a,v),(b,v)));v+=1
            for q in (2,3,5):
                x=Fraction(-1,q);z=(1+x)**t-1
                assert qeval(v,edges,x,q)==x**n*(1+x)**n*zeval(n,E,q,z)
                checks2+=1
print("PASS",checks2,"exact incidence/leaf-cancellation evaluations")

# Independent connection-matrix checks: direct signed Q evaluation on all
# pairs of partitions through 3 original labels; exact modular rank through 5.
def parts(n):
    if n==0:
        yield ()
        return
    for pi in parts(n-1):
        yield pi+((n-1,),)
        for i,b in enumerate(pi):
            yield pi[:i]+(b+(n-1,),)+pi[i+1:]

def ctxgraph(n,pi,tau):
    E=[p for b in pi for p in combinations(b,2)]
    c=n+len(tau)
    for j,B in enumerate(tau):
        E.extend((v,n+j) for v in B)
    E.extend((j,c+j) for j in range(c))
    return 2*c,E

rankchecks=0
for n in range(1,4):
    for pi in parts(n):
        for tau in parts(n):
            N,E=ctxgraph(n,pi,tau)
            y=5;x=Fraction(-1,y)
            joined=partition(range(n),pi+tau)
            assert qeval(N,E,x,y)==(x*(1+x))**(N//2)*y**len(joined)
            rankchecks+=1
def rankmod(M,p):
    M=[list(row) for row in M];k=0
    for j in range(len(M[0])):
        a=next((a for a in range(k,len(M)) if M[a][j]%p),None)
        if a is None: continue
        M[k],M[a]=M[a],M[k]
        inv=pow(M[k][j]%p,-1,p)
        M[k]=[(a*inv)%p for a in M[k]]
        for a in range(k+1,len(M)):
            c=M[a][j]%p
            if c: M[a]=[(v-c*w)%p for v,w in zip(M[a],M[k])]
        k+=1
    return k
ranks=[]
for n in range(1,6):
    Ps=list(parts(n))
    M=[[pow(11,len(partition(range(n),pi+tau)),1009) for tau in Ps] for pi in Ps]
    R=rankmod(M,1009);assert R==len(Ps);ranks.append(R)
print("PASS",rankchecks,"exact signed connection entries; ranks",ranks)

# Grouped exact-count transfer with one binary variable in each of three blocks,
# testing allowed-list extension multiplicities directly.
from itertools import product
def groupcheck(clauses):
    s=3;d=2
    specs=[]
    # Palette types indexed 0,1,2. Each witness is a list and distinct block-copy neighbors.
    for i in range(s):
        for a in (1,2):
            for u,v in ((0,1),(1,0)):
                specs.append(((i*3,i*3+a),(u,v)))
    for clause in clauses:
        ids=sorted({i for i,sign in clause})
        for val in product(range(d),repeat=len(ids)):
            ass=dict(zip(ids,val))
            if all(ass[i]!=sign for i,sign in clause):
                specs.append((tuple(i*3+a for a,i in enumerate(ids)),val))
    # No need enumerate unused candidate weights for exact inversion of the
    # diagnostic: the following implements the entire candidate set as in proof.
    freq=Counter()
    for assignment in product(range(d),repeat=3*s):
        w=1
        for vv,ll in specs:
            w*=sum(assignment[i]!=l for i,l in zip(vv,ll))
        if w: freq[w]+=1
    M=len(specs);weights=[2**a*3**b for a in range(M+1) for b in range(M+1-a)]
    # P(z)=1-prod_w(1-z/w), with P(0)=0 and P(w)=1 for every positive weight.
    P=[Fraction(1)]
    for w in weights:
        Q=[Fraction(0)]*(len(P)+1)
        for i,c in enumerate(P): Q[i]+=c;Q[i+1]-=c/w
        P=Q
    coeff=[1-P[0]]+[-c for c in P[1:]]
    recovered=sum(c*sum(n*w**h for w,n in freq.items()) for h,c in enumerate(coeff) if h)
    truth=sum(all(any(vals[i]==sign for i,sign in clause) for clause in clauses)
              for vals in product(range(d),repeat=s))
    assert recovered==truth
for clauses in [[],[[(0,1)]],[[(0,0)],[(0,1)]],
                [[(0,1),(1,0),(2,1)],[(0,0),(1,1)]],
                [[(0,1),(0,0),(2,1)],[(1,1),(2,0)]]]:
    groupcheck(clauses)
print("PASS 5 exact grouped-count multiplicity inversions")
