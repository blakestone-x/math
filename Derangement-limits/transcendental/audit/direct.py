"""Independent check by horizontal and vertical words, no cut or mask tests."""
from itertools import combinations, product, permutations
from collections import Counter
from pathlib import Path
from math import asin, pi
import sys

source = Path(sys.argv[1]) if len(sys.argv)>1 else Path(".")

def distribute(n, k, first, second):
    for at in combinations(range(n), k):
        occ = set(at)
        for letters in product((first,second), repeat=n-k):
            p = iter(letters)
            yield ''.join('C' if i in occ else next(p) for i in range(n))

def generate(n):
    for c in range(n+1):
        for m in range(c,n+1):
            h = tuple(distribute(m,c,'L','R'))
            v = tuple(distribute(n-m+c,c,'B','T'))
            for a in h:
                l = a.count('L')
                r = a.count('R')
                values = {key:tuple(-1-i for i,x in enumerate(a) if x==key) for key in 'LRC'}
                for d in v:
                    b = d.count('B')
                    t = d.count('T')
                    mid = {key:iter([m+b+1+i for i in values[key]]) for key in 'LRC'}
                    mid['B'] = iter(range(1,b+1))
                    mid['T'] = iter(range(n-t+1,n+1))
                    p = tuple(mid['L'])+tuple(next(mid[k]) for k in d)+tuple(mid['R'])
                    B = a.endswith('C') and d.replace('T','').endswith('C')
                    T = a.startswith('C') and d.replace('B','').startswith('C')
                    yield p,(l,r,b,t),not(B or T)

def run(n, expected):
    seen={}
    count=events=0
    for p,g,E in generate(n):
        count+=1;events+=E
        if p not in seen or seen[p][0]<g:
            seen[p]=(g,E)
    assert count==(4**(n+1)-1)//3
    stat = Counter(sum(i==x for i,x in enumerate(p,1)) for p in seen)
    assert [n,len(seen)]+[stat[i] for i in range(n+1)]==expected
    signed_err=sum(1 if not e else 0 for g,e in seen.values())
    if n==6:
        excluded={''.join(map(str,p)) for p in permutations(range(1,7)) if p not in seen}
        assert excluded==set((source / 'basis.txt').read_text().splitlines())
    assert signed_err==0
    print(n, count,len(seen),stat[0],events,signed_err)

if __name__=='__main__':
    print('n grids distinct derangements E canonical_and_not_E')
    for i,row in enumerate((source / 'avoidance.txt').read_text().splitlines()[2:13]):
        run(i,list(map(int,row.split())))
    print('limit',243/400+3*asin(1/3)/(200*pi))
