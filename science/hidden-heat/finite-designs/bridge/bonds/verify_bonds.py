import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
import verify,dual
from certificate import P,S,D,G,H,energy,F
if not __debug__:raise RuntimeError("Enable assertions.")

def line(a,w,offset=0):
    # Exact integral of (offset-W')^2 on an edge of length w.
    return w*offset**2-2*offset*F(a[-1]-a[0],S)+F(
        sum(t*u*H[i][j] for i,t in enumerate(a) for j,u in enumerate(a)),D*S*S)/w

def integrate(data,after,h,window):
    x,y,U,W=data
    assert all(isinstance(t,F) for t in x+y)
    assert x==sorted(set(x)) and y==sorted(set(y))
    assert x[:2]==[0,1] and x[-1]==32 and {3,4}.issubset(x)
    assert y[0]==0 and y[-2:]==[15,16] and {1,10,13,14}.issubset(y)
    for A in (U,W):
        assert len(A)==P*(len(y)-1)+1
        assert all(len(row)==P*(len(x)-1)+1 and all(type(v)==int for v in row) for row in A)
    assert not any(W[-1]) and all(row[0]==row[-1]==0 for row in W)
    assert h in (None,10) and (h or not any(U[0]))
    eu=eq=mass=contact=length=F(0)
    def label(i,j):
        X,Y=x[i],y[j]
        if X<3:return 200 if Y<14 else 1
        if X<4:return 200 if after and 10<=Y<13 else 1
        return 6 if Y<1 else 200
    for j,a in enumerate(y[:-1]):
        dy=y[j+1]-a
        for i,c in enumerate(x[:-1]):
            dx=x[i+1]-c
            k=label(i,j)
            def patch(A):
                return [r[P*i:P*i+P+1] for r in A[P*j:P*j+P+1]]
            B,C=patch(U),patch(W)
            src=int(not window or (c<1 and a>=15))
            v=(max(F(-1),a-16)*int(c<1) if window else a-16)
            mass+=src*dx*dy*sum(map(sum,B))/(S*(P+1)**2)
            eu+=k*energy(B,dx,dy)
            cross=dy*sum((r[-1]-r[0])*(v+src*dy*(m+1)/(P+2))
                         for m,r in enumerate(C))/(S*(P+1))
            sq=dx*dy*(v*v+v*src*dy+src*src*dy**2/3)
            eq+=(energy(C,dx,dy)-2*cross+sq)/k
            if i and k!=label(i-1,j):
                contact+=line([r[0] for r in C],dy)
                length+=dy
            if j and k!=label(i,j-1):
                contact+=line(C[0],dx,v)
                length+=dx
            if h and j==0:
                eu+=dx*h*sum(t*u*G[m][n] for m,t in enumerate(B[0])
                             for n,u in enumerate(B[0]))/(D*S*S)
                eq+=line(C[0],dx,v)/h
    assert length==(57 if after else 61)
    gap=eq+eu-2*mass
    assert gap>=0 and contact>0
    return gap,contact,2*mass-eu,eq

def build():
    for h in (None,10):
        for after in (False,True):
            for window in (False,True):
                yield h,after,window,(dual if window else verify).generate(after,h)

def check(stream):
    seen=[]
    for h,a,w,data in stream:
        gap,contact,lo,hi=integrate(data,a,h,w)
        idx=2*int(h==10)+int(a)
        seen.append((idx,w))
        ef,cf,cg,base,U,L,tot=parameters(idx)
        if w:
            assert gap<F(1,5000000) and contact<cg
        else:
            assert gap<ef**2 and contact<cf
            A=data[2]
            avg=F(sum(sum(z[:P+1]) for z in A[-P-1:]),S*(P+1)**2)
            assert F(max(map(max,A)),S)<U
            if a:
                from certificate import low_corner
                assert avg>base and low_corner(A,True)>L and hi<tot
            else:
                assert avg<base and lo>tot
        print("h",h,"after",a,"window source",w,"passed",flush=True)
    assert seen==[(i,w) for i in range(4) for w in [False,True]]

from math import isqrt
def up(x):
    k=10**10
    return F(isqrt(int(k*k*x))+1,k)

def loss(p,r):
    e,A,B=p[:3]
    return up((e**2+r*A)*(F(1,5000000)+r*B))

def parameters(i):
    vals=[
        ('0.002',5870,'.311','2.95634','3.254',0,'1294.09'),
        ('0.003',4390,'.322','3.77637','3.943','3.940','1162.42'),
        ('0.002',6111,'.326','5.11092','5.278',0,'2153.65'),
        ('0.002',5592,'.330','5.87020','6.037','6.034','2112.30')]
    return list(map(F,vals[i]))

def show():
    B=F('1.23')
    for i in [0,2]:
        p,q=parameters(i),parameters(i+1)
        print("Isothermal" if not i else "Exchange 10")
        c=F('4.3' if i else '3.1')
        for r in map(F,['0.001','0.005','0.007']):
            old=p[3]+B*p[0]+loss(p,r)
            new=q[3]-B*q[0]-loss(q,r)
            mean=1-(q[-1]+r*q[1])/p[-1]
            print(r,"K",int((new-old)*500)/100,"mean percent",int(mean*10000)/100)
            assert new>old and mean>0
        for r in map(F,['0.0001','0.0002']):
            H=q[4]+c*up(q[0]**2+r*q[1])+F(1,512)
            b=eta=F('.005')
            old=(1+eta)*(p[3]+B*p[0]+loss(p,r))
            new=(1-eta)*((1-2*b*H)*(q[3]-B*q[0]-loss(q,r))-b*H/6)
            assert new>old and 1>2*b*H
            print(r,"losses K",int((new-old)*500)/100)
        for r in map(F,['0.0000001','0.0000005','0.000001']):
            old=p[4]+c*up(p[0]**2+r*p[1])+F(1,512)
            new=q[5]-c*up(q[0]**2+r*q[1])
            assert new>old
            print(r,"peak percent",int((new/old-1)*10000)/100)

        # The modified window as a lower bound on the new peak.
        r=F('0.0000005')
        old=p[4]+c*up(p[0]**2+r*p[1])+F(1,512)
        new=q[3]-B*q[0]-loss(q,F('.007'))
        assert 5*(new-old)>F('.24' if i else '.42')
        print("Asymmetric bond caps passed.")

if __name__=='__main__':
    check(build())
    show()
