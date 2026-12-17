from itertools import product
from functools import lru_cache

def check(dims):
    G=list(product(*(range(v) for v in dims))); n=len(G); N=1<<n; full=N-1; D=range(n)
    plus=[[G.index(tuple((x+y)%m for m,x,y in zip(dims,g,h))) for h in G] for g in G]
    minus=[u.index(0) for u in plus]
    xs=[[i for i in D if S>>i&1] for S in range(N)]
    size=[len(t) for t in xs]
    neg=[sum(1<<minus[i] for i in a) for a in xs]
    tr=[[sum(1<<plus[g][i] for i in a) for g in D] for a in xs]
    period=[sum(1<<g for g in D if tr[S][g]==S) for S in range(N)]
    can=[S for S in range(1,N) if S==min(tr[S])]
    @lru_cache(maxsize=65000)
    def rr(A,B):
        r=[0]*n
        for i in xs[A]:
            for j in xs[B]:r[plus[i][j]]+=1
        return tuple(r)
    def cuts(U,V,X,M,h):
        return all((U>>u&1 and size[tr[V][u] & (full^X)]<=M) or (U>>u&1==0 and size[tr[V][u] & (full^X)]>=M+h) for u in D)
    def good(U,V,X,H):
        h=size[H]
        if U==0 or V==0 or period[U]!=H or period[V]!=H:return None
        e=size[U]+size[V]-size[X]-h
        if e<0 or e%(2*h):return None
        M=e//2
        r=rr(U,V)
        if sum(r[z] for z in xs[full^X])!=M*(M+h):return None
        if any((r[z]<M+h if X>>z&1 else r[z]>M) for z in D):return None
        return M if cuts(U,V,X,M,h) and cuts(V,U,X,M,h) else None
    @lru_cache(None)
    def poss(A,H):
        return [U for U in range(1,N) if period[U]==H and size[U^A]<=size[H]]
    def testpair(A,B,t,X,tangent):
        H=period[X];h=size[H]
        if h==1:return not tangent and good(A,B,X,H) in [t-1,t]
        for U in poss(A,H):
            for V in poss(B,H):
                l=size[A&~U]+size[B&~V]
                p=size[U&~A]+size[V&~B]
                if l+p>h or (l+p==h and not tangent):continue
                M=good(U,V,X,H)
                if M is None:continue
                u=t-M
                if not l<=u<=h-p:continue
                T=sum(rr(A,B)[z] for z in xs[full^X])
                assert T-(M+l)*(M+h-p)==(u-l)*(h-p-u)
                return True
        return False
    pairs=zero=tang=trios=edits=uniques=0
    for A,B in product(can,repeat=2):
        a,b=size[A],size[B]
        pairs+=1
        r=rr(A,B)
        X=full
        for t in range(1,min(a,b)+1):
            Y=sum(1<<z for z in D if r[z]>=t)
            if t>1 and sum(min(t-1,j) for j in r)==(t-1)*(a+b-t+1):
                zero+=1
                tangent=(X==Y and size[X]==a+b-2*t+2)
                tang+=tangent
                assert testpair(A,B,t-1,X,tangent) or testpair(A,B,t-1,Y,tangent)
            X=Y
            m=t-1
            if period[X]!=1 or good(A,B,X,1)!=m:continue
            C=neg[full^X]
            trios+=1
            for U,V,W in [(A,B,C),(B,A,C),(C,A,B)]:
                for eps in [-1,1]:
                    target=m+(eps==1)
                    contact=[i for i in D if (U>>i&1)==(eps==-1) and rr(V,W)[minus[i]]==target]
                    for i in contact:
                        edits+=1
                        UU=U^(1<<i)
                        assert target in rr(UU,W) and target in rr(UU,V)
                        if len(contact)==1:
                            uniques+=1
                            assert period[UU]!=1
    print(dims,pairs,zero,tang,trios,edits,uniques,flush=True)
    return pairs,zero,tang,trios,edits,uniques
groups=[(i,) for i in range(2,13)]+[(2,2),(2,4),(2,2,2),(3,3),(2,6)]
print('TOTAL',[sum(c) for c in zip(*(check(g) for g in groups))])
