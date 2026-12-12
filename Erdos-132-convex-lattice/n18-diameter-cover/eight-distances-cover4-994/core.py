from collections import Counter
H={(a,b) for a in range(-3,4) for b in range(-3,4) if a*a+a*b+b*b in [0,1,3]}
for S in [H|{(-2,0),(-2,2),(0,-2)},H|{(-2,0),(0,2),(2,-2)}]:
 P=list(S);c=Counter((a-x)**2+(a-x)*(b-y)+(b-y)**2 for i,(a,b) in enumerate(P) for x,y in P[:i]);print(c)
