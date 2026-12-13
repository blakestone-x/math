"""Independent finite check of the score and orientation argument in 2348."""
from itertools import product
from collections import Counter
from fractions import Fraction as F

assert __debug__
p = F(106,1000)
q = F(31,100)
for angle, numerator, denominator in [
        (F(44,100), 2-p, 2), (q, 1, 1)]:
    assert (denominator*(1-angle**2/2))**2*(1+p) > numerator**2
assert (1-F(21,100)**2)**2*(1+p)>1
assert F(44+3*31+21,100)>F(11,7)

# A direction block with r edges has r-1 advancement bits.
# Compute graph diameter by distances, not by the compressed formula.
shapes = Counter()
for f in range(3,10):
    for steps in range(1,max(1,13-2*f)):
        for word in product('XY', repeat=steps):
            i = j = 0
            edges = [('X0','Y0')]
            for w in word:
                i += (w=='X')
                j += (w=='Y')
                edges.append(('X'+str(i),'Y'+str(j)))
            vertices = set(sum((list(e) for e in edges),[]))
            def eccentricity(x):
                old = {x}
                count = 0
                while old!=vertices:
                    old = old | {z for pair in edges if set(pair)&old for z in pair}
                    count += 1
                return count
            t = max(map(eccentricity,vertices))
            u = sum(x==y for x,y in zip(word,word[1:]))
            assert len(vertices)==t+1+u
            if t<=2 or (t==3 and not u):
                continue
            for c in range(2,20):
                if 2*f+len(vertices)+c>14:
                    continue
                assert f==3 and u<=2 and c<=3 and t+u<=5
                assert sum(x!=y for x,y in zip(word,word[1:]))==t-2
                shapes[t,u,c]+=1
print("surviving shape multiplicities by (t,u,c)", sorted(shapes.items()))

# Rows are transported along the four-jump chain. For a vacancy, mask
# bit j means a selection on row j, or a leg from row j at departure
# to the opposite row at arrival. Reversing a vacancy swaps the leg bits.
swap=(0,2,1,3)
vacancy=list(product(range(4),repeat=2))
def typ(v):
    s,m=v
    return 'BAF'[m.bit_count()]+str(s.bit_count())
def score(v):
    s,m=v
    return s.bit_count()+m.bit_count()-2

counts=Counter()
words=Counter()
for cut in range(4):
    for arms in range(16):  # present: low bits on departure, high on arrival
        for vacancies in product(vacancy,repeat=3):
            v=list(vacancies)
            v.insert(cut,None)
            scores=[score(a) if a else arms.bit_count()-3 for a in v]
            S=sum(scores)
            if S<2:
                continue
            counts['initial']+=1
            labels=[typ(a) if a else 'C' for a in v]
            if 'F2' in (labels[0],labels[3]):
                continue
            counts['ends']+=1
            # Apply only two-vacancy Triple/FH/HF/TWO and the facing
            # arm test at a single edge; do not assume the target pattern.
            def obstruction(j):
                a,b=v[j:j+2]
                if not a:
                    return arms>>2 == 3 and score(b)>0
                if not b:
                    return arms&3 == 3 and score(a)>0
                for x,y in ((a,b),(b,a)):
                    if x[0]==3 and x[1] and y[0]:
                        return True
                    if typ(x)=='F2' and y[1]:
                        return True
                    if typ(x)=='A2' and y[1]==3:
                        return True
                return typ(a)==typ(b)=='F1'
            if any(obstruction(j) for j in range(3)):
                continue
            counts['local']+=1
            assert S==2 and sorted(scores)==[0,0,1,1]
            # S forces u=b=i=0 and connected cuts. No F1 at the ends.
            if 'F1' in (labels[0],labels[3]):
                continue
            counts['bare ends']+=1
            assert 'A2' not in labels
            if cut==0:
                v=[(s,swap[m]) if x else None
                   for x in v[::-1] for s,m in [x or (0,0)]]
                labels=labels[::-1]
            else:
                assert cut==3
            assert labels[1]=='F1' and labels[3]=='C' and arms==15
            words[tuple(labels)]+=1
            sel,legs=v[2]
            if legs==3:
                assert not sel
                counts['FF']+=1
            elif sel & ~swap[legs]:
                # Read from this vacancy towards F1. Its unit must leave
                # from each selected row, by LAST.
                counts['LAST']+=1
            else:
                # Read instead from C towards this vacancy. The sole
                # selected row is the source of the sole unit.
                assert sel==swap[legs] and sel in (1,2)
                counts['C-A1']+=1
assert counts['bare ends']==sum(counts[x] for x in ['FF','LAST','C-A1'])
print("score filter and final exclusions",sorted(counts.items()))
print("oriented words up to reversal",sorted(words.items()))
