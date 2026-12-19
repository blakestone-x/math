"""Two-state balanced branches with four aggregate energy bands."""
from circuit import F, box, Box, positive, profile, evaluate, benchmark
from circuit import preconditioner, mag
import json
from pathlib import Path


def aggregate(y, z, m, ends):
    v,a,b,d,e=y
    G,J,p,_=evaluate(y, [[[0,2],[1,3]],[[0,3]]], [F(-30),z,F(21)])
    if m is not None:
        left,right=ends
        assert type(m)==int and m>0 and z<left<right<21
        A=profile(a,b,left,right)
        B=profile(d,e,left,right)
        internal=[m*(B[t]-A[t]) for t in (0,1)]
        D=[[box(0),m*A[t+2],m*A[t+3],-m*B[t+2],-m*B[t+3]] for t in (0,1)]
    else:
        width,=ends
        assert 0<width<8
        k=b-e
        c=(d-a)/k
        logit=a+b*c
        assert 3<c<4 and k>F(1,4) and 0<logit<10
        f=positive(logit)[0]
        N=width**2*k*f*(1-f)/2
        internal=[N,c*N]
        dk=[0,0,1,0,-1]
        dc=[0,-1/k,-c/k,1/k,c/k]
        dt=[x+b*u for x,u in zip([0,1,c,0,0],dc)]
        dN=[N*(s/k+(2*f-1)*t) for s,t in zip(dk,dt)]
        D=[dN,[N*x+c*y for x,y in zip(dc,dN)]]
    for t in (0,1):
        G[1+t]-=internal[t]
        G[3+t]+=internal[t]
        for j,x in enumerate(D[t]):
            J[1+t][j]-=x
            J[3+t][j]+=x
    return G,J,p


def coefficient(y,z,ends,r,A,norm,error):
    v,a,b,d,e=[Box(x-r,x+r) for x in y]
    g,=ends
    k=b-e
    c=(d-a)/k
    t=a+b*c
    f=Box(positive(t.hi)[0].lo,positive(t.lo)[0].hi)
    phi=f*(1-f)
    n=g**3*(e*e-b*b)*phi*(1-2*f)/6
    w=c*n+g**3*k*phi/3
    rhs=[box(0),n,w,-n,-w]
    # The limiting Jacobian at the true solution differs by at most 10^9 r.
    # Use a Neumann estimate on the preconditioned system.
    alpha=error+norm*10**9*r
    p=[sum(a*b for a,b in zip(row,rhs)) for row in A]
    eps=alpha/(1-alpha)*max(map(mag,p))
    velocity=[x+Box(-eps,eps) for x in p]
    v,a,b,d,e=y
    L=F(-30)
    H=F(21)
    hc=profile(v,F(1,2),L,H)
    B=profile(d,e,L,z)
    C=profile(v,F(1),z,H)
    grad=[hc[0]-B[0]-C[0]+v*(-hc[2]+C[2]),box(0),box(0),v*B[2],v*B[3]]
    dev=4000000*r*max(map(mag,velocity))
    coeff=-100*(sum(x*y for x,y in zip(grad,velocity))+Box(-dev,dev))/benchmark()[0]
    coeff.inside('44.9608169','44.9608171')
    print('leading loss coefficient between 44.9608169 and 44.9608171')


def check(row):
    y=list(map(F,row['state']))
    v,a,b,d,e=y
    z=F(row['z'])
    m=row['m']
    ends=list(map(F,row['ends']))
    r=F(1,10**16) if m is not None else F(1,10**22)
    assert 0<z<1 and 1<v-r<v+r<3
    assert F(1,2)<e-r<e+r<b-r<b+r<1
    assert d-a>4*r and b-e>F(1,4)+2*r and d-a<1-4*r
    assert 0<a-r<a+r<d-r<d+r<3
    for s,t in [(a,b-1),(d,e-F(1,2))]:
        assert (v-s)*(v-s+30*t)<0
        assert abs(v-s)>2*r and abs(v-s+30*t)>32*r
    H=profile(v,F(1,2),F(-30),z)
    B=profile(d,e,F(-30),z)
    N,W=H[0]-B[0],H[1]-B[1]
    assert N.lo>100000*r and (W-N).lo>100000*r
    G,J,p=aggregate(y,z,m,ends)
    A=preconditioner(J)
    norm=max(sum(map(abs,z)) for z in A)
    error=max(sum(mag(box(int(i==j))-sum(t*z for t,z in zip(u,col)))
                  for j,col in enumerate(zip(*J))) for i,u in enumerate(A))
    hess=4000000*m if m else 10**9
    assert error+norm*r*hess<F(1,10)
    assert norm*max(map(mag,G))<r/2
    gain=100*((p+Box(-6000*r,6000*r))/benchmark()[0]-1)
    assert gain.lo>F(row['gain'])
    if m is None:
        assert gain.hi<F("36.2073087")
        coefficient(y,z,ends,r,A,norm,error)
    label='limiting family' if m is None else f'{2*m} probes'
    print(label,'gain >',row['gain'],'%', 'inverse norm below',int(norm)+1)


if __name__=='__main__':
    for row in json.loads(Path(__file__).with_name('split.json').read_text()):
        check(row)
