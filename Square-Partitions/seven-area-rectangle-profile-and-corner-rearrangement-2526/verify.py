#!/usr/bin/env python3
"""Rational enclosure of the reference wheel's pressure, affine derivative and Hessian."""
from fractions import Fraction as F
from hashlib import sha256
from pathlib import Path
import sys

if not __debug__:raise RuntimeError('Enable assertions')
HERE=Path(__file__).resolve().parent
SLUG='seven-equal-area-square-exact-wheel-2425'
PREV=next(p for p in (HERE.parent/SLUG,HERE.parent/'freeze_2425'/SLUG,
                      HERE.parent.parent/'freeze_2425'/SLUG) if p.is_dir())
manifest=(HERE/'2425.sha256').read_bytes()
assert sha256(manifest).hexdigest()=='2dca46329f02805ebcbfca7f0771062f2081838ed5f5cc2f857ad2dbbdaad2c1'
files={name:h for h,name in (s.split()for s in manifest.decode('ascii').splitlines())}
for filename in ['unique.py','lengths.py','contract.py','walls.py']:
    assert sha256((PREV/filename).read_bytes()).hexdigest()==files[filename]

sys.path.insert(0,str(PREV))
from unique import Z,N,Ball,jets,inverse
from lengths import PI,ERR,check_pi
from contract import series,clean

rho=F(1,10**31)
assert N==len(Z)==36
def below(x):return x.c-x.r
def above(x):return x.c+x.r
def report(label,x,scale):
    print(label,'interval /',scale,':',below(x)*scale//1,-((-above(x)*scale)//1))

def pressure():
    a=Ball(-Z[30],rho)
    b=Ball(Z[31],rho)
    report('cap pressure',a,10**15)
    report('negative corner pressure',b,10**15)
    assert below(a)>F(66,100) and below(b)>F(54,100)
    gap=a*Ball(F(1,3))+b*Ball(F(1,2))
    report('sharp worst first-order mass coefficient',gap,10**15)
    assert below(gap)>F(49,100)
    for k in range(1,6):
        u=[F(-1,k)]*k+[F(1,7-k)]*(7-k)
        loss=a*Ball(-sum(u[:2]))+b*Ball(sum(u[3:]))
        assert below(loss)>above(gap)

def affine():
    check_pi()
    def trig(c,r,key):
        assert abs(c)+r<=2
        return Ball(clean(series(c,key)[0]),r+F(1,10**36))
    total=Ball()
    for e in range(12):
        i=e%6
        g=(0,0,1,2,2,3)[i]
        H=trig(Z[12+e],rho,'H')
        if e<6:
            arg=Z[12+i];rad=rho;sign=(-1)**(g+1)
        else:
            arg=PI/3+2*Z[12+i]+Z[12+e]
            rad=3*rho+ERR;sign=(-1)**g
        total=total+Ball(sign*Z[e],rho)*H*trig(arg,rad,'C')
    report('negative reference slope in log width',-total,10**15)
    assert F(4339,10000)<below(-total)<above(-total)<F(434,1000)

def hessian():
    J=[[g.g.get(i,Ball())for i in range(N)]for g in jets([rho]*N)[0]]
    C=inverse(J)
    residual=max(sum(abs(F(int(i==j))-sum(p*v.c for p,v in zip(row,col)))+
                       sum(abs(p)*v.r for p,v in zip(row,col)) for j,col in enumerate(zip(*J)))
                   for i,row in enumerate(C))
    norm=max(sum(map(abs,row))for row in C)
    assert residual<1
    error=residual*norm/(1-residual)
    print('inverse residual ceiling / 1e12',-((-residual*10**12)//1))
    print('inverse error ceiling / 1e12',-((-error*10**12)//1))
    H=lambda i,j:Ball(-C[30+i][j],error)
    d=H(1,1);col=H(1,2);diag=H(1,4);row=H(1,5)
    gap=H(0,1)-H(0,2)
    for name,b in [('d',d),('col',col),('diag',diag),('row',row),('cap gap',gap)]:
        report(name,b,10**8)
    assert above(col)<below(diag) and above(diag)<below(row)
    assert below(gap)>0
    p=H(0,0);q=H(0,3)
    for name,b in [('cap diagonal',p),('cap off-diagonal',q),
                   ('even corner sum',d+col+diag+row),
                   ('row corner mode',d-col-diag+row),
                   ('diagonal corner mode',d-col+diag-row)]:report(name,b,10**8)
    assert above(p+q)<0 and above(p-q)<0
    assert below(d+col+diag+row)>0 and below(d-col-diag+row)>0 and below(d-col+diag-row)>0
    K=row-diag
    J0=d-col
    for name,b,small,large in [('outer',row-col,70,80),('inner',K,35,45)]:
        assert below(b)>small*above(gap) and above(b)<large*below(gap)
        print(name,'threshold ratio interval / 1e5',
              below(b)*10**5/above(gap)//1,-((-above(b)*10**5/below(gap))//1))
    lo=(J0-K)*Ball(F(1,4))
    hi=J0*Ball(F(1,4))
    report('limiting quadratic lower coefficient',lo,10**8)
    report('limiting quadratic upper coefficient',hi,10**8)
    assert below(lo)>F(264,1000) and above(hi)<F(414,1000)
    print('PASS derivative checks')

if __name__=='__main__':
    pressure();affine();hessian()
