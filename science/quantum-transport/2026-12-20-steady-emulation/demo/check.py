"""Numerical diagnostic for two-temperature stable completion. Requires mpmath."""
from mpmath import mp as m

if not __debug__:
    raise RuntimeError('Enable assertions.')
m.dps = 60
S = m.pi**2/3
P = m.mpf('.02')
ratio = m.mpf('.95')
V = 3
I, Q = P/V, 2*P/ratio
Ta = m.sqrt(4-(2*Q+I**2)/S)
Tb = m.sqrt(1+(2*(Q-P)-I**2)/S)
L = 2
D = 1/Tb - 1/Ta
U = [-I/Ta, L, -L]
W = [(V+I)/Tb, L, -L]
y = [(u,-1/Ta) for u in U] + [(v,-1/Tb) for v in W]
edges = [(i,j) for i in range(3) for j in range(3,6)]
x = {(i,j):(y[j][0]-y[i][0])/D for i,j in edges}
slope = {(i,j):(y[j][0]+y[i][0])/D for i,j in edges}
target = m.matrix([I,Q,0,0,0,0,-I,-Q,0,0,0,0])
R = D*(Q-x[0,3]*I)
M = slope[0,3]*R
f = lambda z: 1/(1+m.exp(-z))
fmt = lambda z: m.nstr(z, 9)

def primitives(i,E):
    a,b=y[i]
    z=a+b*E
    p=f(z)
    h=m.log1p(m.exp(z))/b
    k=E*h+m.re(m.polylog(2,-m.exp(z)))/b**2
    return m.matrix([h,k,p/b,(E*p-h)/b,(E**2*p-2*k)/b])

def band(i,l,r):
    return primitives(i,r)-primitives(i,l)

def gauss(i,l,r):
    z=m.zeros(5,1)
    a,b=y[i]
    for node,weight in zip(*nodes):
        E=(l+r+(r-l)*node)/2
        p=f(a+b*E)
        g=p*(1-p)
        z+=(r-l)/2*weight*m.matrix([p,E*p,g,E*g,E**2*g])
    return z

def crossing(i,j,l,r,method=band):
    a,b=method(i,l,r),method(j,l,r)
    return (a[0]-b[0],a[1]-b[1],a,b)

def inject(v,i,j,n,h):
    for k,sign in [(i,1),(j,-1)]:
        v[2*k]+=sign*n
        v[2*k+1]+=sign*h

def circulation(t):
    return [t[1]-t[2], t[2]-t[0], t[0]-t[1]]

def design(eta,bias):
    # Each edge receives eta R plus an optional reserve on the original bridge.
    q=R*eta
    delta=(M-q*sum(slope.values())-bias*R*slope[0,3])*D/(2*L)
    bands=[]
    residual=target.copy()
    for i,j,sign in [(1,4,1),(2,5,-1)]:
        reserve=((1-bias)*R-9*q+sign*delta)/2
        assert reserve>0
        E=-2*y[i][0]/(y[i][1]+y[j][1])
        l,r=E-m.mpf('.01'),E+m.mpf('.01')
        n,h,*_=crossing(i,j,l,r)
        t=reserve/(D*(h-x[i,j]*n))
        assert t>0
        inject(residual,i,j,-t*n,-t*h)
        bands.append((i,j,l,r,t))
    # Fast current on edge (i,j) is (J, x_ij J + q_ij/D).
    A=m.zeros(12,9)
    kernel=m.zeros(9,1)
    for e,(i,j) in enumerate(edges):
        kernel[e]=circulation(U)[i]*circulation(W)[j-3]
        A[2*i,e],A[2*j,e]=1,-1
        A[2*i+1,e],A[2*j+1,e]=x[i,j],-x[i,j]
        inject(residual,i,j,0,-(q+(bias*R if e==0 else 0))/D)
    # The only free circulation is the outer product above.
    assert m.norm(A*kernel)<m.mpf('1e-50')
    J=m.lu_solve(A.T*A+kernel*kernel.T,A.T*residual)
    if bias:
        # Route the useful charge on the original A--B pair.
        J+=(I-J[0])/kernel[0]*kernel
    assert m.norm(A*J-residual)<m.mpf('1e-45')
    for e,(i,j) in enumerate(edges):
        q=R*(eta+(bias if e==0 else 0))
        w=min(m.mpf('.20'),m.mpf('.49')*q/(D*(abs(J[e])+I*(1-bias)/50))) if bias else min(m.mpf('.04'),m.mpf('.45')*q/(D*(abs(J[e])+I/50)))
        left,right=x[i,j]-2*w,x[i,j]+w
        options=[]
        T=m.zeros(2,2)
        for k,l in enumerate([left,right]):
            n,h,*_=crossing(i,j,l,l+w)
            T[0,k],T[1,k]=n,h
            options.append((l,l+w))
        weights=m.lu_solve(T,m.matrix([J[e],x[i,j]*J[e]+q/D]))
        for (l,r),t in zip(options,weights):
            assert t>0
            bands.append((i,j,l,r,t))
    return bands

def run(eta,bias=0):
    bands=design(eta,bias)
    H=m.zeros(12,12)
    C=m.zeros(12,12)
    for i,(a,b) in enumerate(y):
        T=-1/b
        u=a*T
        for k,v in enumerate([1,u,u**2+S*T**2]):
            for l in range(2):
                if k-l in (0,1):
                    C[2*i+l,2*i+k-l]=T*v
                    if i in (0,3):
                        H[2*i+l,2*i+k-l]=T*v
    rem=-target
    modes=2
    for i,j,l,r,t in bands:
        n,h,a,b=crossing(i,j,l,r,gauss)
        inject(rem,i,j,t*n,t*h)
        modes+=2*int(m.ceil(t))
        for k in range(2):
            for s in range(2):
                for u,v,G in [(i,j,a),(j,i,b)]:
                    H[2*u+k,2*u+s]+=t*G[2+k+s]
                    H[2*v+k,2*u+s]-=t*G[2+k+s]
    # H is the outgoing residual Jacobian in logit coordinates, at fixed gates.
    sym=(H+H.T)/2
    eig=m.eigsy(sym,eigvals_only=True)
    Li=m.inverse(m.cholesky(C))
    rate=m.eigsy(Li*sym*Li.T,eigvals_only=True)[0]
    err=m.norm(rem,m.inf)
    assert eig[0]>0 and rate>0
    assert err<m.mpf('1e-36'),err
    print('base_share',fmt(bias),'eta',fmt(eta),'total_probe_modes',modes,'min_width',fmt(min(r-l for _,_,l,r,t in bands)))
    print('  residual_inf',fmt(err),'sym_eigs_1_4_5_12',*[fmt(eig[k]) for k in (0,3,4,11)])
    print('  gap_5_over_4',fmt(eig[4]/eig[3]),'weighted_decay_bound',fmt(rate))

if __name__=='__main__':
    nodes=m.gauss_quadrature(24,'legendre')
    print('T_A T_B R M',*[fmt(t) for t in (Ta,Tb,R,M)])
    print('power heat fraction_of_Carnot',*[fmt(t) for t in (V*I,Q,2*V*I/Q)])
    for value in ['.025','.01','.001','.0001','.00001']:
        run(m.mpf(value))
    for value in ['.1','.01','.001']:
        r=m.mpf(value)
        run(r/40,1-r)
