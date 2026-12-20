"""Second-order cycle means versus the equilibrium branch at matched heat."""
from math import isqrt
from engine import certify, C, Q, S, c, F, nodes, circuit, roots, coefs, linear, mat
from warm import data

def show(label,x):
    assert x.p==x.q==0
    print(label,x.l//10**32,-(-x.h//10**32),'e-18')

def bil(q,coeff):
    u,v=q
    return (coeff[0]*u*u.conj()+coeff[1]*u*v.conj()+coeff[2]*v*v.conj()).re()*2

def check(ct,l1,extra_center,extra_width):
    TH,V,gates,seed=ct
    print('hot temperature',TH.l//S,'cold potential floor in shifted frame',V.l//S)
    z=[x.pad(Q(1,10**23),False) for x in seed]
    _,D,J,A,_,coeffs,_,_=roots(ct,z,True)
    R=[C() for _ in range(4)]
    for center,width,i,j in gates:
        if j!=3:continue
        for x,p in nodes:
            E=center+x*width/2
            a=F(E-V)
            d=p*width*a*(1-a)
            R[2*i]+=d
            R[2*i+1]+=d*E
    mult=10**9 if TH.l==2*S else 10**6
    theta=linear([row[:4] for row in D[:4]],[-row[4]-(v*mult).pad(Q(1,10**31),False) for row,v in zip(D,R)])
    Hder=sum(a*b for a,b in zip(D[4],theta))
    w2=A[2]/A[0]
    omega=C.raw(isqrt(w2.l*S),isqrt(w2.h*S)+1,0,0)
    eig=C(0,1)*omega
    q=[C(1)]+linear(mat(3,lambda i,j:J[i+1][j+1]-eig*(i==j)),[-row[0] for row in J[1:]])
    B=[bil(q[:2],row[0])+bil(q[2:],row[1]) for row in coeffs]
    h11=linear(J,[-x for x in B])
    _,_,m,T,h=z
    moments=[[C() for _ in range(7)] for i in (0,1)]
    for center,width,i,j in gates:
        if j!=2: continue
        assert i==1
        for x,p in nodes:
            E=center+x*width/2
            r=(E-m)/T
            f=F(r)
            a=F((E-h)/TH)
            g=f*(1-f)
            vals=[a-f,a*(1-a)/TH,-g,-g*r/c]+[-b for b in coefs(r,f,g)[:3]]
            for row,k in zip(moments,(1,E-h)):
                for j0,t in enumerate(vals):
                    row[j0]+=p*width*k*t
    def parts(row):
        y,dh,du,dv,*b=[x.pad(Q(1,10**31),False) for x in row]
        eq=dh+du*theta[2]/T+dv*c*theta[3]/T
        cycle=du*h11[2]+dv*h11[3]+bil(q[2:],b)
        return y,eq,cycle
    I,Ip,I2=parts(moments[0])
    H,Hp,H2=parts(moments[1])
    Hp-=I
    show("derH",Hder)
    alpha=Hder/(2*A[0]*((A[3]/w2-w2)*(A[3]/w2-w2)+A[0]*A[0]*w2))
    d=-omega*l1/alpha
    show("d",d)
    show("Q2/d",H2/d)
    center,width=extra_center,extra_width
    assert center.norm()<21 and 0<width.l and width.h<S//4
    assert all(2*(center-x).l>(width+w).h or 2*(x-center).l>(width+w).h for x,w,i,j in gates)
    add=[C() for _ in range(4)]
    for x,p in nodes:
        E=center+x*width/2
        a=F((E-h)/TH);b=F(E-V)
        j=a-b
        der=a*(1-a)/TH-b*(1-b)
        for k,term in enumerate([j,der,(E-h)*j,(E-h)*der-j]):
            add[k]+=p*width*term
    j,jp,w,wp=[v.pad(Q(1,10**31),False) for v in add]
    I+=j;Ip+=jp;H+=w;Hp+=wp
    Pp=(V-h)*Ip
    P2=(V-h)*I2
    assert Hder.l>0 and d.l>0 and I.l>0 and H.l>0
    assert H2.h<0 and P2.h<0
    slope=Hp-H2/d
    gain=Pp/Hp-(Pp-P2/d)/slope
    for name,x in zip(('I','Q','P','dI','dQ','dP','I2','Q2','P2','dQcycle','dPcycle','gain per heat decrement'),
                      (I,H,(V-h)*I,Ip,Hp,Pp,I2,H2,P2,slope,Pp-P2/d,gain)):
        show(name,x)
    assert Hp.h<0 and slope.l>0 and gain.l>0 and Pp.h<0 and (Pp-P2/d).h<0

if __name__=='__main__':
    for t,fn,e,w,shift in [
        (2,circuit,'2.73725848','2.35362e-6',0),
        (8,circuit,'8.15455250','2.98108e-5',0),
        (8,data,'5.75719569','2.53513e-6',26),
        (20,data,'9.23572211','4.20455e-5',30),
    ]:
        check(fn(t),certify(t,fn),C(Q(e))-shift,C(Q(w)))
