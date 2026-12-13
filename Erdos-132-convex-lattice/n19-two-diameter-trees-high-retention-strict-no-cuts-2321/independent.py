# Independent paths: endpoint-rail interleavings; cyclic presentations, not permutations.
from itertools import product,combinations
from collections import Counter
def edge(x,y):return tuple(sorted((x,y)))
def chords(V):return [edge(x,y) for x,y in zip(V,V[1:])]
def canon(D):return min(tuple(sorted(edge((sx*i+k)%9,(sx*j+k)%9) for i,j in D)) for k in range(9) for sx in (+1,-1))
def profiles(L):
    seen=set();profiles=[]
    # Both first rails may be chosen freely by changing start/crossing parity.
    for s,t in product(range(2),repeat=2):
        A=list(range(L)); B=list(range(L,9)); w=A[s::2]+B[t::2]+A[1-s::2]+B[1-t::2]
        A=[w.index(i) for i in A];B=[w.index(i) for i in B]
        D=set(chords(A)+chords(B))
        rep=canon(D)
        if rep in seen:continue
        seen.add(rep)
        # Define mark feasibility via the strict-diagonal alternative.
        def blocked(i,j):
            for x,y in D:
                if len({i,j,x,y})<4 or (i<x<j)!=(i<y<j):continue
                u,v,r,z=sorted([i,j,x,y])
                if (u,r) not in D or (v,z) not in D:return True
            return False
        marks={v for v in combinations(range(9),2) if v not in D and not blocked(*v)}
        gap=[edge(i,(i+1)%9) for i in range(9)]
        assert not set(gap)&(D|marks)
        F={}
        for sext in combinations(range(9),6):
            for shift,sign in product(range(6),(1,-1)):
                b,y,k,f,z,o=[sext[(shift+sign*t)%6] for t in range(6)]
                if {edge(b,f),edge(y,z),edge(k,o)}<=D:
                    need={edge(b,y),edge(y,k),edge(f,z)}
                    if need<=set(gap):
                        mask=sum(1<<gap.index(x) for x in need)
                        F[mask]=F.get(mask,set())|({edge(b,z),edge(y,f)}&marks)
        slots={}
        for mask in range(512):
            usable=set(marks)
            for bits,lost in F.items():
                if mask&bits==bits:usable-=lost
            piv={(p,t) for p,T in enumerate((A,B)) for t in range(1,len(T)-1) if mask>>gap.index(edge(T[t-1],T[t+1]))&1}
            rows=slots.setdefault(mask.bit_count(),[])
            rows.append((len(usable),piv,{gap[i] for i in range(9) if mask>>i&1}))
        profiles.append((A,B,slots))
    return profiles
