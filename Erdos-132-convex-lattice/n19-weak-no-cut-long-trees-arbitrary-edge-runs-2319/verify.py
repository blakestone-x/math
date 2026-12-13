"""Weak no-cut long components: single-edge chain ledger."""
from itertools import product

alphabet = tuple(product(range(3),repeat=2))  # selections, missing legs

def triple(left,right):
    j,b=left
    x,y=right
    return j+x>=3 and ((j==2 and b<2) or (x==2 and y<2))

def describe(word):
    return ' '.join("FAB"[b]+str(j) for j,b in word)

def screen(k):
    tested=0
    survivors=[]
    def visit(word,total):
        nonlocal tested
        if len(word)<k+1:
            for state in alphabet:
                j,b=state
                if total+j>14-2*k:
                    continue
                if word:
                    x,y=word[-1]
                    if k>=3 and y==b==0 and x+j:  # FF
                        continue
                    if (x==2 and y==0 and b<2) or (j==2 and b==0 and y<2):  # FH
                        continue
                    if (x==2 and y==1 and b==0) or (j==2 and b==1 and y==0): # HF
                        continue
                    if 1<len(word)<k and triple(word[-1],state):
                        continue
                visit(word+(state,),total+j)
            return
        tested+=1
        charge=0
        insertions=0
        for end,other in ((word[0],word[1]),(word[-1],word[-2])):
            j,b=end
            u=3 if triple(end,other) else 0
            charge+=max(u,int(j>0 and b==0))
            insertions+=u
        if total>14-2*k-insertions:
            return
        if total-sum(b for j,b in word)<2+charge:
            return
        survivors.append(describe(word))
        # A central selected side has two crossed legs; at least
        # one is low. Its opposite two neighbors are both full
        # and selected, so LAST applies in at least one direction.
        assert k==4 and word[1]==word[3]==(1,0)
        assert word[2] in ((1,1),(2,2))
    visit((),0)
    print(k,'terminal words',tested,'before LAST',len(survivors),'after LAST 0')
    for w in sorted(survivors):
        print(' ',w)
    assert len(survivors)==(4 if k==4 else 0)

if __name__=='__main__':
    for k in range(2,7):
        screen(k)
