from functools import lru_cache

def radical_viable(K,F,roots,good,radicals,b,need):
    """Check whether the nine radial distances alone allow a radical completion.
    A real field value is keyed by (a,0,0); an outside value a+c sqrt(h) by
    (a,c^2 h,sign(c)). Uniqueness follows from sqrt(h) not in the base field:
    equality forces equal trace a and then identical signed square.
    """
    def outer_for_root(root):
        @lru_cache(None)
        def sign(x):
            if F is None: return (x>0)-(x<0)
            return F.sign(x,root)
        dists=K.distances()
        def outside(a,c,h):
            return (a,c*c*h,sign(c)) if c else (a,0,0)
        def offsets(f,e,h,sz):
            for p in K.points:
                w=(f[0]-p[0],f[1]-p[1])
                a=K.dot(w,w)+h*K.dot(e,e)
                c=sz*2*K.dot(e,w)
                if c or a not in dists: yield outside(a,c,h)
        V={}
        for f,e,h in radicals:
            if sign(h)<=0: continue
            for sz in (-1,1):
                k=tuple(outside(a,sz*c,h) for a,c in zip(f,e))
                V[k]=frozenset(offsets(f,e,h,sz))
        rational=[frozenset((a,0,0) for a in new) for new in good.values()]
        outer=list(V.values())
        allm=[*outer,*rational]
        # Each palette contains this point's mask. If all the remaining
        # compatible masks cannot fill eight positions, no completion exists.
        @lru_cache(None)
        def fill(start,n,palette):
            if n==0: return palette
            inds=[i for i in range(start,len(others))
                  if len(palette|others[i])<=b]
            if len(inds)<n: return None
            for i in inds[:len(inds)-n+1]:
                out=fill(i+1,n-1,palette|others[i])
                if out is not None: return out
            return None
        for i,m in enumerate(outer):
            others=[n for j,n in enumerate(allm) if i!=j and len(n|m)<=b]
            if len(others)<need-1: continue
            fill.cache_clear()
            witness=fill(0,need-1,m)
            if witness is not None: return (root,witness,len(outer))
        return None
    return next((w for j in (roots if F is not None else [0])
                 if (w:=outer_for_root(j)) is not None),None)

def radical_exact(K,F,roots,good,radicals,b,need):
    """Exact mixed-field search, counted over each admissible real embedding."""
    from collections import Counter
    from itertools import combinations
    from fourteen import sqrt_in_field

    old=K.distances()
    counts=Counter()
    bad=[]
    def constant(x): return x,frozenset()
    O={constant(x) for x in old}
    @lru_cache(None)
    def sq(x): return sqrt_in_field(x,F)

    for root in (roots if F is not None else [0]):
        @lru_cache(None)
        def sign(x):
            return F.sign(x,root) if F is not None else (x>0)-(x<0)
        def term(c,h): return (c*c*h,sign(c))
        def exact(a,*cs):
            return a,frozenset(term(c,h) for c,h in cs if c and h)
        def co(x,a,h):
            return (x,term(a,h)) if a and h else (x,(0,0))
        V={}
        for f,e,h in radicals:
            if sign(h)<=0: continue
            for sz in (-1,1):
                ee=(sz*e[0],sz*e[1])
                mask=set()
                for p in K.points:
                    w=(f[0]-p[0],f[1]-p[1])
                    z=exact(K.dot(w,w)+h*K.dot(ee,ee),(2*K.dot(ee,w),h))
                    if z not in O: mask.add(z)
                key=tuple(co(a,c,h) for a,c in zip(f,ee))
                V[key]=(f,ee,h,frozenset(mask))
        n=len(V)
        data=[*V.values(),*((f,(0,0),0,frozenset(constant(x) for x in m))
                            for f,m in good.items())]
        masks=[x[3] for x in data]

        @lru_cache(None)
        def dist(i,j):
            f,e,h,_=data[i]; q,v,g,_=data[j]
            w=(f[0]-q[0],f[1]-q[1]); v=(-v[0],-v[1])
            a=K.dot(w,w)+h*K.dot(e,e)+g*K.dot(v,v)
            B,C,D=2*K.dot(w,e),2*K.dot(w,v),2*K.dot(e,v)
            if h and g:
                u=sq(g/h)
                if u is not None:
                    if sign(u)<0: u=-u
                    return exact(a+D*u*h,(B+C*u,h))
            return exact(a,(B,h),(C,g),(D,h*g))

        def walk(first,keep,palette,inds):
            if len(keep)==need:
                pts=[*K.points,*[data[j][0] for j in keep]]
                C=Counter(constant(K.d2(p,q)) for p,q in combinations(K.points,2))
                for j in keep:
                    f,e,h,_=data[j]
                    for p in K.points:
                        w=(f[0]-p[0],f[1]-p[1])
                        C[exact(K.dot(w,w)+h*K.dot(e,e),(2*K.dot(w,e),h))]+=1
                C.update(dist(j,k) for j,k in combinations(keep,2))
                assert sum(C.values())==136 and len(C)<=8
                rare=sum(v<=17 for v in C.values())
                counts[len(C),rare]+=1
                if rare==1: bad.append((root,keep,list(C.values())))
                return
            inds=[i for i in inds if len(palette|masks[i])<=b]
            for pos,i in enumerate(inds[:max(0,len(inds)-(need-len(keep)-1))]):
                total=palette|masks[i]|({dist(j,i) for j in keep}-O)
                if len(total)<=b:
                    walk(i+1,keep+[i],total,inds[pos+1:])
        for i in range(n):
            walk(i+1,[i],masks[i],list(range(i+1,len(data))))
    return counts,bad
