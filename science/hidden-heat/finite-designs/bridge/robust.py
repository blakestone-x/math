"""Quantitative perturbation bounds for the plate witness.

Run python3 -B robust.py for exact interval arithmetic on the reported bounds.
Run python3 -B robust.py --full for all new Bernstein energy certificates as well.
"""
from fractions import Fraction as F
from argparse import ArgumentParser

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

# Each row gives h, an upper bound before, lower and upper bounds after,
# energy errors before and after, and unperturbed trial gradient bounds
# in the added bridge after, throughout before and throughout after.
# Heights are in thousandths, errors in units of 1/10000, bridge in hundredths.
rows = [
    (10,   5278,6034,6037,20,20,148,47,47),
    (12,   4948,5726,5729,40,50,161,46,45),
    (15,   4613,5410,5413,45,50,176,44,43),
    (20,   4277,5081,5084,45,55,197,42,41),
    (30,   3940,4734,4737,45,60,223,40,39),
    (50,   3668,4437,4440,45,65,251,39,38),
    (100,  3461,4199,4202,45,70,277,38,36),
    (None, 3254,3940,3943,20,30,310,37,35),
]

def thresholds(row):
    h,U,L,V,E0,E1,G,D0,D1=row
    return h,F(U,1000),F(L,1000),F(V,1000),F(E0,10000),F(E1,10000),F(G,100),D0,D1

from certificate import P,S,D,G,H,energy,low_corner

def check(x,y,U,W,after,h=None):
    assert all(isinstance(t,F) for t in x+y)
    assert x[:2]==[0,1] and x[-1]==32 and {3,4}.issubset(x)
    assert y[0]==0 and y[-2:]==[15,16] and {1,10,13,14}.issubset(y)
    assert x==sorted(set(x)) and y==sorted(set(y))
    for A in (U,W):
        assert len(A)==P*(len(y)-1)+1
        for row in A:
            assert len(row)==P*(len(x)-1)+1
            assert all(type(z) is int for z in row)
    assert h or not any(U[0])
    assert not any(W[-1]) and all(row[0]==row[-1]==0 for row in W)
    mass=Eu=Eq=bridge=near=F(0)
    alignment=after and h in (10,None)
    if alignment:
        assert {2,5}.issubset(x) and {9,14}.issubset(y)
    for j,a in enumerate(y[:-1]):
        b=y[j+1]
        dy=b-a
        for i,c in enumerate(x[:-1]):
            dx=x[i+1]-c
            if c<3:
                k=200 if a<14 else 1
            elif c<4:
                k=200 if after and 10<=a<13 else 1
            else:
                k=6 if a<1 else 200
            def block(A):
                return [row[P*i:P*i+P+1] for row in A[P*j:P*j+P+1]]
            C=block(U)
            T=block(W)
            mass+=dx*dy*sum(map(sum,C))/(S*(P+1)**2)
            local=k*energy(C,dx,dy)
            Eu+=local
            if 3<=c<4 and 10<=a<13: bridge+=local
            if alignment and 2<=c<5 and 9<=a<14: near+=local
            # q=(W_y, y-16-W_x). Integrate the affine term and cross product.
            linear=dy*sum((row[-1]-row[0])*(a-16+dy*(l+1)/(P+2))
                          for l,row in enumerate(T))/(S*(P+1))
            constant=dx*((b-16)**3-(a-16)**3)/3
            Eq+=(energy(T,dx,dy)-2*linear+constant)/k
    if h:
        assert type(h) is int and h>=1
        Eq+=F(16*16*32,h)
        for i,c in enumerate(x[:-1]):
            dx=x[i+1]-c
            R=U[0][P*i:P*i+P+1]
            T=W[0][P*i:P*i+P+1]
            Eu+=dx*h*sum(a*b*G[i][j] for i,a in enumerate(R) for j,b in enumerate(R))/(D*S*S)
            Eq+=F(sum(a*b*H[i][j] for i,a in enumerate(T) for j,b in enumerate(T)),h*D*S*S)/dx
    if alignment:
        assert near<(F(29,10) if h else F(57,10))**2
    gap=Eu-2*mass+Eq
    assert gap>=0
    return gap,low_corner(U,True),F(max(map(max,U)),S),bridge,Eu

