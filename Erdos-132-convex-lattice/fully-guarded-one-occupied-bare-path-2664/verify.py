from fractions import Fraction as F
from itertools import product


def cells():
    # Bookkeeping for at most two AB edges and a possible certified same-slot
    # vacancy double debit. Two demands on one opposite-support column require
    # two distinct blocked actual singles, not two labels for one single.
    rows=0
    for e,matched,actual in product(range(1,8),range(2),range(2)):
        demands=matched+actual
        if demands>e:
            continue
        possible_other=1
        possible_special=1 if e>demands else 0
        if demands:
            assert 1+e-(possible_other+possible_special)>=demands
        rows+=1
    for j,g,ka,h,lam,z in product(range(3),range(1,7),range(5),range(1,15),range(1,4),range(2)):
        if 2*z>ka:
            continue
        kb=h+j-g-ka
        if kb<0:
            continue
        ret=h-g+z+int(j==2)
        terminal=int(j!=2)
        assert ret+terminal<=h+lam
    print(f'{rows} grouped AB/double column rows; fully guarded retained budget plus terminal exceptions fits j_s.')


def control(g,j):
    h=g+2-j
    t=h+7+(j%2)
    f=5*g+1
    n=t+f+3
    c=(n-1)//2
    polar=lambda a:(a*c)%n
    assert n%2==1
    path=set(range(t))
    edge={n-3,n-2}
    active=path|edge
    cuts={frozenset((t+1+5*k,t+4+5*k))for k in range(g)}
    cutverts=set().union(*cuts)
    outer=active|cutverts
    assert len(outer)==t+2+2*g and (n-1) not in outer
    ds=lambda a,b:min((a-b)%n,(b-a)%n)
    def step(s):
        return {frozenset((a,(a+s)%n))for a in outer if (a+s)%n in outer}
    path_edges={frozenset((k,k+1))for k in range(t-1)}
    assert step(1)==path_edges|{frozenset(edge)}
    arms={frozenset((t+1,t-2)),frozenset((t+5*g-1,t+5*g+2))}
    legs={frozenset((n-3,0)),frozenset((n-2,1))}
    sw={frozenset((k,k+3))for k in range(t-3)}
    assert step(3)==arms|legs|sw|cuts
    order=sorted(active,key=polar)
    occ=[]
    vac=[]
    for a,b in zip(order,order[1:]+order[:1]):
        if (a in edge)==(b in edge):
            continue
        partner=b if a in edge else a
        assert partner in {0,1,t-2,t-1}
        (occ if partner>=t-2 else vac).append((a,b))
    assert len(occ)==len(vac)==2
    assert set(map(frozenset,vac))=={frozenset((n-2,0)),frozenset((n-3,1))}
    def insider(x,ab):
        a,b=ab;return 0<(polar(x)-polar(a))%n<(polar(b)-polar(a))%n
    for cut in cuts:
        assert [sum(insider(z,ab)for z in cut)for ab in occ]==[1,1]
        assert [sum(insider(z,ab)for z in cut)for ab in vac]==[0,0]
    # Radius r2 is along the omitted midpoint bearing, r4 antipodal.
    q=n-1
    p=polar(q)
    amax=max(ds(p,polar(a))for a in outer)
    assert {a for a in outer if ds(p,polar(a))==amax}=={n-2,0}
    amin=min(ds(p,polar(a))for a in outer)
    assert {a for a in outer if ds(p,polar(a))==amin}=={n-3,1}
    assert (amax,amin)==(c,1)
    seams=set(range(2,h+3));unused=h+4
    assert len(seams)==h+1 and unused not in seams
    assert all({k-1,k+1}<=path for k in seams|{unused})
    assert len(set(map(polar,seams|{unused,q})))==h+3
    n0=len(outer)+j+1
    u0=len(step(3))+2*j
    assert n0-u0==h
    assert u0+2*len(seams)-(n0+len(seams))==1
    return t,h,n0+len(seams)


def fixtures():
    # theta <= pi/46 < 7/100 in the smallest case.
    assert (F(3)-F(9,2)*F(7,100)**2)**2>7
    assert F(22,7)/46<F(7,100)
    ans=[]
    for j in range(3):
        q=[control(g,j)for g in range(2,71)]
        ans.append((j,len(q),q[0],q[-1]))
    print('Exact modular controls (j, cases, first(t,h,n), last(t,h,n)):',ans)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('assertions must be enabled')
    cells()
    fixtures()
