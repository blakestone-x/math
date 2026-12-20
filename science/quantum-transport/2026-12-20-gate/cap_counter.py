"""At t = -0.20 the original seven-band circuit has a stable equilibrium
drawing less hot heat and producing more power than the t = -0.12 cycle.
Use Python 3 with assertions and the sibling engine-cycle proof library.
"""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'2026-12-20-engine-cycle'))
from engine import C,Q,S,circuit,dec,roots,linear,solve,mid,mat,dot,F,nodes

if not __debug__:
    raise RuntimeError('enable assertions')

def equilibrium(shift,seed):
    TH,cold,bands,_=circuit(2)
    cold+=shift
    h=C(Q('-.849815384814427'))+shift
    data=(TH,cold,bands,[])
    y=dec(seed)
    for _ in range(2):
        f,D,*_=roots(data,y+[h])
        correction=linear([row[:4] for row in D[:4]],f[:4])
        y=[mid(u-v) for u,v in zip(y,correction)]
    f,D,*_=roots(data,y+[h])
    L=solve([[mid(x) for x in r[:4]] for r in D[:4]],mat(4,lambda i,j:int(i==j)))
    radius=Q(1,10**22)
    box=[v.pad(radius,False) for v in y]
    g,M,J,A,_,_,hot,_=roots(data,box+[h])
    D=[r[:4] for r in M[:4]]
    assert max(dot(r,f[:4]).norm() for r in L)<radius/2
    assert max(sum((int(i==j)-dot(r,col)).norm() for j,col in enumerate(zip(*D)))
               for i,r in enumerate(L))<Q(1,2)
    return box,A,g[4],hot,h,cold

def report(label,x):
    assert x.p==x.q==0
    scale=10**13
    print(label,x.l*scale//S,-(-x.h*scale//S),'e-13')

def main():
    seed='4.88240900097711 .360321160037903 11.07893721837317 .061348056367258'
    box,A,H,hot,h,cold=equilibrium(C(Q('-.20')),seed)
    for name,x in zip(('muA','TA','muB','TB'),box):
        report(name,x)
    assert min(a.l for a in A+[H])>0
    print('all quartic coefficients and third Hurwitz determinant positive')
    d,w=dec('2.73725848 2.35362e-6')
    I,Qhot=hot
    for node,weight in nodes:
        E=d+node*w/2
        current=10**9*w*weight*(F((E-h)/2)-F(E-cold))
        I+=current
        Qhot+=current*(E-h)
    P=(cold-h)*I.pad(Q('1e-26'),False)
    Qhot=Qhot.pad(Q('1e-26'),False)
    report('1e9 P',P)
    report('1e9 Q',Qhot)
    assert P.l>207*S and 0<Qhot.l<=Qhot.h<1237*S

if __name__=='__main__':
    main()
