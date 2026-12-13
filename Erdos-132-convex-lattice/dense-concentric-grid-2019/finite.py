"""Independent finite-reduction audit for the two-mask extension 2019.
Standard library, Python 3.10+. No algebra package or floating-point use.
"""
from itertools import combinations,product
from math import isqrt,comb
from collections import Counter

def prime(p):
    return p>2 and all(p%j for j in range(2,isqrt(p)+1))

def trim(a):
    while a and a[-1]==0:a.pop()
    return a

def mul(a,b,p):
    c=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b):c[i+j]=(c[i+j]+u*v)%p
    return trim(c)

def gcd(a,b,p):
    while b:
        a=a[:]
        while len(a)>=len(b):
            q=a[-1]*pow(b[-1],-1,p)%p
            for w in range(-1,-len(b)-1,-1):
                a[w]=(a[w]-q*b[w])%p
            trim(a)
        a,b=b,a
    return a

def large(k,F):
    # Find two rows with nonzero resultant in a good specialization.
    # Remove the exact +/-1 factors by the trigonometric indices.
    for p in range(1+2*k,5000,2*k):
        if not prime(p):continue
        z=next(a for a in range(1,p) if pow(a,2*k,p)==1 and
               all(pow(a,j,p)!=1 for j in range(1,k+1)))
        def C(j):return (pow(z,j,p)+pow(z,-j,p))%p
        rows={}
        for j in range(1,k//2):
            if 6*j==k:continue  # A_j=1, row always satisfied
            y=(2-C(2*j))%p
            prod=[-y%p,0,1]   # T^2=A_j
            for d in range(F,k+1,2):
                a=[(1-y)%p,-C(d)%p,1]
                for root,hit in ((1,d==2*j),(-1,d==k-2*j)):
                    if hit:
                        b=[(a[1]+root)%p,1] if len(a)==3 else [1]
                        assert mul([(-root)%p,1],b,p)==a
                        a=b
                prod=mul(prod,a,p)
            rows[j]=prod
        for i,j in combinations(rows,2):
            if len(gcd(rows[i],rows[j],p))==1:
                print('two disjoint rows k,F,p,z,i,j:',k,F,p,z,i,j)
                return
    raise AssertionError((k,F))

# Twice 2cos(pi*j/k), as u+v sqrt(d). Here d=1 means v=0 throughout.
TABLE={
 2:(1,[4,0,-4]),
 3:(1,[4,2,-2,-4]),
 4:(2,[4,(0,2),0,(0,-2),-4]),
 5:(5,[4,(1,1),(-1,1),(1,-1),(-1,-1),-4]),
 6:(3,[4,(0,2),2,0,-2,(0,-2),-4])
}
p=241
assert prime(p)
nonres=next(j for j in range(2,p) if pow(j,(p-1)//2,p)==p-1)
square={i*i%p:(i,0) for i in range(p)}
square.update({nonres*i*i%p:(0,i) for i in range(1,p)})
assert len(square)==p

def small(k,F):
    d,C=TABLE[k]
    r=next(i for i in range(p) if i*i%p==d)
    def pair(x):return (x,0) if type(x)==int else x
    def reduce(a):return (a[0]+a[1]*r)%p
    def minus(a,b):return (a[0]-b[0],a[1]-b[1])
    def z(i):
        u=i%(2*k)
        return pair(C[min(u,2*k-u)])
    def label(X,Y):
        # A=(0,i), B=(1,i), center=(2,0), i in half steps.
        (a,i),(b,j)=sorted((X,Y))
        o=pair(0);two=pair(2)
        if b==2:return (two,o,o) if a==0 else (o,o,two)
        if a!=b:return (two,minus(o,z(i-j)),two)
        v=minus(pair(4),z(i-j))
        return (v,o,o) if not a else (o,o,v)
    center=(2,0)
    A=[(0,2*j) for j in range(k)]
    B=[(1,2*j+F) for j in range(k)]
    polynomials=sorted({label(X,Y) for X,Y in combinations(A+B+[center],2)})
    reduced=[tuple(map(reduce,f)) for f in polynomials]
    # Every nonzero difference keeps its degree; at each excluded
    # parameter, Taylor coefficients preserve their zero/nonzero status.
    ratios=set()
    zero=(pair(0),)*3
    for f,g in combinations(polynomials+[zero],2):
        a,b,c=[minus(s,t) for s,t in zip(f,g)]
        for t in (-1,0,1):
            val=tuple(a[i]+t*b[i]+t*t*c[i] for i in range(2))
            lin=tuple(b[i]+2*t*c[i] for i in range(2))
            for coeff in (val,lin,c):
                assert (coeff==(0,0))==(reduce(coeff)==0)
        a,b,c=map(reduce,(a,b,c))
        if c:
            h,j=square[(b*b-4*a*c)%p]
            for sign in (-1,1):
                ratios.add(((-b+sign*h)*pow(2*c,-1,p)%p,sign*j*pow(2*c,-1,p)%p))
        elif b:ratios.add((-a*pow(b,-1,p)%p,0))
        else:assert a
    ratios-={(0,0),(1,0),(p-1,0)}
    def value(row,x,y):
        a,b,c=row
        return ((a+b*x+c*(x*x+nonres*y*y))%p,(b*y+2*c*x*y)%p)
    def partition(vals):
        ids={}
        return tuple(ids.setdefault(v,len(ids)) for v in vals)
    generic=next((t,0) for t in range(2,p-1) if (t,0) not in ratios)
    assert len(set(reduced))==len(polynomials)
    assert all(value(q,*generic)!=(0,0) for q in reduced)
    assert len({value(q,*generic) for q in reduced})==len(reduced)
    parts={(partition(reduced),())}
    for x,y in ratios:
        vals=[value(q,x,y) for q in reduced]
        V=partition(vals)
        assert len(set(V))<len(V) or (0,0) in vals
        parts.add((V,tuple(sorted({V[i] for i,w in enumerate(vals) if w==(0,0)}))))
    count=0;lowest=999
    subsets=[m for m in range(1,1<<k)]
    for left,right in product(subsets,repeat=2):
        if left.bit_count()<right.bit_count():continue
        for central in range(2):
            sites=[X for i,X in enumerate(A) if (left>>i)&1]+[Y for i,Y in enumerate(B) if (right>>i)&1]+([center] if central else [])
            n=len(sites)
            if n<5:continue
            actual=[polynomials.index(label(X,Y)) for X,Y in combinations(sites,2)]
            assert len(actual)==comb(n,2)
            for V,zeros in parts:
                hist=Counter(V[i] for i in actual)
                assert sum(hist.values())==comb(n,2)
                rare=sum(1<=v<=n for i,v in hist.items() if i not in zeros)
                assert rare>=2,(k,F,left,right,central,V,hist)
                lowest=min(lowest,rare);count+=1
    print('finite k,F,ratios,partitions,tests,min rare:',k,F,len(ratios),len(parts),count,lowest)
    return count

if __name__=='__main__':
    for k in range(7,22):
        for F in (0,1):large(k,F)
    print('finite test total',sum(small(k,F) for k in range(2,7) for F in (0,1)))
