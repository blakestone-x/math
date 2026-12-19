"""Bound the gain from moving the optimal directional cuts around their initial positions."""
import sys,os
from pathlib import Path
from fractions import Fraction as F
from itertools import combinations
if not __debug__:raise RuntimeError("Enable assertions")
root=Path(os.getenv('TRANSPORT_ROOT',Path(__file__).resolve().parents[1]))
sys.path.insert(0,str(root/'2026-12-19-directional-heat'))
from verify import I,box,S,assignment,pm,eye,matmul,transpose,negative,HERE,logistic
from certify import negexp
Y=[box(x)+pm(box('1e-22')) for x in (HERE/'stationary.txt').read_text().split()]
K=[[box(x) for x in row.split()] for row in (HERE/'prices.txt').read_text().splitlines()]
v,a,b,d,e,A,B,C,D,L=Y
T=eye(5)+K
Z=box(0)
def norm(u):return sum(map(abs,u),Z)
def sup(u):return I(abs(u).h,abs(u).h)
def lin(u,a,w):return [x+a*y for x,y in zip(u,w)]
def add(H,q,g):
    for i,u in enumerate(g):
        for j,w in enumerate(g):H[i][j]+=q*u*w
def model():
    z=[v,a,d,v];s=[box('.5'),b,e,box(1)]
    p=[v*(1-2*L),A,C,Z];t=[-L,B,D,Z]
    n=[Z]*5
    dz=[T[0],T[1],T[3],T[0]];ds=[n,T[2],T[4],n]
    dp=[lin([(1-2*L)*q for q in T[0]],-2*v,T[9]),T[5],T[7],n]
    dt=[[-q for q in T[9]],T[6],T[8],n]
    return [list(zip(z,s,dz,ds)),list(zip(p,t,dp,dt))]
M=model()

def base(i,x):return i[0]+x*i[1]
def grad(i,x):return lin(i[2],x,i[3])
def diff(i,j):return (i[0]-j[0],i[1]-j[1],lin(i[2],-1,j[2]),lin(i[3],-1,j[3]))
def widen(i,x,R):return base(i,x)+pm(R*norm(grad(i,x)))
def fmax(a,b):
    t=max(0,min(a.l,b.l),-max(a.h,b.h))
    g=logistic(I(t,t))
    return sup(g*(1-g))

def cuts(R):
    points=[]
    for k,data in enumerate(M):
        for i,j in combinations(range(4),2):
            d0=diff(data[i],data[j])
            slope=d0[1]+pm(R*norm(d0[3]))
            c=-d0[0]/d0[1]
            if k==0 and (i,j)==(0,3):
                c=Z
                assert all(x.l==x.h==0 for x in grad(d0,c))
            movement=sup(R*norm(grad(d0,c))/abs(slope))
            points.append((c,k,i,j,d0,slope,movement))
    points.sort(key=lambda u:u[0].l)
    assert all(a[0].h<b[0].l for a,b in zip(points,points[1:]))
    assert [u[1:4] for u in points[:4]]==[(1,0,2),(0,0,2),(1,1,3),(0,1,3)]
    ranges=[x+pm(m) for x,k,i,j,d,s,m in points]
    for i,q in enumerate(ranges):
        for j,b0 in enumerate(ranges[:i]):
            if (j,i) not in ((0,1),(2,3)):assert b0.h<q.l,(j,i,b0,q)
    assert ranges[0].l>-60*S and ranges[-1].h<60*S
    return points

def perm(x):
    V=[]
    for m in M:
        A=[base(q,x) for q in m]
        idx=sorted(range(4),key=lambda i:A[i].l)
        assert all(A[a].h<A[b].l for a,b in zip(idx,idx[1:]))
        V.append(idx)
    return [V[0][V[1].index(i)] for i in range(4)]

