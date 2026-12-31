#!/usr/bin/env python3
"""Exact finite checks of feedback-edge endpoint enumeration and local monoid DP."""
from itertools import combinations,product
from random import Random

def mincount_add(dst,key,val):
    num,cost,ways=val
    if not num:return
    old=dst.get(key)
    if old is None:dst[key]=val;return
    nn,cc,ww=old
    if cost<cc:dst[key]=(nn+num,cost,ways)
    elif cost==cc:dst[key]=(nn+num,cc,ww+ways)
    else:dst[key]=(nn+num,cc,ww)

def mul(a,b):return a[0]*b[0],a[1]+b[1],a[2]*b[2]
def forest(n,E):
    adj=[[] for _ in range(n)]
    for a,b in E:adj[a].append(b);adj[b].append(a)
    roots=[];parent=[None]*n;ch=[[] for _ in range(n)];used=set();order=[]
    for r in range(n):
        if r in used:continue
        roots.append(r);used.add(r);stack=[r]
        while stack:
            v=stack.pop();order.append(v)
            for u in adj[v]:
                if u in used:continue
                used.add(u);parent[u]=v;ch[v].append(u);stack.append(u)
    tree={tuple(sorted((v,u))) for v in range(n) for u in ch[v]}
    D=E-tree
    return roots,parent,ch,order,D

def solve(n,E,k,ident,op,contrib,rule,Bident,Bop):
    roots,parent,ch,order,D=forest(n,E)
    U=sorted({u for e in D for u in e})
    total={}
    for colors in product(range(k),repeat=len(U)):
        a=dict(zip(U,colors));extra=[ident]*n
        for v,u in D:
            extra[v]=op(extra[v],contrib(v,u,a[v],a[u]))
            extra[u]=op(extra[u],contrib(u,v,a[u],a[v]))
        tables={}
        for v in reversed(order):
            for c in range(k):
                if v in a and a[v]!=c:continue
                for d in (range(k) if parent[v] is not None else [-1]):
                    x=extra[v]
                    if d!=-1:x=op(x,contrib(v,parent[v],c,d))
                    mid={(x,Bident):(1,0,1)}
                    for u in ch[v]:
                        nxt={}
                        for (s,j),val in mid.items():
                            for e in range(k):
                                for h,w in tables.get((u,e,c),{}).items():
                                    key=(op(s,contrib(v,u,c,e)),Bop(j,h))
                                    mincount_add(nxt,key,mul(val,w))
                        mid=nxt
                    tab={}
                    for (s,j),(num,cost,ways) in mid.items():
                        ok,f,delta=rule(v,c,s)
                        if ok:mincount_add(tab,Bop(j,f),(num,cost+delta,ways))
                    tables[v,c,d]=tab
        glob={Bident:(1,0,1)}
        for r in roots:
            nxt={}
            for j,val in glob.items():
                for c in range(k):
                    for h,w in tables.get((r,c,-1),{}).items():
                        mincount_add(nxt,Bop(j,h),mul(val,w))
            glob=nxt
        for j,w in glob.items():mincount_add(total,j,w)
    return total

def brute(n,E,k,ident,op,contrib,rule,Bident,Bop):
    adj=[[] for _ in range(n)]
    for v,u in E:adj[v].append(u);adj[u].append(v)
    out={}
    for a in product(range(k),repeat=n):
        j=Bident;cost=0;valid=True
        for v in range(n):
            s=ident
            for u in adj[v]:s=op(s,contrib(v,u,a[v],a[u]))
            ok,f,b=rule(v,a[v],s)
            if not ok:valid=False;break
            cost+=b;j=Bop(j,f)
        if valid:mincount_add(out,j,(1,cost,1))
    return out

