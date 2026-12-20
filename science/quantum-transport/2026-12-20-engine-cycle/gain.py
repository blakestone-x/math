"""Second-order cycle means versus the equilibrium branch at matched heat."""
from math import isqrt
from engine import C, Q, S, c, F, nodes, circuit, roots, coefs, linear, mat
from warm import data

def show(label,x):
    assert x.p==x.q==0
    print(label,x.l//10**32,-(-x.h//10**32),'e-18')

def bil(q,coeff):
    u,v=q
    return (coeff[0]*u*u.conj()+coeff[1]*u*v.conj()+coeff[2]*v*v.conj()).re()*2

def check(ct):
    TH,V,gates,seed=ct
    print('hot temperature',TH.l//S,'cold potential floor in shifted frame',V.l//S)
    z=[x.pad(Q(1,10**23),False) for x in seed]
    _,D,J,A,_,coeffs,_,_=roots(ct,z,True)
    theta=linear([row[:4] for row in D[:4]],[-row[4] for row in D[:4]])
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
    Pp=(V-h)*Ip-I
    P2=(V-h)*I2
    for name,x in zip(('I','Q','dI','dQ','dP','I2','Q2','P2','gain','relative'),
                      (I,H,Ip,Hp,Pp,I2,H2,P2,P2-Pp*H2/Hp,(P2-Pp*H2/Hp)/((V-h)*I))):
        show(name,x)
    assert Hp.l>0 and H2.h<0 and (P2-Pp*H2/Hp).h<0

if __name__=='__main__':
    for ct in circuit(2),circuit(8),data(8),data(20):
        check(ct)
