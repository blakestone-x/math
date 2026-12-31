from itertools import product,combinations
from collections import Counter
from fractions import Fraction as F

# All balanced loop-free labeled four-edge directed graphs on up to four
# vertices are the categories used in the fourth-moment proof.
types=Counter()
for n in range(2,5):
    edges=[(i,j) for i in range(n) for j in range(n) if i!=j]
    for E in product(edges,repeat=4):
        out=Counter(i for i,j in E); inc=Counter(j for i,j in E)
        if out!=inc or len(out)!=n:continue
        if n==4:
            assert set(out.values())=={1}
            if all((j,i)in E for i,j in E):
                pairs=[((0,1),(2,3)),((0,2),(1,3)),((0,3),(1,2))]
                good=[p for p in pairs if all(E[i]==E[j][::-1]for i,j in p)]
                assert len(good)==1
                types['4vertices_two_pairs']+=1
            else:
                # Unique directed cycle of length four.
                f=dict(E);v={0};j=f[0]
                while j not in v:v.add(j);j=f[j]
                assert j==0 and len(v)==4
                types['4vertices_4cycle']+=1
        if n==3:
            assert sorted(out.values())==[1,1,2]
            c=max(out,key=out.get)
            assert all((c,j)in E and (j,c)in E for j in range(n)if j!=c)
            types['3vertices_shared']+=1
        if n==2:
            assert out[0]==out[1]==2
            types['2vertices']+=1

# In a fixed parity sector of n>=3, product of two distinct length-two
# Majorana strings has length 2 or 4: neither identity nor parity.
trace_checks=0
for n in range(3,17):
    masks=[(1<<i)|(1<<j)for i,j in combinations(range(2*n),2)]
    for i,a in enumerate(masks):
        for b in masks[i+1:]:
            z=a^b
            assert z.bit_count()in (2,4) and z not in (0,(1<<(2*n))-1)
            trace_checks+=1

# Exact weighted combinatorics for distinct reciprocal-pair exclusion,
# shared-vertex and two-vertex cases.
weight_checks=0
for m in range(1,12):
    ps=[F(i,m*(m+1)//2)for i in range(1,m+1)]
    assert sum(ps)==1
    s2=sum(p*p for p in ps)
    pair=sum(ps[i]*ps[j]for i in range(m)for j in range(m)if i!=j)
    four=sum(ps[i]*ps[j]*ps[k]*ps[l]for i,j,k,l in product(range(m),repeat=4)if len({i,j,k,l})==4)
    three=sum(ps[i]**2*ps[j]*ps[k]for i,j,k in product(range(m),repeat=3)if len({i,j,k})==3)
    two=sum(ps[i]**2*ps[j]**2 for i,j in product(range(m),repeat=2)if i!=j)
    assert pair==1-s2 and four<=pair**2 and three<=s2 and two<=s2**2
    weight_checks+=1
print('PASS balanced directed graph cases:',dict(sorted(types.items())))
print(f'PASS: {trace_checks} Majorana parity trace exclusions; {weight_checks} exact weighted phase combinatorics profiles.')
