"""Slope reversal and the limiting curvature at a critical direct width."""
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
    print("TH",TH.l//S,"center",e.l//10**42,"e-8")
    small=width*Q(99,100)
    wide=C.raw(small.l,width.h,0,0)
    assert e.norm()<21 and wide.l>0 and wide.h<S//4
    assert all(2*(e-x).l>(wide+w).h or 2*(x-e).l>(wide+w).h for x,w,i,j in gates)
    area=C.raw(-wide.h//2,(wide.h+1)//2,0,0)
    E=e+area
    a,b,_=bare(E)
    slope=(E-m[2])*b-a
    assert slope.h<0 and total(small)[1].l>0 and total(width)[1].h<0
    H0,_,Hpp,Pp,I0=total(wide)
    assert H0.l>0 and I0.l>0 and Hpp.h<0 and Pp.h<0
    show("integrand",slope)
    show("dQ low",total(small)[1])
    show("dQ high",total(width)[1])
    for group,x in zip(["Q","dQ","ddQ","dP","I"],total(wide)):
        show(group,x)

if __name__=='__main__':
    for t,fn,e,w,shift in [
        (2,circuit,'2.73725848','2.35362e-6',0),
        (8,circuit,'8.15455250','2.98108e-5',0),
        (8,data,'5.75719569','2.53513e-6',26),
        (20,data,'9.23572211','4.20455e-5',30),
    ]:
        evaluate(fn(t),C(Q(e))-shift,C(Q(w)))
