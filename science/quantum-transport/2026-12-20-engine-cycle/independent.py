"""High precision physical mu,T finite-difference test of local Hopf pricing."""

from engine import S,circuit
from warm import data
import mpmath as m
m.mp.dps=75
M=m.mpf
nodes,weights=m.gauss_quadrature(12,'legendre')
c=m.pi**2/3
def val(y): return M(y.l)/S
def avg(CT,e,w):
    TH,V,gates,seed=CT
    m1,T1,m2,T2,h=map(val,seed)
    TH,V=val(TH),val(V)
    def contacts(g):
        points=[]
        for center,width,i,j in g:
            for x,p in zip(nodes,weights):
                points.append((center+width*x/2,width*p/2,i,j))
        return points
    pts=contacts([(val(x),val(w),i,j) for x,w,i,j in gates]+[(M(e),M(w),2,3)])
    def field(z,tau=0):
        mu=[m1+z[0]*T1,m2+z[2]*T2,h+tau,V+tau]
        T=[T1*(1+z[1]),T2*(1+z[3]),TH,1]
        J=[0]*4
        Q=[0]*4
        for E,w,i,j in pts:
            F=lambda k:1/(1+m.exp((E-mu[k])/T[k]))
            I=w*(F(i)-F(j))
            J[i]+=I
            J[j]-=I
            Q[i]+=I*(E-mu[i])
            Q[j]-=I*(E-mu[j])
        mult=10**9 if TH==2 else 10**6
        return m.matrix([-J[0]*mult/T1,-Q[0]*mult/(c*T1*T[0]),-J[1]*mult/T2,-Q[1]*mult/(c*T2*T[1]),Q[2],(V-h)*J[2]])
    b=m.zeros(4,1);u=M('1e-14')
    def DF(z,tau=0):
        col=[]
        for j in range(4):
            d=m.eye(4)[:,j]*u
            col.append((field(z+d,tau)-field(z-d,tau))/(2*u))
        return m.matrix([[v[i] for v in col] for i in range(6)])
    A=DF(b)
    J=A[:4,:]
    eigen,vec=m.eig(J)
    k=max(range(4),key=lambda i:eigen[i].imag)
    om=eigen[k].imag
    q=vec[:,k]/vec[0,k];r=q.conjugate()
    p=(vec**-1)[k,:]*vec[0,k]
    def B(x,y):
        return (field((x+y)*u)-field((x-y)*u)-field((-x+y)*u)+field((-x-y)*u))/(4*u*u)
    def C(x,y,z):
        s=m.zeros(6,1)
        for a in (-1,1):
            for d in (-1,1):
                for f in (-1,1):
                    s+=a*d*f*field((a*x+d*y+f*z)*u)
        return s/(8*u**3)
    h11=-m.lu_solve(J,B(q,r)[:4,:])
    h20=m.lu_solve(2j*om*m.eye(4)-J,B(q,q)[:4,:])
    L=(p*(C(q,q,r)+2*B(q,h11)+B(r,h20))[:4,:])[0].real/2
    D=(field(b,u)-field(b,-u))/(2*u)
    theta=-m.lu_solve(J,D[:4,:])
    Jp=(DF(u*theta,u)-DF(-u*theta,-u))/(2*u)
    alpha=-(p*Jp[:4,:]*q)[0].real
    deriv=D+A*theta
    d=-L/alpha
    corr=(A*h11+B(q,r)).apply(m.re)
    G=deriv[5]/deriv[4]-(deriv[5]-corr[5]/d)/(deriv[4]-corr[4]/d)
    acc=(field(u*theta,u)+field(-u*theta,-u)-2*field(b))/(u*u)
    acc-=A*m.lu_solve(J,acc[:4,:])
    print('TH',TH)
    print('ddQ',m.nstr(acc[4],16))
    print('max balance',m.nstr(m.norm(field(b)[:4,:]),10))
    print('lambda',m.nstr(eigen[k],14))
    for n,y in zip(['l1','d','dQ','dP','Q2','P2','G'],[L/om,d,deriv[4],deriv[5],corr[4],corr[5],G]):
        print(n,m.nstr(y,16))
for t,fn,e,w,shift in [
        (2,circuit,'2.73725848','2.35362e-6',0),
        (8,circuit,'8.15455250','2.98108e-5',0),
        (8,data,'5.75719569','2.53513e-6',26),
        (20,data,'9.23572211','4.20455e-5',30),
    ]:
    avg(fn(t),M(e)-shift,w)
