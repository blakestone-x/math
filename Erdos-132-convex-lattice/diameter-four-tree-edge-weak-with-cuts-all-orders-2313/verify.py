"""Finite diagnostic only. Run with python3 -IB; no third-party packages."""
from fractions import Fraction as F
from itertools import product, combinations

if not __debug__:
    raise RuntimeError("enable assertions")

def edge(a,b):
    assert a!=b
    return tuple(sorted((a,b)))

def row(r,word,loads):
    # Vary every interior cut step; insert singles in full, in angular order.
    X,Y=[8],[9]
    cuts=[(8,9)]
    for index,side in enumerate(word,10):
        (X if side else Y).append(index)
        cuts.append((X[-1],Y[-1]))
    c=len(X)+len(Y)
    xf,xe,yf,ye=X[0],X[-1],Y[0],Y[-1]
    H=[1,3,5,6]+X+[2,4,7]+Y
    H.insert(H.index(r+1),0)
    pred={w:H[j-1] for j,w in enumerate(H)}
    succ={v:w for w,v in pred.items()}
    A,B=len(H),len(H)+1
    n=B+1+sum(loads)
    S=[[]]
    j=B+1
    for k in loads:
        S.append(list(range(j,j+k)))
        j+=k
    assert j==n
    sup={a:v for v,row in enumerate(S) for a in row}
    D={edge(*x) for x in [(1,2),(2,3),(3,4),(4,5),(6,7),(0,r)]}
    units=cuts+[(6,yf),(2,ye),(7,xf),(1,xe),(4,6),(5,7)]
    units+={2:[(0,4),(2,5)],3:[(1,0),(0,5)],4:[(1,4),(2,0)]}[r]
    units+=[(A,5),(A,6),(B,4),(B,7)]+list(sup.items())
    high=D|{edge(*x) for x in units}
    assert len(high)==6+n+1
    hit=[set() for _ in range(n)]
    for x,y in high:
        hit[x].add(y);hit[y].add(x)
    blocks=[];flank=[]
    for x in range(n):
        start=[a for a in H if a in hit[x] and pred[a] not in hit[x]]
        assert len(start)==1
        b=start[:]
        while succ[b[-1]] in hit[x]:
            b.append(succ[b[-1]])
        assert set(b)==hit[x].intersection(H)
        blocks.append(b)
        out={pred[b[0]],succ[b[-1]]}
        if x>=8:
            if pred[b[0]]==0:out.add(pred[0])
            if succ[b[-1]]==0:out.add(succ[0])
        flank.append(out)
    assert blocks[:8]=={
       2:[[2,4],[xe,2],[ye,1,0,3,5],[2,4],[0,3,5,6],[2,4,7]],
       3:[[1,3,5],[xe,2,0],[ye,1,3],[2,0,4],[3,5,6],[0,4,7]],
       4:[[2,4],[xe,2,4],[ye,1,3,0],[2,4],[1,3,0,5,6],[4,7]]
    }[r]+[[4,7,yf],[5,6,xf]]
    lists=[]
    for v,b in enumerate(blocks[:8]):
        mids=[k for k,z in enumerate(b) if edge(v,z) in D]
        pre=b[:min(mids)]; post=b[max(mids)+1:]
        assert len(pre)<=1 and len(post)<=1
        for k,side in ((pre,pred[v]),(post,succ[v])):
            if k:
                assert edge(k[0],side) in D if k[0]<8 else (side>=8 and side in hit[k[0]])
        for corner in (A,B):
            if v in hit[corner]:
                if pred[v] in hit[corner]: pre.append(corner)
                else:
                    assert succ[v] in hit[corner]
                    post.insert(0,corner)
        L=pre+S[v]+post
        assert set(L)=={x for x in hit[v] if edge(v,x) not in D}
        lists.append(L)
    assert lists=={
       2:[[4],[xe]+S[1],[ye]+S[2]+[5],S[3],[0]+S[4]+[B,6],[2]+S[5]+[A,7]],
       3:[[1,5],[xe]+S[1]+[0],[ye]+S[2],S[3],S[4]+[B,6],[0]+S[5]+[A,7]],
       4:[[2],[xe]+S[1]+[4],[ye]+S[2]+[0],S[3],[1]+S[4]+[B,6],S[5]+[A,7]]
    }[r]+[[4,A]+S[6]+[yf],[5,B]+S[7]+[xf]]
    HH={edge(x,y) for x,y in combinations(H,2) if y in flank[x] and x in flank[y]}
    other={edge(x,y) for x in (A,B) for y in flank[x]}
    strip=HH&{edge(x,y) for x in [6]+X+[2] for y in [7]+Y+[1]}
    if c>2:
        assert len(strip)<=c-1
        ct=len([1 for x,y in strip if min(x,y)>=8])
        assert ct<=sum(i!=j for i,j in zip(word,word[1:]))
    else:assert strip=={(1,6),(2,7)}
    raw=(HH-strip)|other
    extras={2:[(0,xe),(1,4),(2,6),(2,B),(3,7)],
            3:[(0,6),(0,ye),(0,B),(1,4),(2,5),(2,B),(3,7)],
            4:[(0,7),(0,A),(2,5),(2,B),(4,ye)]}[r]
    assert raw=={edge(*p) for p in extras+[(4,xf),(5,yf),(xf,A),(yf,B),(3,xe),(3,A)]}
    fallback={2:[(0,xe),None,None,(2,B),(3,A)],
              3:[(3,xe),(0,ye),None,(0,B),(3,A)],
              4:[(3,xe),(4,ye),None,None,(0,A)]}[r]+[(xf,A),(yf,B)]
    free={2:{(1,4),(3,xe)},3:{(1,4),(2,5)},4:{(2,5),(3,A)}}[r]
    resid=free|{p for v,p in enumerate(fallback,1) if p and not S[v]}
    def excludes(x,y):
        for v,L in enumerate(lists):
            if x not in L:continue
            j=L.index(x)
            left=any(z not in hit[y] for z in L[:j])
            right=any(z not in hit[y] for z in L[j+1:])
            if (left or y==succ[v]) and (right or y==pred[v]):return True
        return False
    assert resid<=raw
    for x,y in raw-resid:
        assert excludes(x,y) or excludes(y,x)
    for v in range(1,8):
        expected={pred[v],succ[v]}
        if v in (r-1,r+1):expected.add(2*r-v)
        for z in S[v]:
            assert flank[z]==expected and not hit[z]&expected
    U,V,M={2:(1,3,4),3:(4,2,1),4:(5,3,2)}[r]
    assert {U,V}=={r-1,r+1}
    assert edge(M,V) in D and edge(M,0) in high-D and edge(M,U) in free
    return len(strip),len(raw)

