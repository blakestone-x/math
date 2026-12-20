"""Exact checks for illustrative finite cases in three supplements. Python >= 3.10."""
from fractions import Fraction as F
from itertools import combinations, product
from math import prod

def lt(a,b):
    return all(x<y for x,y in zip(a,b))

def hinges(k,levels):
    # Work in units of delta/120 to make all endpoints integral.
    B=10*k+20
    d=120
    one=10*B*levels*d
    step=d//5
    ng=0
    for level in range(levels):
        x=one//10+level*B*d
        y=one-x
        A=(x+d//10,)*k # check worst limiting corners
        Z=(y,)*k
        A1=(x+B*d,)*k
        Z1=(y-B*d+d//10,)*k
        assert lt(A,A1) and lt(A1,Z1) and lt(Z1,Z)
        previous=None
        for i in range(1,k+1):
            transverse=[a for a in range(1,k+1) if a!=i]
            j,l=transverse[-1],transverse[0]
            low=x+(4*k+8-4*i)*d
            high=y-(4*i+4)*d
            mins,maxs=[],[]
            for bj,bl in product(range(5),repeat=2):
                p,r,q,s=[],[],[],[]
                for a in range(1,k+1):
                    u=low if a>=i else high
                    v=low if a>i else high
                    start=x+3*d//2
                    end=y-3*d//2
                    mid1,mid2=u+d//6,v+5*d//6
                    if a in (j,l):
                        assert u==v
                        base=u+(bj if a==j else bl)*step
                        mid1,mid2=base+3*step//8,base+5*step//8
                        if a==j: start=base+step//8
                        if a==l: end=base+7*step//8
                    p.append(start);r.append(mid1);q.append(mid2);s.append(end)
                assert lt(A,p) and lt(p,r) and lt(r,q) and lt(q,s) and lt(s,Z)
                assert q[j-1]-p[j-1]<step and s[l-1]-r[l-1]<step
                gaps=[b-a for a,b in zip(p,s)]
                assert min(gaps)>d and sum(2*z>one for z in gaps)>=k-1
                if i==1: assert lt(r,A1)
                if i==k: assert lt(Z1,q)
                if previous: assert lt(r,previous)
                mins.append(q)
                ng+=1
            previous=tuple(map(min,zip(*mins)))
    return ng

def markers(m,k):
    delta=F(1,m**k)
    e=F(1,5)
    p=[(F(i,m)/(1+delta),)+(e*i/m,)*(k-1) for i in range(m)]
    q=[((F(i+1,m)+delta)/(1+delta),)+(1-e+e*(i+1)/m,)*(k-1) for i in range(m)]
    def volume(x,y):return prod(b-a for a,b in zip(x,y))
    assert volume(p[0],q[-1])==1
    for i in range(m):
        assert volume(p[i],q[i])>=(1-e)**(k-1)/(2*m)
        if i:
            assert lt(p[0],p[i]) and lt(p[i],q[i-1]) and lt(q[i-1],q[i])
            assert volume(p[i],q[i-1])<=delta
    if k!=2:return
    extra=[]
    for i in range(m):
        for j in range(1,m+1):
            v=F(j,m+1)
            extra.append(((F(i,m)+delta+v*(F(1,m)-delta))/(1+delta),
                           e+(1-2*e)*(m-1-i+v)/m))
    allpts=sorted(p+q+extra)
    assert all(len(set(z))==m*m+2*m for z in zip(*allpts))
    def h(x,y):
        r={x:0}
        for z in allpts:
            if lt(x,z) and (z==y or lt(z,y)):
                r[z]=1+max(d for w,d in r.items() if lt(w,z))
        return r[y]
    assert h(p[0],q[-1])<=3*m-1
    assert min(h(x,y) for x,y in zip(p,q))>=m+1
    assert all(h(p[i],q[i-1])==1 for i in range(1,m))

def device():
    # All ordered subsets of six vertices and all 64 fields for B.
    seen=0
    for n in range(1,8):
        out={tuple(row[i]^ (row[i-1] if i else 0) for i in range(n))
             for row in product(range(2),repeat=n)}
        assert len(out)==2**n
    routes=[tuple(i for i in range(6) if mask>>i&1) for mask in range(1,64)]
    pairs=[(p,q,len(set(p)^set(q))) for p,q in combinations(routes,2)]
    for bits in product(range(2),repeat=6):
        b={p:2*sum(bits[v]^(bits[p[i-1]] if i else 0) for i,v in enumerate(p)) for p in routes}
        for p,q,d in pairs:
            assert abs(b[p]-b[q])<=4*d
            seen+=1
    # Two diamonds. Exhaust every assignment to both fields, including merges.
    totals=[0]*4
    for a,bits in product(product(range(2),repeat=6),repeat=2):
        choose=(int(a[1]>a[0]),2,3+int(a[4]>a[3]),5)
        for h,p in enumerate(((0,2,3,5),choose)):
            totals[2*h]+=2*sum(a[v] for v in p)
            totals[2*h+1]+=2*sum(bits[v]^(bits[p[i-1]] if i else 0) for i,v in enumerate(p))
    assert totals==[4*4096,4*4096,5*4096,4*4096]
    return seen

if __name__=='__main__':
    print('Nested placements:',sum(hinges(k,L) for k in range(3,11) for L in (1,2,7)))
    for m in range(2,18):
        for k in range(2,11): markers(m,k)
    print('Marker configurations: 144, including 16 exact small-interval witnesses')
    print('Carried-clock comparisons:',device())
    print('Two diamonds, 4096 field pairs. Fixed route means 4,4. Selected route means 5,4.')
