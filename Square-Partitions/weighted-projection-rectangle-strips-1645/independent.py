"""Independent audit. Usage: python3 -I independent.py [path/to/profiles.txt]"""
from fractions import Fraction as Q
from pathlib import Path
from itertools import product
from hashlib import sha256
import sys
if not __debug__: raise RuntimeError("use unoptimized Python")
filename = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).parent.parent/'rectangle-projection-582-1212'/'profiles.txt'
data=filename.read_bytes()
assert sha256(data).hexdigest()=='f644003b0b1c7033b89b2275330b09850615a5170bfea4a163a32deb0018a624'
raw=[list(map(int,s.split())) for s in data.decode('ascii').splitlines()]
scale=10**6
m,k=56,14
a,g,K=Q('0.582'),Q('0.74'),Q('2.0002')
assert (2*g)**2*Q(333,106)*a > K**2
assert 64*a/9>K**2 and Q(13,9)<(2-g)**2
def trapezoid(X,Y): return sum((b-x)*(y+c)/2 for x,b,y,c in zip(X,X[1:],Y,Y[1:]))
X=[Q(i,m) for i in range(m+1)]
assert len(raw[0])==29 and len(raw)==44
r=[Q(raw[0][min(j,m-j)],scale) for j in range(m+1)]
I=trapezoid(X,r)
assert min(r)>=0 and max(r)<=2-g and I>=1
print('r integral:',I)
L,D={},{}
for row in raw[1:]:
    i,l,*d=row
    assert 14<=i<=56 and len(d)==i+1 and i not in L and l>=0
    L[i]=Q(l,scale); D[i]=[Q(y,scale) for y in d]
    assert min(D[i])>=0 and max(D[i])<=1
    for j,y in enumerate(D[i]):
        p=L[i]*X[j]
        assert p*p+(y+r[j])**2<=4
        assert p*p+y*y<=(2-g)**2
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
