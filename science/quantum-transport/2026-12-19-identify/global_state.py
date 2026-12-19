"""A priori bounds for every positive-temperature equilibrium."""
from grid import *
sys.path.insert(0,str(base.resolve()))
import verify  # registers the sibling integration directory
from integrate import fermi,S
from math import factorial
from functools import lru_cache
if not __debug__:raise RuntimeError('Enable assertions.')
Q=10**12
M=10000
N=100  # mesh width 1/N
L=64*N
assert M%N==0
v=nom["v"]
K=nom["K"]
pi=F("1.64493406684"); piu=F("1.64493406686")
def atan(t,n):
    return sum(F((-1)**k,(2*k+1)*t**(2*k+1)) for k in range(n))
assert pi<(16*atan(5,12)-4*atan(239,13))**2/6<(16*atan(5,13)-4*atan(239,12))**2/6<piu
assert sum(F(40**i,factorial(i)) for i in range(60))>Q
def down(x):return x.__floor__()
def up(x):return x.__ceil__()
def round_down(x):return F(down(M*x),M)
def round_up(x):return F(up(M*x),M)
def root_lo(x):return F(isqrt(max(0,down(M*M*x))),M)
def root_hi(x):return F(isqrt(max(0,down(M*M*x)))+1,M)

@lru_cache(50000)
def high(y,t):
    # Upper bound on Q F(y/t), including t=0 limits.
    if t==0:return Q if y<=0 else 0
    if y>=40*t:return 1
    if y<=-40*t:return Q
    return min(Q,fermi(y,t)*Q//S+2)
@lru_cache(None)
def grid():
    assert s==F(".995") and v==F("1.538") and K==F(".025")
    G=[]
    for sign in [1,-1]:
        pts=[]
        for j in range(L):
            x=F(sign*(2*j+1),2*N)
            t=s-target(x)[0]
            radius=sum(abs(b)/(max(0,abs(x-a)-F(1,2*N))**2+b*b)
                       for a,b,h in nom["poles"])/(2*N)
            lo=max(0,down((t-radius)*Q));hi=min(Q,up((t+radius)*Q))
            pts.append((lo,hi))
        G.append(pts)
    return G
def box(z,T):
    return (z,z,T,T)
def size(bounds):
    z0,z1,T0,T1=bounds
    return max(z0*z0,z1*z1)/2+piu*T1*T1
def tail(bounds):
    l,u,v,w=bounds
    z=max(abs(l),abs(u))
    assert z<64
    n=int((64-z)*M)
    r=int(w*M)
    assert n==(64-z)*M and r==w*M
    p=high(n,r)
    # exp(-t) <= 2 F(t), t>=0, and t_AB <= .07 here.
    return F(".07")*min(size(bounds),4*w*(64+w)*p/Q)
def integrals(bounds):
    m0,m1,t0,t1=map(lambda x:int(x*M),bounds)
    assert tuple(F(x,M) for x in [m0,m1,t0,t1])==bounds
    A=B=C=D=0
    for k,pts in enumerate(grid()):
        z0,z1=(m0,m1) if not k else (-m1,-m0)
        for j,(a,b) in enumerate(pts):
            lo=j*(M//N)-z1
            hi=(j+1)*(M//N)-z0
            u=b*high(lo,t1 if lo>=0 else t0)
            l=a*(Q-high(-hi,t0 if hi>=0 else t1))
            A+=l if not k else -u
            B+=u if not k else -l
            C+=l*j
            D+=u*(j+1)
    rem=tail(bounds)
    return (F(A,N*Q*Q)-rem/64,F(B,N*Q*Q)+rem/64,F(C,N*N*Q*Q),F(D,N*N*Q*Q)+rem)

def escape():
    # H=max probe second shifted energy moment
    w=F(20)
    amp=F(1,7)+sum(abs(b)/(w-abs(a)) for a,b,_ in nom["poles"])
    assert (F(1,7)+sum(abs(h)/(64-abs(a)) for a,h,_ in nom["poles"]))**2<F(".07")
    assert nom["gain"]>7 and amp*amp<F(".4")
    # rho>=.995. Right side 400+.4H+15+.001(2H+22)+.05(1+sqrt(H)).
    assert F(".995")*1000 > 400+F(".4")*1000+15+F(".001")*2022+F(".05")*33
    assert 2*v*v+4*piu+3*(v*v/2+piu)<22 and 2*v*v+4*piu<15
    assert 45**2>2000 and pi*25**2>1000
    hot=box(-2*v,F(2)); cold=box(-v,F(1))
    eh=integrals(hot); ec=integrals(cold)
    states=[(F(-45),F(45),F(0),F(25))]*2
    for step in range(21):
        if step==20:
            outer=[tuple(map(F,u)) for u in [["-1.51","-1.32","1.075","1.26"],["-3.28","-3.06","1.79","1.98"]]]
            for u,q in zip(states,outer):
                assert q[0]<u[0]<u[1]<q[1] and q[2]<u[2]<u[3]<q[3]
            states=outer
        E=[size(t) for t in [*states,hot,cold]]
        a0=F(".002")*sum(root_hi(h) for h in E+[E[-1]]*2)
        a1=F(".001")*(sum(E)+2*E[-1])
        new=[]
        for i in (0,1):
            R=states[i];B=states[1-i]
            lo,hi,l,u=integrals(B)
            h0,h1,h2,h3=ec if i==0 else eh
            k,j=(F(0),s) if i==0 else (s,F(0))
            Z=-2*v*k-v*j
            H=(2*v**2+4*pi)*k+(v**2/2+pi)*j
            G=(2*v**2+4*piu)*k+(v**2/2+piu)*j
            low=Z-v*(1-s)+lo-h1-a0
            high=Z+hi-h0+a0
            z0=round_down(min(low,low/s))
            z1=round_up(max(high,high/s))
            if step<20:
                z0=max(z0,R[0]); z1=min(z1,R[1])
            p=(H+l-h3+K*(B[2]+1+i-2*R[3])-a1)
            q=(G+u-h2+K*(B[3]+1+i-2*R[2])+a1+(1-s)*(v*v/2+piu))/s
            t0=root_lo((p-max(z0*z0,z1*z1)/2)/piu)
            t1=root_hi((q-max(z0,-z1,0)**2/2)/pi)
            if step<20:
                t0=max(t0,R[2]); t1=min(t1,R[3])
            assert z0<z1 and t0<t1
            new.append((z0,z1,t0,t1))
        if step in [0,5,10,14,19,29]:print(step+1,[[float(y) for y in p] for p in new],flush=True)
        if step==20:
            print('image',[[float(y) for y in p] for p in new])
            for u,q in zip(new,outer):
                assert q[0]<u[0]<u[1]<q[1] and q[2]<u[2]<u[3]<q[3]
        else:states=new
    return states
def diff(bounds,is_cross):
    m0,m1,t0,t1=map(lambda x:int(x*M),bounds)
    assert tuple(F(x,M) for x in [m0,m1,t0,t1])==bounds
    assert max(abs(m0),abs(m1))<=4*M and M<=t0<t1<=2*M
    C=D=0
    for k,pts in enumerate(grid()):
        z0,z1=(m0,m1) if not k else (-m1,-m0)
        for j,(a,b) in enumerate(pts):
            L=j*(M//N);U=(j+1)*(M//N)
            dist=max(0,L-z1,z0-U)
            far=max(U-z0,z1-L)
            v=min(Q//2,high(dist,t1))
            P=(Q//1000+(b if is_cross else 0))*v*(Q-v)*M*(t0+far)
            C+=P;D+=P*(j+1)
    den=Q**3*t0*t0*N
    assert sum(F(30**k,factorial(k)) for k in range(61))>10**13
    assert 4*(64**2+4*64+8+5*66)*F(1,10**13)<F(1,10**8)
    return F(C,den)+F(1,10**8),F(D,N*den)+F(1,10**8)

def verify_all():
    states=escape()
    print('bounds',[[float(v) for v in q] for q in states])
    r=s
    for i in (0,1):
        x,y=diff(states[i],False)
        a,b=diff(states[1-i],True)
        z=(x+a)/r
        h=(y+b+3*K)/r
        T=(h+z*max(abs(u) for u in states[i][:2]))/(2*pi*states[i][2])
        print('bound',i,float(z),float(T),flush=True)
        assert max(z,T)<F(".90")

if __name__=='__main__':verify_all()
