"""Verify the two-probe power bound. Python 3.11+ and GNU C++17."""
import argparse
from fractions import Fraction as Q
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

if not __debug__:
    raise RuntimeError("Use Python without -O.")

here = Path(__file__).resolve().parent
S = 10**4
def fee(lo,hi,n,z):
    t,l,m,s,r=[Q(k,S) for k in z]
    assert 0<=lo<hi<=12000 and 0<=l<=Q(1,5)
    assert Q(1,4)<=m<=2 and -1<=s<=0 and abs(t)+abs(r)<=3
    assert 2*abs(t)<=4*m and abs(t)<=1
    for w in (-(l+s)/m,-s/m):
        assert Q(1,2)<=w<=2
    lo=Q(lo,1000);hi=Q(hi,1000)
    assert abs(r)+abs(t)<=12*m
    assert max(abs((1-l)*v-r) for v in (lo,hi))+abs(t)<=12*m
    dv=hi-lo
    dx=Q(1,n)
    assert dv+dx<2 and dx<1
    nu=max(l,abs(l+s))
    sigma=max(l,abs(s))
    mH=max(hi,max(abs((1+s)*lo-r),abs((1+s)*hi-r))+abs(t))
    mC=max((1-l)*hi,abs(r)+abs(t))
    cH=max(2*l,abs(2*l+2*s+m))
    cC=max(l,abs(m+s))
    h=mH+Q(7,5)*cH+(1-l)*dv+nu*dx
    c=mC+Q(7,5)*cC+(1-l)*dv+sigma*dx
    hot=2/(1-(dv+dx)/2)
    cold=1/(1-dx)
    err=((dv**2*(1-l+h/4)+dx**2*(nu+h/4))*hot
            +dx**2*(2*sigma+c)*cold)/8
    def price_cost(value):
        return -(-(10**7*(l*Q('1.5209252')+value+Q('0.00002')))//1)
    return price_cost(err),price_cost(dv**2*(1-l+h/4)*hot/8)


def check_constants():
    # Bound exp(-1/1000) by alternating partial sums.
    term = val = Q(1)
    for k in range(1,8):
        term *= Q(-1,1000*k)
        val += term
    q = 999000499833374991
    assert Q(q,10**18) < val < val-term < Q(q+1,10**18)

    # Elementary exponential bounds via positive Taylor sums.
    def reciprocal(x):
        t = s = Q(1)
        for i in range(1,100):
            t *= x/Q(i)
            s += t
        return 1/s
    assert 2*reciprocal(Q("0.7"))<1
    assert 12*reciprocal(12)<Q("0.0001")
    assert 48*reciprocal(Q("9.9"))<Q("0.003")
    # Two clipped contacts, outward occupation rounding and all tails.
    charge = (4*(40+8*66)*reciprocal(20) + 80*reciprocal(20)
              + 128*2*300*(reciprocal(24)+Q(4,10**13)))
    assert charge < Q("0.00002")
    print("Uniform tail and arithmetic charge", float(charge), flush=True)


def large_bias(contacts):
    """Translate both contact integrals to zero bias and test five signed windows."""
    sys.path.insert(0,str(contacts.resolve()))
    from envelope import upper, S as scale, direct
    from heat_intervals import benchmark, moments
    direct()
    _,heat=benchmark()
    assert heat.hi < Q("1.5209252")
    b,_=upper(0,0,(0,1550000,-scale,0),40)
    assert b<Q("0.404")
    print("Unrestricted contact bound for high bias",float(b),flush=True)
    m=Q(31,20)
    for beta,l,r in ((Q(1,2),"0","5.2"),(Q(1,2),"5.2","9.4"),
                     (Q(1),"0","2.6")):
        z=(beta+1/m)/2
        I,X=moments([(Q(0),beta),(Q(0),z)],(0,1),Q(l),Q(r))
        profit=X*(1-m*z)
        assert profit.lo>Q(".0354")
        print("Window",beta,l,r,profit.brief(),flush=True)


def data():
    rows=iter((here/"prices.txt").read_text().splitlines())
    paths=iter((here/"trees.txt").read_text().splitlines())
    left=0
    checked=[]
    for row in rows:
        lo,hi,n,k=map(int,row.split())
        assert lo==left<hi<=12000 and n>1 and 1000%(2*n)==0 and 1<=k<=26
        checked.append(row)
        for _ in range(k):
            line=next(rows)
            *z,bound,base=map(int,line.split())
            assert (bound,base)==fee(lo,hi,n,z)
            checked.append(line)
        start,path=next(paths).split()
        assert int(start)==lo
        checked.append(path)
        left=hi
    assert left==12000 and next(paths,None) is None
    return "\n".join(checked)+"\n"


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--contacts",type=Path,default=here.parent/"2026-12-19-contacts")
    args=parser.parse_args()
    check_constants()
    large_bias(args.contacts)
    payload=data()
    with TemporaryDirectory() as folder:
        binary=Path(folder)/"verify"
        subprocess.run(["g++","-std=c++17","-O3","-Wall","-Wextra","-Wconversion",
                        "-fsanitize=undefined","-fno-sanitize-recover=all",
                        str(here/"verify.cpp"),"-o",str(binary)],check=True)
        print("Columns are bias endpoints in thousandths, n, binary cuts, "
              "cell bounds, endpoint bounds, delegated, maximum depth",flush=True)
        subprocess.run([str(binary)],input=payload,text=True,check=True)
    print("Passed. Outside the central region, power is at most 0.3703807.")


if __name__=="__main__":
    main()
