"""Enclose two equilibria whose mixture matches the cycle heat."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'2026-12-20-gate'))
from cap_counter import C,Q,S,dec,linear,roots,mid,circuit,equilibrium,nodes,F
if not __debug__:raise RuntimeError("enable assertions")
k=C(Q('.29464028'))
def report(name,x):
    scale=10**19
    print(name,x.l*scale//S,-(-x.h*scale//S),'e-19')

def witness(sh):
    shift=C(Q('-.12')+Q(sh))
    th,v,bands,_=circuit(2)
    data=(th,v+shift,bands,[])
    h=C(Q('-.849815384814427'))+shift
    y=dec('4.84144263 .39204432 11.07177528 .06241026')
    for _ in range(3):
        f,D,*_=roots(data,y+[h])
        step=linear([row[:4] for row in D[:4]],f[:4])
        y=[mid(u-r) for u,r in zip(y,step)]
    seed=' '.join(str(Q(u.l,S)) for u in y)
    box,A,H,hot,h,cold=equilibrium(shift,seed)
    assert H.h<0 and min(x.l for x in A)>0
    i,q=hot
    for d,w in [dec('3.44290897 .1'),dec('12.3 .000005')]:
        for node,weight in nodes:
            E=d+node*w/2
            j=10**9*w*weight*(F((E-h)/2)-F(E-cold))
            i+=j
            q+=(E-h)*j
    p=(cold-h)*i.pad(Q('1e-25'),False)/10**9
    q=q.pad(Q('1e-25'),False)/10**9
    print('common shift',sh,'unstable')
    for name,val in [('heat',q),('power',p),('score',p-k*q)]:
        report(name,val)
    return q,p-k*q

a,u=witness('-1e-8')
b,v=witness('1e-8')

ql,qh=Q('.0137932738854'),Q('.0137932738855')
pl,ph=Q('.00560526381747'),Q('.00560526381749')
assert a.l>qh*S and b.h<ql*S
lower=Q('.00154120973719098')
assert min(u.l,v.l)>lower*S
assert ph-Q('.29464028')*ql-lower<Q('5.89e-13')
assert Q('5.89e-13')/pl<Q('1.06e-10')
print('A mixture at cycle heat loses less than 5.89e-13')

# Independent direct integrals, using the orbit enclosure of cycle.txt.
h,cold=dec('-.969815384814427 .8237215466')
p0,q0=C(),C()
for d,w,sign in [(a,b,s) for text,s in [('3.44290897 .1',1),
                                         ('12.3 .000005',1),
                                         ('2.73725848 2.35362e-6',-1)] for a,b in [dec(text)]]:
    for node,weight in nodes:
        E=d+node*w/2
        j=sign*w*weight*(F((E-h)/2)-F(E-cold))
        p0+=(cold-h)*j
        q0+=(E-h)*j
p0+=C(Q('196.562536165')/10**9).pad(Q('1.6e-17'),False)
q0+=C(Q('1237.668221765')/10**9).pad(Q('1.6e-17'),False)
score=p0-k*q0
for name,val in [('cycle heat',q0),('cycle power',p0),('cycle score',score)]:
    report(name,val)
assert ql*S<q0.l<=q0.h<qh*S and pl*S<p0.l<=p0.h<ph*S
assert score.h<(lower+Q('5.735e-13'))*S
assert score.l>Q('.00154120973776437')*S
assert (Q('.00154120973776437')-Q('.001541209737194'))>Q('5.70e-13')
print('Power gap between 5.70e-13 and 5.735e-13 at the heat cap or at equality')
