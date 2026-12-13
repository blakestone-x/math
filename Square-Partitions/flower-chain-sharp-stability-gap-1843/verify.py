"""Exact diagnostics for the chain gap identities. No numerical eigensolver."""
from fractions import Fraction as F
from itertools import product

def rb(d,x,y):
    a,b,w,q=d
    return (a-w*y,b+3*w*x,q+a*y-b*x-w*(3*x*x+y*y)/2)

def trace(d,side):
    x=F(side,2)
    t,m,b=[rb(d,x,y) for y in (F(3,2),F(0),F(-3,2))]
    assert t[1]==m[1]==b[1]==d[1]+3*x*d[2]
    assert t[2]-b[2]==3*d[0]
    assert t[2]+b[2]-2*m[2]==-F(9,4)*d[2]
    return t,m,b

nt=0
# Check physical translation of parameters one fan to the right:
# x_old=x_new+1 in the scaled coordinate.
for a,b,w,q in product([F(-4,3),F(-1,4),F(0),F(1,2),F(7,3)],repeat=4):
    dl=(a,b,w,q)
    dr=(a,b+3*w,w,q-b-3*w/2)
    assert trace(dl,+1)==trace(dr,-1)
    nt+=1
print("rigid full-trace matches",nt)

R=128
beta=lambda j:F(3*j*j,2)
xi=[F(0)]
for j in range(R-1):
    xi.append(xi[j]-(beta(j)+beta(j+1))/2+F(3,8))
data=[(F(0),beta(j),F(j),xi[j]) for j in range(R)]
ls=[trace(d,-1) for d in data]
rs=[trace(d,+1) for d in data]
edits={}
separate=0
def correction(col):
    (bt,qt),(bm,qm),(bb,qb)=col
    return 2*(qt-qb)*(bt-bb)+F(4,3)*(qt+qb-2*qm)*(bt+bb-2*bm)
for j in range(R-1):
    left,right=rs[j],ls[j+1]
    cols=[[],[]]
    for k,(lval,rval) in enumerate(zip(left,right)):
        assert lval[1]==rval[1]
        assert lval[2]-rval[2]==(0 if k==1 else F(9,8))
        mid=(lval[2]+rval[2])/2
        for h,d in enumerate((lval,rval)):
            key=(j+h,1-2*h,k)
            assert key not in edits
            edits[key]=mid-d[2]
            assert abs(edits[key])==(0 if k==1 else F(9,16))
            cols[h].append((d[1],d[2]+edits[key]))
        separate+=int(lval[0]!=rval[0])
    assert cols[0]==cols[1]
    assert correction(cols[0])==correction(cols[1])
assert separate==2*(R-1)
print("bend joins",R-1,"independent tangential mismatches",separate,
      "changed primitive entries",sum(v!=0 for v in edits.values()))

for r in range(2,R+1):
    ys=[rb(d,F(1,3),F(0))[1] for d in data[:r]]
    sx=r*(r-1)//2
    sxx=sum(j*j for j in range(r))
    sy=sum(ys)
    sxy=sum(j*y for j,y in enumerate(ys))
    det=r*sxx-sx*sx
    intercept=(sy*sxx-sx*sxy)/det
    slope=(r*sxy-sx*sy)/det
    residual=[y-intercept-slope*j for j,y in enumerate(ys)]
    assert sum(residual)==sum(j*z for j,z in enumerate(residual))==0
    assert sum(z*z for z in residual)==F(r*(r*r-1)*(r*r-4),80)
print("least-squares residuals",R-1,"exact at all r=2..128")