def verify_witnesses():
    import numpy as np
    from verify import run
    for row in rows:
        h,U,L,V,E0,E1,g,D0,D1=thresholds(row)
        for after in (False,True):
            n=5 if h in (10,None) else 4
            x,y,(u,w)=run(n,P,after,h=h)
            data=[list(map(F,t)) for t in (x,y)]
            data += [np.rint(t*S).astype(np.int64).tolist() for t in (u,w)]
            gap,low,high,local,total=check(*data,after,h)
            if after:
                assert gap<E1**2 and low>L and high<V and local<g**2 and total<D1**2
            else:
                assert gap<E0**2 and high<U and total<D0**2
        print("Rational bounds passed for",f"h={h}" if h else "zero wall temperature",flush=True)

def ratios(b,eta,e,d):
    estimates=[]
    for row in rows:
        h,U,L,V,E0,E1,g,D0,D1=thresholds(row)
        c=F(17,4) if h else F(3)
        before=U+(c*(E0+e*D0)+F(1,512))/(1-e)
        R=c*(E1+e*D1+d*g)/(1-e-d)
        lower=L-R
        upper=V+R+F(1,512)/(1-e-d)
        assert lower>0 and 2*b*upper<1
        estimates.append(((1-eta)*(1-2*b*upper)*lower,(1+eta)*before))
    ladder=[a1/b0 for (_,b0),(a1,_) in zip(estimates,estimates[1:])]
    return min(ladder),estimates[0][0]/estimates[0][1],estimates[-1][0]/estimates[-1][1]

# Input errors in parts per 100000. Guaranteed peak increases in
# tenths of a percentage point. A dash omits a nonpositive lower bound.
cases = [
    ((0,0,0,0),          (78,139,205)),
    ((500,0,0,0),        (16,70,157)),
    ((500,500,0,0),      (6,59,145)),
    ((0,3500,0,0),       (5,62,123)),
    ((0,0,100,0),        (4,61,134)),
    ((300,500,25,500),   (6,61,132)),
    ((300,500,0,2000),   (4,63,107)),
    ((500,500,0,4000),   (None,10,28)),
    ((200,500,100,1000), (None,12,76)),
]

def summary():
    print("Inputs per 100000 (b, eta, e, d). Percentage gains rounded down.")
    print("Columns: common interval, h=10, isothermal")
    for params,claims in cases:
        bounds=ratios(*(F(t,100000) for t in params))
        for value,claim in zip(bounds,claims):
            if claim is not None:
                assert 1000*(value-1)>claim
        print(params,*(f"{c/10:.1f}" if c is not None else "-" for c in claims))
    t=F(1,50)
    delta=F(3,100)
    assert (delta-2*t**2/(1-t))**2>2*t**2 and delta>2*t**2/(1-t)
    for row,g,claim in ((rows[0],F(29,10),4),(rows[-1],F(57,10),2)):
        h,U,L,V,E0,E1,_,_,_=thresholds(row)
        c=F(17,4) if h else F(3)
        lower=(1-t)*(L-c*(E1+delta*g)/(1-delta))
        upper=U+c*E0+F(1,512)
        assert lower/upper>1+F(claim,100)
    print("Independent bridge-end errors up to 0.02: >4% for h=10 and >2% isothermal.")
    print("All arithmetic comparisons passed.")

if __name__=="__main__":
    p=ArgumentParser()
    p.add_argument('--full',action='store_true',help='rebuild the 16 trial pairs')
    if p.parse_args().full:
        verify_witnesses()
    summary()
