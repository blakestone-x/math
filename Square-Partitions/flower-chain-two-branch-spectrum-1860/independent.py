"""Direct, unprojected endpoint-force solution of both periodic cell loads.

Requires Python 3 and SymPy. All 34 test variables and all 34 response
variables are free. Four Lagrange conditions choose a gauge; reflection
is checked on the output, not used to derive it. No table values enter
the cell computation.
"""
from sympy import Rational as R, symbols, Matrix, cancel, eye, zeros, I
lam=symbols("lambda")
coords=list(symbols('x:34'));it=iter(coords)
Y=[(0 if i in (6,9) else next(it),next(it),next(it)) for i in range(12)]
assert next(it,None) is None
Rarc=[]
T=R(1,2)
z=[(T,-T),(T,T),(0,1),(-T,T),(-T,-T),(0,-1)]
def diff(x,y): return tuple(i-j for i,j in zip(x,y))
def normal(y,n):
    a,b,q=y; g,h=n
    return 3*g*a+h*b, -h*a+g*b
# Derivative variables are independent under both reflections.
var=list(symbols('v:34')); it=iter(var)
dy=[(0 if i in (6,9) else next(it),next(it),next(it)) for i in range(12)]
assert next(it,None) is None
mass=Matrix.zeros(2)
def forces(v,w,n,m,h=None):
    U,W=normal(Y[v],n); V,Z=normal(Y[w],m)
    u,s=normal(dy[v],n); b,t=normal(dy[w],m)
    area=Y[w][2]-Y[v][2]
    delta=dy[w][2]-dy[v][2]
    if h is not None:
        # u''=-f on [0,h] with u(0)=U,u(h)=V, integral=area.
        f=12*(area-h*(U+V)/2)/h**3
        start=(V-U)/h+f*h/2; end=start-f*h
        mass[:,:]=mass+h*Matrix([n[0],n[1]])*Matrix([[n[0],n[1]]])
        return end*b-start*u+f*delta
    # u''+u=-f on [0,2pi/3]; endpoint tractions in sqrt(3) units.
    Rarc.append(area-U-V)
    f=3*(area-U-V)/(6-2*lam)
    start=U+2*V+3*f; end=-V-2*U-3*f
    return end*b-start*u+3*f*delta+3*T*(u*W+U*s-b*Z-V*t)
bil=0
for k,n in enumerate(z):
    edge_n=diff(z[(k+1)%6],n)
    bil+=forces((k-1)%6,k,n,n,R(1,3))
    bil+=forces(k+6,k,edge_n,edge_n,(R(1,6) if k%3==0 else R(2,3)))
for k in (2,5):bil+=forces(k+5,k+6,z[k-1],z[(k+1)%6])
assert mass==Matrix([[1,0],[0,2]]) # horizontal component still in scaled coordinates
def trace(v,hi,mid,lo):
    A=(v[hi][2]-v[lo][2])/3
    W=R(-4,9)*(v[hi][2]+v[lo][2]-2*v[mid][2])
    d=v[hi][1]-v[lo][1]
    c=v[hi][1]+v[lo][1]-2*v[mid][1]
    return A,W,d,c
for sg,hi,mid,lo in ((1,7,6,11),(-1,8,9,10)):
    A,W,d,c=trace(Y,hi,mid,lo)
    AA,WW,dd,cc=trace(dy,hi,mid,lo)
    for i,s in ((hi,sg),(lo,-sg)):
        bil+=3*T*s*(Y[i][1]*dy[i][0]+Y[i][0]*dy[i][1])
    bil-=3*T*sg*(2*(A*dd+AA*d)-W*cc-WW*c)

def cut(i,j,k):
    a,w,d,c=trace(Y,i,j,k)
    return Matrix([a,w,Y[j][1],Y[j][2],d,c]).jacobian(coords)
CR=cut(7,6,11); CL=cut(8,9,10)
L=(CR-CL)[:2,:]
gauge=(CR+CL)[:4,:]
H=Matrix([bil.diff(t) for t in var]).jacobian(coords)
assert (H-H.T).applyfunc(cancel).is_zero_matrix
# Check the reflection on the entire physical block without reducing.
def reflected(j):
    x,y,q=Y[(6 if j>=6 else 0)+((-j)%6)]
    return (x,-y,-q)
