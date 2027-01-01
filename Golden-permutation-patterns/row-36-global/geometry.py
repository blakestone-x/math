"""Independent distance and collision checks for row 36 and extension gaps."""
from pathlib import Path
from itertools import combinations
import csv
import json
from math import comb

here=Path(__file__).resolve().parent
data=json.loads((here/"result.json").read_bytes())
w=data['word']
assert sorted(w)==list(range(1,37))
n=len(w)

def distance(u):
    return min(min(j-i,len(u)-(j-i))+abs(u[i]-u[j])
               for i,j in combinations(range(len(u)),2))

def gaps(u,d=7):
    return [(j,distance(u[:j]+[len(u)+1]+u[j:]))
            for j in range(len(u)) if distance(u[:j]+[len(u)+1]+u[j:])>=d]

def after(removed):
    u=[x for x in w if x not in removed]
    rank={x:j for j,x in enumerate(sorted(u),1)}
    return tuple(rank[x] for x in u)

def check():
    assert distance(w)==distance(data['parent'])==7
    assert gaps(data['parent'])==[(0,7),(12,7),(13,7),(14,7),(15,7),(22,7)]
    assert gaps(w)==[(j,7) for j in (0,1,22,23,24,31,32,35)]
    print('Gaps for 37',gaps(w))
    collisions={}
    sets=set()
    for i,j in combinations(range(n),2):
        a,b=sorted([w[i],w[j]])
        if j-i+b-a!=7:continue
        middle=set(w[i+1:j])|set(range(a+1,b))
        assert len(middle)==5
        left,right=middle|{a},middle|{b}
        pattern=after(left)
        assert pattern==after(right) and pattern not in collisions
        collisions[pattern]=[a,b]
        sets.update([tuple(sorted(left)),tuple(sorted(right))])
        print('Common deletions',sorted(middle),'then either',a,'or',b)
    assert len(sets)==6 and len(collisions)==3
    with (here/'profile.tsv').open(newline='') as stream:
        profile={int(d['size']):int(d['count']) for d in csv.DictReader(stream,delimiter='\t')}
    for k in range(1,6):assert profile[n-k]==comb(n,k)
    assert profile[30]+3==comb(n,6)
    print('PASS')

if __name__=='__main__':
    if not __debug__:raise SystemExit("Assertions required.")
    check()
