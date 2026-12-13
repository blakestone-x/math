"""Finite diagnostics for the two-occupied-gap-pairs theorem."""
from itertools import combinations, product


def pair(a,b):
    assert a!=b
    return tuple(sorted((a,b)))


def staircase(word, x, y, a, b, m, n):
    cells=[(0,0)]
    for step in word:
        i,j=cells[-1]
        cells.append((i+(step!=1),j+(step!=0)))
    X=[x+str(i) for i in range(cells[-1][0]+1)]
    Y=[y+str(j) for j in range(cells[-1][1]+1)]
    marks=[pair(X[0],m),pair(X[-1],n),pair(Y[0],a),pair(Y[-1],b)]
    cuts={pair(X[i],Y[j]) for i,j in cells}
    base=set()
    if not word:
        base.update([pair(a,n),pair(b,m)])
    else:
        if word[0]!=2:
            base.add(pair(m,X[1]) if word[0]==0 else pair(a,Y[1]))
        if word[-1]!=2:
            base.add(pair(n,X[-2]) if word[-1]==0 else pair(b,Y[-2]))
        for (i,j),(k,l) in zip(cells,cells[1:]):
            if k>i and l>j:
                base.update([pair(X[k],Y[j]),pair(X[i],Y[l])])
        for (i,j),(k,l),(u,v) in zip(cells,cells[1:],cells[2:]):
            if u-i==v-j==1:
                base.add(pair(X[i+u-k],Y[j+v-l]))
    c=len(X)+len(Y)
    g=1+word.count(2)
    assert len(cuts)==c-g
    assert len(base)<=c-1+(not word)-(g>1)
    return X,Y,cuts,marks,base


def mutual(marks, polygon):
    limits={}
    for j,pin in enumerate(polygon):
        line=polygon[j+1:]+polygon[:j]
        used=[h for h,z in enumerate(line) if pair(pin,z) in marks]
        lo,hi=min(used),max(used)
        assert used==list(range(lo,hi+1))
        assert 0<lo and hi<len(line)-1
        limits[pin]={line[lo-1],line[hi+1]}
    return {pair(a,b) for a in polygon for b in limits[a] if a in limits[b]}


