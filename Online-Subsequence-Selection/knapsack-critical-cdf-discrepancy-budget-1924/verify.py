"""Rational checks for the signed CDF budget. The proofs do not use these tests."""
from fractions import Fraction as Q
from itertools import product


def dilation():
    # f(s)=1_{s>=h} s^{-k}. Compute both single and composed tail integrals.
    count=0
    for a,k,h,r in product(range(2,14), range(9), range(2,11), range(1,25)):
        h,r=Q(h),Q(r)
        u=max(h,r)
        def T(m):
            return r**m*u**(-m-k)/(m+k)
        # Below h the inner T_{a+2}f is proportional to s^{a+2};
        # above h it is proportional to s^{-k}. Integrate both pieces.
        comp=T(a)/(a+2+k)
        if r<h:
            comp+=r**a*h**(-a-2-k)*(h*h-r*r)/(2*(a+2+k))
        assert 2*comp==T(a)-T(a+2)
        assert 2*T(a)-2*T(a+2)-4*comp==0
        count+=1
    return count


def ranks():
    # Fix integer d. At nodes r_i take G(r_i)=(ar_i)^2, hold to
    # the next node, then take a quadratic continuation after the last.
    count=0
    for d in (1,2,3,4,5,10):
        a=Q(1,2*d+2); a0=Q(d,d+1)
        alpha=2*d+1
        v=lambda r:a0*(a*r)**(-2*d-2)
        nodes=[Q(20*d)+Q(j,2) for j in range(13)]
        g=[(a*r)**2 for r in nodes]
        masses=[g[i]*(v(x)-v(y)) for i,(x,y) in enumerate(zip(nodes,nodes[1:]))]
        tail=(a*nodes[-1])**(-2*d)
        assert tail+sum(masses)<1
        for i,(s,t) in enumerate(zip(nodes,nodes[1:])):
            for j in range(9):
                r=s+(t-s)*Q(j,9)
                S=tail+sum(masses[i+1:])+g[i]*(v(r)-v(t))
                lo=tail+sum(masses[i+1:])
                assert lo<S<=lo+masses[i] and (S==lo+masses[i])==(j==0)
                Ta=Q(0)
                for x,y in zip(nodes[i:],nodes[i+1:]):
                    z=max(r,x)
                    def diff(k):
                        return (z**(-k)-y**(-k))/k
                    Ta+=a*r**alpha*(x*x*diff(alpha+1)-diff(alpha-1))
                predicted=(a*r)**(-2*d)*(1+2*d*Ta/(a*r))
                assert predicted==S
                count+=1
    return count


def windows():
    count=0
    for gamma,n in product((Q(1,2),Q(1,3),Q(1,5)),range(3,13)):
        # At integer locations use a periodic jump plus a slow linear drift.
        # Recenter the primitive on adjacent radius-n windows.
        w=lambda i:-gamma*(i%3)/3+Q(i,n*n*9)
        mid=[]
        osc=[]
        for j in range(1,10):
            vals=[w(i) for i in range((j-1)*n,(j+1)*n+1)]
            mid.append((min(vals)+max(vals))/2)
            osc.append(max(vals)-min(vals))
        for j in range(1,9):
            for k in range(n+1):
                offset=((n-k)*mid[j-1]+k*mid[j])/n
                assert abs(w(j*n+k)-offset)<=max(osc[j-1],osc[j])/2
                count+=1
    return count


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    print("Dilation inverse identities:",dilation())
    print("Partial-boundary rank identities:",ranks())
    print("Two-window primitive recenterings:",windows())
