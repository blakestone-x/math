"""Cell probes for the two-branch low counting law. Python standard library.

All cell values and directional derivatives are rational at lambda=0,1,2.
Theorem section 5 gives the degree bound. Positivity at these interpolation
nodes is not required. The finite phase counts are separate diagnostics.
"""
from fractions import Fraction as F
from math import ceil

def add(x,y):
    return tuple(a+b for a,b in zip(x,y))

def sub(x,y):
    return tuple(a-b for a,b in zip(x,y))

def mul(x,t):
    return tuple(a*t for a in x)

def dot(x,y):
    return 3*x[0]*y[0]+x[1]*y[1]

def cross(x,y):
    return x[0]*y[1]-x[1]*y[0]

# Position X_j has key 6+j; projected cut midpoints are X_0 and X_3.
z=[mul(t,F(1,2)) for t in ((1,-1),(1,1),(0,2),(-1,1),(-1,-1),(0,-2))]
raw=[add(z[j],z[(j+1)%6]) for j in range(6)]
pos=[mul(t,F(1,3)) for t in raw]+[mul(t,F(1,2)) if j in (0,3) else t
                                   for j,t in enumerate(raw)]
keys=[(j,k) for j in range(12) for k in range(3) if (j,k) not in ((6,0),(9,0))]
assert len(keys)==34
lines=[]
for j in range(6):
    for end in ((j-1)%6,6+j):
        x,y=sub(pos[end],pos[j])
        l=next(t for t in (F(1,6),F(1,3),F(2,3)) if 3*x*x+y*y==3*t*t)
        v=(y/(3*l),-x/l)
        assert dot(v,v)==1 and cross(v,(x,y))==l
        lines.append((j,end,l,v))
arcs=[]
for j in (2,5):
    start,end=j+5,j+6
    n,m=sub(pos[start],z[j]),sub(pos[end],z[j])
    assert dot(n,n)==dot(m,m)==1
    assert dot(n,m)==F(-1,2) and cross(n,m)==F(1,2)
    arcs.append((start,end,n,m))

def cut(Y,s):
    mid=6 if s==1 else 9
    top,bot=6+(mid+s)%6,6+(mid-s)%6
    assert pos[top]==(F(s,2),F(3,2)) and pos[bot]==(F(s,2),F(-3,2))
    assert pos[mid]==(F(s,2),0)
    a,b,q=Y[top]
    c,d,r=Y[bot]
    _,B,P=Y[mid]
    return (q-r)/3,-4*(q+r-2*P)/9,B,P,b-B,d-B

def energy(Y,L):
    total=F(0)
    for i,j,l,n in lines:
        U,V=dot(Y[i],n),dot(Y[j],n)
        D=Y[j][2]-Y[i][2]-l*(U+V)/2
        total+=(U-V)**2/l+12*D**2/l**3
    for i,j,n,m in arcs:
        U,V=dot(Y[i],n),dot(Y[j],m)
        U0,V0=cross(n,Y[i]),cross(m,Y[j])
        D=Y[j][2]-Y[i][2]-U-V
        total+=-U*U-V*V-4*U*V+3*D**2/(2-2*L/3)+3*(U*U0-V*V0)
    for s in (-1,1):
        mid=6 if s==1 else 9
        a,b,q=Y[6+(mid+s)%6]
        c,d,r=Y[6+(mid-s)%6]
        A,W,_,_,d1,d2=cut(Y,s)
        total+=s*(3*(a*b-c*d)-6*A*(d1-d2)+3*W*(d1+d2))
    return total

def cert(L,axial):
    if axial:
        den=252*(51+14*L)
        gamma=(5067+2226*L)/(7*(51+14*L))
        rows=[[3090+1148*L,0,0],
              [5964+2044*L,-9054-3192*L,1521+546*L],
              [0,0,0],
              [3402-1764*L,-9828-6552*L,9639+2646*L]]
    else:
        den=144*(227+64*L)
        gamma=(1510+620*L)/(227+64*L)
        rows=[[0,-6444-1728*L,192-496*L],
              [-10412-3424*L,12840+6240*L,-2070-1040*L],
              [0,0,777-336*L],
              [-6948+2304*L,25824+14208*L,-17610-5520*L]]
    Y=[]
    for j,(x,y) in enumerate(pos):
        u,v=1 if x>0 else -1,1 if y>=0 else -1
        signs=(u,v,u*v) if axial else (u*v,1,u)
        orbit=2*(j//6)+int(y!=0)
        Y.append([a*s/den for a,s in zip(rows[orbit],signs)])
    k=0 if axial else 1
    for side in (-1,1):
        AA,W,B,P,T,D=cut(Y,side)
        if axial:
            assert (AA,W,B,P)==(F(side,2),0,0,0)
            assert T==-D==rows[3][1]/den
        else:
            assert (AA,W,B,P)==(0,F(side,2),0,side*rows[2][2]/den)
            assert T==D==rows[3][1]/den
    def jump(v):
        return cut(v,1)[k]-cut(v,-1)[k]
    assert jump(Y)==1 and energy(Y,L)==gamma
    for j,m in keys:
        Y[j][m]+=1
        a=energy(Y,L)
        j1=jump(Y)-1
        Y[j][m]-=2
        b=energy(Y,L)
        Y[j][m]+=1
        assert (a-b)/4==gamma*j1
    print("axial" if axial else "bend", "lambda",L,"Gamma",gamma,"probes",len(keys))

for l in (0,1,2):
    cert(F(l),True)
    cert(F(l),False)

# Lines contribute unit horizontal, vertical translation masses in sqrt(3) units.
hx=sum(l*3*n[0]**2 for _,_,l,n in lines)
vy=sum(l*n[1]**2 for _,_,l,n in lines)
xy=sum(l*n[0]*n[1] for _,_,l,n in lines)
assert (hx,vy,xy)==(3,2,0)
print("straight masses in sqrt(3) units",hx,vy,"mixed term zero")

# At phases theta=2pi j/n compare strict cutoffs, including exact coincidences.
# Express the two inverse angles as fractions of a full turn, in (0,1/2).
count=0
for n in range(1,141):
    bounds=[]
    for i in range(1,3*n):
        f=F(i,6*n)
        exact=sum(int(min(j,n-j)*6<i) for j in range(1,n))
        assert exact==2*(ceil(n*f)-1)
        bounds.append(exact-2*n*f)
        count+=1
    assert 1+2*min(bounds)>=-3 and 1+2*max(bounds)<1
print("strict phase grid checks",count)
