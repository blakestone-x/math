"""Extra internal diagnostics for 2054; do not infer geometric completeness."""
from collections import Counter
from fractions import Fraction as F
from itertools import product,combinations

def force():
    # Independently asymmetric QU-horizontal exact planar examples, D=1
    # before rescaling; not claiming unit excess.
    def s(u,v):
        return F(v*v-u*u,v*v+u*u), F(2*u*v,v*v+u*u)
    def d2(a,b):return sum((x-y)**2 for x,y in zip(a,b))
    C=Counter()
    for t,r in ((36,40),(38,31),(51,44),(54,47),(57,55)):
        ct,st=s(t,100);cr,sr=s(r,100)
        for a,b in product(range(2,123,6),repeat=2):
            if a==b:continue
            ca,sa=s(a,1000);cb,sb=s(b,1000)
            p=dict(P=(1-ca,sa),Q=(0,0),U=(1,0),V=(cb,sb),
              T=((1-ct)/2,st/2),t=((1+ct)/2,-st/2),
              R=((1-cr)/2,-sr/2),r=((1+cr)/2,sr/2),
              W=(F(1,2),F(1,2)),w=(F(1,2),F(-1,2)))
            E={frozenset([i,j]):d2(p[i],p[j]) for i,j in combinations(p,2)}
            K=sorted(set(E.values()),reverse=True)
            if K[0]!=1 or 2*K[1]<1+K[2]: continue
            if {k for k,w in E.items() if w==1}!={frozenset(z) for z in ('PU','QU','QV','Tt','Rr','Ww')}:continue
            assert E[frozenset('PQ')]<K[2] and E[frozenset('UV')]<K[2]
            assert all(E[frozenset(z)]<=K[2] for z in ('TQ','PR','tQ','UR','TV','Pr'))
            C[min(K.index(E[frozenset("PV")]),3)]+=1
    assert len(C)==3
    print("asymmetric hinge sets (unit / d / below d):",*[C[i] for i in (1,2,3)])

def spares():
    n=0
    for b,m,mark,half in product((0,1,2),(0,1),(0,1),(0,1)):
        if mark and half:continue
        budget=2*(2-b-1)
        cost=-2+(-2+2*m)+2*mark+half
        # when b<=1 let cost be relaxed to w=1
        if b<=1:cost=-4+2*m+2
        d=m
        if b==2:
            if mark:d+=1+m
            elif half:d+=m
        assert budget-cost+d>=1
        n+=1
    for f,b,io in product((1,2),(0,1),(0,1)):
        if f+b>2:continue
        assert 2-f-b-io-(-2)>=1
        n+=1
    print('extra spare ledgers:',n)

def seam():
    n=Counter()
    for case,junction in product(('low','equal','unit'),(-1,0,1)):
        s=int(junction!=-1)
        # left: outer P->Q, inward U->V. right: V->U, Q->P.
        for out in product(('none','marked','single','borrow'),repeat=2):
            if junction!=-1 and out[junction]=='marked':continue
            if case=='unit': choices=('none','single','poly','borrow')
            else: choices=('none','single')
            for inside in product(choices,repeat=2):
                if case=='unit' and s and inside[junction]!='none':continue
                all_single=[i for i,x in enumerate(out+inside) if x=='single']
                for extra in product((0,1),repeat=len(all_single)):
                    concur=dict(zip(all_single,extra))
                    demands=Counter()
                    raw=0
                    accept=True
                    for i,x in enumerate(out):
                        raw+=-1 if x in ('marked','none') else 1
                        if x=='marked':raw+=2
                        if i==junction and x in ('single','borrow'):
                            if x=='single':
                                assert 1+concur[i]<=2
                            else:demands[i]+=1
                            raw-=1
                    for i,x in enumerate(inside):
                        raw+={'none':-1,'poly':0,'single':1,'borrow':1}[x]
                        if x=='borrow':
                            demands[i]+=1
                            raw-=1
                        if x=='single':
                            debit=int(case!='low' or junction==1-i)
                            if case=='equal' and junction==1-i and inside[junction]=='single':
                                if concur[2+i]:accept=False;break
                                debit+=1
                            assert concur[2+i]+debit<=2
                            raw-=debit
                    if not accept:continue
                    assert max(demands.values(),default=0)<=1
                    assert raw<=4-2*s-2*int(case!='low')
                    n[case]+=1
    print("joint seam masks:",n)

def polynomial():
    from sympy import symbols, factor
    D,x,L=symbols('D x L')
    p=D**2-1
    # G2 square; equality sine displacement minus its replacement
    assert factor((1+x*x/2)**2-x*x*(4-D**2)*(1-x*x/(4*D**2))-
                 ((1-x*x)**2+p*x*x*(1-x*x/D**2)))==0
    S=(x*x+D*D-L)/(2*x*D)
    T=(x*x+1-L)/(2*x)
    assert factor(S-T-(D-1)/(2*x)-(D-1)*(L-x**2)/(2*D*x))==0
    # E2 lower secant bound exceeds theta_0 upper after multiplication by 2A0
    assert factor((D-1)/x - (D-1)*x/D-(D-1)*(D-x**2)/(D*x))==0
    print("symbolic monotonicity and secant comparisons checked")

force()
spares()
seam()
polynomial()
