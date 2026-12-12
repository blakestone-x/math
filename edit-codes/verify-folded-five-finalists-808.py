from itertools import combinations

def word(v):
    return ''.join(str((v >> i) & 3) for i in range(10,-1,-2))

def ed(x,y):
    prev=list(range(len(y)+1))
    for i,a in enumerate(x,1):
        row=[i]
        for j,b in enumerate(y,1):
            row.append(min(row[-1]+1,prev[j]+1,prev[j-1]+(a!=b)))
        prev=row
    return prev[-1]

CANDIDATES = '''pair: 1 687 1395 2645 4093 ; 1514 3590 ; 1232 2984 ; d 9 7
pair: 1 1018 1378 2729 3925 ; 1471 2823 ; 1168 3836 ; d 9 7
pair: 1 1352 2729 3056 3925 ; 1562 3326 ; 935 1343 ; d 7 9
pair: 1 1356 2645 3744 4093 ; 1823 2219 ; 758 1322 ; d 7 9
pair: 25 1364 2728 3061 3840 ; 586 3582 ; 127 1955 ; d 9 7
pair: 85 1390 2729 3082 4093 ; 1408 2292 ; 515 1951 ; d 7 9
pair: 85 1403 2063 2729 4093 ; 1472 3236 ; 770 1754 ; d 7 9'''
for line in CANDIDATES.splitlines():
    head,first,second,want = line[5:].split(';')
    halves = list(map(word,map(int,head.split())))
    fixed=[a+a[::-1] for a in halves]
    a,b=map(word,map(int,first.split()))
    c,d=map(word,map(int,second.split()))
    o=a+b[::-1]; p=c+d[::-1]
    allw=fixed+[o,o[::-1],p,p[::-1]]
    assert all(sum(a!=b for a,b in zip(x,y))==10 for x,y in combinations(allw,2))
    assert (ed(o,p),ed(o,p[::-1])) == tuple(map(int,want.split()[1:]))
    assert sorted([ed(o,p),ed(o,p[::-1])])==[7,9]
print('Seven Hamming finalists: cross-edit distances {7,9} in every case.')
