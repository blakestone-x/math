"""Rational implementation of the noisy stepped-heater decoder from noise.md."""
from fractions import Fraction as F
from verify import probes,direct,family
if not __debug__:
    raise RuntimeError("Keep assertions enabled.")


def clip(x,a,b):
    return min(b,max(a,x))


def recover(readings,rho):
    """Each row contains unit end-drop flux, then the L truncated heater fluxes."""
    (_, *values),_=readings
    L=len(values)
    P=[]
    J=[]
    for drop,*heaters in readings:
        mass=F(1,clip(drop,F(1,2),2))
        P.append(mass)
        assert len(heaters)==L
        J.append([0]+[mass*(F(i,L)-clip(v,0,1)) for i,v in enumerate(heaters,1)])
    A,B=J
    W=[b-a for a,b in zip(A,B)]
    c=clip(1-((1-rho)*A[-1]+rho*B[-1])/((1-rho)*P[0]+rho*P[1]),0,1)
    i=min(int(c*L),L-1)
    t=c*L-i
    def lin(V):
        return (1-t)*V[i]+t*V[i+1]
    if 0<i<L-1:
        contact=max(W[i]+t*(W[i]-W[i-1]),W[i+1]+(1-t)*(W[i+1]-W[i+2]))
    else:
        contact=lin(W)
    return lin(A)+rho*contact


def currents(q,k,L):
    return [[1/P]+[F(i,L)-J[i]/P for i in range(1,L+1)] for P,J in probes(q,k,L)]


def stress():
    for q,k,L in [(family([1])[0],1,64),([F(1,3)],2,2048),([F(1,2)],1,2048),
                  ([F(1,4),F(2,3)],2,8),([F(1,3)],1,1)]:
        raw=currents(q,k,L)
        count=0
        for rho in [F(0),F(1,10),F(1,2),F(1)]:
            target=direct(q,rho,k)[1]
            base=recover(raw,rho)
            if len(q)*2000<L:
                assert 0<=base-target<=F(1,L**2)
            for eps in [F(0),F(1,10**6),F(1,8)]:
                for a,b,c in [(1,1,1),(-1,-1,1),(1,-1,-1),(-1,1,-1)]:
                    tests=[[v+eps*(a if i==0 else b*c**(i+j)) for i,v in enumerate(row)]
                           for j,row in enumerate(raw)]
                    err=abs(recover(tests,rho)-target)
                    assert err<=F(7001,L**2)+82*eps
                    count+=1
        print(len(q),"joins, first material",k,"grid",L,"cases",count)
    for eps in [F(1,8),F(1,1000),F(1,10**6)]:
        for rho in [F(0),F(1,200),F(1,100)]:
            u,v=[direct([q],rho)[1] for q in [F(1,4),F(1,4)+eps/4]]
            assert v-u>eps/200
    print("Noise floor examples and estimator checks passed.")


if __name__=="__main__":
    stress()

