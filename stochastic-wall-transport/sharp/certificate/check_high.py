"""Exact higher-dimensional bounds at B=100. See README.md."""
from verify import F, isqrt, load, prepare, checkmode

def admissible(dim,m):
    if dim==2:return isqrt(m)**2==m
    return any(admissible(dim-1,m-a*a) for a in range(isqrt(m)+1))

def run(dim):
    d=load('D'+str(dim))
    data=prepare(d,True)
    p,cells,maxh,scale,I,J,lo=data
    if dim==3:
        candidates=[32,433,2458,2465]
        limits=['6.800','10.704','11.056287533','11.056287453']
        endpoints=('11.05628760266521301','11.05628760266521302')
        lam=F(d['l'],scale)*(1+F(1,10**19))
        tolerance=F(2,10**9)
        bands=[(1,1599,F(1,10**7),F(1,8)),(1600,10**6,F(15,10**9),F(1,100))]
    else:
        candidates=[32,33,441,2466,2467]
        limits=['11.056369','11.056251','10.718','11.056376112','11.056376113']
        endpoints=('11.05637611378641977','11.05637611378641978')
        lam=F(d['l'],scale)*(1+F(6,10**20))
        tolerance=F(64,10**11)
        bands=[(1,399,F(2,10**8),F(1,8)),(400,1599,F(1,10**8),F(1,50)),(1600,10**6,F(45,10**10),F(1,100))]
    up=(J+5000*lam)/I**2
    assert F(endpoints[0])<lo<=up<F(endpoints[1])
    print('d=3' if dim==3 else 'd>=4',endpoints[0],'< Nu <',endpoints[1],flush=True)
    g=up-lo
    assert 0<=g<tolerance**2 and J/I**2<9
    assert d['ks']==candidates
    assert all(admissible(dim,m) and checkmode(data,m,lam) for m in candidates)
    for start,end,delta,bound in bands:
        inactive=lam*(1-delta)
        M=int(maxh/inactive)
        assert 1600<M<10**6
        alpha=delta/2
        lower_star=(lo-J/I**2-7*tolerance)/5000
        upper_inactive=(1+alpha)*inactive/I**2+(1+1/alpha)*bound*g
        assert upper_inactive<lower_star, float(lower_star-upper_inactive)
        ms=[m for m in range(start,min(end,M)+1) if m not in candidates and (dim>=4 or admissible(dim,m))]
        def test(ms):
            a,b=ms[0],ms[-1]
            if b-a<=2*a and checkmode(data,a,inactive,b-a) and (b==a or checkmode(data,b,inactive,b-a)):return 1
            assert b>a,a
            j=len(ms)//2
            return test(ms[:j])+test(ms[j:])
        print('Cutoff, number tested, successful intervals',M,len(ms),test(ms),flush=True)
    print('All other squared radii excluded',flush=True)
    for m,limit in zip(candidates,limits):
        d=load('D'+str(dim)+'omit'+str(m))
        data=prepare(d,True)
        p,cells,maxh,scale,I,J,_=data
        lam=F(d['l'],scale)*(1+F(1,10**11))
        for r in candidates:
            if r!=m:assert checkmode(data,r,lam), (m,r)
        assert (J+5000*lam)/I**2<F(limit)<lo
        print('Remaining candidates without',m,'give Nu <',limit)
    print('Every optimizer uses precisely the squared radii',candidates)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    for dim in [3,4]:run(dim)
