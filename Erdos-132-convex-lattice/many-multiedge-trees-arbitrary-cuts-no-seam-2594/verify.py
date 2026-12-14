"""Supplementary finite diagnostics for original slots and cut-gap accounting."""
from collections import Counter
from fractions import Fraction as F
from itertools import product

def strip(word,masks,stats):
    G,L=[0],[100]
    cuts=[(0,100)]
    for move in word:
        if move!='L': G.append(G[-1]+1)
        if move!='G': L.append(L[-1]+1)
        cuts.append((G[-1],L[-1]))
    arms=[(-1,100),(G[-1]+1,L[-1]),(0,99),(G[-1],L[-1]+1)]
    D=[(-1,99),(G[-1]+1,L[-1]+1)]
    c=len(G)+len(L)
    for mask in masks:
        high=set(D+cuts+[a for i,a in enumerate(arms) if mask>>i&1])
        rows={}
        cols={}
        for x,y in high:
            rows.setdefault(x,set()).add(y)
            cols.setdefault(y,set()).add(x)
        def out(S):
            assert len(S)==max(S)-min(S)+1
            return (min(S)-1,max(S)+1)
        row={x:out(S) for x,S in rows.items()}
        col={y:out(S) for y,S in cols.items()}
        ties={(x,y) for x in row for y in row[x] if y in col and x in col[y]}
        legs={(-1,L[-1]+1),(G[-1]+1,99)}
        cost=len(ties)
        if legs<=ties:
            assert c==2 and mask==15
            cost-=1  # full-jump scale rules out both
        assert cost<=c-1+4-mask.bit_count(),(word,mask,ties,c)
        stats['stair and arm masks']+=1
        stats['simultaneous steps']+=word.count('B')

def pair(x,y): return tuple(sorted((x,y)))
def active(words,stats):
    # Original diameter cells in two forward chains, alternating orientation
    # at the final wrap. No suppression of letters in the switch labels.
    x,y=0,100
    paths=[]
    hidden=set()
    for word in words:
        cells=[(x,y)]
        prev=''
        for sign in word:
            if sign==prev: hidden.add(x if sign=='x' else y)
            x+=sign=='x';y+=sign=='y'
            cells.append((x,y))
            prev=sign
        paths.append(cells)
        x+=1;y+=1
    A=[*range(x),*range(100,y)]
    D=set(sum(paths,[]))
    nxt={v:A[(j+1)%len(A)] for j,v in enumerate(A)}
    prv={v:A[j-1] for j,v in enumerate(A)}
    sw=set()
    leg=set()
    for j,cells in enumerate(paths):
        for (u,v),mid,(p,q) in zip(cells,cells[1:],cells[2:]):
            if (p,q)==(u+1,v+1):
                sw.add((u,q) if mid==(p,v) else (p,v))
        W,R=cells[-1]
        N,S=paths[j+1][0] if j+1<len(paths) else paths[0][0][::-1]
        assert (nxt[W],nxt[R])==(N,S)
        leg.update((pair(W,S),pair(N,R)))
    k=len(words)
    assert len(leg)==2*k
    assert len(sw)==len(A)-len(hidden)-3*k
    assert not (leg&sw or D&(leg|sw))
    mates={v:set() for v in A}
    for u,v in D:
        mates[u].add(v);mates[v].add(u)
    assert all(len(mates[v])==1 for v in hidden)
    assert all(pair(z,nxt[z]) not in D|leg|sw for z in A)
    # Every potential marked partner is an adjacent extension.
    for v in A:
        left={prv[z] for z in mates[v]}-mates[v]
        right={nxt[z] for z in mates[v]}-mates[v]
        assert len(left)==len(right)==1
        l=left.pop();r=right.pop()
        for a,b in ((prv[v],l),(nxt[v],r)):
            # An extension, when a legal slot, sees its aligned neighbor at D.
            if pair(v,b) in leg|sw:
                assert pair(a,b) in D,(words,v,a,b)
        for z in A:
            if pair(v,z) in leg|sw: assert z in (l,r)
    # Check the two-diameter flank gate and omitted-fallback structure.
    for v in A:
        for z in A:
            if v>=z or pair(v,z) in D: continue
            if ((nxt[v] in mates[z] or prv[v] in mates[z]) and
                (nxt[z] in mates[v] or prv[z] in mates[v])):
                assert pair(v,z) in leg|sw,(words,v,z)
                stats['two-diameter flank checks']+=1
    for z in hidden:
        unit_partners=[v for v in A if pair(z,v) in sw]
        if len(unit_partners)==2:
            assert all(t not in hidden for t in (nxt[z],prv[z]))
            stats['double fallback premises']+=1
    stats['diameter words']+=1
    stats['suppressed mates']+=len(hidden)

