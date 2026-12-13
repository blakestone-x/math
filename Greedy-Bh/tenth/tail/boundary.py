"""Signed recursion at the onset and independent checks of small exceptions."""
from tenth import *
sys.path.insert(0,str(HERE.parent))
from check import signed, table
from inputs import order
from exclusion import witness


def check():
    require(START==prev.START and set(prev.LABEL)==set(E))
    require(all((model(r)==1)==(r%30 in S) for r in range(600)))
    for j in E:
        require(all(model(r)==j for r in rays(j)))
        print('model',j,'residues mod 30',*[r for r in range(30) if model(r)==j])
        require(all(model(k)==model(k%30) for k in range(600)))
    for h in range(START-2,START+10):
        w = order(h)
        y = value(h)
        require(4*y>h*w[-1] and y>w[-1])
        matches = [(m,v) for m in range(1,h*w[-1]//y+1) if (v:=signed(w,h,y,m))]
        print(h,y,'hits',matches)
        if h==START-1:
            require(matches==[(1,(-5038,-5717,-3213,-6366,337,2367,8798,2193,8236))])
            print('actual weights',*w)
            require(dot(matches[0][1],w)==y)
        else:
            require(not matches)
        if h>=START:
            require(w==weights(h))
            if model(h)!=1:
                x = dot(w,witness(h))
                require(w[-1]<x<y and signed(w,h,x,1) is None and signed(w,h,x,2))
    prefix = table('prefix.txt')
    require(len(prefix)==171)
    for h,y,b,n,*rare in prefix:
        w = order(h)
        for m in range(1,h*w[-1]//y+1):
            require(signed(w,h,y,m) is None)
        for x in rare:
            require(w[-1]<x<y and not signed(w,h,x,1) and not signed(w,h,x,2))
            print('previous cost-three skip',h,x,signed(w,h,x,3))
            require(signed(w,h,x,3))
    require([(h,x) for h,y,b,n,*rare in prefix for x in rare]==[(5,21506),(21,3048576791)])
    print('previous admissible terms checked',len(prefix))


if __name__=='__main__':
    check()
