"""Rational, integer-angle guards for three positive radii and low e.
No floating point or third-party modules; keep asserts enabled.
Offsets and d are in 1e-5 length units, angles in 1e-4 radians.
"""
from math import factorial
from bisect import bisect_left,bisect_right
from itertools import product

S=10**12
A=10**4
B=10**5
TOP=26_000
# sqrt(3)/2 in (.866,.867) and sqrt(1.06^2-1/4)+.866>1.06+.74.
assert 4*866**2<3*1000**2<4*867**2
assert (1060+740-866)**2<1060**2-500**2
assert 400*(2*1060+400)>1000**2

def tables():
    # cos at j/A through degrees 16 and 18.
    denom=2*A**18*factorial(18)
    c=[(-1)**(k+1)*(factorial(18)//factorial(2*k))*A**(18-2*k)
       for k in range(1,10)]
    lower=[];upper=[]
    for j in range(TOP+1):
        u=j*j
        lo=0
        for a in reversed(c[:-1]):lo=(lo+a)*u
        hi=lo+u**9
        lower.append((lo*S)//denom)
        upper.append((hi*S+denom-1)//denom)
    assert all(x<=y for x,y in zip(lower,upper))
    assert all(x<y for x,y in zip(lower,lower[1:]))
    assert all(x<y for x,y in zip(upper,upper[1:]))
    return lower,upper

lo,hi=tables()

def upper(num,den):
    k=bisect_left(lo,(num*S+den-1)//den)
    assert 0<k<=TOP
    return k

def lower(num,den):
    k=bisect_right(hi,num*S//den)-1
    assert k>0
    return k

def low(x,y,t):
    return lower(t*t-(x-y)**2,4*x*y)

def high(x,y,t):
    return upper(t*t-(x-y)**2,4*x*y)

ALL=range(3)
LL=range(2)
def test(l,h,a,b,t,w):
    xi=((0,0),(a,b),(t,w))
    P=[[min(low(h+X,h+Y,B) for X in i for Y in j) for j in xi] for i in xi]
    D=[[min(low(l+X,l+Y,l) for X in i for Y in j) for j in xi] for i in xi]
    T=[[min(low(h+X,h+Y,l+t) for X in i for Y in j) for j in xi] for i in xi]
    E=[[upper((h+b)**2-max(0,i[0]-j[1],j[0]-i[1])**2,4*(l+i[0])*(l+j[0])) for j in xi] for i in xi]
    margins=[min(T[x][y]+P[y][z]-E[x][z] for x,y,z in product(ALL,repeat=3)),
             3*min(P[x][y] for x,y in product(LL,repeat=2))-max(E[x][y] for x,y in product(LL,repeat=2)),
             100000,100000,100000,100000]
    if h>142000:margins.append(min(map(min,P))+min(map(min,D))-high(l,l,B))
    else:margins.append(100000)
    for x,y,z,r in product(ALL,repeat=4):
        word=''.join('LLH'[i] for i in (x,y,z,r))
        if word in ['LLHL','LHHL']:continue
        pa,pb,pc=P[x][y],P[y][z],P[z][r]
        ax=max(pa+pb,D[x][z]);bz=max(pb+pc,D[y][r])
        if word=='LHLL':
            vv=max(ax+pc,pa+bz)-E[x][r]
            margins[3]=min(vv,margins[3])
            ax=max(pa+pb,P[x][z])
            vv=max(ax+pc,pa+bz)-E[x][r]
            U=upper(B*B-max(0,xi[x][0]-xi[z][1],xi[z][0]-xi[x][1])**2,4*(l+xi[x][0])*(l+xi[z][0]))
            if l<142000 and pa+pb<=U:margins[4]=min(vv,margins[4])
            vv=max(ax+D[z][r],pa+bz)-E[x][r]
            margins[5]=min(vv,margins[5])
        else:
            if x<2 and z<2 and y==2:ax=max(pa+pb,P[x][z])
            if y<2 and r<2 and z==2:bz=max(pb+pc,P[y][r])
            margins[2]=min(margins[2],max(ax+pc,pa+bz)-E[x][r])
    return margins
def alltest(step=2000):
    rows=[];bad=[]
    for l in range(106000,193200,step):
        if 142000%step==0:assert (l-142000)%step==0
        h=min(l+step,193200)
        for a in range(0,40000,step):
            if a*(2*l+a)>B*B:break
            b=a+step
            for t in range(74000,86700,step):
                w=min(t+step,86700)
                if (l+w-86600)**2<l*l-2500000000: continue
                row=test(l,h,a,b,t,w)
                if min(row)<=0:bad.append((min(row),row,l,h,a,b,t,w))
                rows.append(row)
    print('boxes',len(rows),'failed',len(bad),'minimum slacks',*map(min,zip(*rows)))
    assert not bad,min(bad)
if __name__=='__main__':alltest()
