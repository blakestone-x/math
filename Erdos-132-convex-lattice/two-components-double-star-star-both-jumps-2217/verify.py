"""Exact finite diagnostics for 2217, not used as a proof by sampling."""
from fractions import Fraction as F
from itertools import product


def rot(z,w):
    x,y = z
    X,Y = w
    return x*X-y*Y,x*Y+y*X


def v(r,z):
    return tuple(r*x for x in z)


def diff(p,q):
    return tuple(x-y for x,y in zip(p,q))


def ds(p,q):
    return sum(t*t for t in diff(p,q))


def half(j):
    # tan(t/4)=j/50 -> (cos(t/2),sin(t/2))
    t=F(j,50)
    return (1-t*t)/(1+t*t), 2*t/(1+t*t)


def circle_checks():
    total = equal = 0
    for D in (F(101,100),F(11,10),F(119,100)):
        Q=(0,0)
        U=(D,0)
        p=D*D-1

        def left(ang):
            c,s=rot(ang,ang)
            return D*(1-c),D*s

        for ia,ik,iv in product(range(1,13),repeat=3):
            if not (ik<ia and ik<=iv):
                continue
            a,k,l=map(half,(ia,ik,iv))
            P=left(a)
            K=left(k)
            L=v(D,rot(l,l))
            if max(ds(P,Q),ds(L,U))>=1:
                continue
            z=2*D*k[1]
            y=2*D*l[1]
            x=2*D*a[1]
            pk=2*D*(a[1]*k[0]-a[0]*k[1])
            assert z*z==ds(Q,K) and y*y==ds(U,L) and pk*pk==ds(P,K)
            drop=2*z*y*rot(k,l)[0]
            assert D*D-ds(K,L)==drop>=2*z*z-z**4/D**2
            signed=rot(a,rot(k,l))[0]
            assert ds(K,L)-ds(P,L)==2*y*pk*signed>0
            # Test the two distinct bisector subtractions at arbitrary radius.
            rho=F(1,3)
            Y=diff(U,(rho*k[0],-rho*k[1]))
            J=diff(U,(rho*a[0],-rho*a[1]))
            assert ds(P,Y)-ds(Q,Y)==rho*x*pk/D
            assert ds(Q,J)-ds(K,J)==rho*z*pk/D
            ca,sa=rot(a,a)
            C=ca*k[0]+sa*k[1]
            assert C>D/2 and ds(P,Y)-1==rho*rho-2*D*C*rho+p
            assert p*p-2*D*C*p+p==p*D*(D-2*C)<0
            total+=1
            equal+=ik==iv
    print('exact angular rows',total,'including equal shorter choice',equal)


def budgets():
    count=0
    for h,w,b,i,v,g,F0,m in product((1,2),range(2),(0,1),range(2),(0,1),range(2),range(2),range(2)):
        u=h+w
        if (w and not b) or g+F0+i+u+m>1+v:
            continue
        j=2+b-m
        # Strip c+s from all cardinalities.
        n=6+b+j+i+u
        ncore=n-u
        units=6-g-F0+2*j+v
        assert units>n and units-v>ncore
        dcore=7+F0+2*i+2*b
        assert units-v+dcore==2*ncore+1-g
        if m:
            assert h==1 and v and not F0
        if h==2:
            assert v and w==F0==m==0
        assert units+dcore+(2*h-v)+2*w==2*n+1-g
        count+=1
    print('defect rows',count)


assert F(6,5)**2-F(6,5)==F(24,100)
assert (2-F(24,100))**2>3
assert (2-F(1,4))**2>3  # cos(75 deg)^2=(2-sqrt(3))/4 >1/16
assert (4*F(24,100))**2<3
assert 3*F(3,2)**2>1  # sqrt(3)/2 > 1/3
circle_checks()
budgets()
