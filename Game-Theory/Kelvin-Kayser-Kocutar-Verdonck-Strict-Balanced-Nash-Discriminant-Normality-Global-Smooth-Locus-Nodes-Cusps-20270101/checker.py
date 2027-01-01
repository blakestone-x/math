# Exact Hall cofactor-support and explicit cusp diagnostic, Python stdlib.
from fractions import Fraction as F
from itertools import product

def compositions(total):
    if total==0: yield (); return
    for j in range(1,total+1):
        for z in compositions(total-j):yield (j,)+z

def matching(rows,cols):
    owner={}
    def aug(r,seen):
        for j,c in enumerate(cols):
            if c==r or j in seen:continue
            seen.add(j)
            if j not in owner or aug(owner[j],seen): owner[j]=r;return True
        return False
    return all(aug(r,set()) for r in rows)
formats=minors=0
for m in range(3,11):
    for dims in compositions(m):
        if len(dims)<3 or 2*max(dims)>=m:continue
        formats+=1
        rows=[i for i,z in enumerate(dims) for _ in range(z)]
        assert matching(rows,rows)
        for i,j in product(range(m),repeat=2):
            assert matching(rows[:i]+rows[i+1:],rows[:j]+rows[j+1:]);minors+=1
print('strict balanced ordered formats',formats,'cofactor matching checks',minors)
# After restriction to x2=0,x3=0,x4=0, respectively, the nonorigin branch
# has x3=1/10,x4=1/2,x2=1/5 respectively, and remaining variable x4,x2,x3
# is x1/(1+a*x1). Multiply the substituted remaining equation by 1+a*x1
# and verify exact degree-two numerator by interpolation at x1=0,1,2,3.
for a,evalf,scale,wanted in [
 (6,lambda x,y: F(1,10)-x+x*F(1,10)+2*x*y+3*F(1,10)*y+4*x*F(1,10)*y,10,(1,0,-30)),
 (9,lambda x,y: F(1,2)-x+5*x*y+6*x*F(1,2)+7*y*F(1,2)+8*x*y*F(1,2),2,(1,20,54)),
 (1,lambda x,y: F(1,5)-x+9*x*F(1,5)+10*x*y+11*F(1,5)*y+12*x*F(1,5)*y,5,(1,16,66))]:
    c,b,d=wanted
    for t in range(4):
        assert scale*(1+a*t)*evalf(F(t),F(t,1+a*t))==c+b*t+d*t*t
    disc=b*b-4*c*d
    assert c and d and disc and c*a*a-b*a+d # no root at 0,infinity,Mobius pole
    print('cusp branch coefficients',wanted,'discriminant',disc)
print('PASS')
