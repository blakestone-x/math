from itertools import combinations

def pair(i,j):
    return tuple(sorted((i%8,j%8)))
def code(E):
    return ''.join(f'{a}{b}' for a,b in sorted(E))
def orbit(E):
    return {code({pair(r+s*i,r+s*j) for i,j in E})for r in range(8) for s in (1,-1)}

M={pair(i,i+3)for i in range(8)}
d={pair(i,i+4)for i in range(4)}
for i,j in combinations(range(8),2):
    if pair(i,j)in M|d:continue
    # Choose a disjoint, noncrossing diameter with a non-D diagonal.
    def blocked(e):
        if i in e or j in e:return False
        a,b,c,f=sorted((i,j)+e)
        diag={pair(a,c),pair(b,f)}
        return e not in diag and not diag<=d
    assert any(blocked(e)for e in d)
charts=['030514162527','030514162536','030514162547','030514162736','03051416252747','0305141625273647']
for n in (6,7,8):
    c=[0]*len(charts)
    for E in combinations(sorted(M),n):
        cert=[i for i,x in enumerate(charts)if x in orbit(E)]
        assert len(cert)==1
        c[cert[0]]+=1
    print(n,c)
