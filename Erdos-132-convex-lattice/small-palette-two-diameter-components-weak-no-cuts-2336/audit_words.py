from itertools import product, chain, combinations
from collections import Counter
def walk(w,k):
    ans=[(k,k+1)]
    for j,x in enumerate(w,k+2):
        p=list(ans[-1]); p[x]=j; ans.append(tuple(p))
    return ans

def size(w):
    return 1+bool(w)+sum(a!=b for a,b in zip(w,w[1:]))

def side(a,b): return tuple(sorted([a,b]))
def jump(P,Q):
    return {side(P[i],Q[i]) for i in (0,1)},{side(P[i],Q[1-i]) for i in (0,1)}

def cyclic(mask,order):
    r=[x for x in mask if x in order]
    k=r.index(order[0]); r=r[k:]+r[:k]
    assert sorted(r)==sorted(order)
    assert r==order or r[:1]+r[:0:-1]==order, (r,order)

def intern(B,w):
    out=set()
    for i in range(1,len(w)):
        if w[i]!=w[i-1]:
            out.add(side(B[i-1][w[i-1]],B[i+1][w[i]]))
    assert len(out)==max(0,size(w)-2)
    return out

cnt=Counter()
for nn in range(2,13):
    for k in range(2,nn+1):
        for word in product((0,1),repeat=nn):
            p,q=word[:k],word[k:]
            t,s=size(p),size(q)
            if t<s or t<3 or (t==3 and s==1):continue
            P=walk(p,0)
            Q=walk(q,k+2)
            U=nn+4-(t+s+2)
            I=intern(P,p)|intern(Q,q)
            O1,M1=jump(P[-1],Q[0])
            O2,M2=jump(Q[-1],P[0][::-1])
            order=list(dict.fromkeys([x[r] for r in range(2) for x in P+Q]))
            assert len(order)==nn+4
            D={side(*e) for e in P+Q}
            marks=I|M1|M2
            assert len(marks)==len(order)-U-1-(s>=2)
            assert len(O1|O2)==4 and not ((O1|O2)&(D|marks)) and not (D&marks)
            cnt["words"]+=1
            cnt["with_leaves"]+=bool(U)
            for A,B,C in [(P[-2],P[-1],Q[0]),(P[1],P[0],Q[-1][::-1])]:
                i=0 if A[0]!=B[0] else 1
                W,R,Z,N,S=B[i],B[1-i],A[i],C[i],C[1-i]
                cyclic(order,[W,N,R,S,Z])
                assert {side(W,R),side(R,Z),side(N,S)}<=D
                assert {side(W,S),side(N,R)}<=marks
                assert not ({side(W,Z),side(W,N),side(R,S)}&(marks|D))
                assert not ({side(Z,N),side(Z,S)}&D)
                cnt["2302"]+=1
            if s!=1 or U:continue
            A,C=P[-1]; X,Y=Q[0]; R,B=P[0]
            cyclic(order,[A,X,B,C,Y,R])
            for r in [(C,Y,R,A,X,B),(R,Y,C,B,X,A),(A,X,B,C,Y,R),(B,X,A,R,Y,C)]:
                cyclic(order,list(r))
                six=set(r)
                assert {e for e in D if set(e)<=six}=={side(r[i],r[i+3]) for i in range(3)}
                tri={side(r[0],r[1]),side(r[3],r[4]),side(r[1],r[2])}
                assert tri<=O1|O2
                assert {side(r[0],r[4]),side(r[1],r[3])}==(M1 if O1<=tri else M2)
                outside={v for e in D if set(e)&six for v in e if v not in six}
                assert len(outside)<=2 and 20-9-len(outside)>=6
                cnt["2291"]+=1
            if t<5:continue
            for H,A,B,C in [(P[-3],P[-2],P[-1],Q[0]),(P[2],P[1],P[0],Q[-1][::-1])]:
                i=0 if A[0]!=B[0] else 1
                W,R,Z,N,S,V=B[i],B[1-i],A[i],C[i],C[1-i],H[1-i]
                cyclic(order,[W,N,V,R,S,Z])
                six={W,R,Z,N,S,V}
                assert {e for e in D if set(e)<=six}=={side(W,R),side(R,Z),side(Z,V),side(N,S)}
                assert {e for e in marks if set(e)<=six}=={side(W,S),side(N,R),side(W,V)}
                cnt["2309"]+=1
print(sorted(cnt.items()))
