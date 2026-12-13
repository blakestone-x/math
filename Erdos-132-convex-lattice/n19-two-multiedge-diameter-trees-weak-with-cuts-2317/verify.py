"""All reduced path readings after original saturation (Python 3)."""
from itertools import combinations, product

if not __debug__:
    raise RuntimeError("Assertions required")


def saturation():
    rows = set()
    # Relaxed ranges; allow every nonnegative slot deficiency fitting
    # the right side of the original unit identity.
    for a in range(6,18):
        for c in range(2,20-a):
            for r in (1,2):
                if c < 2*r:
                    continue
                for g in range(r,c//2+1):
                    for i in range(20-a-c):
                        for j in range(1+min(4-2*r,19-a-c-i)):
                            for u in range(a-5):
                                for k in range(1+a+4*r):
                                    N=19+j+2*r-g-i-2-u-k
                                    if N>19:
                                        rows.add((r,g,i,u,k,j,N))
                                        assert a<=15
    assert rows=={(1,1,0,0,0,2,20)}
    print("r g i u k j N",sorted(rows))


def edge(a,b):
    assert a!=b
    return tuple(sorted((a,b)))


def path_word(L,first):
    return [(first+j)%2 for j in range(L-2)]


def read(a,b,t,s):
    # First block has a>=4 vertices. Coordinates 0 and 1 are the
    # two forward active chains, with the wrap jump occupied.
    w=path_word(a,t)+[2]+path_word(b,s)
    i,j=0,w.count(0)+2
    split=j
    cells=[(i,j)]
    for letter in w:
        i+=letter!=1
        j+=letter!=0
        cells.append((i,j))
    assert (i,j)==(split-1,a+b-1)
    D=set(cells)
    assert len(D)==a+b-2
    marks=set()
    for n,letter in enumerate(w):
        if letter==2:
            (i,j),(k,l)=cells[n:n+2]
            marks.update([edge(i,l),edge(k,j)])
        elif n and w[n-1]==1-letter:
            ends=set(cells[n-1]) | set(cells[n+1])
            marks.add(edge(*(ends-set(cells[n]))))
    assert len(marks)==a+b-4 and not marks & D

    # Same-chain units cannot cross the cut. For cross-chain units
    # check every noncrossing diameter against both diagonals. This
    # also tests explicitly that no opposite-wrap legs are available.
    def possible(x,y):
        for i,j in D:
            if (x-i)*(y-j)>=0:
                continue
            if (i,y) not in D or (x,j) not in D:
                return False
        return True

    allmarks={(x,y) for x in range(split) for y in range(split,a+b)
              if (x,y) not in D and possible(x,y)}
    assert allmarks==marks

    n=w.index(2)
    local=cells[n-2:n+2]
    if w[n-1]==1:  # exchange the rows as in the text
        local=[(j,i) for i,j in local]
    (Z,V),middle,(W,R),(N,S)=local
    assert middle==(Z,R)
    order=[W,N,V,R,S,Z]
    assert len(set(order))==6
    assert sum((v-u)%(a+b) for u,v in zip(order,order[1:]+order[:1]))==a+b
    pairs={edge(u,v) for u,v in combinations(order,2)}
    assert pairs & D=={edge(W,R),edge(R,Z),edge(Z,V),edge(N,S)}
    assert pairs & marks=={edge(W,S),edge(N,R),edge(W,V)}
    low={(W,N),(R,S),(Z,N),(V,S),(W,Z),(V,R),(Z,S),(V,N)}
    assert {edge(x,y) for x,y in low}==pairs-D-marks
    for chosen in [(W,N),(R,S)]:
        assert chosen in low and chosen[1]==chosen[0]+1
    return tuple(i+1 for i in order)


saturation()
count=0
for a in range(4,13):
    for b in range(3,16-a):
        for t,s in product(range(2),repeat=2):
            order=read(a,b,t,s)
            count+=1
            if (a,b) in ((4,3),(6,3)):
                print("path sizes",a,b,"first steps",t,s,"W N V R S Z",order)
print("path diagrams",count,"selected-side readings",2*count)
assert count==180
