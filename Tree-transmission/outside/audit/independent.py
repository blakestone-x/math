"""Symbolic charges and independent tree checks. Python 3.10+, SymPy."""
from fractions import Fraction as F
from math import isqrt
import sympy as sp


def charge():
    n,k,s,a,b,r,p,q,t = sp.symbols('n k s a b r p q t')
    def f(x,u,v):
        return (u*x*(n-x-1) - (n-1)*u*(u-1)/2 + u*(u-1)*(2*u-1)/6
                - (n-2*x-1)*v*(v+1)/2 - v*(v+1)*(2*v+1)/6)
    x,z = 2*b+p+r,2*a+q+t
    ell = n-2*(x+z)-2
    actual = f(x+z,b+p+a+q,b+a)-f(x,b+p,b)-f(z,a+q,a)
    predicted = (ell*(2*b*a+2*b*q+2*a*p+b*t+a*r+p*q+p*t+q*r)
              +2*b*a*(b+a+r+t+2)+2*b*q*(b+r+1)+2*a*p*(a+t+1)
              +b*t*(b+t+2)+a*r*(a+r+2)+p*t*(t+1)+q*r*(r+1))
    assert sp.expand(actual-predicted)==0
    # k^2 and (n-k)^2 have the same residues modulo 4 after any even shift.
    c,d = sp.symbols('c d')
    def cost(u,h,j):
        return h*d+(u-j)*c-f(u,h,j)
    equal = (s-a)*(c-k*a+a*a)+a*(d-(n-k)*(s-a)+(s-a)**2)
    assert sp.expand(cost(s,a,a)-equal)==0
    assert sp.expand(cost(s,a,b)-cost(s+1,a,b+1)-(a-b-1)*(n-2*s-2))==0
    print("Equal-count, extension and full merge identities pass.")


def tr(n,attachments):
    # Parent array in introduction order. All transmissions are relative to vertex 0.
    pi = [-1]+list(range(n-1-len(attachments)))+list(attachments)
    size = [1]*n
    for i in range(n-1,0,-1):
        size[pi[i]] += size[i]
    h = [0]*n
    for i in range(1,n):
        h[i] = h[pi[i]]+n-2*size[i]
    return h


def score(h):
    # Sum the score contribution across each gap in the sorted spectrum.
    v = sorted(h)
    return sum((v[i]-v[i-1])*i*(len(v)-i) for i in range(1,len(v)))


def move(n,mode,i,j):
    def links(d):
        if mode == 'single':
            return (i+d,j)
        if mode == 'twins':
            return (i+d,i+d)
        return (i+d,n-2)
    h = tr(n,links(0))
    order = sorted(range(n),key=lambda x:(h[x],abs(2*x-n+3)))
    w = [0]*n
    for rank,x in enumerate(order):
        w[x] = 2*rank+1-n
    def change(d):
        new = tr(n,links(d))
        return sum((y-x)*r for x,y,r in zip(h,new,w))
    t = 1 if mode == 'single' else 2
    A = 2*i-n+3
    S,Utotal = sum(w[i:n-2]),sum(w[n-2:n-2+t])
    chi = int(mode=='single' and j>i)
    predicted = 2*t*(S+chi*w[-1])-(A-2*t+1-2*chi)*Utotal
    assert change(-1) == predicted
    assert change(1)+predicted == 2*t*w[i]+2*Utotal
    return S,F(Utotal,t),predicted,predicted-t*Utotal


def placements():
    print("n=112 at site 58, S, U, true inward gain, original sign formula:")
    print(*move(112,'twins',58,58))
    moves=0
    for n in (112,113,150,151):
        for i in range((n+4)//2,n-4):
            for j in range(1,n-3):
                if i!=j:
                    move(n,'single',i,j)
                    moves+=1
            move(n,'twins',i,i)
            moves+=1
            if i<n-5:
                move(n,'chain',i,i)
                moves+=1
    print("Inward move and second-difference checks:",moves)
    print("Small orders, score, rank, winning arms")
    total = 0
    ties = []
    for n in range(5,442):
        r=(n-3)//2
        B=score(tr(n,(r,r)))
        best=B
        if n<=111:
            cand={}
            for i in range(1,r+1):
                for j in range(i,n-2-i):
                    name=(1,1,i,n-3-i) if i==j else ('sites',i,j)
                    cand[name]=score(tr(n,(i,j)))
                if i>=2:
                    cand[(2,i,n-3-i)]=score(tr(n,(i,n-2)))
            total+=len(cand)
            best=max(cand.values())
            winners=[u for u,v in cand.items() if v==best]
            if n>=21:
                assert winners==[(1,1,r,n-3-r)]
            if n==20:
                assert best-B==14
        path=score(tr(n,()))
        g=[score(tr(n,(i,))) for i in range(n//2-1,0,-1)]
        rank=2+len(set(s for s in g if s>best))
        if n<=20:
            print(n,best,rank,winners)
        if best in g:
            ties.append((n,g.index(best),rank))
        if n>=21:
            R=isqrt(n-1)+2
            assert all(h>j for h,j in zip(g[:R],g[1:R+1]))
            assert min(g[-1],path)>best>max(g[R:-1])
            J=sum(h>best for h in g[:R])
            assert rank==3+J-(g[-1] in g[:J])
            assert (g[J]==best)==(best in g)
    print("Placements 5..111:",total)
    print("Unit ties (order, offset, rank) through 441:",ties)
    assert ties==[(14,4,6),(27,4,7),(86,7,10)]


def remote():
    for n in range(112,443):
        original=sorted(tr(n,()),reverse=True)
        b,c,d=n-2,2*n-6,3*n-12
        for links,expected in (
                ((1,n-4),[b-2]*4),
                ((1,1),[0,b,c-4,c-4,c-4,c]),
                ((2,n-2),[0,b,c-8,c-8,c,d-4,d-4,d])):
            h=sorted(tr(n,links),reverse=True)
            change=original[-1]-h[-1]
            v=[original[0]-x-change for x in h]
            assert v[:len(expected)]==expected
            assert all(x==y+change for x,y in zip(original[len(expected):],h[len(expected):]))
    print("Three last-site replacement tables agree throughout 112..442.")


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions")
    charge()
    placements()
    remote()
