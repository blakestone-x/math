"""Direct integer quadrature with global first moments, independent of certify_J.py."""
from pathlib import Path
from math import isqrt
from hashlib import sha256
from sys import argv
witness=Path(argv[1])
print(sha256(witness.read_bytes()).hexdigest())
Y=list(map(int,witness.read_text().split()))
d=4096
X=[i for i in range(d)] + [(d+i)*2**k for k in range(16) for i in range(d)] + [65536*d]
assert len(X)==len(Y)+1 and min(Y)>0
energy=sum(y**2*(r-l) for y,l,r in zip(Y,X,X[1:]))
s=max(10**20,1+isqrt(energy)//64)
print('normalizer',s, 'energy slack numerator',s*s*d-energy)
assert energy<=s*s*d
def check(scale):
    # f(r)=sum_{cells [a,b] before r} y*((r-a)^2-(r-b)^2)/(2*d^2*s)
    unit=2*d*d*s
    norm=unit**2
    total=first=left=ub=lb=0
    cells=[]
    def ceil(x,y):return -((-x)//y)
    for y,l,r in zip(Y,X,X[1:]):
        width=r-l
        total+=y*width
        first+=y*width*(r+l)
        right=2*r*total-first
        assert right>left
        dl=norm*2+left**2
        dr=norm*2+right**2
        ub+=ceil(2*norm*scale*width,d*dl)
        lb+=(scale*width*(dr**2-right**4))//(d*dr**2)
        c=ceil(scale*right*unit**3*2,dl**2)
        cells.append((l,r,y,c))
        left=right
    tail=ceil(scale*2*unit*s*d,right*total)
    mass=first=bound=0
    for l,r,y,c in cells[::-1]:
        mass+=c*(r-l)
        first+=c*(r*r-l*l)
        local=ceil(s*(first-2*l*mass),2*y*d*d)
        if local>bound:bound=local;peak=l
    print('intercept, penalty, worst left endpoint, tail',lb,bound,peak/d,tail)
    print('raw',lb-bound,ub+tail,scale)
    print('millionths',(lb-bound)*10**6//scale,ceil((ub+tail)*10**6,scale))
for digits in [36,48]:check(10**digits)
