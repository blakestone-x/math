"""Exact test of the sufficient condition at n=18 in Q(exp(pi*i/18))."""
from gap import representatives
from fast import inputs

def nonzero(exponents):
    poly=[0]*36
    for sign,i in exponents:
        poly[i%36]+=sign
    # Phi_36(x)=x^12-x^6+1
    for i in range(35,11,-1):
        poly[i-6]+=poly[i]
        poly[i-12]-=poly[i]
    return any(poly[:12])

def flags(a):
    I=[i for i in range(18) if a[i]]
    J=[i for i in I if a[(i+1)%18]]
    terms=[2*l-2*i-1 for i in J for l in I]
    ok=nonzero((s,s*e) for e in terms for s in (-1,1))
    def F(j):return nonzero((1,-2*i*j) for i in I)
    def G(j):return nonzero((1,-(2*i+1)*j) for i in J)
    return (ok and all(F(j) for j in range(1,18)),
            ok and all(F(j) or G(j) for j in range(2,5)))

if __name__=='__main__':
    a=b=0
    for w in representatives(18,False):
        i,j=flags(w)
        a+=i; b+=j
    print('Full f support with noncollinearity',a)
    print('Short joint support with noncollinearity',b)
    cases=[flags(list(map(int,w)))[1] for w in inputs()]
    print('Challenge flags', cases)

