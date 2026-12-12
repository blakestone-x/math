from itertools import combinations
def triangle(a,b,c):
    (x,y),(s,t),(z,w)=a,b,c
    if (s-x)*(w-y)==(z-x)*(t-y): return False
    ds=((x-s)**2+(y-t)**2,(x-z)**2+(y-w)**2,(s-z)**2+(t-w)**2)
    return len(set(ds))<3
def bad(n):
    '''bad[j][m]: forbidden prior masks if appending m at column j.'''
    v=[(j,y) for j in range(n) for y in range(3)]
    out=[[set() for _ in range(8)] for j in range(n)]
    for i,j,k in combinations(range(3*n),3):
        if not triangle(v[i],v[j],v[k]): continue
        s=k//3; b=(1<<i)|(1<<j)|(1<<k); m=b>>(3*s); p=b%(8**s)
        for M in range(8):
            if M&m==m:out[s][M].add(p)
    return out
def local():
    B=bad(4)[3]; D={0:0}; V=[D]; trans={}
    for n in range(1,13):
        E={}
        for s,d in D.items():
            if s not in trans:
                trans[s]=[(s//8+64*m,m.bit_count()) for m in range(8) if not any(s&u==u for u in B[m])]
            for t,w in trans[s]:E[t]=max(E.get(t,-10**9),d+w)
        D=E;V.append(D)
    assert V[12]=={s:v+4 for s,v in V[8].items()}
    assert all(max(V[n].values())<=n+2 for n in range(1,13))
    assert max(V[3].values())==4
    for n in (5,7,9,11):
        assert {s//64 for s,v in V[n].items() if v==n+2}=={3,6}
    print('Window 4: 106 reachable suffixes:',len(V[12]),'; V[12]=V[8]+4. Odd optimal endpoints must be 3 or 6.')
def words(n,full, B):
    # Normalize first endpoint to 3 (vertical reflection); other endpoint unrestricted.
    def rec(i,bits,e):
        if i==n: yield tuple((bits>>(3*j))%8 for j in range(n));return
        last=full and i==n-1
        for m in ([3] if i==0 else [3,6] if last else [0,1,2,3,4,6]):
            q=e+m.bit_count()-1
            if last:
                if q!=2: continue
            elif not 0<=q<=2 or (i+1)%2==1 and q>1 or (i+1)%2==0 and q<1: continue
            if any(bits&u==u for u in B[i][m]): continue
            yield from rec(i+1,bits+m*8**i,q)
    return rec(0,0,0)
def main():
    local();B=bad(19)
    for n in range(5,20,2):assert not list(words(n,True,B))
    print('Minimal odd counterexamples of widths 5,7,...,19:',[0]*8)
    pref=list(words(19,False,B))
    L=min(next((i for i in range(1,19) if w[i]!=4),19) for w in pref)
    assert len(pref)==12 and L==14
    print('Length-19 oriented prefixes satisfying necessary conditions:',len(pref),'; earliest possible departure index:',L)
    for n in range(5,51):
        N=n-1
        v=[(0,0),(0,1)]+([(N,0),(N,1)] if n%2==0 else [])+[(i,2) for i in range(1,n-(n%2==0))]
        assert len(v)==n+(2 if n%2==0 else 1)
        assert not any(triangle(*t) for t in combinations(v,3))
    print('Explicit lower constructions geometrically rechecked at n=5..50.')
if __name__=='__main__':main()
