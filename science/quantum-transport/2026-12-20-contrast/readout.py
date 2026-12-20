"""Integer readout bounds from a successful -DSLICE_OUTPUT run of strong.cpp."""
from math import isqrt
import sys

if not __debug__:
    raise RuntimeError("Enable assertions")

D=1<<53
rows=[]
for line in sys.stdin:
    if line.startswith("panels "):
        n=int(line.split()[1])
        break
    a,b,l,h=map(int,line.split())
    assert 0<a<=b and 0<l<=h
    rows.append((a,b,l,h))
else:
    raise RuntimeError("Missing panel totals")
assert len(rows)==4*n
tail=sys.stdin.read().splitlines()
assert len(tail)==11 and tail[-1].startswith("integrated transverse upper bound")
P=sum(a for a,b,l,h in rows)
Q=sum(b for a,b,l,h in rows)
A=sum(a*l for a,b,l,h in rows)
B=sum(b*h for a,b,l,h in rows)
C=sum(a*l*l for a,b,l,h in rows)
E=sum(b*h*h for a,b,l,h in rows)
def ceil(a,b): return -((-a)//b)
def bounds(name,factor):
    lo=A*factor*10**9//(Q*D)
    hi=ceil(B*factor*10**9,P*D)
    print(name,"x 10^9 in",lo,hi)
    return lo,hi
lo,hi=bounds("Mean magnitude",1)
assert lo>=10960 and hi<=11141
bounds("Mean electrical input",22)
lower=C*P**2-Q*B**2
upper=E*Q**2-P*A**2
lo=isqrt(lower*10**18//(P**2*Q*D**2))
hi=1+isqrt(upper*10**18//(Q**2*P*D**2))
assert 71394<=lo<hi<=71940
print("AC RMS x 10^9 in",lo,hi)

for cutoff,sign in ((1,-1),(800,1)):
    run=longest=inside=outside=0
    for a,b,l,h in rows:
        if (sign==1 and l*10**6>cutoff*D) or (sign==-1 and h*10**6<cutoff*D):
            run+=a
            longest=max(longest,run)
            inside+=a
        else:
            run=0
        if (sign==1 and h*10**6<cutoff*D) or (sign==-1 and l*10**6>cutoff*D):
            outside+=a
    lo=inside*10**6//Q
    unknown_upper=sum(b for a,b,l,h in rows
                      if (sign==1 and h*10**6>=cutoff*D) or (sign==-1 and l*10**6<=cutoff*D))
    hi=ceil(unknown_upper*10**6,unknown_upper+outside)
    continuous=longest*10**6//Q
    print("Below" if sign==-1 else "Above",cutoff,"x 10^-6, fraction x 10^6 in",lo,hi,
          "continuous at least",continuous)
    assert continuous> (390000 if sign==-1 else 2200)


# Cosine lower bounds on 0 <= r <= 1/2.
H=1<<17
W=1<<25
def cosine(m):
    n=710*m
    d=113*H
    if n*100>=314*d:
        return -W
    v=n*n
    w=d*d
    # Degree-ten Taylor polynomial at zero.
    z=3628800*w**5-1814400*v*w**4+151200*v*v*w**3-5040*v**3*w*w+90*v**4*w-v**5
    return max(-W,W*z//(3628800*w**5))
ctable=[cosine(m) for m in range(H//2+1)]
assert ctable[-1]==-W
# Rotate phase near the current peak and remove a constant DC level.
j=max(range(len(rows)),key=lambda i:rows[i][2])
dc=min(l for a,b,l,h in rows)
R=1<<40
sums=[0]*100
x=y=0
for a,b,l,h in rows[j:]+rows[:j]:
    u=x*R//(x+Q-y)
    x+=a
    y+=b
    v=ceil(y*R,y+P-x)
    lower=a*(l-dc)
    upper=b*(h-dc)
    for k in range(1,101):
        m=(k*(u+v)+R)//(2*R)
        r=max(abs(k*u-m*R),abs(k*v-m*R))
        z=ctable[min(H//2,ceil(H*r,R))]
        sums[k-1]+=z*(lower if z>=0 else upper)
fourier=[z*10**9//(Q*D*W) for z in sums]
for k in (1,10,25,50,75,100):
    print("Complex Fourier magnitudes 1 through",k,"x 10^9 at least",min(fourier[:k]))
assert min(fourier)>300
