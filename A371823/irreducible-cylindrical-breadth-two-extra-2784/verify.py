from math import gcd
def norm(x,m):
    x%=m
    return min(x,m-x)

def one(r,m,a,ap,d):
    assert m==(r*r+1)//2+2 and gcd(a,m)==1 and a*ap%m==1
    for q in range(1,r):
        assert q+norm(a*q,m)>=r
    e=a*d%m
    assert 2<e and 2*e<m and d+e==r
    assert norm(ap,m)>d-1 and ap%m>d and (2*ap)%m>d
    for i in range(m):
        for s in (1,2):
            j=(i-s*ap)%m
            if j+d>=m: continue
            assert not (j<=i<=j+d)
            assert (a*i-a*j)%m==s
            x,y,z=a*j%m,a*(j+d)%m,a*i%m
            X,Y=x-(x>z),y-(y>z)
            assert (Y-X)%(m-1)==e-1
            break
        else:
            raise AssertionError((r,m,i))
    return m

for name in ('even','odd'):
    deletes=0
    for k in range(1,49):
        if name=='even':
            t=2*k; r=2*t; m=2*t*t+2
            a=m//2-t; ap=m-a; d=t-1
        else:
            t=3*k+1; r=2*t+1; m=2*t*t+2*t+3
            a=(2*t*t+4)//3; ap=(2*t*t+4*t+6)//3; d=t
        deletes+=one(r,m,a,ap,d)
    print(name,48,"parameter values;",deletes,"checked deletions")
