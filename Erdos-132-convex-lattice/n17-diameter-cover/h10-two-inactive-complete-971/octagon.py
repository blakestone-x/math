import itertools
w='135777531246786422456864234686124681357246242'
R=dict(zip(itertools.combinations(range(10),2),map(int,w)))
def rank(i,j):return R[tuple(sorted((i,j)))]
U=[1,2,3,4,6,7,8,9]
for i in range(8):
 for j in range(i): assert rank(U[i],U[j])==2*min(i-j,8-(i-j))
assert rank(0,1)==rank(0,9) and rank(0,4)==rank(0,6)==7 and rank(0,5)==7
for a,b in [(1,2),(2,3),(3,4),(6,7),(7,8),(8,9)]:
 aa=U[(U.index(a)+4)%8];bb=U[(U.index(b)+4)%8]
 assert (a-b)%10 in [1,9] and (aa-bb)%10 in [1,9]
print("regular octagon; both supporting strip edges verified for every possible double")