def main():
    rng=Random(31122026)
    bcases=mcases=bsum=msum=0
    for trial in range(280):
        n=rng.randrange(0,8);k=rng.randrange(1,5)
        E={e for e in combinations(range(n),2) if rng.randrange(4)==0}
        # Keep the finite verifier fast, while retaining cyclic graphs.
        if len(forest(n,E)[-1])>3:continue
        allowed=[{c for c in range(k) if rng.randrange(5)>0} for _ in range(n)]
        w=[[rng.randrange(-8,9) for c in range(k)] for v in range(n)]
        full=(1<<k)-1
        def rule(v,c,S):
            return c in allowed[v] and not (S>>c&1), (1<<c) if S==full^(1<<c) else 0,w[v][c]
        args=(n,E,k,0,int.__or__,lambda v,u,c,d:1<<d,rule,0,int.__or__)
        z=solve(*args);assert z==brute(*args),(n,E,k,z,brute(*args))
        bcases+=1;bsum+=sum(v[0] for v in z.values())
    for trial in range(240):
        n=rng.randrange(0,7);k=rng.randrange(1,5)
        E={e for e in combinations(range(n),2) if rng.randrange(3)==0}
        if len(forest(n,E)[-1])>3:continue
        M=5;B=4
        # Edge-specific contribution to a local modular sum, own-color dependent.
        zmap={(v,u,c,d):rng.randrange(M) for e in E for v,u in [e,e[::-1]] for c in range(k) for d in range(k)}
        rules={(v,c,s):(rng.randrange(4)>0,rng.randrange(B),rng.randrange(-12,13)) for v in range(n) for c in range(k) for s in range(M)}
        args=(n,E,k,0,lambda a,b:(a+b)%M,lambda v,u,c,d:zmap[v,u,c,d],lambda v,c,s:rules[v,c,s],0,lambda a,b:(a+b)%B)
        z=solve(*args);assert z==brute(*args),(n,E,k,z,brute(*args))
        mcases+=1;msum+=sum(v[0] for v in z.values())
    print(f"list b-coloring exact union/count/min/ties instances={bcases}; feasible named assignments={bsum}; PASS")
    print(f"general local/global finite monoid instances={mcases}; feasible named assignments={msum}; PASS")
def check_precolor_reduction():
    # Construct every actual vertex/edge/leaf color; derive effective internal lists
    # from the precolored leaves. Enumerate variable assignments and, for each
    # occurrence, independently test each possible color with its actual neighbors.
    from math import prod
    rng=Random(61124)
    cases=branches=radix=0
    for trial in range(230):
        n=rng.randrange(1,5);m=rng.randrange(1,6);k=2*n+m+1;z=k-1
        clauses=[[ (rng.randrange(n),rng.randrange(2)) for _ in range(rng.randrange(1,4))] for _ in range(m)]
        copies=1 if trial<100 else n+1
        edges=[];fixed={};allowed={};occ=[];names=[]
        def vertex(L,par=None):
            v=len(names);names.append(v);allowed[v]=set(L)
            if par is not None:edges.append((par,v))
            for c in range(k):
                if c not in L:
                    u=len(names);names.append(u);fixed[u]=c;edges.append((v,u))
            return v
        h=vertex({z})
        for c in range(2*n):vertex({c},h)
        roots=[vertex({2*i,2*i+1},h) for i in range(n)]
        for j,C in enumerate(clauses):
            cj=2*n+j
            for i,sgn in C:
                good=2*i+sgn
                for rep in range(copies):
                    w=vertex({cj,good},roots[i]);occ.append((w,i,cj,good,j))
        adj=[[] for _ in names]
        for a,b in edges:adj[a].append(b);adj[b].append(a)
        assert len(edges)==len(names)-1
        assert all(len(adj[v])==1 for v in fixed)
        depth={h:0};stack=[h]
        while stack:
            v=stack.pop()
            for u in adj[v]:
                if u not in depth:depth[u]=depth[v]+1;stack.append(u)
        assert len(depth)==len(names) and max(depth.values())<=3
        assert all(set(range(k))-{fixed[u] for u in adj[v] if u in fixed}==L for v,L in allowed.items())
        count=0;sat=0
        for assignment in product(range(2),repeat=n):
            a={i:2*i+assignment[i] for i in range(n)}
            satisfied=all(any(assignment[i]==sgn for i,sgn in C) for C in clauses)
            sat+=satisfied
            # Independent private occurrence choices are combined by exact OR of
            # b-witness clause colors, computed directly from actual leaf colors.
            tab={0:1}
            for w,i,cj,good,j in occ:
                options=[]
                for c in allowed[w]-{a[i]}:
                    neighbor={fixed[u] for u in adj[w] if u in fixed}|{a[i]}
                    b=(c==cj and neighbor==set(range(k))-{c})
                    options.append((1<<j) if b else 0)
                nxt={}
                for mask,v in tab.items():
                    for b in options:nxt[mask|b]=nxt.get(mask|b,0)+v
                tab=nxt
                branches+=1
            got=tab.get((1<<m)-1,0)
            false=sum(assignment[i]!=sgn for C in clauses for i,sgn in C)
            assert got==(2**(copies*false) if satisfied else 0)
            count+=got
        cases+=1
        if copies==n+1:
            base=1<<copies;digits=0
            while count:digits+=count%base;count//=base
            assert digits==sat;radix+=1
    print(f"precolored-leaves tree reductions={cases}; occurrence local checks={branches}; exact one-query radix checks={radix}; PASS")
