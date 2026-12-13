"""Literal seeds 1,2. Diagnostics only, with no inference to late scales."""
from verify import tails


def stream(cap):
    taken = bytearray(cap)
    taken[1:3] = bytes([1,1])
    front = {}
    a,b = 1,2
    n = 2
    while True:
        r = str(10*(a%10)+int(str(b)[0]))
        x = front.get(r,1)
        while taken[x] or r not in str(x):
            x += 1
        front[r] = x+1
        taken[x] = 1
        n += 1
        yield n,a,b,r,x,taken
        a,b = b,x


def target(x):
    s = str(x)
    return '8' not in s and all(s[i]!='7' or s[i-1]=='0' for i in range(1,len(s)))


def main():
    print('Original seeds 1,2. These finite runs do not decide the limiting bit.')
    trials = {8*10**k:[] for k in range(3,6)}
    for n,a,b,r,x,used in stream(10**7):
        if n<=12:
            print('step',n,'inputs',a,b,'word',r,'answer',x)
        B = min(trials)
        T = B//8
        log = trials[B]
        if not log and x<B:
            continue
        log.append((n,a,b,r,x))
        if len(log)==1:
            print('B',B,'first crossing index',n,'answer',x)
            print(" crossing request", r)
            test = None
        if r=='8' and x>=7*T and test is None:
            test = n
            print(' first single 8 at or above 7T',test,'answer',x)
        if x!=B:
            continue
        assert r=='8'
        print(' max output', max(z[4] for z in log),'last below 7T',max((z[0] for z in log if z[4]<7*T),default=0))
        later = sum(v<7*T for j,_,_,_,v in log if j>=test)
        print(' later outputs below 7T', later)
        assert later=={8000:39,80000:362,800000:0}[B]
        print(' stop index',n,'choices incl. both endpoints',len(log))
        for w in (10,100,1000):
            assert tails(w)[0]==sum(target(v) for v in range(B-w,B))
            removed = sum(B-w<=v<B and target(v) for j,p,q,t,v in log)
            after = sum(B-w<=v<B and target(v) and j>=test for j,p,q,t,v in log)
            rem = sum(target(v) and not used[v] for v in range(B-w,B))
            g = sum(q<7*T and B-w<=v<B for j,p,q,t,v in log)
            g0 = sum(q<7*T and q%10==0 and B-w<=v<B for j,p,q,t,v in log)
            _,y,z = tails(w)
            if B==800000:
                assert max(z[4] for z in log)<9*T
                assert removed+rem==tails(w)[0]
                assert removed<=g+g0+y+z+2 and after<=y+z+2
            if B==8000 and w==10:
                assert removed==8 and after>y+z+2

            print('  width',w,'targets open at crossing',removed+rem,'at test',after+rem,
                  'at stop',rem,'G',g,'G0',g0)
        del trials[B]
        if not trials:
            return


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    main()