def census():
    forms={L:profiles(L) for L in (5,6,7)}
    print('rail orbits',[(L,len(T)) for L,T in forms.items()])
    assert [len(T) for T in forms.values()]==[2,2,1]
    totals=Counter(); end=Counter(); nine=[]
    for a in range(9,20):
      for R in range(9,a+1):
        for L in range((R+1)//2,R-1):
          T=R-L;u=a-R
          for b in range(1,20-a):
           i=19-a-b
           for j in range(min(R,b)+1):
            if R-1-(T!=2)+b+j<20: continue
            assert i<=4
            opts=[(0,0,0)] if i==4 else product(range(min(b,a)+1),range(b),range(1+u+(T==3)))
            for q,minedges,eps in opts:
                k=b-minedges; need=j-(b-q)
                if i!=4 and (need>R-4 or eps+q+minedges+3*i+(i==3)<20): continue
                totals['raw']+=1
                if k==1 and (q==a or min(R,1+j)+q>a+sum(max(pos,b-1-pos)>=7 for pos in range(b))):
                    totals['path']+=1;continue
                key=L,T,u,i,b,j,b-q,q,k,eps
                cand={(z,r) for z,x in enumerate((L,T)) for r in range(1,x-1)}
                if T==3 and eps and not u and need>=2:cand.remove((1,1))
                if a==9:
                    for A,B,tab in forms[L]:
                        for rem,safe,S in tab[j]:
                            totals['masks']+=1
                            if rem+j+b<20:continue
                            totals['marks']+=1
                            assert i!=4
                            if len(cand&safe)<need:continue
                            if L==7:
                                # Central pair of measured sites regardless of reflection.
                                assert all(edge(A[t-1],A[t+1]) in S for t in (1,3,5))
                                assert rem==8==20-b-j
                                nine.append(S)
                            else: assert L==5 and need==5
                            end[key]+=1
                else:
                    for m in range(max(0,need),min(j,q,len(cand))+1):
                      for P in combinations(cand,m):
                        assert k==2 and b<=8 and (b==j or (u==0 and b==q))
                        assert '111' in ''.join(str(int((0,t) in P)) for t in range(1,L-1))
                        end[key]+=1
    print('budgets',sorted(totals.items()))
    print('survivors',sorted(end.items()))
    print('P7+edge masks count',len(nine))
census()

# Independent local P7 + edge geometry test; reflect x<->y.
from math import isqrt
from itertools import combinations
from collections import Counter
S=1<<44
def p(x): return (x*S,x*S)
def half(x): return x[0]//2,-((-x[1])//2)
def minus(x,y): return x[0]-y[1],x[1]-y[0]
def add(x,y): return x[0]+y[0],x[1]+y[1]
def times(x,y):
    f=[s*t for s in x for t in y]
    return min(f)//S, -(-max(f)//S)
def div(x,y):
    assert y[0]>0
    return min(s*S//t for s in x for t in y), -min(-s*S//t for s in x for t in y)
def root(x):
    assert x[1]>=0
    return isqrt(max(0,x[0])*S),1+isqrt(x[1]*S)
def diff(P,Q): return tuple(map(minus,P,Q))
def plus(P,Q): return tuple(map(add,P,Q))
def scaled(P,f): return times(P[0],f),times(P[1],f)
def square(x): return max(0,times(x,x)[0]),times(x,x)[1]
def norm(P): return add(*map(square,P))
def conj(P): return P[0],(-P[1][1],-P[1][0])
def mul(P,Q):
    x,y=P; z,w=Q
    return minus(times(x,z),times(y,w)),add(times(x,w),times(y,z))
def rot(t):
    return minus(p(1),half(square(t))),times(t,root(minus(p(1),square(half(t)))))
V=[(i,j) for i,j in combinations(range(11),2) if 11*i+j not in
      {11*a+b for a,b in [(0,4),(0,5),(1,5),(1,6),(2,6),(2,7),(3,8),
                            (0,3),(0,6),(1,4),(1,7),(2,5),(2,8),(3,7),(4,8),
                            (5,9),(6,9),(4,10),(5,10)]}]
assert len(V)==36
lo=S>>16
def block(h,g):
    HH=rot(h); GG=rot(g)
    # Unit path in reflected frame H_6=(cos(a/2), sin(a/2)).
    # Cross-check second level via the independent three-step identity.
    R=add(p(3),times(p(2),minus(mul(HH,GG)[0],add(HH[0],GG[0]))))
    if R[1]<3*S//4 or R[0]>S: return 'radius'
    R=max(R[0],3*S//4),min(R[1],S)
    A=root(minus(p(1),square(half(h)))),half(h)
    T=mul(A,GG); B=diff(A,T); C=plus(B,mul(HH,T))
    Q=diff(C,conj(B)); L=norm(Q)
    if L[1]<lo or L[0]>R[1]:return '07'
    L=max(L[0],lo),min(L[1],R[1])
    # Right intersection in reflected frame
    dx,dy=Q
    Z=plus(tuple(map(half,plus(C,conj(B)))),scaled((dy,minus(p(0),dx)),root(minus(div(R,L),half(half(p(1)))))))
    if not square(Z[1])[0]<=S//4<=square(Z[1])[1]:return '38'
    H=[conj(B),(p(0),p(0)),B,Z,conj(C),conj(A),A,C,conj(Z)]
    for x,y,o in ((5,6,1),(4,5,0)):
        mid=tuple(map(half,plus(H[x],H[y])))
        H.append(plus(mid,scaled(diff(H[o],mid),div(root(minus(R,square(half(h)))),A[0]))))
    D=[norm(diff(H[i],H[j])) for i,j in V]
    if any(r<lo or l>R[1] for l,r in D): return 'low'
    depth=[]
    for l,r in sorted(D):
        z=1+max((n for t,n in depth if t<l),default=0)
        if z>=8:return 'order'
        depth.append((r,z))
def chart():
    count=Counter()
    def visit(h,g,d):
        r=block(h,g)
        if r:
            count[r]+=1;count['maxdepth']=max(count['maxdepth'],d);return
        assert d<42,(h,g)
        if g[1]-g[0]>=h[1]-h[0]:
            b=(g[0]+g[1])//2
            visit(h,(g[0],b),d+1);visit(h,(b,g[1]),d+1)
        else:
            b=(h[0]+h[1])//2
            visit((h[0],b),g,d+1);visit((b,h[1]),g,d+1)
    visit((S//256,S),(S//256,S),0)
    print('rotated 44-bit binary chart',sorted(count.items()))
chart()