def local_budgets(stats):
    # Centers W,N,R,S numbered 0,1,2,3. Matched pairs differ by 2.
    # Population 2 denotes at least two singles, hence two extremes.
    for p0,p1 in product((0,2),(1,3)):
        piv={p0,p1}
        for pop in product(range(3),repeat=4):
            extras=sum(pop[u]==2 for u in range(4) if u not in piv)
            candidates=sum(min(pop[u],1 if u in piv else 2) for u in range(4))
            assert candidates<=4+extras
            for w in range(16):
                missing={u for u in range(4) if w>>u&1}
                arms=len(missing)
                targets={u^2 for u in missing if pop[u^2]}
                if arms<=1:
                    # No cross-component tie; at most one through each
                    # missing pivot with both center lists nonempty.
                    ties=sum(bool(pop[u] and pop[u^2]) for u in piv&missing)
                    cost=ties+len(targets)
                else: cost=candidates
                assert cost<=min(2*arms,4)+extras
                stats['occupied local masks']+=1
            for legs,junctions in product(range(3),repeat=2):
                deficit=4-legs-junctions
                upper=3-junctions  # two selected junctions protect both leaf directions
                if legs or junctions==2: tmax=0
                elif junctions==1: tmax=1
                else: tmax=sum(v>0 for v in pop)
                for targets in range(tmax+1):
                    cost=upper
                    if junctions==0 and not legs:
                        cost=min(cost,2*(candidates-targets))
                    if targets==0: assert cost<=1+(2-junctions)
                    assert targets+cost<=1+deficit+extras
                    stats['vacant local bounds']+=1

def accounting(stats):
    for k in range(3,8):
        for q in range(k):
            v=k-q
            for a in range(k+1):
                for f,b_leg,b_sw,u,i,ell,w in product(range(v),repeat=7):
                    if (not q and (ell or w)) or w>4*q: continue
                    b=b_leg+b_sw
                    r=v-f-b-u-i-ell-w
                    if r<=0: continue
                    assert v-f-b_leg>=r
                    # Subtract common t+s+c; leaf credits cancel.
                    active=b-(2*k-a)+3*u
                    strip=-q+w
                    other=3*i+v+f+b_leg
                    # Sum min(2*w_g,4)=2*q+w-sum abs(2-w_g).
                    other+=2*q+w
                    n=u+2*v-f+i
                    assert active+strip+other==n-2*r-(k-a)-b_sw-2*ell
                    stats['positive excess profiles']+=1

def scalar_checks():
    D=F(1155,1000); lam=F(577351,1000000)
    assert 3*D**2>4 and 3*lam**2>1
    assert 1-lam/3>F(89,100)**2
    assert (D+1)*(1-D*lam)>F(715,1000)
    assert F(68,100)-F(715,1000)/F(68,100)+F(285,1000)/F(8,10)<0
    assert 4*F(68,100)**2*F(8,10)**2>1
    assert 1-lam/3-F(1,4)>F(73,100)**2
    q=F(3)/(4*F(1866,1000)*F(1596,1000))
    assert (2-q)**2>3

def main():
    stats=Counter()
    for n in range(6):
        for word in product('GLB',repeat=n): strip(word,range(16),stats)
    words=['x','y','xx','yy','xy','yx','xyx','xyy','xxy','xyyx','xxxy']
    for k in (3,4):
        for sub in product(words if k==3 else words[:6],repeat=k):
            active(sub,stats)
    scalar_checks()
    local_budgets(stats)
    accounting(stats)
    for k,v in sorted(stats.items()): print(f'{k}: {v}')
    print('all incidence and algebra diagnostics passed')
if __name__=='__main__': main()
