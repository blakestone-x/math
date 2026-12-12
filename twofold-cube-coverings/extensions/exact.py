"""Integer arithmetic only. Run python3 exact.py to print all exclusions."""
def trial(n,u,m):
    N=2**n
    E=(n+1)*m-u*N
    if u%2:
        loss=lambda t:(n-u)*t-(t%2)*(n+1-u-t)
        budget=(n-u)*E-(N-m)
    else:
        loss=lambda t:(u+1)*t-(t%2)*(u+t)
        budget=(u+1)*E-m
    if E<0 or budget<0:return (-1,)
    items=[(loss(t),t*(t-1)) for t in range(2,n+2-u)]
    D=[0]
    for b in range(1,budget+1):
        D.append(max([D[-1]]+[D[b-c]+v for c,v in items if c<=b]))
    U=E+D[-1]
    sigma=1 if n%4==2 else -1
    c=(n+1)**2-3-2*sigma*(n+1)
    lower=N*((3+2*sigma*u)*m-2*(sigma<0)*E-2*u*E-u*u*N)+c*m*m
    return lower-U*N,m,E,budget,U,lower

if __name__=='__main__':
    print('n u excluded_m E budget U N*L N*(L-U)')
    for n,row in [(8,[None,None,118]),(10,[194,294,384]),(12,[651,None,1291]),
                  (14,[2250,3391,4465]),(16,[7897,None,15693]),
                  (18,[28216,42448,56084]),(20,[101756,None,202429])]:
        for u,m in enumerate(row,2):
            if m is None:continue
            gap,_,E,budget,U,lower=trial(n,u,m)
            if gap<=0:raise ArithmeticError((n,u,m))
            print(n,u,m,E,budget,U,lower,gap)
