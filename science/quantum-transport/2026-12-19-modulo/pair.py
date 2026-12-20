"""Finite verification of the six interval gates. Run with Python 3."""
if not __debug__:
    raise RuntimeError("Enable assertions")

# Entries in each word are the origin columns in row order H A B C.
# Data from rank_cost.txt, including the orders after the last cut.
price = 'ACHB ACBH ACBH CABH CABH CABH CABH CABH CABH CBAH CBHA BCHA BHCA'.split()
logit = 'CABH CABH CAHB CAHB ACHB AHCB AHBC HABC HBAC HBAC HBAC HBAC HBAC'.split()
words = [''.join(z[p.index(i)] for i in 'HABC') for p, z in zip(price, logit)]
gates = [(1, 2, 'HB'), (3, 4, 'AC'), (5, 8, 'AB'),
         (6, 10, 'HA'), (7, 11, 'BC'), (9, 12, 'HC')]
assert sorted([edge for a, b, _ in gates for edge in (a, b)]) == list(range(1, 13))
for k in range(13):
    word = list(words[0])
    active = ''
    for a, b, label in reversed(gates):
        if a <= k < b:
            i, j = map('HABC'.index, label)
            word[i], word[j] = word[j], word[i]
            active = label + ' ' + active
    assert ''.join(word) == words[k]
    print('%2d %s %s' % (k, ''.join(word), active.strip() or '-'))
