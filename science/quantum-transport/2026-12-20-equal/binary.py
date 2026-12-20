"""Two determinant poles and two linearly attracting Fermi states.
Uses the exact rectangle arithmetic of the nine-poles certificate.
"""
import sys
from pathlib import Path
from itertools import permutations
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'2026-12-19-nine-poles'))
from exact import C,Q,S,pi,psi,tau,log_near,mat,mul,solve

def logarithm(x):
    assert x.l>0
    n=0
    while x.h<S:
        x=2*x
        n+=1
    return (log_near(x)-n*log_near(C(2))).re()

def device():
    r=mix
    T=mat(4,lambda i,j:0)
    z=[C(0,-eps[0]),C(gap,-eps[1])]
    beta=[C(1,t)/C(1,-t) for t in tangent]
    B=1+(beta[0]+beta[1])/2
    T[1][2]=T[2][1]=r*(1-r)*(B*B.conj()).re()
    terms=[]
    for j in (0,1):
        R=mat(4,lambda i,k:0)
        for i in (1,2):
            coef=r if i!=1+j else 1-r
            T[3*j][i]=T[i][3*j]=C(coef*tangent[j]**2/(1+tangent[j]**2))
            R[3*j][i]=R[i][3*j]=C(0,eps[j]*coef/2)*beta[j]
        k=1-j
        other=Q(1,2)+(1+beta[k].conj())/2+C(0,eps[k])*beta[k].conj()/(z[j]-z[k].conj())
        R[1][2]=R[2][1]=C(0,-eps[j]*r*(1-r))*beta[j]*other
        for i in range(4):
            R[i][i]=-sum(R[i])
        terms.append((z[j],R))
    for i in range(4):
        T[i][i]=1-sum(T[i])
    return T,terms

def moments(state):
    a,s,b,t=state
    r=[C(alpha),a,b,C(delta)]
    k=[C(Q(1,2)),s,t,C(1)]
    c=[0,0,gap,gap]
    H=[[C(int(j==m)) for j in range(4)] for m in (-1,0,2,-1)]
    B=[[C(int(j==m)) for j in range(4)] for m in (-1,1,3,-1)]
    M=[];W=[]
    for i in range(4):
        u=-r[i]/k[i]
        v=(u*u+pi*pi/(3*k[i]*k[i]))/2
        row=[u+c[i]]+[-(h+u*d)/k[i] for h,d in zip(H[i],B[i])]
        row1=[v+c[i]*u+Q(c[i]**2,2)]+[-((u+c[i])*h+(2*v+c[i]*u)*d)/k[i] for h,d in zip(H[i],B[i])]
        M.append(row);W.append(row1)
    D=mat(4,lambda i,j:int(i==j)-T[i][j])
    U,V=mul(D,M),mul(D,W)
    logs=[logarithm(y) for y in k]
    for z,R in terms:
        L=[];N=[]
        for i in range(4):
            x=z-c[i]
            f,g=psi(Q(1,2)+tau*(r[i]+x*k[i]))
            row=[f-logs[i]]+[g*tau*(h+x*d)-d/k[i] for h,d in zip(H[i],B[i])]
            L.append(row)
            N.append([u+z*w for u,w in zip(M[i],row)])
        for out,part in [(U,L),(V,N)]:
            for i,row in enumerate(mul(R,part)):
                for j,x in enumerate(row):
                    out[i][j]=out[i][j]-2*x.re()
    data=[U[1],V[1],U[2],[v-gap*u for v,u in zip(V[2],U[2])]]
    return [[v[0]] for v in data],[v[1:] for v in data],U[0][0],V[0][0]+2*alpha*U[0][0]
def inventory(state):
    G=mat(4,lambda i,j:0)
    for i in (0,2):
        a,s=state[i:i+2]
        G[i][i]=1/s
        G[i+1][i]=G[i][i+1]=-a/(s*s)
        G[i+1][i+1]=(a*a+pi*pi/3)/(s*s*s)
    return G
def sign(J,G,r):
    ans=C()
    for p in permutations(range(4)):
        term=C(1)
        for i,j in enumerate(p):
            term*=J[i][j]-r*G[i][j]
            if sum(k>j for k in p[:i])%2:term=-term
        ans+=term
    assert ans.l>0 or ans.h<0
    return 1 if ans.l>0 else -1
def bounds(x,n=6):
    return (x.l*10**n//S,-(-x.h*10**n//S))
def check(seed,grid,jlo,jhi):
    y=[C(Q(t,10**14)) for t in seed]
    for _ in range(2):
        f,J,_,_=moments(y)
        step=solve(J,f)
        y=[C(Q(2*u.l-h[0].l-h[0].h,2*S)) for u,h in zip(y,step)]
    f,J,_,_=moments(y)
    A=solve(J,mat(4,lambda i,j:int(i==j)))
    rad=Q(1,10**19)
    step=max(x[0].norm() for x in mul(A,f))
    box=[x.pad(rad,False) for x in y]
    _,K,j,q=moments(box)
    rate=max(sum((int(i==k)-u).norm() for k,u in enumerate(row)) for i,row in enumerate(mul(A,K)))
    assert step<rad/2 and rate<Q(1,10)
    G=inventory(box)
    assert len(grid)==5 and all(i<k for i,k in zip(grid,grid[1:]))
    assert [sign(K,G,Q(t,10**6)) for t in grid]==[1,-1,1,-1,1]
    assert j.l*1000>jlo*S and j.h*1000<jhi*S
    print('state',*[bounds(x,10) for x in box],'at scale 1e10')
    print('T',bounds(1/box[1]),bounds(1/box[3]),'J',bounds(j),'Q',bounds(q),'at scale 1e6')
    print('spectral cuts',*grid,'at scale 1e6')
    print('step <',(1+step*10**27//1),'e-27, contraction <',(1+rate*10**10//1),'e-10')

alpha,delta,gap=Q(2),Q(-2),Q(10)
eps=[Q(1),Q(1)]
mix=Q(1,400)
tangent=[Q(0),Q(0)]
T,terms=device()
check([101655622458031,8501772899204,-77463495332152,8230283864473],
      [-90000,-70000,-40000,-5000,-180],-298,-297)
check([78075563551829,3991421397733,-56239787175798,3840340857655],
      [-60000,-40000,-25000,0,40],-431,-430)
check([34826492551250,794614840161,-15294522071375,781758109109],
      [-30000,-23000,-10000,-1000,-4],-732,-731)
print('Phase-shifted network')
alpha,delta,gap=Q(2),Q(-2),Q(7)
eps=[Q(3,5),Q(3,5)]
mix=Q(7,8000)
tangent=[Q(-1,100),Q(1,100)]
T,terms=device()
check([162378289859831,26382888293178,-142573356064541,30450905626363],
      [-150000,-125000,-50000,-5000,-2000],-58,-57)
check([110177546508691,4081501045577,-94622923584456,3964128359985],
      [-30000,-23000,-11000,0,40],-200,-199)
check([95296143883216,2678430842694,-80810045714443,2603798461660],
      [-23000,-15000,-10000,-1000,-20],-255,-254)
