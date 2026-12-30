from fractions import Fraction as F
from math import factorial as f, comb
q=[6561,-30618,61965,-71928,53298,-26460,8946,-2040,301,-26,1]
def cross(n, dickman):
    z=F(0)
    for c in range(1,n+1):
        for a in range(n-c+1):
            b=n-a-c
            if dickman:
                z += F(f(n), f(a)*f(b)*f(c)*(a+c)*(b+c))
            else:
                z += F(f(a+c)*f(b+c),f(a)*f(b)*f(c))
    return z
assert sum(q[j]*(j+5)*cross(j+5,True) for j in range(11)) == F(-46246,45045)

def pivots(a):
    h=[[a[i+j+3]-2*a[i+j+2]+a[i+j+1] for j in range(7)] for i in range(7)]
    p=[]
    for j in range(7):
        d=h[j][j]; p.append(d)
        if j<6:
            assert d>0
            for i in range(j+1,7):
                for k in range(j+1,7):
                    h[i][k] -= h[i][j]*h[j][k]/d
    return p
p0=pivots([F(0)]+[cross(n,False) for n in range(1,16)])
assert p0 == [F(17),F(1155,17),F(154598,231),F(4469975078,386495),
              F(657020992263780,2234987539),F(491389129586053814388,54751749355315),
              F(-34805423552045480659940112,40949094132171151199)]
def product_cumulants(theta,dickman):
    c=[F(0)]+[theta/n if dickman else theta*f(n) for n in range(1,16)]
    c[1]+=1
    m=[F(1)]
    for n in range(1,16):
        m.append(sum(comb(n-1,i-1)*c[i]*m[n-i] for i in range(1,n+1)))
    w=[x*x for x in m]
    k=[F(0)]
    for n in range(1,16):
        k.append(w[n]-sum(comb(n-1,i-1)*k[i]*w[n-i] for i in range(1,n)))
    k[1]-=1
    return k
theta=F(1,10**6)
kd=product_cumulants(theta,True)
dtest=sum(q[j]*(j+5)*kd[j+5] for j in range(11))
assert dtest < 0
ke=product_cumulants(theta,False)
pb=pivots([ke[n]/f(n) for n in range(16)])
assert all(d>0 for d in pb[:6]) and pb[-1]<0
print('PASS exact SD and BO rational counterexamples', theta)
