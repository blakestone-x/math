"""Finite falsification checks via old ordinary coefficients and signed recursion."""
from ninth import E,HERE,START,ninth,require,rays,denom,weights,dot
from exclude import W,witness
import audit as prior


def rows(name):
    return [tuple(map(int,row.split())) for row in (HERE/name).read_text().splitlines()]


def prefix():
    data = rows('terms.txt')
    a = rows('direct.txt')
    b = rows('balanced.txt')
    require(len(data)==len(a)==len(b)==112)
    previous = 0
    for h,(row,u,v) in enumerate(zip(data,a,b,strict=True),1):
        require(len(row)==10 and row[0]==u[0]==v[0]==h)
        y = row[-1]
        require(y==u[1]==v[1] and (y<previous if h==112 else y>previous))
        previous = y
        for i in range(2,10):
            w = row[1:i]
            require(w[-1]<row[i]<=h*w[-1]+1)
            for m in range(1,h*w[-1]//row[i]+1):
                require(prior.collision(h,w,row[i],m) is None)
    print('prefix rows',len(data),'accepted points checked',8*len(data))
    print('offset boxes',sum(v[2] for v in a),'balanced visits',sum(v[2] for v in b))
    print('first decrease 111 -> 112',data[-2][-1],data[-1][-1],'loss',data[-2][-1]-data[-1][-1])


def tail():
    targets = skipped = witnesses = 0
    for j in E:
        L = 600*denom(j)
        for r in rays(j):
            h = START+(r-START)%L
            w = prior.weights(h)+[prior.eighth(h)]
            x = ninth(h)
            require(w==weights(h))
            for m in range(1,h*w[-1]//x+1):
                require(prior.collision(h,w,x,m) is None)
            targets += 1
            for y in (x-1,x-h):
                require(prior.collision(h,w,y,1) or (j!=1 and prior.collision(h,w,y,2)))
                skipped += 1
            if j in W:
                y = dot(w,witness(h))
                require(w[-1]<y<x and prior.collision(h,w,y,1) is None)
                require(prior.collision(h,w,y,2))
                witnesses += 1
    print('targets',targets,'nearby skipped points',skipped,'two-copy witnesses',witnesses)
    h = START-1
    w = prior.weights(h)+[prior.eighth(h)]
    v = prior.collision(h,w,ninth(h),1)
    require(v and dot(w,v)==ninth(h))
    print('last exception',h,'continuation',ninth(h),'forbidden by',*v)
    for h in (START,START+1,10**12):
        print(h,ninth(h))


if __name__=='__main__':
    prefix()
    tail()