def boundaries(H,R,points,perms):
    print("Cut  type  pair   displacement upper   central charge   bounded charge")
    for n,(x,k,i,j,d,s,m) in enumerate(points):
        g=grad(d,x)
        pp=perms[n]
        if k==0:u,w=pp.index(i),pp.index(j)
        else:u,w=pp[i],pp[j]
        if n<4:
            assert (u,w) in ((i,j),(j,i))
        a,b=M[1-k][u],M[1-k][w]
        dd=diff(a,b)
        if k==0:
            f=logistic(base(M[0][i],x))
            cc=abs(base(dd,x))*f*(1-f)/abs(d[1])
        else:
            cc=abs(logistic(base(a,x))-logistic(base(b,x)))/abs(d[1])
        add(H,-cc,g)
        z=x+pm(m)
        gap=sup(widen(dd,x,R))+sup(dd[1]+pm(R*norm(dd[3])))*m/3
        if k==0:
            density=fmax(widen(M[0][i],z,R),widen(M[0][j],z,R))
            cost=sup(gap*density/abs(s))
        else:
            A=widen(a,z,R);B=widen(b,z,R)
            cost=sup(I(0,min((gap*fmax(A,B)).h,abs(logistic(A)-logistic(B)).h))/abs(s))
        add(H,cost,g)
        print(f"{n+1:2d}   {'p' if k else 'z'}     {'HABC'[i]}{'HABC'[j]}    {m.h/S:13.9g}    {cc.h/S:13.9g}    {cost.h/S:13.9g}")

def variation(H,R,points,perms,step=10):
    assert umin(R) and R.h<=S//100
    for m in M[1]:
        for q in M[1]:
            a,b,c,d=diff(m,q)
            assert all(abs(x).h<=2*S for x in (a,b))
            assert norm(c).h<=5*S and norm(d).h<=5*S
    assert points[0][0].l>-60*S and points[-1][0].h<60*S
    M0=-60*S
    cells=0
    for j,perm0 in enumerate(perms):
        l=M0
        r=points[j][0].h if j<len(points) else 60*S
        while l<r:
            cells+=1
            u=min(l+S//step,r)
            x=I(l,u)
            mid=box(F(l+u,2*S))
            length=box(F(u-l,S))
            for i,w in enumerate(perm0):
                if i==w:continue
                price=diff(M[1][w],M[1][i])
                a=M[0][w]
                delta=R*norm(grad(a,x))
                z=abs(base(a,x)+pm(delta))
                assert z.h<=64*S
                f=logistic(z)
                g=f*(1-f)
                g2=sup(g*(1-2*f))
                g3=sup(g*(1-6*g))
                factor=sup(abs(base(price,x))*g3*delta/3+R*norm(grad(price,x))*g2)
                if w in (0,3):
                    H[0][0]+=length*factor
                else:
                    j0=1 if w==1 else 3
                    H[j0][j0]+=length*factor
                    for m,n in ((0,1),(1,0)):H[j0+m][j0+n]+=length*mid*factor
                    H[j0+1][j0+1]+=length*(mid*mid+length*length/12)*factor
            l=u
        if j<len(points):M0=points[j][0].l
    # Bound both tails, all four columns.
    u=box(0)
    for k in range(5):u=2*61**k+2*k*u
    rem=sup(48*R*u*negexp(28*S))
    assert rem.h<=S//10000
    for i in range(5):H[i][i]+=rem
    print("Fixed-schedule cells",cells,"tail allowance",rem)

def umin(R):
    return all((s-pm(R*norm(g))).l>=S//2 and sup(a+pm(R*norm(d))).h<=2*S for a,s,d,g in M[0])

def run(radius='.006',loss='.01',step=10):
    R=box(radius)
    assert 0<R.l<=R.h<=S//100
    assert v.l>15*S//10 and L.l>(R*norm(T[9])).h
    assert norm(T[9]).h<S
    assert (2*R*R*norm(T[9])/(v-R)).h<S//1000
    points=cuts(R)
    c=[x for x,*_ in points]
    perms=[perm((l+u)/2) for l,u in zip([-60]+c,c+[60])]
    H=matmul(transpose(T),matmul(assignment(Y)[2],T))
    boundaries(H,R,points,perms)
    H[0][0]+=sup(4*box('.375')*R*norm(T[9])/(v*(v-R)))
    variation(H,R,points,perms,step)
    negative(H,F(loss)*F('1.001'))
    print("Verified radius",radius,"penalty",loss)
if __name__=='__main__':run()
