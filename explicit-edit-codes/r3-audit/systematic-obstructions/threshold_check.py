"""Finite checks for Seed-threshold.md. Python 3.10+, assertions required."""
from collections import Counter, defaultdict
from itertools import combinations, product
from random import Random
from fractions import Fraction

assert __debug__
rng = Random(0xE91A)
N = 8192
k = 2*(N-1).bit_length()+3
L = 3*(k+2)
D = 8*(L+2)
flip = lambda b: "01"[b == '0']
x = ''.join(rng.choice("01") for _ in range(N))

def windows(w, width):
    return [w[i:i+width] for i in range(len(w)-width+1)]

def unique(w):
    blocks = windows(w, k)
    return len(set(blocks)) == len(blocks)

def variations(w):
    yield w
    for i in range(len(w)):
        yield w[:i]+w[i+1:]
        yield w[:i]+flip(w[i])+w[i+1:]
    for i in range(len(w)+1):
        for b in '01':
            yield w[:i]+b+w[i:]

def window_set(u):
    out = set()
    if u+k<=N:
        w=x[u:u+k]
        out.add(w)
        for i in range(k):
            out.add(w[:i]+flip(w[i])+w[i+1:])
    if u+k+1<=N:
        w=x[u:u+k+1]
        for i in range(k+1):
            out.add(w[:i]+w[i+1:])
    if u+k-1<=N:
        w=x[u:u+k-1]
        for i in range(k):
            for b in '01':
                out.add(w[:i]+b+w[i:])
    return out

def marks():
    # Test every possible local event. Use an inverted index for distant ones.
    touched = set()
    occurrences = defaultdict(list)
    distant = set()
    local = 0
    for u in range(N):
        w = x[u:u+2*k+1]
        if len(w) >= k and any(not unique(y) for y in variations(w)):
            local+=1
            touched.update(range(u, min(N,u+2*k+1)))
        for block in window_set(u):
            for v in occurrences[block]:
                if u-v>=k+1:
                    distant.add((v,u))
            occurrences[block].append(u)
    for v,u in distant:
        for start in (u,v):
            touched.update(range(start,min(N,start+k+1)))
    print('marking', 'local events',local, 'remote events',len(distant), 'marked sites',len(touched))
    return touched

def edit(w, ops):
    for p,op in sorted(ops,reverse=True):
        if op == '-':
            w=w[:p]+w[p+1:]
        elif op == '+':
            w=w[:p]+flip(w[p])+w[p:]
        elif op == '*':
            w=w[:p]+flip(w[p])+w[p+1:]
        else:
            raise ValueError(op)
    return w

def parity(w):
    return {a for a,b in Counter(windows(w,L)).items() if b&1}

def rank(rows):
    basis={}
    for a in rows:
        while a:
            p=a.bit_length()
            if p in basis:
                a ^= basis[p]
            else:
                basis[p]=a
                break
    return len(basis)

assert unique(x)
print('input',N,'k',k,'L',L,'D',D)
blocked=marks()
old = windows(x,L)
pos={b:i for i,b in enumerate(old)}
base=set(old)
sites=[]
for i in range(6):
    start=950+1160*i
    op='-' if i<2 else '+'
    choices=[(p,op) for p in range(start,start+300)
             if p not in blocked and (op=='+' or x[p]!=x[p+1])]
    assert len(choices)>=2
    sites.extend(choices[:2])
assert all(D+6<=p<N-D-6 for p,_ in sites)
assert all(sites[2*i][0]-sites[2*i-1][0]>=D+6 for i in range(1,6))
deltas=[]
for p,op in sites:
    y=edit(x,[(p,op)])
    assert unique(y)
    delta=base^parity(y)
    a=0
    while x[-1-a]==y[-1-a]:
        a+=1
    assert sorted(pos[b] for b in delta & base) == list(range(p-L+1,N-a))
    deltas.append(delta)
