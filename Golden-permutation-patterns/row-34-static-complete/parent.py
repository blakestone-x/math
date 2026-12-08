"""Pinned exact row-33 winner and its linear pattern profile."""
PARENT=(13, 26, 5, 18, 31, 10, 23, 2, 15, 28, 7, 20, 33, 12, 25, 4, 17, 30, 9, 22, 14, 1, 27, 6, 19, 32, 11, 24, 16, 3, 29, 8, 21)
PROFILE=(1, 2, 6, 24, 120, 720, 5040, 40318, 360679, 3248403, 22166623, 93307676, 251886068, 490888213, 753617512, 957733110, 1035348153, 966920232, 787113506, 561198333, 351086288, 192594660, 92373683, 38538958, 13881173, 4271851, 1107562, 237336, 40920, 5456, 528, 33, 1)
N=33
SCORE=6_617_973_188
assert len(PARENT)==len(PROFILE)==N and sum(PROFILE)==SCORE
PAIRS=(((1,2,5),(3,33,34)),((1,2,18),(16,33,34)))
def candidate(c,g):
    p=PARENT[c:]+PARENT[:c]
    return p[:g]+(N+1,)+p[g:]
def breadth(q):
    n=len(q)
    return min(abs(q[i]-q[j])+min(j-i,n-j+i)
               for i in range(n) for j in range(i+1,n))
