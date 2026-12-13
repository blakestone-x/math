"""Independent small checks for 2280; Python 3, standard library."""
from itertools import combinations as C
from collections import Counter,deque
A='01234567'
D={'04','14','15','25','26','37'}
pair=lambda x,y: ''.join(sorted((x,y)))
# Recover all possible marks against the fixed disjoint diameter matching.
M=set()
for x,y in C(A,2):
    if x+y in D:continue
    for a,b in ['04','15','26','37']:
        if {a,b}&{x,y}:continue
        u,v,w,z=sorted((x,y,a,b))
        if x+y in (u+w,v+z) or {u+w,v+z}<=D:continue
        break
    else:M.add(x+y)
assert M==set('03 05 16 24 27 36 47'.split())
N={v:{u for u in A if pair(u,v) in D} for v in A}
gaps=[pair(v,A[j-1]) for j,v in enumerate(A)]
pivot={a+b:N[a]&N[b] for a,b in gaps}
# Generate all readings on triples of disjoint actual diameter pairs.
rules={}
for edges in C(sorted(D),3):
    group=set(''.join(edges))
    if len(group)!=6:continue
    for v in group:
        for sign in [-1,1]:
            l=[A[(int(v)+d*sign)%8] for d in range(8)]
            b,p,k,f,q,o=z=''.join(x for x in l if x in group)
            assert {pair(b,f),pair(p,q),pair(k,o)}==set(edges)
            req={pair(b,p),pair(f,q),pair(p,k)}
            banned={pair(b,q),pair(p,f)}&M
            if req<=set(gaps) and banned:
                rules[z]=(req,banned)
readings='012456 456012 210654 654210 432075 076432 234670 670234'.split()
assert all(z in rules for z in readings)
def bipartite_after_drop(M,omit):
    col={}
    for v in A:
        if v==omit or v in col:continue
        col[v]=0;pending=deque([v])
        while pending:
            x=pending.popleft()
            for y in A:
                if y==omit or pair(x,y) not in D|M:continue
                if y not in col:col[y]=1-col[x];pending.append(y)
                if col[y]==col[x]:return False
    return True
count=admissible_drop=0;eq=Counter()
for mask in range(256):
    J={v for j,v in enumerate(gaps) if mask>>j & 1}
    blocked=set().union(*(rules[z][1] for z in readings if rules[z][0]<=J))
    assert len(J)-len(blocked)<=4
    count+=2**(7-len(blocked))
    if len(J)-len(blocked)<4:continue
    # At 4, no extra missing mark is affordable.
    s=sum(bool(pivot[z]) for z in J)
    eq[s,len(J)-s]+=1
    forced=set().union(*(pivot[z] for z in J))
    for v in set(A)-forced:
        admissible_drop+=1
        assert not bipartite_after_drop(M-blocked,v)
print('active marks',sorted(M))
print('eight requested readings derived, masks admitted',count)
print('extremal counts',sorted(eq.items()))
print('unforced possible omissions tested',admissible_drop,'bipartite deletions 0')
# Maximum cardinality of disjoint position pairs, with spans at least seven.
def match(x):
    if not x:return 0
    a,*rest=x
    return max([match(rest)]+[1+match([v for v in rest if v!=b])
                               for b in rest if b-a>=7])
for n in range(1,11):
    assert match(list(range(n)))==max(0,n-7)
print('long-pair matching capacities, n=1..10',[match(list(range(n))) for n in range(1,11)])
assert count==20458 and sum(eq.values())==66
