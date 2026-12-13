"""Small independent proof of the exact costs of the two exceptional skips."""

CASES = [
    (5, 21506, (1,6,31,108,366,926,2286,5733,12905),
     (-1,-1,0,0,0,0,0,0,5)),
    (21, 3048576791, (1,22,463,5324,76031,794873,6768979,57151662,472608812),
     (-2,0,-1,0,-5,0,-3,-5,20)),
]


def counts(h,x,w,m):
    states = {(m*x,h,h-m)}
    sizes = [len(states)]
    for i in range(8,0,-1):
        next_states = set()
        for s,p,n in states:
            for k in range(-n,p+1):
                t = s-k*w[i]
                a,b = p-max(k,0),n-max(-k,0)
                if -b*w[i-1]<=t<=a*w[i-1]:
                    next_states.add((t,a,b))
        states = next_states
        sizes.append(len(states))
    return sizes


def trace():
    print('h m S9 S8 S7 S6 S5 S4 S3 S2 S1')
    for h,x,w,v in CASES:
        if not (x>w[-1] and sum(a*b for a,b in zip(w,v,strict=True))==3*x
                and sum(max(k,0) for k in v)<=h
                and sum(max(-k,0) for k in v)<=h-3):
            raise ValueError('bad witness')
        for m in (1,2):
            sizes = counts(h,x,w,m)
            if sizes[-1]!=0:
                raise ValueError('surviving state')
            print(h,m,*sizes)


if __name__=='__main__':
    trace()
