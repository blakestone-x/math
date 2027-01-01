from itertools import combinations_with_replacement
from collections import defaultdict, deque
from fractions import Fraction
import math

def cfg(positions):
    q=defaultdict(int)
    for x in positions:q[x]+=1
    return tuple(sorted(q.items()))

def canonical(c):
    lo=min(i for i,j in c)
    return tuple((i-lo,j) for i,j in c)

def right(c):
    return tuple((i,j) for i,j in c if i not in (0,1)),sum(j for i,j in c if i in (0,1))

def shift(c,k):
    return tuple((i+k,j) for i,j in c)

def gaps(c):
    z=[i for i,j in c for _ in range(j)]
    return tuple(z[k+1]-z[k] for k in range(len(z)-1))

def left_from_gaps(g):
    z=[0]
    for a in g:z.append(z[-1]+a)
    return cfg(z)

def edges_configs(s,R):
    return [cfg(v) for v in combinations_with_replacement(range(-R,R+2),s) if any(i in (0,1) for i in v)]

def check(s,R):
    E=edges_configs(s,R)
    endpoints=[(('L',canonical(c)),('R',right(c))) for c in E]
    V=sorted(set(v for pair in endpoints for v in pair),key=repr)
    idv={v:i for i,v in enumerate(V)}
    # A spanning forest and oriented fundamental circulations. Each non-tree edge
    # contributes +1 along its left->right orientation, and the reverse path.
    forest=defaultdict(list)
    par=list(range(len(V)))
    def find(a):
        while par[a]!=a:
            par[a]=par[par[a]];a=par[a]
        return a
    cycles=[]
    for k,(l,r) in enumerate(endpoints):
        li,ri=idv[l],idv[r]
        if find(li)!=find(ri):
            par[find(li)]=find(ri)
            forest[l].append((r,k,+1));forest[r].append((l,k,-1))
        else:
            todo=deque([r]);prev={r:None}
            while todo and l not in prev:
                u=todo.popleft()
                for v,i,sign in forest[u]:
                    if v not in prev:prev[v]=(u,i,sign);todo.append(v)
            assert l in prev
            flow={k:1};u=l
            while prev[u] is not None:
                v,i,sign=prev[u];flow[i]=sign;u=v
            assert u==r
            cycles.append(flow)
    components=len({find(i) for i in range(len(V))})
    assert len(cycles)==len(E)-len(V)+components
    # For each independent fundamental cycle, verify exact pair and translation sums,
    # then discrete antiderivative recovers its local polynomial coboundary.
    for flow in cycles:
        q=defaultdict(int);o=defaultdict(dict)
        for e,a in flow.items():
            c=E[e];q[right(c)]+=a
            canon=canonical(c);anchor=c[0][0]
            o[canon][anchor]=a
        assert all(v==0 for v in q.values())
        recovered={}
        for canon,coeff in o.items():
            assert sum(coeff.values())==0
            chi=0;previous=0
            for k in range(min(coeff),max(coeff)+2):
                chi+=coeff.get(k,0)
                h=chi-previous;previous=chi
                if h:recovered[shift(canon,k)]=h
            assert chi==0
        assert recovered=={E[e]:a for e,a in flow.items()}
    # Check Lipschitz gap comparison for all pair splits sharing a right vertex.
    groups=defaultdict(list)
    for c in E:groups[right(c)].append(c)
    pairchecks=0
    for v in groups.values():
        for c in v:
            g=gaps(c)
            for d in v:
                h=gaps(d)
                assert sum(abs(a-b) for a,b in zip(g,h))<=2*(s-1)
                pairchecks+=1
    return len(E),len(V),components,len(cycles),pairchecks

# Test both directions of quotient-gap geometry with explicit particle transfers.
# Moving the suffix right/left is a sequence of legal one-particle transfers.
def gap_step_test(s,R):
    from itertools import product
    nchecks=0
    def move(count,x,y):
        assert abs(x-y)==1 and count[x]>0
        count[x]-=1
        if count[x]==0:del count[x]
        count[y]=count.get(y,0)+1
    for g in product(range(R+1),repeat=s-1):
        z=[0]
        for a in g:z.append(z[-1]+a)
        for i in range(s-1):
            for d in (1,-1):
                if g[i]+d<0:continue
                a=g[:i]+(g[i]+d,)+g[i+1:]
                old=dict(cfg(z))
                suffix=z[i+1:]
                if d==1:suffix=list(reversed(suffix))
                for x in suffix:move(old,x,x+d)
                assert canonical(tuple(sorted(old.items())))==left_from_gaps(a)
                nchecks+=1
    return nchecks

rows=[]
for s in range(1,7):
    for R in range(0,4):
        rows.append((s,R,*check(s,R)))
print('s R edges vertices components cycle_basis gap_pairs')
for row in rows:print(*row)
total=[sum(r[i] for r in rows) for i in range(2,7)]
print('TOTAL',*total)
ng=sum(gap_step_test(s,4) for s in range(1,7))
print('EXPLICIT gap-step checks',ng)
print('PASS')
