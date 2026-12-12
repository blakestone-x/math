"""Independent audit. Usage: python3 -I independent.py [path/to/profiles.txt]"""
from fractions import Fraction as Q
from pathlib import Path
from itertools import product
from hashlib import sha256
import sys
if not __debug__: raise RuntimeError("use unoptimized Python")
filename = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).parent.parent/'cylinder-universal-flux-1212'/'profiles.txt'
data=filename.read_bytes()
assert sha256(data).hexdigest()=='f988c0c8e7fd46ddd219b2586fac2e8b51111c5a7d942a0d7f8d8edac46217d0'
raw=[list(map(int,s.split())) for s in data.decode('ascii').splitlines()]
scale=10**6
m,k=40,5
a,g,K=Q('0.5806'),Q('0.75'),Q('2.0002')
assert (2*g)**2*Q(333,106)*a > K**2
assert 64*a/9>K**2 and Q(13,9)<(2-g)**2
def trapezoid(X,Y): return sum((b-x)*(y+c)/2 for x,b,y,c in zip(X,X[1:],Y,Y[1:]))
X=[Q(i,m) for i in range(m+1)]
assert len(raw[0])==21 and len(raw)==37
r=[Q(raw[0][min(j,m-j)],scale) for j in range(m+1)]
I=trapezoid(X,r)
assert min(r)>=0 and max(r)<=2 and I>=1
print('r integral:',I)
T=Q(69,20)
assert a*T>K and (T/2)**2+1<4
F=[T*(x-Q(1,2)) for x in X]
assert all(F[m-i]==-F[i] for i in range(m+1))
assert max(q*q+y*y for q,y in zip(F,r))<4
print('full no-wall margin:',a*T-K)
L,D={},{}
for row in raw[1:]:
    i,l,*d=row
    assert 5<=i<=40 and len(d)==i+1 and i not in L and l>=0
    L[i]=Q(l,scale); assert L[i]<=T; D[i]=[Q(y,scale) for y in d]
    assert min(D[i])>=0 and max(D[i])<=1
    for j,y in enumerate(D[i]):
        p=L[i]*X[j]
        assert p*p+(y+r[j])**2<=4
        for jglobal,sign in ((j,1),(m-j,-1)):
            # outward normal of one-wall face is in the GLOBAL coordinate here.
            assert (sign*p-F[jglobal])**2+y*y<=4
            assert (sign*p)**2+(y+r[jglobal])**2<=4
print('profiles:',len(D),'nodes:',sum(map(len,D.values())))
# Order loops by pairs of widths, then common generator coordinates.
slack=[[],[]]
for A,B in product(D,repeat=2):
    for refl,inner in enumerate((range(min(A,B)+1),range(m-B,A+1))):
        for j in inner:
            z=m-j if refl else j
            d=D[A][j]+D[B][z]
            p=L[A]*X[j]-(-1)**refl*L[B]*X[z]
            slack[refl].append(4-d*d-p*p)
for t,S in enumerate(slack):
    assert min(S)>=0
    print(('parallel','opposite')[t],len(S),'minimum squared slack',min(S))
assert a*L[k]>K
# Construct actual profile values, then directly integrate on variable last mesh.
def eval_direct(i,t):
    b=X[i]+t/m
    ll=((1-t)*X[i]*L[i]+t*X[i+1]*L[i+1])/b
    w=t*X[i+1]/b
    ys=[(1-w)*y+w*z for y,z in zip(D[i],D[i+1])]
    ys.append((1-t)*D[i][-1]+t*D[i+1][-1])
    return (i+t)*(a*ll+2*trapezoid(X[:i+1]+[b],ys)-K)
BC=[]
for i in range(k,m):
    # Recover the cubic Bernstein control polygon by inversion at 0,1/3,2/3,1.
    y0,y1,y2,y3=(eval_direct(i,Q(j,3)) for j in range(4))
    A=27*y1-8*y0-y3; B=27*y2-y0-8*y3
    z1=(2*A-B)/18; z2=(2*B-A)/18
    for t in (Q(1,2),Q(1,7),Q(3,5)):
        assert eval_direct(i,t)==y0*(1-t)**3+3*z1*t*(1-t)**2+3*z2*t*t*(1-t)+y3*t**3
    BC.append((y0,z1,z2,y3))
assert min(map(min,BC))>0
print('Bernstein endpoint minimum',min(min(u,v) for u,_,_,v in BC))
print('Bernstein interior minimum',min(min(u,v) for _,u,v,_ in BC))
print('minimum Q-K certified by coefficient comparison',min([a*L[k]-K]+[q/(i+Q(j,3)) for i,B in enumerate(BC,k) for j,q in enumerate(B)]))
# Independent finite stress: every walk of length <= 13 on <= 6 objects,
# every independent full-group subset. Extra raw span duplicates only help.
cases=0
for n in range(1,7):
    for F in range(2**n):
        if F & (F<<1): continue
        base=sum((-1)**((F>>i)&1) for i in range(n))
        def walk(i,w,d):
            global cases
            w+=(-1)**((F>>i)&1)
            if i==n-1:
                assert w>=base
                cases+=1
            if d:
                if i+1<n: walk(i+1,w,d-1)
                if i>0: walk(i-1,w,d-1)
        walk(0,0,13)
print('ordered walk checks',cases)

# Independent cylinder constants, positive arcsine series and geometric tail.
from math import comb
pi0=3*sum(Q(comb(2*j,j),(2*j+1)*16**j) for j in range(20))
pi1=pi0+Q(4,4**20)
l=Q(17320508,10**7); u=l+Q(1,10**7)
assert l*l<3<u*u and pi0>Q(333,106)
assert l*a>1 and 9*a*(pi1/6+u/4)<5
assert 3*Q('.582')*(pi0/6+l/4)+Q(4,3)>3+Q('.0001')
assert 2*pi0*a>Q('1.9')**2 and (4*a)**2<6*pi0*a
assert 4*a>Q('1.9') and 4*a+3*Q('1.9')>8+Q('.0002')
assert 5*a*g>K and 8*pi0*a*g*g>K*K
assert Q('1.4')**2<2 and Q('3.4')**2*2*pi0*a>(6+Q('.0002'))**2
print('cylinder guards checked')
# Small area-error vectors on two unequal-width lists,
# testing the median-range correction and arbitrary block-volume bound.
cases=0
for bands in ((4,5,7,9),(7,4,8,5,9)):
    n=len(bands)
    for changes in product(range(-2,3),repeat=n):
        if sum(changes): continue
        delta=sum(z for z in changes if z>0)
        e=[sum(changes[:j]) for j in range(1,n)]
        z=Q(max(e)+min(e),2)
        assert abs(z)<=delta and 2*max(abs(x-z) for x in e)<=delta
        A=[0]+[sum(bands[:j])+z for j in range(1,n)]+[sum(bands)]
        assert sorted(A)==A and all(r-l==u for l,r,u in zip(A[1:],A[2:],bands[1:-1]))
        cases+=1
print('unequal-width timing checks',cases)
