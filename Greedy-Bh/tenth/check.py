"""Independent signed recursion for the accepted points and all rare skips."""
from inputs import HERE, order, require, DIRECT


def signed(w,h,x,m):
    def visit(i,t,p,n):
        if i == 0:
            return (t,) if -n <= t <= p else None
        a,b = w[i],w[i-1]
        # Include the exact budget spent on the trial coefficient.
        lo = max(-n, -((p*b-t)//a), -((p*b-t)//(a-b)))
        hi = min(p, (t+n*b)//a, (t+n*b)//(a-b))
        for k in range(lo,hi+1):
            u = visit(i-1,t-k*a,p-max(k,0),n+min(k,0))
            if u is not None:
                return u+(k,)
        return None
    v = visit(len(w)-1,m*x,h,h-m)
    if v is not None:
        require(sum(a*b for a,b in zip(v,w,strict=True)) == m*x)
        require(sum(max(0,t) for t in v) <= h)
        require(sum(max(0,-t) for t in v) <= h-m)
    return v


def table(name):
    return [tuple(map(int,s.split())) for s in (HERE/name).read_text().splitlines()]


def audit():
    terms = table('terms.txt')
    prefix = table('prefix.txt')
    require([h for h,x in terms] == list(range(1,172)))
    require([row[:2] for row in prefix] == terms)
    changes = []
    tests = total = points = rare = 0
    prev = 0
    for h,y,b,n,*xs in prefix:
        w = order(h)
        require(w[-1] < y <= h*w[-1]+1)
        require(xs == sorted(set(xs)))
        total += b
        points += n
        for m in range(1, h*w[-1]//y+1):
            tests += 1
            require(signed(w,h,y,m) is None)
        if y <= prev:
            changes.append((h-1,prev,y,prev-y))
        prev = y
        for x in xs:
            require(w[-1] < x < y and 4*x > h*w[-1])
            require(signed(w,h,x,1) is None and signed(w,h,x,2) is None)
            v = signed(w,h,x,3)
            require(v is not None)
            rare += 1
            print('three copies',h,x,'signed vector',*v)
    require(changes == [(170,357095147942363122,352716226601246485,4378921341116637)])
    print('orders',len(prefix),'target tests',tests,'boxes',total,'fallback tests',points)
    print('three-copy skips',rare)
    print('first decrease and difference',*changes[0])
    low = table('low.txt')
    require([h for h,b in low] == DIRECT)
    print('direct quarter cover',len(low),'orders',sum(b for h,b in low),'boxes')
    main = table('coverage.txt')
    require(len(main) == 20)
    print('shared quarter cover',len(main),'batches',sum(r[2] for r in main),
          'rows',sum(r[-1] for r in main),'boxes')


if __name__ == '__main__':
    audit()
