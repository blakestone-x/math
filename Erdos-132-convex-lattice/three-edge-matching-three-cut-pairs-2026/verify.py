"""Finite diagnostics for the three-occupied-gap-pairs theorem."""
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


def check(words):
    A=list('ABCDEF')
    lists=[None]*6
    arms=[]
    cuts=set()
    base=set()
    for j,word in enumerate(words):
        x,y,h,l,z=staircase(word,str(j)+'_',str(j+3)+'_',A[j],A[j+1],A[j+3],A[(j+4)%6])
        lists[j],lists[j+3]=x,y
        cuts.update(h)
        arms.extend(l)
        base.update(z)
    poly=[]
    for a,h in zip(A,lists):
        poly.append(a)
        poly.extend(h)
    D={pair(A[j],A[j+3]) for j in range(3)}
    marks=D|cuts|set(arms)
    rows={}
    for j in range(3):
        X,Y=lists[j-1][-1],lists[j][0]
        Z,W=lists[j+2][-1],lists[j+3][0]
        P,U=A[j],A[j+3]
        assert len({X,Y,Z,W})==4
        assert pair(X,Z) in cuts and pair(Y,W) in cuts
        rows[pair(X,W)]={pair(U,X),pair(P,W)}
        rows[pair(Y,Z)]={pair(U,Y),pair(P,Z)}
    assert len(rows)==6
    assert len(arms)==len(set(arms))==12
    assert mutual(marks,poly)==base|set(rows)
    count=total=0
    for miss in [None]+([] if any(2 in w for w in words) else arms):
        removed={miss} if miss else set()
        adj=marks-removed
        test=mutual(adj,poly)
        for h,a in rows.items():
            if h in test:
                assert removed.isdisjoint(a)
        for j,word in enumerate(words):
            if not word:
                P,Q,U,V=A[j],A[j+1],A[j+3],A[(j+4)%6]
                if {pair(P,V),pair(Q,U)}<=test:
                    assert miss not in arms[4*j:4*j+4]
        assert test<=base|set(rows)|removed
        for j,a in enumerate(poly):
            if a in A:
                assert any(v not in A and pair(a,v) in adj for v in poly)
            if miss or any(2 in w for w in words):
                continue
            line=poly[j+1:]+poly[:j]
            outer=[v for v in line if v not in A and pair(a,v) in adj-D]
            assert pair(line[-1],outer[0]) in adj-D
            assert pair(line[0],outer[-1]) in adj-D
        count+=1
        total+=len(test)
    return count,total


def accounts():
    num=0
    for b,l in product(range(10),range(3)):
        assert l+min(4-2*l,2*b)<=2+b
        num+=1
    for g,i,k,s in product(range(3,6),[1,2],[0,1],range(4)):
        if g+i+k>5:
            continue
        assert -3+s+k+6-2*(s>=2)+2*i<=6+i
        num+=1
    return num


def signed():
    rho=F(13,25)
    assert (2-rho**2)**2<3
    assert (F(27,16))**2 < 3
    assert 6*rho**2<F(16,9)
    assert F(7,2)*rho**2<F(10,9)
    # Independent identity tests with rational half-angle tangents:
    # sin(t)=2u/(1+u²), cos(t)=(1-u²)/(1+u²).
    def sc(u):
        return 2*u/(1+u*u),(1-u*u)/(1+u*u)
    rows=0
    for i,j in product(range(1,27),repeat=2):
        sa,ca=sc(F(i,100))
        sb,cb=sc(F(j,100))
        assert 0<sa<F(1,2) and 0<sb<F(1,2)
        A,B=2*(1-ca),2*(1-cb)
        h=ca+cb-1
        p=h*h+(sa+sb)**2-1
        delta=1-h*h-(sa-sb)**2
        assert p-delta==A*B and A<rho**2 and B<rho**2
        assert 3*A*B<delta**2<p**2<=4*A*B
        assert delta**2*(1+p)>p**2
        # Four possible assignments of the two sizes to X,W.
        for a,b in product((A,B),repeat=2):
            u,w=(p+a)/2, (2+p-b)/2  # scaled by D
            v,z=a*(1+p)-u*u,b*(1+p)-(1+p-w)**2
            assert 9*v>5*a*(1+p) and 9*z>5*b*(1+p)
            t=(delta+a)*(1+p)-2*u*w
            assert t<0 or 4*v*z>t*t
            rows+=1
    return rows


if __name__=='__main__':
    counts=total=0
    for size in range(7):
        for letters in product((0,1,2),repeat=size):
            if letters.count(2)>1:
                continue
            for a in range(size+1):
                for b in range(a,size+1):
                    x,y=check((letters[:a],letters[a:b],letters[b:]))
                    counts+=x
                    total+=y
    print('three-staircase mark patterns:',counts)
    print('mutual candidate pairs:',total)
    print('charge and ledger cases:',accounts())
    print('signed saturation tests:',signed())
