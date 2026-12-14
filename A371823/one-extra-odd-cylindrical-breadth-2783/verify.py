"""Independent finite diagnostics; the proof of 2783 is analytic for all t>=2."""
from collections import Counter
from itertools import combinations

def breadth(p,m):
    return min(j-i+min(abs(x-y),m-abs(x-y))
               for (i,x),(j,y) in combinations(enumerate(p),2))

def packets(p,t,m):
    def check(d,s):
        return all((x+s-y)%m==0 for x,y in zip(p,p[d:]))
    return {code for code,d,s in (("A+",t,t+1),("A-",t,-t-1),
                                 ("B+",t+1,-t),("B-",t+1,t)) if check(d,s)}

def shape(p,t,m):
    # Directly audit the old/new common-label gaps and their excess.
    r=2*t+1
    sk=sorted(range(t+1),key=lambda j:p[t+j])
    div={i:[] for i in sk}
    for h,i in enumerate(sk):
        j=sk[(h+1)%len(sk)]
        a,b=sorted((i,j))
        span=(p[t+j]-p[t+i])%m
        def inside(k): return 0<(p[k]-p[t+i])%m<span
        old=[k for k in range(t) if inside(k)]
        new=[k for k in range(t) if inside(r+k)]
        assert len(old)<=1 and len(new)<=1
        if not old: assert a==0
        if not new: assert b==t
        low=old[0] if old else None
        high=new[0] if new else None
        delta=span-(r-b+a if low is None else 2*t+2-a-b+2*low)
        eps=span-(r-b+a if high is None else 2*t+a+b-2*high)
        assert delta in (0,1) and eps in (0,1)
        if old and new:
            assert delta==eps and low+high==a+b-1
            if low not in (a,b-1):
                assert delta==1 and low in (a-1,b)
        div[i]=(a,b,low,high,delta,eps)
    assert sum(x[4] for x in div.values())==sum(x[5] for x in div.values())==1
    empty0,=[i for i,x in div.items() if x[2] is None]
    empty1,=[i for i,x in div.items() if x[3] is None]
    if empty0!=empty1:
        assert div[empty0][4:]==(0,1) and div[empty1][4:]==(1,0)
        return "distinct omissions"
    return "shared omission"

def examine(t):
    r=2*t+1
    N=(r*r+1)//2
    m=N+1
    full=(1<<m)-1
    compatible=[[sum(1<<y for y in range(m)
                     if d+min(abs(x-y),m-abs(x-y))>=r)
                 for x in range(m)] for d in range(1,r-1)]
    partial=Counter()
    starts=set()
    all_words=set()
    def visit(p,unused):
        if t>=2 and len(p)==3*t+1:
            assert breadth(p,m)>=r
            u=p[:r]
            pk,=packets(u,t,m)
            starts.add(u)
            category=shape(p,t,m)
            partial[category,pk[0]]+=1
        if not unused:
            assert breadth(p,m)>=r
            all_words.add(p)
            return
        allowed=unused
        for x,tab in zip(reversed(p),compatible):
            allowed&=tab[x]
            if not allowed: return
        while allowed:
            bit=allowed&-allowed
            allowed-=bit
            visit(p+(bit.bit_length()-1,),unused-bit)
    visit((0,),full-1)
    ok=set()
    for p in all_words:
        q=tuple(x-(x>p[-1]) for x in p[:-1])
        if breadth(q,N)>=r: ok.add(p)
    if t==1:
        assert (len(all_words),len(ok))==(10,6)
        print("r=3 control: 6 of 10 maximum-deletable")
        return
    expect=set()
    for s in (-1,1):
        q=tuple(s*r*i%N for i in range(N))
        assert breadth(q,N)==r
        expect.add(q+(N,))
        expect.add((0,)+tuple(x+1 for x in q[1:])+(1,))
    assert len(expect)==4 and all_words==ok==expect
    for p in all_words:
        code=[next(iter(packets(p[k:k+r],t,m))) for k in range(m-r+1)]
        assert set(z[0] for z in code)=={"A","B"}
        assert len(set(z[1] for z in code))==1
    print("r",r,"length",m,"normalized",len(all_words),"deletable",len(ok))
    print("  partial words",sum(partial.values()),"initial windows",len(starts))
    print("  by omissions and packet:",sorted(partial.items()))

for t in (1,2,3,4):
    examine(t)
