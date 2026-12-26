from fractions import Fraction as F

def t(d,x=0):
    return (F(d-2,d)+x)/(1+x*F(d-2,d))
def T(x):
    a=t(3,x)
    return (a+a*(a+x)/(2*a+x))/3
def Q(x):
    a,b=t(3,x),t(4,x)
    return (b+b*(a+b)/(a+3*b))/4

def half(M,u):
    return F(3,4)*(t(3+u//2)+t(3+(u+1)//2))+F(M,4)*t(M+1+u)
def common(M,u):
    if M==1: return (164*t(3+u)+18*t(2+u))/121
    return F(5,3)*t(3+u)
def bounds(x,c):
    for M in (3,4):
        for u in (0,2):
            H=F('.42')+F('.15')*M-F('.02')*(M==3)+F('.155')*u+F('.05')*min(u,2)+(F(M,4)+F(4,3))*x
            yield f'long {M} {u}', c*(M+u+2)-H
    yield 'long step M', c-F('.15')-x/4
    yield 'long step u', c-F('.155')
    for M in (1,2):
        for u in range(2 if M==1 else 0,3):
            yield f'short {M} {u}', c*(M+u+2)-half(M,u)-(F(M,4)+F(4,3))*x
        yield f'short step {M}', c-half(M,3)+half(M,2)
        u=2 if M==1 else 1
        yield f'common {M}', c*(M+u+2)-common(M,u)-(F('1.17') if M==1 else F('1.25'))*x
        yield f'common step {M}', c-common(M,u+1)+common(M,u)
    yield '2/3 direct',4*c-(8*t(3)+7*t(4))/9-(8*(1-t(3)**2)+7*(1-t(4)**2))*x/9

for x,c in [(F(0),F(2,11)),(F(1,15),F(1,5)),(F(1,3),F(37,115)),(F(1),F(1))]:
    assert c<=max(Q(x),T(x),x)
    print('x,c,Q,T',x,c,Q(x),T(x))
    print('slacks')
    for row,slack in bounds(x,c):
        print(row,slack)
        assert slack>0
