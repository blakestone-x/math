"""Build or verify the table of lossless parallel resonators and turns ratios."""
from pathlib import Path
from fractions import Fraction as R
import sys
from rf import f0,F,left,right,k,mp,matrix,test
from count import cert,scale,ival

# Numerical guesses for the three real polynomials via recursive interlacing.
nu=mp.mpf(2*F)/f0
s5=mp.sqrt(5)
T=[0,1]
X=[1,nu]
def add(*L):
    M=[mp.mpf(0)]*max(map(len,L))
    for t in L:
        for j,u in enumerate(t):
            M[j]+=u
    return M
def mul(*L):
    r=[mp.mpf(1)]
    for t in L:
        if not isinstance(t,list):
            r=[u*t for u in r]
            continue
        y=[mp.mpf(0)]*(len(r)+len(t)-1)
        for j,u in enumerate(r):
            for i,v in enumerate(t):
                y[i+j]+=u*v
        r=y
    return r
def side(Z):
    A,B=[1],[]
    for z in Z:
        if z.real<=0: continue
        w=z/f0
        p,q=[1-abs(w)**2,nu],-2*w.imag
        A,B=add(mul(A,p),mul(-q,X,B)),add(mul(q,A),mul(B,p))
    return A,B
A,B=side(left)
C,D=side(right)
P=add(mul(T,T),mul(-100,X))
W=mul(T,k)
P5=mul(*[P]*5)
H=add(mul(-3-s5,P,P,P,W,W),mul(1+s5,P,W,W,W,W,X))
J=add(mul(1+s5,P,P,P,P,W),mul(-3-s5,P,P,W,W,W,X),mul(W,W,W,W,W,X,X))
Q=add(mul(H,A,C),mul(-1,add(mul(2,P5),mul(X,H)),B,D),mul(-1,J,add(mul(A,D),mul(B,C))))
def value(U,x):return mp.polyval(U[::-1],x)
def roots(U):
    if len(U)==2:return [-U[0]/U[1]]
    edge=[-250]+roots([i*y for i,y in enumerate(U)][1:])+[250]
    res=[]
    for l,h in zip(edge,edge[1:]):
        low=value(U,l);high=value(U,h)
        assert low*high<0,(len(U),l,h,low,high)
        for _ in range(243):
            m=(l+h)/2
            d=value(U,m)
            if low*d<0:h=m
            else:l=m
        res.append((l+h)/2)
    return res
def response(z):return matrix(z*f0)
def residue(x):
    Y=mp.eye(4)-response(x)
    def cof(i,j):
        return (-1)**(i+j)*mp.det(mp.matrix([[Y[k,l] for l in range(4) if l!=i] for k in range(4) if k!=j]))
    j=max(range(4),key=lambda i:abs(cof(i,i)))
    v=mp.matrix([cof(i,j)/cof(j,j) for i in range(4)])
    assert mp.norm(Y*v)<mp.mpf('1e-40')
    assert all(abs(u.imag)<mp.mpf('1e-40') for u in v)
    v=mp.matrix([u.real for u in v])
    alpha=mp.j*mp.diff(lambda w:(v.T*response(w)*v)[0],x)
    assert abs(alpha.imag)<mp.mpf('1e-40') and alpha.real>0,alpha
    return 2*v/mp.sqrt(alpha.real)
integer=lambda y:int(mp.nint(y*scale))
seeds=[[(integer(z.real/f0),integer(z.imag/f0)) for z in group if z.real>0] for group in (left,right)]
brackets=[roots(U) for U in (A,C,Q)]
checked,ends=cert(seeds,[list(map(integer,row)) for row in brackets])
# Integer endpoint enclosures give finite decimal coefficients.
def fmt(y):
    k=scale//10**29
    z=ival(y)
    n=(z.l+z.h+k)//(2*k)
    assert n*k-k < z.l <= z.h < n*k+k
    return ('-' if n<0 else '')+str(abs(n)//10**29)+'.'+str(abs(n)%10**29).zfill(29)
lines=['part,frequency_over_f0,n_L,n_A,n_B,n_R']
for name,p,q in [('C',*ends[:2]),('L',*ends[2:])]:
    for u,v in [(p,0),(0,q)]:
        lines.append(name+',,0,'+fmt(u)+','+fmt(v)+',0')
for x,u in checked:
    assert max(z.mag() for z in u)<scale
    lines.append('LC,'+','.join(fmt(z) for z in [x,*u]))
data='\n'.join(lines)+'\n'
path=Path('turns.csv')
if sys.argv[1:]==['--write']:
    with path.open('x',encoding='ascii',newline='\n') as out:out.write(data)
assert path.read_text()==data
print("All 28 branches verified with absolute errors below 1e-29")
# Independent numerical check via adjugate eigenvectors and scattering derivatives.
modes=[]
for x,u in checked:
    y=mp.mpf(fmt(x))
    v=mp.matrix([mp.mpf(fmt(z)) for z in u])
    true=mp.sqrt(1+nu*min(sum(brackets,[]),key=lambda t:abs(1+nu*t-y*y)))
    r=residue(true)
    assert min(mp.norm(v+r),mp.norm(v-r))<mp.mpf('2e-29')
    modes.append((y,v))
c1,c2,l1,l2=[mp.mpf(fmt(z)) for z in ends]
Z0=mp.diag([0,c1*c1,c2*c2,0])
Zi=mp.diag([0,l1*l1,l2*l2,0])
def recon(f):
    s=mp.j*f/f0
    Z=Z0/s+Zi*s
    for x,v in modes:
        Z+=s/(s*s+x*x)*(v*v.T)
    return mp.eye(4)-2*(mp.eye(4)+Z)**-1
freqs=[100,3_000_000_000,*test,10**11]+[int(mp.nint(x*f0)) for x,_ in modes]
assert max(mp.norm(recon(f)-matrix(f)) for f in freqs)<mp.mpf('1e-21')
print('Numerical scattering comparison below 1e-21 at',len(freqs),'samples')
# Exact performance margins.
d=6*10**7
def bound(a):
    e=R(2,10**28)
    return 2*(d*a+2*8000*e+2*d*e*e)/(1-2*d*a)
assert 2*bound(R(2,10**26))<R(5,10**18)
assert 2*bound(R(31,10**13))<R(76,10**5)
a,b=R('.045'),R('.99395')
assert a*a*R('.99')>R('.002001') and b*b<R('.98795')
assert ((b-a)/(1-a*b))**2 > R(8306**2,8306**2+4*481**2)
print('Power bound < 5e-18 rounded, < 0.00076 with additional normalized 3e-12 drift')
print('Passing both central readings requires common amplitude damping below 481 Hz')