def check(words):
    X,Y,h,l,st1=staircase(words[0],'x','y','P','S','U','T')
    Z,W,m,r,st2=staircase(words[1],'z','w','S','Q','T','R')
    H=['P']+X+['S']+Z+['Q','U']+Y+['T']+W+['R']
    A=set('PSQUTR')
    D={pair(*uv) for uv in ('PU','QR','ST')}
    cuts=h|m
    arms=l+r
    legs=[pair('P','Q'),pair('U','R')]
    marks=D|cuts|set(arms+legs)
    groups=[l[:1]+l[2:3],l[1:2]+l[3:],r[:1]+r[2:3],r[1:2]+r[3:]]
    extras={
       pair(X[-1],W[0]):[l[1],r[2]],
       pair(Y[-1],Z[0]):[l[3],r[0]],
       pair('P',Z[-1]):[legs[0],r[1]],
       pair('R',Y[0]):[legs[1],l[2]],
       pair('Q',X[0]):[legs[0],l[0]],
       pair('U',W[-1]):[legs[1],r[3]],
    }
    assert len(extras)==6
    assert mutual(marks,H)==st1|st2|set(extras)
    c=len(H)-6
    g=c-len(cuts)
    rows={
       'P':(X[0],'J',Y[0],'R'),
       'U':(Y[0],'V',X[0],'Q'),
       'Q':(Z[-1],'V',W[-1],'U'),
       'R':(W[-1],'J',Z[-1],'P'),
       'S':(Z[0],Y[-1],W[0],X[-1]),
       'T':(W[0],X[-1],Z[0],Y[-1])
    }
    joined=marks|{pair(a,j) for a,j in zip('PRQU','JJVV')}
    for a,(n,u,v,z) in rows.items():
        assert {n,z}=={H[H.index(a)-1],H[(H.index(a)+1)%len(H)]}
        assert pair(n,v) in joined and pair(z,u) in joined
        assert pair(a,u) in joined and pair(a,v) in joined
    masks=nc=0
    for k in range(5-g):
        for R in combinations(arms+legs,k):
            removed=set(R)
            active=marks-removed
            seen=mutual(active,H)
            assert seen<=st1|st2|set(extras)|removed
            for e in set(extras)&seen:
                assert removed.isdisjoint(extras[e])
            eta=int(any(set(a)<=removed for a in groups))
            base=len(seen&(st1|st2))
            sig=0
            for word,st,links in zip(words,[st1,st2],[l,r]):
                if not word and len(seen&st)==2:
                    assert removed.isdisjoint(links)
                    sig+=1
            assert base<=c-2+sig-eta
            if g==2 and k<=1:
                for j,a in enumerate(H):
                    if a in A: continue
                    line=H[j+1:]+H[:j]
                    partners=[z for z in line if pair(a,z) in cuts]
                    for near,contact in ((line[-1],partners[0]),(line[0],partners[-1])):
                        if pair(near,contact) not in active:
                            assert pair(near,contact) in removed and near in A
                            mate=next(z for z in A-{near} if pair(z,near) in D)
                            assert pair(a,mate) in active
                            assert abs(line.index(mate)-line.index(contact))==1
            for J in [set(),{'J'},{'V'},{'J','V'}]:
                if g+1+k>3+len(J):continue
                augmented=active|{pair(a,j) for a,j in zip('PRQU','JJVV') if j in J}
                witnessless=[a for a in A if not any(pair(a,z) in augmented for z in set(H)-A|J)]
                if witnessless:
                    assert len(witnessless)==1 and g+1+k==3+len(J)
                    a=witnessless[0]
                    if a in 'ST': assert len(J)==2 and k==2
                    elif a in 'PR': assert J=={'V'} and k==1
                    else:assert J=={'J'} and k==1
                def test(ts,ws):
                    assert len(set(ts))==3
                    assert not ({pair(x,y) for x,y in combinations(ts,2)}&augmented)
                    assert all(pair(t,w) in augmented-D for t,w in zip(ts,ws))
                    assert all(w==t or pair(t,w) not in D for t in ts for w in ws)
                if J=={'V'}:
                    test(['V','R',X[0]],['U',Z[-1] if r[1] not in removed else 'U',Y[0]])
                    test(['V','P',W[-1]],['Q',Y[0] if l[2] not in removed else 'Q',Z[-1]])
                if J=={'J'}:
                    test(['J','Q',Y[0]],['P',W[-1] if r[3] not in removed else 'P',X[0]])
                    test(['J','U',Z[-1]],['R',X[0] if l[0] not in removed else 'R',W[-1]])
                if len(J)==2:
                    for a,y,z,t,p in [('U','R',X[0],'J',Y[0]),('R','U',Z[-1],'V',W[-1]),
                                      ('T',X[-1],Z[0],Y[-1],W[0])]:
                        augmented.add(pair('single',a))
                        test(['single',y,z],[a,t,p])
                        augmented.remove(pair('single',a))
            masks+=1
            nc+=len(seen)
    return masks,nc

def total():
    cases=0
    for j,g,k,i,sig in product(range(3),range(2,5),range(3),range(1,4),range(3)):
        if g+i+k>3+j or (j==2 and sig):continue
        assert -2+sig+k+(j==2)-2*(sig==2)+2*i+(g==3 and i==2)<=j+i
        if i>=2 and g>2:assert i==2 and g==3 and k==0
        cases+=1
    for a,b,l,tie in product(range(5),range(5),range(3),range(2)):
        if tie and not a*b:continue
        cost=l+min(4-2*l,2*a+2*b)+tie
        if tie and a==b==1 and not l: cost-=1
        assert cost<=2+a+b
        cases+=1
    return cases

if __name__=='__main__':
    n=p=0
    for s in range(6):
        for letters in product(range(3),repeat=s):
            if letters.count(2)>2:continue
            for j in range(s+1):
                a,b=check((letters[:j],letters[j:]))
                n+=a
                p+=b
    print('two-strip masks:',n)
    print('mutual candidates:',p)
    print('integer budgets:',total())
