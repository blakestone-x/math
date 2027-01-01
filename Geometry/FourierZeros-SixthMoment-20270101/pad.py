from six import *
def box(l,r):
    return Box(l*S//10**6,r*S//10**6)
def test(floor):
    hist=Counter()
    def cover(a,b,c,d,depth=0):
        v=attempt(box(a,b),box(c,d),18,floor)
        if isinstance(v,str):
            hist[v]+=1
            return
        if (b-a<70 and d-c<150) or depth>=30:
            print('unresolved',a,b,c,d,*(units(e*1000)for e in v[1:]),hist,flush=True)
            raise AssertionError('rectangle')
        if 3*(b-a)>d-c:
            m=(a+b)//2
            cover(a,m,c,d,depth+1)
            cover(m,b,c,d,depth+1)
        else:
            m=(c+d)//2
            cover(a,b,c,m,depth+1)
            cover(a,b,m,d,depth+1)
    cover(0,66000,860000,1000000)
    print('floor',floor,sum(hist.values()),hist)