if __name__=='__main__':
    main()
    check_precolor_reduction()


def check_diameter_five():
    # Exhaust the actual center colors; local witness capability is evaluated
    # from the actual leaf masks rather than presumed by the reduction.
    rng=__import__('random').Random(417)
    cases=0; cyc=0; local=0
    for trial in range(160):
        n=rng.randrange(1,4);m=rng.randrange(1,5)
        clauses=[[(rng.randrange(n),rng.randrange(2)) for _ in range(3)] for _ in range(m)]
        clauses*=2
        C=[[] for _ in range(n)];sign={};cl=[]
        for clause in clauses:
            row=[]
            for i,s in clause:
                j=len(sign);sign[j]=s;C[i].append(j);row.append(j)
            cl.append(row)
        k=len(sign)+2;a=k-2;b=k-1
        # Local capability check using every possible extra-leaf color.
        for colors in C:
            if not colors:continue
            for ix,c in enumerate(colors):
                d=colors[(ix+1)%len(colors)]
                desired={x for x,s in ((c,0),(d,1)) if sign[x]==s}
                extra=({c,d} if len(desired)==2 else ({(d if c in desired else c),a} if desired else set()))
                outside=set(range(k))-{c,d}
                for x in (c,d):
                    opts=extra-{x} if extra else {None}
                    seen=any(outside|{a}|({y} if y is not None else set())==set(range(k))-{x} for y in opts)
                    assert seen==(x in desired);local+=1
            # All bijective assignments on small cycles: exactly two.
            if len(colors)<=12:
                opts=[tuple((colors[j],colors[(j+1)%len(colors)])) for j in range(len(colors))]
                assert sum(len(set(vals))==len(colors) for vals in product(*opts))==2;cyc+=1
        got=False;want=False
        for bits in product(range(2),repeat=n):
            left=set()
            for i,colors in enumerate(C):
                for j,c in enumerate(colors):
                    x=colors[(j+bits[i])%len(colors)]
                    if sign[x]==bits[i]:left.add(x)
            feasible=True
            for x,y,z in cl:
                feasible &= any({x,y,z}<=left|{u,v} for u in (x,y) for v in (y,z))
            got|=feasible
            want|=all(any(bits[i]==s for i,s in clause) for clause in clauses)
        assert got==want;cases+=1
    print(f"diameter-five SAT reductions={cases}; cycle bijections={cyc}; actual leaf-mask capability checks={local}; PASS")

