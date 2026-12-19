"""Numerical exact-efficiency branch check for third.md. Requires mpmath.
All evaluations use actual row-to-column permutations.
No floating-point result is required for any asymptotic bound.
"""
from mpmath import mp

mp.dps = 85
v = mp.findroot(lambda x: x*mp.tanh(x/2)-3, 3)
def g(x):
    return 1/(4*mp.cosh(x/2)**2)
g0 = g(v)

def phi(f,r):
    return sum(c*j**2/mp.sqrt(abs(f)*g(v+f/j))
               for c,j in ((1,r+1),(1,r-1),(mp.sqrt(2),r)))

f,r = mp.findroot((lambda f,r: mp.diff(lambda u: phi(u,r),f),
                   lambda f,r: mp.diff(lambda u: phi(f,u),r)),(1.548,-.29))
C = 2*mp.sqrt(3*v*g0/2)*phi(f,r)
D = C**mp.mpf('1.5')/(6*mp.sqrt(3))
rules={n:tuple(zip(*mp.gauss_quadrature(n,'legendre'))) for n in (10,21)}

def engine(H,delta,directional):
    # Cold temperature 1. Indices H,A,B,C are 0,1,2,3.
    h=1/(H-1)
    c=1-1/H
    R=mp.sqrt(h*g0)*phi(f,r)
    V,U=(H-1)*v,H*v
    eta=3*c*U*delta/(2*(1-delta))
    eps=mp.sqrt(eta)
    d=1-mp.sqrt(eps*R/6) if directional else 1+12*eps
    a=[0,-d*(1+r)*h/f,-d*(1-r)*h/f]
    beta=[h+eta*ai for ai in a]+[h+1]
    J0=g0*eta**2/2
    K=mp.mpf('1.125')*H*(H-1)**2*v**3*g0
    assert min(beta)>0

    def evaluate(p1,p2,p3,bB,s,n=10,replay=False):
        b=[0,d,bB]
        alpha=[v+eta*bi for bi in b]+[v]
        bands=[]
        for i,j,p in ((0,1,p1),(0,2,p2),(1,2,p3)):
            gap=a[j]-a[i]
            Z=-(b[j]-b[i])/gap
            end=Z+mp.sign(p/gap)*eps*mp.sqrt(g0*abs(p)/(g(v+h*Z)*abs(gap)))
            bands.append((min(Z,end),max(Z,end),((i,j),(j,i))))
        left=[eta*b[i]/(1-eta*a[i]) for i in range(3)]
        right=[eta*(b[i]+s)/(1-eta*a[i]) for i in range(3)]
        for i,j in ((2,0),(0,1)):
            if directional:
                assert right[i]>left[j]
                bands.append((left[j],right[i],((3,i),(i,j),(j,3))))
                right[i],left[j]=left[j],right[i]
            else:
                assert right[i]<left[j]
        for i in range(3):
            bands.append((left[i],right[i],((i,3),(3,i))))
        bands.sort()
        assert all(a1<=b0 for (_,a1,_),(b0,_,_) in zip(bands,bands[1:]))
        currents=[mp.mpf('0')]*4
        moments=[mp.mpf('0')]*4
        entropy=0
        for lo,hi,rows in bands:
            assert lo<hi and sorted(i for i,j in rows)==sorted(j for i,j in rows)
            for p,w in rules[n]:
                z=(lo+hi+(hi-lo)*p)/2
                x=[a0+b0*z for a0,b0 in zip(alpha,beta)]
                F=[1/(1+mp.exp(u)) for u in x]
                for i,j in rows:
                    dj=(F[i]-F[j])*(hi-lo)*w/(2*J0)
                    currents[i]+=dj
                    moments[i]+=dj*z
                    entropy+=(v+h*z-x[i])*dj*3/(2*eta)
        residuals=(currents[1],currents[2],moments[1],moments[2],entropy+currents[3])
        if not replay:
            return residuals
        P=V*J0*currents[0]/c
        Q=J0*(U*currents[0]+moments[0]/c)/c
        assert Q>0 and abs(P/(c*Q)-(1-delta))<mp.mpf('1e-45')
        assert max(map(abs,residuals))<mp.mpf('1e-35')
        return P/(K*delta**2)

    root=mp.findroot(evaluate,(1+r,1-r,r,-d,1),tol=mp.mpf('1e-52'))
    return evaluate(*root,n=21,replay=True)

if __name__=='__main__':
    print("Predicted C, D",mp.nstr(C,22),mp.nstr(D,22))
    print("TH/TC   delta  reciprocal correction / delta^(3/4)  directional correction / delta^(3/4)   scaled gain")
    for ratio in ("1.25","2","4"):
        for value in ("1e-12","1e-16","1e-20"):
            delta=mp.mpf(value)
            baseline=3-C*mp.sqrt(delta)
            x,y=((engine(mp.mpf(ratio),delta,mode)-baseline)/delta**mp.mpf('.75')
                 for mode in (False,True))
            print(ratio,value,mp.nstr(x,12),mp.nstr(y,12),mp.nstr(y-x,12),flush=True)
        assert abs(y-x-D)<mp.mpf('0.005')