used=sorted(set().union(*deltas))
cols={g:1<<i for i,g in enumerate(used)}
assert rank(sum(cols[g] for g in d) for d in deltas)==12
print('single-edit spectrum rank',12,'sites',sites)
rows=[]
for choices in product(range(2), repeat=6):
    ids=[2*i+c for i,c in enumerate(choices)]
    A,B,C=[ids[i:i+2] for i in (0,2,4)]
    a,b,c=[sum(1<<j for j in pair) for pair in (A,B,C)]
    rows.append((a^b,a^c))
    w=edit(x,[sites[i] for i in A])
    new=[]
    for insert in (B,C):
        y=edit(x,[sites[i] for i in A+insert])
        assert len(y)==N and unique(y) and y!=x
        actual=[(sites[i][0]-len(A)+j,'-') for j,i in enumerate(insert)]
        assert edit(y,actual)==w
        delta=set()
        for i in A+insert:
            delta ^= deltas[i]
        assert parity(y)^base==delta
        new.append(y)
    assert new[0]!=new[1]
hist=Counter(rank(pair1+pair2) for pair1 in rows for pair2 in rows)
assert hist == {2:64,3:64*9,4:64*(63-9)}
print('ordered triangle pair ranks',sorted(hist.items()))
zsum=zsquare=accepted=0
for onebit in range(1<<12):
    Z=sum((onebit & r1).bit_count()%2==0 and (onebit & r2).bit_count()%2==0 for r1,r2 in rows)
    zsum+=Z
    zsquare+=Z*Z
    accepted+=Z==0
assert Fraction(zsum,1<<12) == Fraction(len(rows),4)
assert Fraction(zsquare,1<<12) == sum(Fraction(c,1<<d) for d,c in hist.items())
print('all 4096 one-row assignments', 'EZ',Fraction(zsum,1<<12), 'EZ2',Fraction(zsquare,1<<12), 'zero triples',accepted)
irregular={}
for p in range(3200,4200):
    if len(irregular)>=300: break
    for g in range(3*L,4*L+1):
        if p in blocked or p+g in blocked:
            continue
        y=edit(x,[sites[0],sites[2],(p,'+'),(p+g,'+')])
        assert unique(y)
        v=frozenset(base ^ parity(y))
        assert v and v not in irregular
        irregular[v]=(p,g)
assert len(irregular)>=100
print('distinct irregular differences',len(irregular))

# Two tiny field families with 4-bit field and formal input width three.
def mul(a,b):
    out=0
    while b:
        if b&1: out ^= a
        b >>= 1
        a <<= 1
        if a & 16: a ^= 0b10011
    return out

def powers(x):
    out=[1]
    for _ in range(5):
        out.append(mul(out[-1],x))
    return out

for direct in (False, True):
    counts=[]
    for d in range(1,4):
        for vectors in combinations(range(1,8),d):
            if rank(vectors)<d: continue
            hits=0
            nontrivial_roots=0
            for alpha in range(16):
                powers_a=powers(alpha)
                coefficients=[]
                for f in vectors:
                    for j in range(2):
                        coeff=0
                        for i in range(3):
                            if (f>>i)&1:
                                coeff ^= powers_a[2*i+j] if direct else mul(1<<j,powers_a[i])
                        coefficients.append(coeff)
                for beta in range(16):
                    hits+=all(not (mul(beta,z)&1) for z in coefficients)
                for mask in range(1,1<<(2*d)):
                    total=0
                    for j,c in enumerate(coefficients):
                        if (mask>>j)&1: total ^= c
                    nontrivial_roots+=total==0
            assert Fraction(hits,256)==Fraction(1,4**d)*(1+Fraction(nontrivial_roots,16))
            assert Fraction(1,4**d)<=Fraction(hits,256)<=Fraction(1,4**d)+Fraction(5 if direct else 2,16)
            counts.append(hits)
    print('field', 'direct' if direct else 'multiplier', 'independent tuples',len(counts), 'min/max hits of 256',min(counts),max(counts))

print('all finite checks passed')