def check_radius_two():
    rng=__import__('random').Random(421)
    cases=0
    # Compare the two nested matching formulas against brute colorings.
    for trial in range(260):
        k=rng.randrange(2,5);b=rng.randrange(1,4)
        counts=[rng.randrange(0,3) for _ in range(b)]
        n=1+b+sum(counts);edges=[];branch=[];ix=1+b
        for v,l in enumerate(counts,1):
            U=list(range(ix,ix+l));ix+=l
            edges.extend([(0,v)]+[(v,u) for u in U]);branch.append((v,U))
        lists=[tuple(c for c in range(k) if rng.random()<.65) for _ in range(n)]
        if any(not L for L in lists):continue
        price=[[rng.randrange(-4,5) for _ in range(k)] for _ in range(n)]
        adj=[set() for _ in range(n)]
        for u,v in edges:adj[u].add(v);adj[v].add(u)
        costs=[]
        for col in product(*lists):
            if any(col[u]==col[v] for u,v in edges):continue
            witnesses={col[v] for v in range(n) if {col[u] for u in adj[v]}==set(range(k))-{col[v]}}
            if len(witnesses)==k:costs.append(sum(price[v][col[v]] for v in range(n)))
        truth=min(costs,default=None)
        if k<3:continue
        ans=[]
        for a in lists[0]:
            tabs=[];base=[]
            for v,U in branch:
                w={}
                for c in lists[v]:
                    if c==a:continue
                    L=[tuple(d for d in lists[u] if d!=c) for u in U]
                    if any(not x for x in L):continue
                    mins=[min(price[u][d] for d in A) for u,A in zip(U,L)]
                    B=price[v][c]+sum(mins);missing=sorted(set(range(k))-{a,c})
                    from itertools import permutations
                    options=[]
                    for inds in permutations(range(len(U)),len(missing)):
                        if all(d in L[j] for j,d in zip(inds,missing)):
                            options.append(B+sum(price[U[j]][d]-mins[j] for j,d in zip(inds,missing)))
                    w[c]=(B,min(options,default=None))
                if not w:break
                base.append(min(v[0] for v in w.values()));tabs.append(w)
            if len(tabs)!=b:continue
            from itertools import permutations
            for inds in permutations(range(b),k-1):
                vals=[tabs[j].get(c,(None,None))[1] for j,c in zip(inds,sorted(set(range(k))-{a}))]
                if any(v is None for v in vals):continue
                ans.append(price[0][a]+sum(base)+sum(v-base[j] for j,v in zip(inds,vals)))
        assert min(ans,default=None)==truth;cases+=1
    print(f"radius-two nested matching vs brute signed list costs={cases}; PASS")
def check_counting_boundary():
    from itertools import combinations, permutations
    rng=__import__('random').Random(452);case=0
    for n in range(2,7):
        for _ in range(30):
            L=[{c for c in range(n) if rng.random()<.6} for _ in range(n)]
            if any(not a for a in L):continue
            perm=sum(all(c in A for c,A in zip(P,L)) for P in permutations(range(n)))
            # Direct independent branch leaf color assignments, each chosen c.
            import math
            w=[]
            for A in L:
                pairs={}
                for c in A:
                    free=set(range(n+1))-{c}
                    outside=set(range(n+1))-A
                    # All free leaves use full palette except own c.
                    pairs[c]=sum(outside|set(a)==set(range(n+1))-{c} for a in product(free,repeat=len(A)-1))
                w.append(pairs)
            count=sum(math.prod(wi.get(c,0) for wi,c in zip(w,P)) for P in permutations(range(n)))
            assert count==perm*math.prod(math.factorial(len(A)-1) for A in L);case+=1
    # All labeled cubic graphs on 4 and 6 vertices.
    cub=0
    for n in [4,6]:
        E=list(combinations(range(n),2));m=3*n//2;t=n+2;B=2**t
        for J in combinations(E,m):
            if any(sum(v in e for e in J)!=3 for v in range(n)):continue
            # Direct inclusion-exclusion of coverage for all subsets, without independence assumption.
            M=0;hist=[0]*(n+1)
            for mask in range(1<<n):
                I={v for v in range(n) if mask>>v&1};choices=math.prod((2-len(I&set(e)))**t for e in J)
                M+=(-1)**len(I)*choices
                if all(not set(e)<=I for e in J):hist[len(I)]+=1
            D=[];x=M
            for i in range(m+1):
                d=(x+B//2)%B-B//2;D.append(d);x=(x-d)//B
            assert x==0 and all(D[m-3*i]==(-1)**i*hist[i] for i in range(n//2+1));cub+=1
    print(f"diameter-four permanent factorial checks={case}; cubic signed-radix graphs={cub}; PASS")
if __name__=='__main__':
    check_diameter_five()
    check_radius_two()
    check_counting_boundary()
