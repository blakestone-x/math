"""Specialize the only two flexible nine-point patterns, exactly."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from multiprocessing import Pool
from time import monotonic
import sympy as sp
import fewdist as fd
import fifteen as ff
from check9 import check

@lru_cache(None)
def factors(d):
    if not d or len(d)==1 and d[0][0]==(0,):
        return frozenset()
    p=sp.Poly.from_dict(dict(d),sp.Symbol('s'),domain=sp.QQ)
    return frozenset(g.monic() for g,m in p.factor_list()[1] if g.count_roots())
def roots(f):
    d=f.numer
    return factors(tuple(sorted(d.items())))
def exceptions(P,vals):
    X=fd.place(P,vals)
    B=X.points
    S=tuple(X.distances())
    m=8-len(S)
    G=X.A*X.B-X.C*X.C
    exc=set(roots(G))
    for f in vals:
        # Values only have denominators s^2+3 or constants in the two families.
        assert not roots(ff.QS(f.denom))
    three=[]
    to_test=set()
    for T in combinations(range(9),3):
        a,b,c=[B[t] for t in T]
        det=(b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
        if det:
            three.append(T)
            exc.update(roots(det))
            z=S[0]*0
            to_test.add(fd._locate(X,T,z,z,z))
    for T in fd.anchor_triples(X,9-2*m):
        for d in product(S,repeat=3):
            pt=fd._locate(X,T,*d)
            mismatch=X.d2(pt,B[T[0]])-d[0]
            if mismatch:
                exc.update(roots(mismatch))
            else:
                to_test.add(pt)
    generic={}
    for y in to_test.difference(B):
        outside={X.d2(y,p) for p in B}.difference(S)
        if len(outside)<=m:
            generic[y]=frozenset(outside)
            continue
        keep=None
        for group in combinations(outside,m+1):
            # At a valid parameter at least two of the m+1 lengths must
            # coincide, or one must equal an old length.
            collide=set()
            for u,v in combinations(group,2):
                collide.update(roots(u-v))
            for u,v in product(group,S):
                collide.update(roots(u-v))
            keep=collide if keep is None else keep.intersection(collide)
            if not keep: break
        exc.update(keep)
    if len(generic)>=8:
        exc.update(palette_exceptions(X,S,m,generic))
    return len(generic),sorted(exc,key=str)

def palette_exceptions(X,S,b,generic):
    """Whenever a branch fails the radius budget, retain exceptional roots
    where a witnessing b+1 radii could cease to be distinct and outside S."""
    Y=sorted(generic,key=str)
    M=[generic[p] for p in Y]
    old=set(S)
    edges={(i,j):X.d2(Y[i],Y[j]) for i,j in combinations(range(len(Y)),2)}
    blocks=set()
    def walk(head,keep,mask):
        assert len(keep)<8, ('generic completion',keep)
        for j in range(head,len(Y)-(7-len(keep))):
            q=mask|M[j]|({edges[i,j] for i in keep}-old)
            if len(q)<=b:
                walk(j+1,keep+[j],q)
            else:
                blocks.add(frozenset(sorted(q,key=str)[:b+1]))
    walk(0,[],frozenset())
    print('generic branches',len(Y),'budget witnesses',len(blocks),flush=True)
    out=set()
    for block in blocks:
        for u,v in combinations(block,2):
            out.update(roots(u-v))
        for u,v in product(block,S):
            out.update(roots(u-v))
    return out

def verify(f):
    p,L=IN
    sol=ff.at_value(p,L,f)
    if sol is None or not sol.embeddings: return None
    k,g,ir,c,h,bad=check(sol)
    assert not bad, (f,bad)
    return len(sol.embeddings),ir,c,h

if __name__=='__main__':
    import sys,json
    if "--sieve" in sys.argv:
        from sieve9 import candidate_points
        fd.candidate_points=candidate_points
    t=monotonic()
    i=int(sys.argv[1])
    p=ff.load_L9()[i]
    L,_=ff.family(p,i)
    print('parametrized',i,flush=True)
    generic,ex=exceptions(p,L)
    print('exceptional factors',i,generic,len(ex),Counter(f.degree() for f in ex),round(monotonic()-t,2),flush=True)
    IN=p,L
    A=Counter(); n=0; e=0; ir=0
    with Pool(int(sys.argv[2]) if len(sys.argv)>2 else 6) as pool:
        for q,z in enumerate(pool.imap_unordered(verify,ex)):
            if z:
                n+=1; e+=z[0]; ir+=z[1]; A.update(z[3])
            if q%50==0: print("processed",q,n,e,round(monotonic()-t,2),flush=True)
    print('family summary',i,generic,len(ex),n,e,ir,A,round(monotonic()-t,2),flush=True)
