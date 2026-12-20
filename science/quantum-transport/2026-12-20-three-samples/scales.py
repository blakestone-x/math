"""Two-frequency readout test on z'=i z and an independent exact count replay."""
from itertools import combinations
from math import comb, factorial
import mpmath as mp

def counts():
    # Independent quotient count on A through both signs and shortest orbits.
    A=((5,2),(2,1))
    X=((1,0),(0,1))
    lengths=[]
    for n in range(1,101):
        X=tuple(tuple(sum(X[i][r]*A[r][j] for r in (0,1)) for j in (0,1)) for i in (0,1))
        (a,b),(c,d)=X
        same=abs((a-1)*(d-1)-b*c)-4+8
        opposite=abs((a+1)*(d+1)-b*c)-4
        assert same+opposite==2*(a+d)
        v=a+d-sum(k*u for k,u in enumerate(lengths,1) if n%k==0)
        assert v>0 and v%n==0
        lengths.append(v//n)
    print("primitive returns through n=10",*lengths[:10])
    print("primitive returns at n=100",lengths[-1])

mp.mp.dps=100
L=2**18
K=2**36
eps=mp.mpf(1)/(2*K)

def probe(x,m,h,phase):
    p,z=x
    u=mp.expj(K*p)
    w=mp.expj(L*p)*z
    q=mp.expj(p)+eps*w
    ideal=mp.matrix([(2+q.real)*u.real,(2+q.real)*u.imag,q.imag])
    vals=[]
    for j in range(m+6):
        t=h*j
        zt=w*mp.expj((L+1)*t)
        A=2+mp.cos(p+t)+eps*zt.real
        B=mp.sin(p+t-m*mp.pi/2)+eps*mp.im((-1j)**m*zt)/L**m
        val=h**m*A*mp.cos(K*p+j*phase)+B
        vals.append(val)
    return ideal,vals

def trial(m):
    # One unknown replacement and one erasure.
    n=m+6
    phase=mp.pi/n
    h=phase/K
    rows=[[mp.mpf(j)**r for r in range(m)]+[mp.cos(phase*j),
          -mp.sin(phase*j),mp.mpf(j)**m/factorial(m)] for j in range(n)]
    start=(mp.pi/7,mp.mpc('.1','.4'))
    cases=[start,(start[0]+2*mp.pi/K,-start[1]),(start[0],mp.mpc('.5','-.1')),
           (start[0]+mp.mpf(1)/K**2,start[1]),(-mp.pi/5,mp.j)]
    tests=[probe(x,m,h,phase) for x in cases]
    err=mp.mpf(0)
    ratio=mp.inf
    for ids in combinations(range(n),m+3):
        inv=mp.matrix([rows[j] for j in ids])**-1
        T=inv[m:,:]/h**m
        out=[]
        for ideal,vals in tests:
            v=mp.matrix([vals[j]+sum((l+1)*j**l for l in range(m)) for j in ids])
            y=T*v
            err=max(err,mp.norm(y-ideal))
            out.append(y)
        for i,j in combinations(range(len(out)),2):
            p,z=cases[i]
            q,w=cases[j]
            D=abs(mp.expj(p)-mp.expj(q))+abs(mp.expj(K*p)-mp.expj(K*q))+eps*abs(mp.expj(L*p)*z-mp.expj(L*q)*w)
            ratio=min(ratio,mp.norm(out[i]-out[j])/D)
    print("m",m,"subsets",comb(n,3),"error",mp.nstr(err,5),"minimum ratio",mp.nstr(ratio,5))
    assert err<mp.mpf('1e-5') and ratio>mp.mpf('.2')

if __name__=='__main__':
    counts()
    for m in range(4):
        trial(m)
