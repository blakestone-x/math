"""A numerical audit of the balanced split limit, via interior quadrature.

No antiderivatives or published Jacobian formulas are used. Requires mpmath.
"""
import json
from pathlib import Path
import sys
import mpmath as mp
mp.mp.dps=75
source=Path(sys.argv[1]) if len(sys.argv)>1 else Path.cwd()
rows=json.loads((source/'split.json').read_text())
row=rows[-1]
assert row['m'] is None
z=mp.mpf(row['z'])
g=mp.mpf(row['ends'][0])
y0=mp.matrix(list(map(mp.mpf,row['state'])))
fermi=lambda t:1/(1+mp.exp(t))
ue=mp.findroot(lambda v: mp.log1p(mp.exp(-v))-v*fermi(v),1)
Pe=ue*mp.log1p(mp.exp(-ue))
Qe=2*Pe-3*mp.polylog(2,-mp.exp(-ue))

# Complex-step derivative on fixed quadrature nodes. A signed level t
# changes the two contact end points through the inferred crossing.
def node_grid(n):
    x,w=mp.gauss_quadrature(n,"legendre")
    def nodes(lo,hi,panels=1):
        for j in range(panels):
            radius=(hi-lo)/(2*panels)
            mid=lo+(2*j+1)*radius
            for xi,wi in zip(x,w):
                yield mid+radius*xi,radius*wi
    return list(nodes(-30,z,16)),list(nodes(z,21,11)),list(nodes(0,g,3))

def eval_grid(y,r,grid):
    v,a,b,d,e=y
    c=(d-a)/(b-e)
    base=a+b*c
    H=mp.matrix(2,1);C=mp.matrix(2,1);J=mp.matrix(2,1)
    for x,w in grid[0]:
        h=w*(fermi(v+x/2)-fermi(d+e*x))
        k=w*(fermi(v+x)-fermi(a+b*x))
        H[0]+=h;H[1]+=x*h
        C[0]+=k;C[1]+=x*k
    for x,w in grid[1]:
        h=w*(fermi(v+x/2)-fermi(v+x))
        C[0]-=h;C[1]-=x*h
        H[0]+=h;H[1]+=x*h
    for t,w in grid[2]:
        # Exact F(B)-F(A) identity with expm1. Removable value set separately.
        u=base+e*r*t
        den=(1+mp.exp(u))*(1+mp.exp(base+b*r*t))
        num=mp.exp(u)
        num*=mp.expm1((b-e)*r*t)/r if r else (b-e)*t
        current=w*num/den
        J[0]+=current;J[1]+=(c+r*t)*current
    heat=2*v*H[0]+H[1]-Qe
    gain=100*(v*H[0]/Pe-1)
    # Conditions intentionally written with net external currents first.
    return mp.matrix([heat, H[0]+C[0],H[1]+C[1],J[0]-H[0]
                     + sum(w*(fermi(v+x/2)-fermi(v+x)) for x,w in grid[1]),
                     J[1]-H[1]+sum(x*w*(fermi(v+x/2)-fermi(v+x)) for x,w in grid[1]),
                     gain])

def derivatives(y,grid):
    h=mp.mpf('1e-25')
    M=mp.matrix(6,6)
    for j in range(6):
        p=y.copy()
        if j<5:p[j]+=1j*h
        q=eval_grid(p,1j*h if j==5 else 0,grid)
        for i,w in enumerate(q):M[i,j]=w.imag/h
    return M

def calc(n):
    grid=node_grid(n)
    center=eval_grid(y0,0,grid)
    M=derivatives(y0,grid)
    first=y0-mp.lu_solve(M[:5,:5],center[:5,:])
    base=eval_grid(first,0,grid)
    D=derivatives(first,grid)
    velocity=-mp.lu_solve(D[:5,:5],D[:5,5])
    loss=-(D[5,:5]*velocity)[0]
    print('order',n,'center max residual',mp.nstr(mp.norm(center[:5,:],mp.inf),5),
          'after one correction',mp.nstr(mp.norm(base[:5,:],mp.inf),5))
    print('root',*(mp.nstr(x,20) for x in first))
    print('state derivative',*(mp.nstr(x,16) for x in velocity))
    print('gain',mp.nstr(base[5],30),'loss',mp.nstr(loss,30),
          'det',mp.nstr(mp.det(D[:5,:5]),14))
    assert mp.mpf('36.2073085')<base[5]<mp.mpf('36.2073087')
    assert mp.mpf('44.9608169')<loss<mp.mpf('44.9608171')
    return base[5],loss

a,b=calc(16),calc(24)
print('maximum quadrature change',mp.nstr(max(abs(x-y) for x,y in zip(a,b)),6))
