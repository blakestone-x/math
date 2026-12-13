"""Independent checks for the analytic matching budget; no imported project code."""
from fractions import Fraction as Q
from itertools import combinations
# h=2, y=cos(beta)^2 on ((2+sqrt(2))/4,1).
# Four times y cos(alpha)^2 times (mixed near squared length - 1)
# from cos(2x-beta)=-cos(5beta).
def poly(y):
    c=2*y-1
    t=y+c*c-2*c*y*(16*y*y-20*y+5)-4*c*c*y
    assert t==1+3*y-40*y*y+96*y**3-64*y**4
    return t
a,b=Q(86,100),Q(87,100)
assert 2*(2*a-1)**2>1 and poly(a)>0>poly(b)
print("h=2 signs",poly(a),poly(b))
# Use integer angle units with positive formal infinitesimal delta=x-alpha,
# beta=1.  A hub position is 4j+2j*delta; a leaf adds +-1, with
# antipodal pi removed.  Regard pair difference magnitudes as polynomials
# ordered simultaneously on the whole positive ray, not by sampling.
def le(x,y): return x[0]<=y[0] and x[1]<=y[1]
def mag(x,y):
    z=x[0]-y[0],x[1]-y[1]
    if z[0]<0 or z[1]<0:z=-z[0],-z[1]
    assert le((0,0),z) and z!=(0,0)
    return z
count=0
for h in [*range(2,70),89,143,256,377]:
    rows={(j,r):(4*j+r,2*j) for j in range(h) for r in (-1,0,1)}
    hub_extrema=(4*h-4,2*h-2)
    leaf_extrema=(4*h-2,2*h-2)
    near=(3,2);far=(4*h-3,2*h-2)
    D=[];U=[]
    for v,w in combinations(rows,2):
        i,s=v;j,t=w
        z=mag(rows[v],rows[w])
        if bool(s)==bool(t):
            cap=leaf_extrema if s else hub_extrema
            assert le(z,cap)
            if z==cap:U.append((v,w))
        elif i==j:
            assert z==(1,0)
            D.append((v,w))
        else:
            assert le(near,z) and le(z,far)
            if z==near:U.append((v,w))
        count+=1
    assert len(U)==2*h and len(D)==2*h
    assert all(i==j and ((s==0)^(t==0)) for (i,s),(j,t) in D)
print('symbolic pair comparisons',count)
# Disjoint union path extremizers: tabulate totals by (order,matching).
best={(0,0):(0,1)}
for n in range(2,101):
    for j in range(2,n+1):
        for k in range((n-j)//2+1):
            if (n-j,k) not in best:continue
            x,m=best[n-j,k];x+=2*j-(j>2)
            u=n,k+j//2
            y,l=best.get(u,(-1,0))
            if x>=y:best[u]=x,m+(l if x==y else 0)
assert all(y<=5*h for (n,h),(y,l) in best.items())
assert {(n,h,l) for (n,h),(y,l) in best.items() if y==5*h}=={(3*h,h,1) for h in range(34)}
print("ordered path composition DP",len(best),"states")
