"""Exact finite checks for the common rational stopping-order branch class.
Tests all unit numerator residue classes at selected small moduli; no claim
of proving the asymptotics, deciding ordinary infinite order, or checking
the prime number theorem. Python 3 stdlib only.
"""
from math import gcd, comb
from fractions import Fraction
from collections import Counter, defaultdict

# branch families: Moreira, approximate squaring ceil, approximate squaring floor
def step(a,d,kind):
    if d==1:return a,d,0,1
    q,r=divmod(a,d)
    assert gcd(r,d)==1
    if kind==0:
        ell=q;A=0;B=d+r
    elif kind==1:
        ell=q+1;A=d;B=r-d
    else:
        ell=q;A=d;B=r
    g=gcd(ell,d)
    b=ell*(B+A*ell)//g
    e=d//g
    assert gcd(b,e)==1
    return b,e,r,g

def history(a,d,kind,n):
    h=[d];rg=[]
    for i in range(n):
        a,d,r,g=step(a,d,kind)
        h.append(d);rg.append((r,g))
    return tuple(h),tuple(rg),a

def phi(d):return sum(gcd(j,d)==1 for j in range(d))
def divs(d):return [j for j in range(1,d+1) if d%j==0]
def factors(d):
    out={}
    p=2
    while p*p<=d:
        while d%p==0:
            out[p]=out.get(p,0)+1;d//=p
        p+=1
    if d>1:out[d]=1
    return out

def chain(d,n):
    c={(d,):Fraction(1)}
    for _ in range(n):
        e=defaultdict(Fraction)
        for h,v in c.items():
            for f in divs(h[-1]):
                e[h+(f,)]+=v*Fraction(phi(f),h[-1])
        c=dict(e)
    return c

def nb_cdf(M,n):
    s=Fraction(1)
    for p,e in factors(M).items():
        s*=sum((Fraction(comb(k+e-1,e-1),p**e)*Fraction(p-1,p)**k
                for k in range(n)),Fraction(0))
    return s

def main():
    cases=classes=shiftchecks=branchchecks=0
    for M in range(2,13):
      for n in range(1,4):
        m=M**(n+1);tot=phi(M)*M**n
        expected=chain(M,n)
        probs=nb_cdf(M,n)
        assert sum((v for h,v in expected.items() if h[-1]==1),Fraction(0))==probs
        for kind in range(3):
            cases+=1; count=Counter(); kids={p:Counter() for p in factors(M)}
            expected_branches={p:M-M//p for p in kids}
            # use positive representatives; shifts are exact modulo m
            for r in range(m):
                if gcd(r,M)>1:continue
                a=r+2*m
                h,rg,b=history(a,M,kind,n)
                count[h]+=1;classes+=1
                assert h==history(a+m,M,kind,n)[0]
                assert rg==history(a+m,M,kind,n)[1]
                shiftchecks+=1
                for p,e in factors(M).items():
                    ppower=p**e
                    if h[-1]%ppower==0:
                        kids[p][r%(m//M)]+=1
            assert sum(count.values())==tot
            assert {h:Fraction(v,tot) for h,v in count.items()}==expected,(M,n,kind)
            assert Fraction(sum(v for h,v in count.items() if h[-1]==1),tot)==probs
            # exact per-parent branch, not only aggregate: independently
            # enumerate all parent unit cylinders retaining p through n-1.
            for p,e in factors(M).items():
                parents=set()
                for r in range(m//M):
                    if gcd(r,M)==1 and history(r+2*m,M,kind,n-1)[0][-1]%(p**e)==0:
                        parents.add(r)
                assert set(kids[p])==parents
                assert all(v==expected_branches[p] for v in kids[p].values())
                assert len(parents)==phi(M)*expected_branches[p]**(n-1)
                branchchecks+=len(parents)
    print(f'PASS map_modulus_depth_cases={cases} exact_residue_classes={classes} shifted_history_checks={shiftchecks} full_prime_parent_branch_checks={branchchecks}')

if __name__=='__main__':main()
