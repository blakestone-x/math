"""Rational sign and algebra diagnostics for the inradius theorem.

Not a discretization or proof of the Jordan-arc argument.
"""
from fractions import Fraction as F
from itertools import product

h = F(1,2)


def dot(p,q):
    return p[0]*q[0]+p[1]*q[1]


def add(p,q):
    return p[0]+q[0],p[1]+q[1]


def mul(t,p):
    return t*p[0],t*p[1]


def J(p):
    return -p[1],p[0]


def ang(t):
    # cos and sin of twice arctangent(t)
    return (1-t*t)/(1+t*t),2*t/(1+t*t)


def rot(u,v):
    return u[0]*v[0]-u[1]*v[1],u[0]*v[1]+u[1]*v[0]


def power(u,j):
    if j<0:
        return power((u[0],-u[1]),-j)
    r=F(1),F(0)
    for _ in range(j):
        r=rot(r,u)
    return r


def transport():
    checks=0
    curv=(-17,-2,F(-1,4),0,F(3,5),1)
    for R,p,q,t in product([F(i,11) for i in range(1,11)],curv,curv,
                            [F(i,8) for i in range(1,18)]):
        co,si=ang(t)                 # cos(theta/2), sin(theta/2)
        n1=(F(1),F(0))
        n2=rot((co,si),(co,si))
        a,b=1-R*p,1-R*q
        dR=-a*co/si
        ds=-a/b
        left=add(mul(a,J(n1)),mul(-dR,n1))
        right=add(mul(ds*b,J(n2)),mul(-dR,n2))
        assert left==right
        # Derivatives of angles from speeds on both smooth sides.
        dtheta=q*ds-p
        dW=-dR*si+(1-R)*co*dtheta/2
        assert dW==a*co*(1-(1-R)*(p/a+q/b)/2)
        assert dW*co>=0
        if co!=0:
            assert (dW==0)==(p==q==1)
        checks+=1
    return checks


def examples():
    counts=[0,0,0]
    for m in range(2,23):
        k=m//2
        # beta = 4 arctan(t) < 2 pi/m.
        for t in [F(j,4*m) for j in range(1,7)]:
            base=ang(t)
            c,a=power(base,k)
            b=base[1]
            assert 0<b<=a<1 and c>0
            if m%2:
                U=4*a**4/(4*a*a-b*b)
                assert a*a<U<1
                # sin^2(2 arcsin(a/u)) = (b/u)^2, and 2 arcsin(a/u)>pi/2.
                A=a*a/U
                assert A>h and 4*A*(1-A)==b*b/U
                # Circumradius squared at d=2a.
                assert (2*a)**4/(4*((2*a)**2-b*b))==U
            else:
                U=a*a
            counts[0]+=1
            if k==1:
                continue
            N=[]
            for j in range(k+1):
                x,y=power(base,2*j-k)
                assert x>0
                N.append((-y,x))
            assert N[0]==(a,c) and N[-1]==(-a,c)
            assert all(rot(u,rot(base,base))==v for u,v in zip(N,N[1:]))
            H=sum(n[1] for n in N[1:-1])
            eps=a/10
            # Sufficiently short cut and (if odd) still-acute triangle.
            while True:
                d=2*a-eps
                if (eps*(k-1)/H<2*min(power(base,2*j)[1] for j in range(1,k))
                    and d>2*b):
                    break
                eps/=2
            L=eps/H
            P=(eps/2,c)
            left=(-d/2,F(0))
            right=(d/2,F(0))
            for j in range(1,k):
                v=J(N[j])
                assert dot(v,N[0])<0 and dot(v,N[-1])>0
                P=add(P,mul(L,v))
                for center in (left,right):
                    X=add(P,mul(-1,center))
                    if j<k-1:
                        assert dot(X,X)<1
                    else:
                        assert dot(X,X)<=1
                counts[2]+=1
            assert P==(-eps/2,c)
            counts[1]+=1
    return counts


def partitions(n,maxpart):
    if not n:
        yield ()
        return
    for j in range(min(maxpart,n),0,-1):
        for p in partitions(n-j,j):
            yield (j,)+p


def majorization():
    cnt=0
    for m in range(2,34):
        k=m//2
        for n in range(2,m+1):
            for p in partitions(n,n-1):
                if p[0]>k:
                    assert sum(p[1:])<=k
                else:
                    target=(k,k,m%2)
                    assert all(sum(p[:i])<=sum(target[:i]) for i in (1,2,3))
                    assert sum(p)<=sum(target)
                cnt+=1
    return cnt


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    print("Velocity identities with signed curvature:",transport())
    print("Parameter cases / bevels / straight steps:",*examples())
    print("Corner-count vectors with m <= 33:",majorization())
    # Interior 120-degree examples, exterior turns beta = pi/3.
    for m,a2,U in [(2,F(1,4),F(1,4)),(3,F(1,4),F(1,3)),
                   (4,F(3,4),F(3,4)),(5,F(3,4),F(9,11))]:
        assert (4*a2*a2/(4*a2-F(1,4)) if m%2 else a2)==U
    print("Plateau-angle specializations: PASS")
