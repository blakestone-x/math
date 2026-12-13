"""Independent order-nineteen no-cut cyclic replay. No privileged first block."""
from itertools import product
from collections import Counter, defaultdict
from math import comb


def true_orders(n, left):
    # For t edges a retained block costs (t+1) active vertices,
    # plus one required selection iff t>=2. Reserve one more globally.
    if not n:
        yield (), left
        return
    for t in range(1, left-2*(n-1)):
        cost = t+1+(t>1)
        if cost <= left:
            for rest, rem in true_orders(n-1, left-cost):
                yield (t,)+rest, rem


def independent_states(h):
    # Complete cyclic selection and missing-leg vectors, ordered by
    # total surplus. No author prefix pruning or maximum rotation.
    by_sum=defaultdict(list)
    for x in product((0,1,2), repeat=h):
        by_sum[sum(x)].append(x)
    for J in range(2,min(17-2*h,2*h)+1):
        for B in range(J-1):
            for j,b in product(by_sum[J],by_sum[B]):
                f1={i for i in range(h) if j[i]==1 and b[i]==0}
                f2={i for i in range(h) if j[i]==2 and b[i]==0}
                a2={i for i in range(h) if j[i]==2 and b[i]==1}
                # Blocks forced to be K2 by an incident F2.
                fixed=f2|{(i+1)%h for i in f2}
                bad=set()
                need_three=set()
                last=[]
                for k in range(h):
                    l=(k-1)%h
                    if b[l]==b[k]==0 and (j[l]*j[k] or h>=5 and j[l]+j[k]):
                        bad.add(k)
                    for x,y in ((l,k),(k,l)):
                        if x in f2 and b[y]<2 or x in a2 and not b[y]:
                            bad.add(k)
                        if j[x]==2 and b[x]!=2 and j[y]:
                            need_three.add(k)
                    if h>=5 and b[k] and j[k] and {l,(k+1)%h}<=f1:
                        last.append({k,(k+1)%h})
                if fixed.isdisjoint(bad):
                    yield J, J-B, f1, fixed, bad, need_three, last


def check(h):
    masks=defaultdict(list)
    for J,net,*info in independent_states(h):
        masks[J,net].append(info)
    reduced=set()
    counts=Counter()
    for t, rem in true_orders(h,18):
        if max(t)<3:
            continue
        edges={i for i,c in enumerate(t) if c==1}
        beta=h-len(edges)
        pivots=sum(v-1 for v in t)
        for u in range(rem//2+1):
            counts['raw']+=1
            # All extra leaves distributed along the actual fans;
            # each nontrivial multiedge block has two starting letters.
            counts['expanded']+=comb(pivots+u-1,u)*(2**beta)
            T=tuple(min(v,4) for v in t)
            if T[0]==max(T):
                reduced.add((T,u))
            capacity=19-u-sum(v+1 for v in t)
            for (J,net), choices in masks.items():
                if J>capacity or net<beta+1+u:
                    continue
                for f1,fixed,bad,need_three,last in choices:
                    if not fixed<=edges or not edges.isdisjoint(bad):
                        continue
                    if u<3 and not edges.isdisjoint(need_three):
                        continue
                    # Distinct first/last switches except at graph diameter 3.
                    # Count the forced distinct pivot-or-turn resources.
                    owed={(s, min(end,t[s]-3)) for s in range(h) if t[s]>=3
                          for end,jump in enumerate(((s-1)%h,s)) if jump in f1}
                    if net<beta+1+len(owed):
                        continue
                    counts['terminal_survivors']+=1
                    if not any(pair<=edges for pair in last):
                        counts['open']+=1
                        print('unresolved',t,u,J,net)
    assert counts['open']==0
    print(h, len(reduced), counts['raw'], counts['expanded'],
          counts['terminal_survivors'], counts['open'])
    return reduced


print('h compressed original-order/u restored-step-words pre-LAST open')
reduced=set()
for h in range(3,9):
    reduced.update(check(h))
print('compressed',len(reduced))
summary=Counter()
for T,u in reduced:
    k='short' if max(T)==3 else 'long' if not set(T)&{2,3} else 'mixed'
    paired=any(x==1 and T[i-1]==1 for i,x in enumerate(T))
    summary[k, paired, bool(u)]+=1
print('type consecutive-edges insertions count')
for k,c in sorted(summary.items()):
    print(*k,c)
