"""Critical seventh width by endpoint signs. Uses the common-gate equilibrium derivative."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'2026-12-20-engine-cycle'))
from engine import C,S,Q,c,nodes,roots,linear,F,coefs,circuit
from warm import data
from control import bil,show

def pad(x):
    return x.pad(Q(1,10**31),False)

def evaluate(ct,e,width):
    TH,V,gates,seed=ct
    z=[x.pad(Q(1,10**23),False) for x in seed]
    _,_,J,_,_,coeffs,_,_=roots(ct,z,True)
    m=[z[0],z[2],z[4],V]
    T=[z[1],z[3],TH,C(1)]
    mult=10**9 if TH.l==2*S else 10**6
    rates=[[C() for k in range(4)] for u in range(2)]
    obs=[[C() for k in range(8)] for u in range(2)]
    def lead(E,k):
        f=F((E-m[k])/T[k])
        g=f*(1-f)
        return f,g/T[k],g*(1-2*f)/(T[k]*T[k])
    for center,w,i,j in gates:
        if j<2:continue
        for x,p in nodes:
            E=center+x*w/2
            a,b,d=lead(E,j)
            r=(E-m[i])/T[i]
            for order,val in enumerate((b,d)):
                term=w*p*val*mult/T[i]
                rates[order][2*i]+=term
                rates[order][2*i+1]+=term*r
            if j!=2:continue
            f=F(r)
            g=f*(1-f)
            vals=[a-f,b,d,-g,-g*r/c]+[-v for v in coefs(r,f,g)[:3]]
            for row,k in zip(obs,(1,E-m[2])):
                for l,val in enumerate(vals):
                    row[l]+=w*p*k*val
    y=linear(J,[-pad(v) for v in rates[0]])
    B=[bil(y[:2],row[0])+bil(y[2:],row[1]) for row in coeffs]
    y2=linear(J,[-pad(v)-b for v,b in zip(rates[1],B)])
    def signal(row):
        a,b,d,du,dv,*q=map(pad,row)
        return [a,b+du*y[2]+dv*y[3],d+du*y2[2]+dv*y2[3]+bil(y[2:],q)]
    I,H=map(signal,obs)
    def bare(E):
        return [a-b for a,b in zip(lead(E,2),lead(E,3))]
    def total(w):
        direct=[[C() for k in range(3)] for j in (0,1)]
        for x,p in nodes:
            E=e+x*w/2
            for k,t in enumerate(bare(E)):
                direct[0][k]+=w*p*t
                direct[1][k]+=w*p*t*(E-m[2])
        i,ip,ipp=[a+pad(b) for a,b in zip(I,direct[0])]
        h,hp,hpp=[a+pad(b) for a,b in zip(H,direct[1])]
        return h,hp-i,hpp-2*ip,(V-m[2])*ip,i


    low=C(Q('2.35067314795e-6'))
    high=C(Q('2.35067314798e-6'))
    left,right=total(low)[1],total(high)[1]
    show("lower width derivative",left)
    show("upper width derivative",right)
    assert left.l>0 and right.h<0
    for w in [width,C.raw(low.l,high.h,0,0)]:
        heat=total(w)[0]
        show("heat",heat)
        assert Q('1.238323141311e-6')*S<heat.l<heat.h<Q('1.238323141329e-6')*S

if __name__=='__main__':
    evaluate(circuit(2),C(Q('2.73725848')),C(Q('2.35362e-6')))
