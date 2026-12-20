"""Exact arithmetic except for displayed decimal summaries. No third-party packages."""
from csv import DictReader
from itertools import combinations
from pathlib import Path
from heat import outer_bounds, screen, sqrt_lo, sqrt_hi, F
if not __debug__:
    raise RuntimeError("Assertions required")
here=Path(__file__).resolve().parent


def rows(name):
    with (here/name).open(encoding='ascii',newline='') as f:
        return list(DictReader(f))


def fit(rows):
    """Exact min of the maximum absolute residual. One intercept per group."""
    secants=[]
    for (k,n), (l,m) in combinations(sorted(rows),2):
        if k==l:
            secants.append((rows[l,m]-rows[k,n],m-n))
    if not secants:
        return F(0),F(1),{}
    # Feasible g>=0 iff all secant intervals have a nonnegative intersection.
    best=max([F(0)]+[-y/2 for y,_ in secants]+
             [(m*y-n*z)/(2*(n+m)) for (y,n) in secants for (z,m) in secants])
    g=max([F(0)]+[(y-2*best)/n for y,n in secants])
    assert g<=min((y+2*best)/n for y,n in secants)
    b={k:max(y-g*j-best for (l,j),y in rows.items() if l==k) for k,n in rows}
    assert max(abs(y-b[k]-g*n) for (k,n),y in rows.items())<=best
    return best,g,b


def heatflow():
    data=rows('slopes.csv')
    t={(int(r['filling']),int(r['open_channels'])):F(r['total']) for r in data}
    diff={(int(r['filling']),int(r['open_channels'])):F(r['difference']) for r in data if r['difference']}
    assert len(data)==len(t)==8 and len(diff)==6
    assert all(val==t[k,n]-t[k,4] for (k,n),val in diff.items())
    for values,base,mu,se in [(diff,4,'1.06','.07'),(t,0,'.98','.02')]:
        count=sum(abs(n-base) for k,n in values)
        mean=sum(y*(1 if n>base else -1) for (k,n),y in values.items())/count
        var=sum(abs(n-base)*(y/(n-base)-mean)**2 for (k,n),y in values.items())/(count*(len(values)-1))
        assert abs(mean-F(mu))<F('.005') and abs(sqrt_lo(var)-F(se))<F('.005')
        print("weighted endpoint proxy",float(mean),"weighted SE convention",round(float(sqrt_lo(var)),6))
    d,g,b=fit(t)
    print("minimax residual",d,"gain",g,"intercepts",b)
    assert (d,g)==(F(97,600),F(323,300))
    for k in (0,1,2):
        result=sorted((fit({id:y for id,y in t.items() if id not in missing})[0],missing)
                      for missing in combinations(t,k))
        print("omissions",k,"subsets",len(result),"best two",result[:2])
        if k==1:
            assert result[0][0]==F(2,15)
    assert result[0]==(F(11,200),((4,4),(4,5))) and result[1][0]==F(23,300)
    # Post-hoc robustness to rounding. Not a noise model.
    budget=F('.065')
    assert result[0][0]+F('.005')<=budget<result[1][0]-F('.005')
    assert fit({(k,n):y-t[k,4] for (k,n),y in t.items()})[:2]==(d,g)


def power():
    fw=F('1e-15')
    pa=F('1e-12')
    print("panel, implied |I| pA, weakest and strongest floor fW over visual bracket, least floor / Carnot-floor")
    for row in rows('power.csv'):
        R=F(row['load_Mohm'])*10**6
        hot,cold=F(row['TH_K']),F(row['TC_K'])
        low,high=F(row['peak_low_fW'])*fw,F(row['peak_high_fW'])*fw
        q=outer_bounds(2,hot,cold,low,low/R)
        q2=outer_bounds(2,hot,cold,high,high/R)
        assert q and q2 and low*hot/(hot-cold)<q.floor<q2.floor<q2.ceiling<=q.ceiling
        assert screen(q,0,low*hot/(hot-cold))=="EXCLUDED_BELOW_FLOOR"
        assert screen(q,q.floor,q.ceiling)=="INCONCLUSIVE"
        print(row['panel'],*[round(float(x),5) for x in
              (sqrt_lo(low/R)/pa,sqrt_hi(high/R)/pa,q.floor/fw,q2.floor/fw,q.floor*(hot-cold)/(low*hot))])


def controls():
    endpoint=outer_bounds(1,2,1,0,0)
    assert endpoint.floor==0 and F('1.4e-12')<endpoint.ceiling<F('1.5e-12')
    assert outer_bounds(1,2,1,'1e-12',0) is None
    assert screen(endpoint,'1.5e-12','1.6e-12')=='EXCLUDED_ABOVE_CEILING'
    static=outer_bounds(2,2,1,'1e-14','1e-20')
    altered=outer_bounds(2,2,1,'1e-14','1e-20','1e-18','1e-18')
    assert static.floor<altered.floor<altered.ceiling<static.ceiling
    assert screen(static,0,static.floor)=="INCONCLUSIVE"
    assert screen(altered,0,static.floor)=="EXCLUDED_BELOW_FLOOR"
    for bad in [(False,2,1,0,0),(1,2,1,0,-1),(1,2,1,0,0.0)]:
        try:
            outer_bounds(*bad)
            raise AssertionError(bad)
        except ValueError:
            pass

if __name__=='__main__':
    heatflow()
    power()
    controls()
    print("PASS. Measured summaries, visual sensitivity brackets, synthetic controls.")
