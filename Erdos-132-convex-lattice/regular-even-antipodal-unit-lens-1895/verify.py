from fractions import Fraction as F
from itertools import product

# Both sides have degree at most eight after clearing denominator R^2.
for i in range(1,10):
    R=F(i)
    c=(F(3,4)-R*R)/R
    b2=1-c*c
    x=2*R*c
    L2=(1-R)**2+F(1,4)+(1-R)*c
    assert (1-x*x)*(9-4*R*R)==4*R*R*(5-4*R*R)*b2
    assert (L2-x*x)*(3-2*R)==4*R*(1-R)*(2*R-1)*b2
    assert 1-R-R*c==(R-F(1,2))**2
R=F(7,12)
assert (F(3,4)-R*R)**2 < R**2/2
assert 4*R**2*(5-4*R**2)/(9-4*R**2)<F(2,3)
assert F(249,250)**2<1-F(1,128)
assert F(1,64)-F(1,8)<-F(1,11)
for r in [F(1,2),R]:
    assert 4*r*(F(249,250)-r-F(1,8))>F(2,3)

nwords=nledgers=0
for k in range(4,19,2):
    for word in product((0,1),repeat=k):
        j=sum(word)
        q=sum(x*y for x,y in zip(word[:k//2],word[k//2:]))
        u=j-2*q
        v=k//2-u-q
        G=k-j
        assert G==2*v+u
        z=sum(int(not word[i-1] and x) for i,x in enumerate(word))
        ff=bb=0
        for i in range(k):
            for j0 in ((i-1)%k,(i+1)%k):
                if not word[i]:
                    ff+=word[i+k//2-k]
                    bb+=1-word[i+k//2-k]
        assert ff==2*u and bb==4*v
        assert sum(word[i-1]*x for i,x in enumerate(word))==j-z
        assert sum(word[i-1]!=x for i,x in enumerate(word))==2*z
        nwords+=1
        for t in range(q-G):
            assert j-z+2*G+2*z+2*t<=k+j+t
            assert k+ff+bb+2*t<=k+j+t
            nledgers+=1
print('PASS rational identities and margins')
print('PASS vacancy words',nwords,'heavy ledgers',nledgers)