M=Matrix([v for j in range(12) for v in reflected(j) if v!=0]).jacobian(coords)
assert M*M==eye(34)
assert (M.T*H*M-H).applyfunc(cancel).is_zero_matrix
assert L*M==Matrix.diag(1,-1)*L
# KKT system at a rational base and its two exterior rank-one updates.
Q=Matrix(Rarc).jacobian(coords)
Hweak=H.subs(lam,R(9,5))
cost=9/(2*(3-lam))-R(15,4)
assert (Hweak+cost*Q.T*Q-H).applyfunc(cancel).is_zero_matrix
K=Hweak.row_join(gauge.T).col_join(gauge.row_join(zeros(4)))
G=K.inv()[:34,:34]
# At this lower lambda, check positivity independently by fixed-gauge
# rational Schur eliminations. The arc updates grow for 9/5 < lambda < 3.
Free=Matrix.hstack(*gauge.nullspace())
Qpos=Free.T*Hweak*Free
assert Qpos.shape==(30,30)
for i in range(30):
    assert Qpos[0,0]>0
    Qpos=Qpos[1:,1:]-Qpos[1:,0]*Qpos[0,1:]/Qpos[0,0]
print("Weak bulk form: 30 exact positive Schur pivots modulo 4 rigid/gauge data")
imp=G*Q.T
S=(eye(2)+cost*Q*imp).inv()
out=(G*L.T-cost*imp*S*(Q*G*L.T)).applyfunc(cancel)
compliance=(L*out).applyfunc(cancel)
assert compliance[0,1]==compliance[1,0]==0
for j in range(2):
    Gamma=cancel(1/compliance[j,j])
    v=(Gamma*out[:,j]).applyfunc(cancel)
    assert (H*v-Gamma*L[j,:].T).applyfunc(cancel).is_zero_matrix
    assert (L*v-eye(2)[:,j]).applyfunc(cancel).is_zero_matrix
    assert (M*v-(-1)**j*v).applyfunc(cancel).is_zero_matrix
    d=252*(51+14*lam) if j==0 else 144*(227+64*lam)
    w=(d*v).applyfunc(cancel)
    x=tuple(i.subs(dict(zip(coords,w))) if i!=0 else 0
            for a in (0,1,6,7) for i in Y[a])
    if j==0:
        assert cancel(7*(51+14*lam)*Gamma)==5067+2226*lam
        assert x==(3090+1148*lam,0,0,5964+2044*lam,-9054-3192*lam,
                   1521+546*lam,0,0,0,3402-1764*lam,-9828-6552*lam,
                   9639+2646*lam)
    else:
        assert cancel((227+64*lam)*Gamma)==1510+620*lam
        assert x==(0,-6444-1728*lam,192-496*lam,-10412-3424*lam,
                   12840+6240*lam,-2070-1040*lam,0,0,777-336*lam,
                   -6948+2304*lam,25824+14208*lam,-17610-5520*lam)
    assert ((CR-CL)[4:,:]*v).applyfunc(cancel).is_zero_matrix
    for side,cut in ((1,CR),(-1,CL)):
        A,W,B,P,d,c=(cut*v).applyfunc(cancel)
        if j==0:
            assert (A,W,B,P,c)==(side*T,0,0,0,0)
        else:
            assert (A,W,B,d)==(0,side*T,0,0)
    print(('axial','bending')[j], 'Gamma =',Gamma,'; 34 symbolic load equations')
# Exact dimension bookkeeping from restricted kernels at z=0.
ker=Matrix.hstack(*Hweak.nullspace())
assert ker.shape==(34,4)
for eta in (1,-1,I,(3+4*I)/5):
    D=CR-eta*CL
    T=D.copy()
    T[3,:]=CL[3,:] # relaxed primitive gauge, only at eta=1
    assert T.rank()==D.rank()==6
    assert 4-(T*ker).rank()==(2 if eta==1 else 0)
    assert 4-(D*ker).rank()==(2 if eta==1 else 0)
    if eta==1:
        gauge=Matrix([int(k==2) for j in range(12)
                      for k in range(3) if k or j not in (6,9)])
        assert (D*gauge).is_zero_matrix and (Hweak*gauge).is_zero_matrix
        assert not (T*gauge).is_zero_matrix
print('Full reflection and zero-phase rank test: physical nullity 1; relaxed 2')
assert 2==len(Rarc)
