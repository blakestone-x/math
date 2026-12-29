# Optional finite arithmetic check; not a substitute for the all-N proof.
for N in range(9,10000,6):
    q=N
    e=0
    while q%3==0:
        q//=3; e+=1
    S=N*(N-1)*(2*N-1)//6
    c=S*pow(4,-1,3**e)%(3**e)
    assert c%(3**(e-1))==0 and c!=0
    m=N-1
    assert m%3==2 and (m+1)%3==0
    assert N-2>(N-1)//2
print('All 1666 odd multiples of 3 from 9 through 9999 satisfy the arithmetic checks.')
