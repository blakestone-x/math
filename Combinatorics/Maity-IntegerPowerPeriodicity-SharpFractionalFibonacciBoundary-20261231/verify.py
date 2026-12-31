from collections import Counter
def phi(word):
    return ''.join('01' if letter == '0' else '0' for letter in word)
def image(word, exponent=8):
    for _ in range(exponent):
        word = phi(word)
    return word
def repeat(word):
    return any(word[p:] == word[:-p] for p in range(1, len(word)//2 + 1))
def minimum(word, singletons):
    d = [0] + [len(word)+1] * len(word)
    for j in range(1, len(word)+1):
        d[j] = min((d[i]+1 for i in range(j)
                    if ((singletons and j-i == 1) or repeat(word[i:j]))),
                   default=len(word)+1)
        d[j] = min(d[j], len(word)+1)
    return d[-1]
tiles = [image(pair) for pair in ('00','01','10')]
assert min(len(image(c)) for c in '01') >=31
maximum = 0
for n in range(1,32):
    words = sorted({w[i:i+n] for w in tiles for i in range(len(w)-n+1)})
    raw = Counter(minimum(w, False) for w in words)
    allowed = Counter(minimum(w, True) for w in words)
    assert max(allowed) <=5
    if n>=16: assert max(raw) <=3
    maximum = max(maximum, max(allowed))
    print(n,len(words),raw.get(n+1,0),max(allowed))
assert maximum == 5
w = '100101001'
assert minimum(w,True)==5
assert w in image('01')
f=image('0')
assert max(minimum(f[:n],True) for n in range(1,16))==4
print('sharp all-factor witness',w)
print('sharp prefix witness',f[:5],minimum(f[:5],True))
