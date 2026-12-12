"""Independent local residue checks using triangular y coordinates, CR (102)-(103).
Python standard library only. No floating point or numerical saddle estimates.
"""
from itertools import product
from math import factorial
from fractions import Fraction as Q
from functools import lru_cache

@lru_cache(None)
def residue(word,n,a,b):
    # g(u)=[u(1-u)]^n (a(1-u)+b*u+3*u(1-u)).
    # The extra term deliberately changes the unused higher jets.
    m=len(word)
    N=m+3
    z=(0,)*m
    one={z:1}
    y={i+3:{tuple(int(i==j) for j in range(m)):1}
       if word[i] else {} for i in range(m)}
    def add(p,q,h=1):
        out=p.copy()
        for i,v in q.items():
            out[i]=out.get(i,0)+h*v
            if not out[i]: del out[i]
        return out
    def mul(p,q):
        out={}
        for i,v in p.items():
            for j,w in q.items():
                e=tuple(s+t for s,t in zip(i,j))
                if all(s<=t for s,t in zip(e,word)):
                    out[e]=out.get(e,0)+v*w
        return {i:v for i,v in out.items() if v}
    def inv(p):
        assert p.get(z)==1
        r=add(one,p,-1)
        q=t=one
        for _ in range(sum(word)):
            t=mul(t,r)
            if not t: break
            q=add(q,t)
        return q
    def power(p,k):
        if k<0: return power(inv(p),-k)
        out=one
        for _ in range(k): out=mul(out,p)
        return out
    @lru_cache(None)
    def F(i,j):
        if j==N or j<i+2: return one
        return add(one,mul(y[j],F(i,j-1)))
    def U(i,j):
        if i==1: return mul(y[j],mul(F(1,j-1),inv(F(1,j))))
        return mul(mul(F(i-1,j),F(i,j-1)),inv(mul(F(i,j),F(i-1,j-1))))
    e={}
    for k in range(1,N+1):
        i,j=sorted((k,1+(k+1)%N))
        u=U(i,j)
        one_u=add(one,u,-1)
        base=mul(u,one_u)
        e=add(e,mul(power(base,n),add(add(add({},one_u,a),u,b),base,3)))
    assert not e.get(z)
    weight=one
    nextword=word[1:]+(0,)
    for i,(r,t) in enumerate(zip(word,nextword)):
        weight=mul(weight,power(F(1,i+3),r-t))
    # Exp series truncated by the target coefficient.
    ans=Q(0)
    for k in range(sum(word)+1):
        ans+=Q(weight.get(word,0),factorial(k))
        weight=mul(weight,e)
        if not weight: break
    return ans

def det3(a,b,c,d,e):
    return a*c*e+2*b*c*d-a*d*d-b*b*e-c*c*c

# Base block: direct expansions for all binary paths and leading coefficients.
# A polynomial identity of degree <=9 checked at 11 distinct b values as well.
checks=0
for b in range(-5,6):
    p=[0,b,b*b]
    for l in range(3,6): p.append(b*(p[-1]-p[-2]))
    w=[1+t for t in p[1:]]
    assert w[0]*w[2]-w[1]**2==b-3*b*b
    assert det3(*w)==-b**3
    for l in range(1,6):
        poly=[Q(0)]*l
        for a1 in product((0,1),repeat=l):
            word=(0,)+a1+(0,)
            edges=list(zip(word,word[1:]))
            if (0,0) in edges: continue
            poly[edges.count((1,1))]+=residue(word,1,2,b)
            checks+=1
        assert poly[-1]==w[l-1]
print("PASS: base Hankel determinants and",checks,"binary y-coordinate paths.")

# Expand the weights themselves rather than substituting the canceled formula.
tests=0
for n in range(1,9):
    j=int(n>1)
    for a,b in [(1,0),(-2,0),(3,2),(-1,-2)]:
        if n==1 and b: continue
        r=lambda *word: residue(word,n,a,b)
        c=1+a+(1-n)*b
        assert r(n)==1+2*a+2*b and r(j)==1
        assert r(n,j)==r(n,j,j)==c
        assert r(n,j,n)==c*c-n*n*b*b
        assert r(j,n,j)==1+b*(1-n)**2
        for eps in (Q(1),Q(1,11),Q(1,100)):
            v={n:1,j:eps}
            sigma={(j,j):-c/eps,(n,n):0,(n,j):1,(j,n):1}
            M=[]
            for m in range(1,4):
                s=0
                for word in product((n,j),repeat=m):
                    w=v[word[0]]*v[word[-1]]
                    for ij in zip(word,word[1:]): w*=sigma[ij]
                    if w: s+=w*r(*word)
                M.append(s)
            assert M==[1+2*a+2*b+eps**2,eps*c,-n*n*b*b+eps**2*r(j,n,j)]
            if not b: assert M[0]*M[2]-M[1]**2==eps**2*(eps**2-a*a)
            tests+=1
print("PASS:",tests,"mixed-weight comparisons through level 8.")
# The diagnostic g=x(1-x)^2 has the same jets as the check polynomial at n=1.
diag=[residue((1,)*m,1,1,0) for m in (1,2,3)]
assert diag==[3,4,4] and diag[0]*diag[2]-diag[1]**2==-4
print("Literal cyclic diagnostic: diagonal 3,4,4; determinant -4.")