N=0
for r in (2,3,4):
    count=largest=0
    for c in range(2,11):
        for word in product(range(2),repeat=c-2):
            # All empty, all occupied, each alone, and individual mixed occupancies.
            for loads in [[0]*7,[1]*7,[2]*7,[3]*7]+[
                   [int((j==v)^bool(t)) for j in range(7)]
                   for v in range(7) for t in range(2)]:
                a,b=row(r,word,loads)
                largest=max(largest,b)
                count+=1
    N+=count
    print("pivot",r,"table instances",count,"largest raw off-strip inventory",largest)
print("instances:",N)
# Local excess with one extra target. Extra ties possible with either extreme.
costs=0
for k in range(1,21):
    for left,right in product(range(k+1),repeat=2):
        for z in range(min(k,2)+1):
            for extra in combinations(range(1,k+1),z):
                value=int(left>0)+int(right>0)+z
                assert value<=k+2
                if value==k+2:
                    assert k<=2 and left in extra and right in extra
                costs+=1
print("local single-list cost masks:",costs)
# Terminal identities evaluated with exact rational sine and cosine at u/2.
for k in range(1,132):
    q=F(k,1000)
    C=(1-q*q)/(1+q*q); S=2*q/(1+q*q)
    c=C*C-S*S; s=2*C*S
    assert 0<s and 0<c and c*c+s*s==1
    assert (1+2*c)*S==s*C+c*S
    assert c*C-s*S-2*s*(s*C+c*S)==C*(1-4*s*s)
    assert (1+c)*S/(c*C)==s/c
print("terminal rational identity tests:",131)
