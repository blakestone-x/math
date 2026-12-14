"""Distinct supporting curves and dual pairs of the exact 2544 network."""
from fractions import Fraction as F
from itertools import combinations,product
from pathlib import Path
import runpy

def certify(r):
    I,Q,pt,PI,trig=(r[k] for k in ('I','Q','pt','PI','trig'))
    r['check'](F(1,10**31))
    rad=Q//10**31
    z=[v+I(-rad,rad) for v in r['C0']]
    a,R,C,g,bs,dt,u,v,t=z; W=u+v
    _,(A,B,D,M,S,T),_=r['model'](z,PI,lambda n,x:trig(n,x)[0])
    def div(x,y):
        if y.b<0:return div(-x,-y)
        assert y.a>0
        return x*I(Q*Q//y.b,-(-Q*Q//y.a))
    def direction(x):
        for j in (-2,-1,0,1,2,3):
            d=x-(PI*abs(j)/2 if j>=0 else -PI*abs(j)/2)
            if d.mag()<=2*Q:
                c,s=trig('C',d)[0],trig('S',d)[0]
                return ((c,s),(-s,c),(-c,-s),(s,-c))[j%4]
        raise AssertionError
    def ab(x):
        assert x.a*x.b>0
        return x if x.a>0 else -x
    def supports(X,T,k):
        # Clockwise quarter-turn n of positively oriented unit tangent.
        return (ab(k),X[0]-div(T[1],k),X[1]+div(T[0],k))
    pairs=[frozenset((('I',1),('I',-1)))]
    circles=[]
    for s,q in product((1,-1),repeat=2):
        Iq,J,K,H=('I',q),('J',s),('K',s,q),('H',q)
        for f,h,X,theta,k in ((Iq,J,A,PI/3,div(u,R)),
                (Iq,K,B,2*PI/3+u,div(v,C)),
                (K,J,B,u,-div(u,bs)),
                (H,K,D,PI/2-t,div(t,dt))):
            tx,ty=direction(theta)
            pairs.append(frozenset((f,h)))
            circles.append(supports((s*X[0],q*X[1]),(s*tx,q*ty),s*q*k))
    tx,ty=direction(PI+W)
    for q in (1,-1):
        pairs.append(frozenset((('I',q),('H',q))))
        circles.append(supports((D[0],q*D[1]),(tx,q*ty),-q*div(W,g)))
    assert len(pairs)==len(set(pairs))==19
    assert len(circles)==18
    minima=[]
    for (i,a),(j,b) in combinations(enumerate(circles,1),2):
        sep=max(max(x.a-y.b,y.a-x.b) for x,y in zip(a,b))
        assert sep>0
        minima.append((sep,i,j))
    m,i,j=min(minima)
    assert m*10**9>866225454*Q
    print('19 distinct label pairs; one exact straight edge; 18 curved supports.')
    print('153 curved-support comparisons; each separated in inverse radius or center coordinate.')
    print('Minimum maximum gap > 866225454/1000000000 at curved indices',i,j)

if __name__=='__main__':
    certify(runpy.run_path(str(Path(__file__).resolve().parent/'root2544.py')))
