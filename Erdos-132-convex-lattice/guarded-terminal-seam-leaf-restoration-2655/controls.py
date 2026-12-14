from fractions import Fraction as F
from itertools import combinations
from math import isqrt

Q=10**12


def I(x):
    return x if isinstance(x,tuple) else (F(x),F(x))


def add(a,b):
    al,ar=I(a);bl,br=I(b)
    return al+bl,ar+br


def neg(a):
    l,r=I(a)
    return -r,-l


def sub(a,b):
    return add(a,neg(b))


def mul(a,b):
    al,ar=I(a);bl,br=I(b)
    z=(al*bl,al*br,ar*bl,ar*br)
    return min(z),max(z)


def square(a):
    l,r=I(a)
    return (0 if l<=0<=r else min(l*l,r*r),max(l*l,r*r))


def root(a):
    def enclosure(x):
        v=F(x)*Q*Q;k=isqrt(v.numerator//v.denominator)
        return F(k,Q),F(k+1,Q)
    l,r=I(a)
    assert l>=0
    return enclosure(l)[0],enclosure(r)[1]


def div(a,b):
    l,r=I(b)
    assert l>0
    return mul(a,(1/r,1/l))


def za(a,b):
    return tuple(add(x,y)for x,y in zip(a,b))


def zs(a,b):
    return tuple(sub(x,y)for x,y in zip(a,b))


def zm(a,r):
    return tuple(mul(x,r)for x in a)


def rotate(a,b):
    return sub(mul(a[0],b[0]),mul(a[1],b[1])), add(mul(a[0],b[1]),mul(a[1],b[0]))


def sd(a,b):
    x,y=zs(a,b)
    return add(square(x),square(y))


def cr(a,b,c):
    x,y=zs(b,a);u,v=zs(c,a)
    return sub(mul(x,v),mul(y,u))


def unit(q):
    return (1-q*q)/(1+q*q),2*q/(1+q*q)


def controls(failed):
    D,k=F(1001,1000),F(1,50)
    delta=F(13,20)*(D*D-1)
    W,V=(0,0),(0,k)
    U=(root(D*D-k*k/4),k/2)
    Y=(root(1-k*k/4),k/2)
    rho=sub(U[0],Y[0])
    xi=div(add(delta,square(rho)),mul(2,rho))
    S=za(U,(neg(xi),root(sub(1,square(xi)))))
    X=zm(unit(F(1,5)),D)
    mid=(F(3,10),F(8,25))
    aoff=zm(unit(F(16,25)),D/2)
    A,B=zs(mid,aoff),za(mid,aoff)
    Ap=za(B,rotate(zs(A,B),unit(F(1,1000))))
    m=(F(219,500),F(293,1000))
    eoff=zm(unit(F(21,20)),D/2)
    E,Fp=zs(m,eoff),za(m,eoff)
    Ep=za(Fp,rotate(zs(E,Fp),unit(F(1,1000))))
    Z=dict(V=V,U=U,W=W,X=X,A=A,B=B,a=Ap,E=E,F=Fp,e=Ep,Y=Y,S=S)
    if not failed:
        Z['C']=zs(S,(F(-3,5),F(4,5)))
        order='SVWAaEeCUXBF'
        cut='SC'
    else:
        m=(F(553,1000),F(317,1000))
        zoff=zm(unit(F(29,20)),F(1,2))
        Z['G'],Z['L']=za(m,zoff),zs(m,zoff)
        order='GVWAaEeLUXBF'
        cut='GL'
    for a,b,c in combinations(order,3):
        assert cr(Z[a],Z[b],Z[c])[0]>0
    active='VWAaEeUXBF'
    for a,b,c in combinations(active,3):
        assert cr(Z[a],Z[b],Z[c])[0]>0
    fixed_word=['VU','WU','WX','AB','aB','EF','eF']
    Dpairs=set(map(frozenset,fixed_word))
    assert len(Dpairs)==7
    Uedges=set(map(frozenset,['YV','YW','US',cut]))
    third=frozenset('YS')
    assert len(Z)==13+int(failed) and len(Uedges)==4
    strict=0
    for a,b in combinations(Z,2):
        e=frozenset((a,b));x=sd(Z[a],Z[b])
        if e in Dpairs:
            assert x[0]<=D*D<=x[1]
        elif e in Uedges:
            assert x[0]<=1<=x[1]
        elif e == third:
            assert x[0]<=1-delta<=x[1]
            assert F(9993,10000)**2<x[0]<x[1]<F(9994,10000)**2
        else:
            assert F(9,10000)**2<x[0]<=x[1]<F(997,1000)**2
            strict+=1
    assert strict==(79 if failed else 66)
    # The transition (e,F)->(U,V) gives ordinary gaps eU,FV;
    # the respective inserted corners are C,S or L,G.
    assert ('eLUXBFGV' in order+order if failed else 'eCUXBFSV' in order+order)
    typ = 'failed guard with actual pivot single' if failed else 'guarded terminal cut contact'
    print(f'{typ}: exact {len(Z)} sites P4+P3+P3 with one cut, 7 D pairs, 4 unit pairs, 1 third pair YS.')
    print(f'220 active/cut and 120 active orientation tests, {strict} other lows <0.997, delta/p=13/20.')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('assertions must be enabled')
    controls(False)
    controls(True)
