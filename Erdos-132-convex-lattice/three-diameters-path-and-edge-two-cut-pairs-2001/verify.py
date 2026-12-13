"""Finite diagnostics for the two-occupied-gap-pairs theorem."""
from fractions import Fraction as F
from itertools import product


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


def check(w,z):
    X,Y,c1,m1,b1=staircase(w,'X','Y','P','S','R','T')
    Z,W,c2,m2,b2=staircase(z,'Z','W','S','Q','T','P')
    polygon=['P']+X+['S']+Z+['Q','R']+Y+['T']+W
    marks=c1|c2|{pair('P','Q'),pair('P','R'),pair('S','T')}|set(m1+m2)
    extras={pair('Q',X[0]):{m1[0]}, pair('R',W[-1]):{m2[3]},
            pair(X[-1],W[0]):{m1[1],m2[2]},
            pair(Y[-1],Z[0]):{m1[3],m2[0]}}
    count=total=0
    for omit in ([None]+m1+m2 if 2 not in w+z else [None]):
        loss={omit} if omit else set()
        cand=mutual(marks-loss,polygon)
        assert cand<=b1|b2|loss|{e for e,h in extras.items() if omit not in h}
        if not loss:
            assert cand==b1|b2|set(extras)
        if not w and b1<=cand:
            assert omit not in m1
        if not z and b2<=cand:
            assert omit not in m2
        count+=1
        total+=len(cand)
    return count,total


def costs():
    count=0
    # S/T rows: each group has one shared position or up to two singles.
    for b in range(6):
        for both in product((0,1),repeat=2):
            for single in product((0,1,2),repeat=2):
                if any(x*y for x,y in zip(both,single)) or sum(single)>2*b:
                    continue
                assert sum(both)+sum(single)<=2+b
                count+=1
    # P and Q/R rows; an endpoint charge is either present or absent.
    for b,j,e,s in product(range(5),range(2),range(2),range(3)):
        if s>2*b or j+e+s>2:
            continue
        assert s+e+j<=1+b+j
        if s+e+j==2+b:
            assert b==s==0 and e==j==1
        if s==1+b:
            assert b==1 and s==2
        count+=1
    # Subtract c+b from the general ledger, except for two single cells.
    for g,i,k,j,t in product((2,3),range(2),range(2),range(2),range(3)):
        if g-2+i+k>j:
            continue
        if t==2:
            assert 4+k+10+k+2*i<=18
        else:
            excess=-2+t+k+5+2*j+2*i-(5+j+i)
            if excess>0:
                assert (excess,t,j,k+i)==(1,1,1,1)
        count+=1
    return count


def arithmetic():
    assert 3>F(5,3)**2 # 2-sqrt(3)<1/3
    assert F(10,3)**2>11 and F(7,4)**2>3
    assert (F(10,3)+F(7,4))/12<F(9,20)
    assert (2*(F(20,11)-1))**2<3
    assert F(11,20)+F(9,20)==1
    # Independently expand the signed radial differences in the two
    # equality obstructions on arbitrary rational-coordinate samples.
    num=0
    def ds(x,y):
        return sum((a-b)**2 for a,b in zip(x,y))
    for k in range(1,11):
        for j in range(1,16):
            for i in range(1,20):
                m,w,h=F(k,10),F(j,16),F(i+15,25)
                x,u,v=-m/4,w/3,1-m/5
                X,Y,Q,R=(x,m),(u,v),(-w/2,h),(w/2,h)
                p=h*h+w*w/4-1
                assert ds(Q,X)-ds(R,X)==2*w*x
                assert ds(Y,X)-ds((-u,v),X)==-4*u*x
                assert ds(Q,X)-ds((0,1),X)==p+w*x-2*(h-1)*m
                num+=1
    return num


if __name__=='__main__':
    counts=total=0
    for size in range(9):
        for letters in product((0,1,2),repeat=size):
            if letters.count(2)>1:
                continue
            for h in range(size+1):
                a,b=check(letters[:h],letters[h:])
                counts+=a
                total+=b
    print('two-staircase mark patterns:',counts)
    print('mutual candidate pairs:',total)
    print('charge and ledger cases:',costs())
    print('signed radial samples:',arithmetic())
