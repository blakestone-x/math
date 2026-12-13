import sympy as s
from itertools import product, combinations
D,q,c,b,g,x,A,B,dd=s.symbols('D q c b g x A B dd')
def red(f):
    return s.rem(s.rem(s.expand(f),g**2+b**2-1,g),c**2+q**2-1,c).expand()
def norm(t):return t.dot(t)
u=s.Matrix
O=D*u([q,c]);N=u([b,g]);R=O-2*D*q*u([c*c-q*q,2*q*c]);S=u([2*D*q,0])
W=O+u([2*q*c*g-(c*c-q*q)*b,-(c*c-q*q)*g-2*q*c*b])
d2=1+4*D**2*q**2-4*D*q*b
for f in (norm(R-S)-D**2,norm(R-O)-4*D**2*q**2,norm(W-O)-1,norm(W-R)-d2,norm(W-N)-d2+D**2-1-2*(c*c-q*q)*norm(O-N)):
    assert red(f)==0
S=u([2*q,0]);J=u([q,c]);M=2*q*u([q*b-c*g,q*g+c*b])
for f in (norm(M-J)-norm(S-N),norm(M-N)-1,norm(M)-4*q*q):assert red(f)==0
Star=D**2-1-(D-1)**2*(2+1/D)
assert s.cancel(D**2*Star*(2-Star)-D**2+1-Star-(D-1)**2/D*(1+D-D**2)*(2-D+(D-1)**3))==0
# signed comparison of b' vs t' with x>=sqrt(dd)
assert s.cancel((1-dd/x**2)**2*(4*D**2-x**2)-4+(x+dd/x)**2-4*(D**2-1+dd-D**2*(dd/x**2)*(2-dd/x**2)))==0
print("signed frame, reflected intersection and derivative exact symbolic checks passed")
from collections import Counter
C=Counter()
for j,marks,ell,i in product(range(5),range(4),range(4),range(4)):
 for arms in range(256):
    f=8-arms.bit_count()
    v=marks.bit_count()
    if 4-j+2-v+ell+f+i>3:continue
    C['allowed']+=1
    p=[(arms>>(2*a))&3 for a in range(4)] # OM bit1, TN bit2
    m=[(marks>>(a//2))&1 for a in range(4)]
    assert sum(1 for a in p if a&1)>=3-v
    intact0=p[:2]==[3,3];intact1=p[2:]==[3,3]
    if not any(a==1 or a==2 and r for a,r in zip(p,m)):
        assert intact0 or intact1
        C['intact']+=1
    for K in range(1,4):
        panels=[a for a in range(4) if (K>>(a&1))&1]
        if all(p[a]==3 for a in panels):assert len(panels)>=1+K.bit_count()
    if i:
        if f>=2:assert f==2 and i==1 and not ell
        if i>=2 and ell:assert i==2 and ell==1 and not f
print("all masks",dict(C))