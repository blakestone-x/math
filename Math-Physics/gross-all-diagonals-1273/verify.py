"""Independent local residue checks using triangular y coordinates, CR (102)-(103).
Python standard library only. No floating point or numerical saddle estimates.
"""
from itertools import product
from math import factorial
from fractions import Fraction as Q
from functools import lru_cache

@lru_cache(None)
def residue(word,n,a,b):
    # g(u)=u(1-u)^n (a(1-u)+b*u+3*u(1-u)).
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
    for i,j in ((i,j) for i in range(1,N) for j in range(i+2,N+1)
                if (i,j)!=(1,N)):
        u=U(i,j)
        one_u=add(one,u,-1)
        base=mul(u,one_u)
        e=add(e,mul(mul(u,power(one_u,n)),add(add(add({},one_u,a),u,b),base,3)))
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

from math import comb

def single(n,a,b):
    # Compute exp(g)/(1-x) from (exp g)' = g' exp g.
    g=[0]*(n+1)
    for i in range(n):
        for j,u in enumerate((a,b-a+3,-3)):
            if i+j+1<=n:
                g[i+j+1]+=(-1)**i*comb(n,i)*u
    E=[Q(1)]
    for k in range(1,n+1):
        E.append(sum(i*g[i]*E[k-i] for i in range(1,k+1))/k)
    return sum(E)

for a,b in product(range(-3,4),repeat=2):
    H=1+a+b
    r4,r5,r6=[residue((1,)*m,1,a,b) for m in range(1,4)]
    assert (r4,r5,r6)==(H,H*H-b,H**3-2*b*H)
    assert r4*r6-r5*r5==-b*b
print("PASS: 49 all-diagonal first-level checks.")
pos=zero=0
for n in range(2,9):
    for a,b in product([-1,0,2],[-2,0,3]):
        r=lambda *w:residue(w,n,a,b)
        U,V=1+a,single(n,a,b)
        assert r(1)==U and r(n)==V+b
        c=U*V+b*(U-n)
        assert r(n,1,1)==r(1,1,n)==c*U and r(1,1,1)==U**3
        assert r(1,n,1)==U*U*V+b*(U-n)**2
        if U==0:
            assert r(1,n,1)==b*n*n
            zero+=1
        else:
            for eps in [Q(1),Q(1,19)]:
                v={n:1,1:eps}
                sigma={(n,n):0,(1,n):1,(n,1):1,(1,1):-c/(U**2*eps)}
                m6=sum(r(i,j,k)*v[i]*v[k]*sigma[i,j]*sigma[j,k]
                       for i,j,k in product((1,n),repeat=3) if sigma[i,j]*sigma[j,k])
                assert m6==-Q(n*n*b*b,U)+eps**2*r(1,n,1)
            pos+=1
print("PASS: y-coordinate comparisons through n=8; U>0:",pos,"U=0:",zero)
