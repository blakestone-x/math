"""Independent point checks, formulas, sharp cutoffs and every adjacent comparison."""
from build import FIRST, START, HERE, order, signed, require, prediction, tail, model
from complete import tenth, decreases, eventual_down, VALUES, FLIPS


def admissible(h,w,x):
    return x>w[-1] and all(signed(w,h,x,m) is None for m in range(1,h*w[-1]//x+1))


def check():
    prior = [(int(h),int(y)) for h,y in (line.split() for line in
             (HERE.parent/'terms.txt').read_text().splitlines())]
    require(prior==[(h,tenth(h)) for h in range(1,FIRST)])
    rare = []
    for line in (HERE.parent/'prefix.txt').read_text().splitlines():
        h,y,n,p,*xs=map(int,line.split())
        require(tenth(h)==y)
        for x in xs:
            w = order(h)
            require(w[-1]<x<y and not signed(w,h,x,1) and not signed(w,h,x,2))
            v = signed(w,h,x,3)
            require(v is not None)
            rare.append((h,x))
            print('prior three-copy skip',h,x,'witness',*v)
    require(rare==[(5,21506),(21,3048576791)])
    require(START==tail.START==23324)
    # The signed search in ../check.py charges the coefficient before
    # bounding the lower remainder. It is independent of the C++ boxes.
    total=0
    groups = {label:[] for label in ('F low','F high','F high admissible',
                                     'A low','A high','A high admissible',
                                     'down','extra down','missing down')}
    for h in range(1,START):
        w = order(h)
        x = tenth(h)
        require(admissible(h,w,x),h,x)
        total+=h*w[-1]//x
        f = tail.value(h)
        require((h in VALUES)==(x!=f),h)
        for tag,y in [('F',f)]+([('A',prediction(h))] if h>=FIRST else []):
            if x==y:
                continue
            if y<x:
                groups[tag+' low'].append(h)
                require(not admissible(h,w,y),tag,h)
            else:
                groups[tag+' high'].append(h)
                if admissible(h,w,y):
                    groups[tag+' high admissible'].append(h)
        y = tenth(h+1)
        require(x!=y and decreases(h)==(x>y),h)
        if x>y:
            groups['down'].append(h)
        if x>y and not eventual_down(h):
            groups['extra down'].append(h)
        if x<y and eventual_down(h):
            groups['missing down'].append(h)
    print('accepted terms',START-1,'signed target tests',total)
    for label,hs in groups.items():
        print(label,len(hs),'first',min(hs,default=None),'last',max(hs,default=None))
    print('F corrections',len(VALUES),'last',max(VALUES))
    print('A corrections from 172',len(groups['A low'])+len(groups['A high']))
    print('sign flips',len(FLIPS),'last',max(FLIPS))
    require(set(groups['extra down']+groups['missing down'])==FLIPS)
    marked = {5,21,170,171,172,2653,2654,3299,3300,23322,23323,23324}
    for hs in groups.values():
        if hs:
            marked.update((hs[-1],hs[-1]+1))
    print('h ninth tenth next-step F A')
    for h in sorted(marked):
        x=tenth(h)
        f=tail.value(h)
        a=prediction(h) if h>=FIRST else '-'
        w=order(h)
        require(admissible(h,w,x))
        print(h,w[-1],x,'down' if decreases(h) else 'up',f,a)
    print('last admissible overestimate witnesses')
    for label in ('F high admissible','A high admissible'):
        if groups[label]:
            h=groups[label][-1]
            print(label,h,tenth(h),tail.value(h) if label[0]=='F' else prediction(h))
    print('last forbidden predictions')
    for label in ('F low','A low'):
        if groups[label]:
            h=groups[label][-1]
            w=order(h)
            x=tail.value(h) if label[0]=='F' else prediction(h)
            m,v=next((m,v) for m in range(1,h*w[-1]//x+1) if (v:=signed(w,h,x,m)))
            print(label,h,x,m,*v)


if __name__=='__main__':
    check()
