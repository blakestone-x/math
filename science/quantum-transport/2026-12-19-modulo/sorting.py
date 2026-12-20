"""Recursive interval factorization for the twelve certified changes."""
from pathlib import Path

if not __debug__:
    raise RuntimeError("Enable assertions")

def swap(order, rank):
    i, j = rank
    assert 0 <= i < j == i+1 < len(order)
    order[i], order[j] = order[j], order[i]


def pair(start, events):
    if not events:
        return []
    opening, side, rank = events[0]
    a, b = rank
    tau = (start[a], start[b])
    opposite = start.copy()
    for j, (closing, family, rank2) in enumerate(events[1:], start=1):
        if family != side:
            if tuple(opposite[i] for i in rank2) == tau:
                break
            swap(opposite, rank2)
    else:
        raise AssertionError("Opposite path never crosses the opening pair")
    future = start.copy()
    swap(future, rank)
    inner = pair(future, events[1:j]+events[j+1:])
    item = (opening, closing, ''.join(tau))
    return inner + [item] if side == 'price' else [item] + inner


def apply(initial, gates, k):
    current = list(initial)
    for left, right, labels in reversed(gates):
        if left <= k < right:
            i, j = map('HABC'.index, labels)
            current[i], current[j] = current[j], current[i]
    return ''.join(current)


def main():
    root = Path(__file__).resolve().parent.parent
    data = (root/'2026-12-19-directional-maximum'/'rank_cost.txt').read_text()
    events, words = [], []
    prices, logits = list('ACHB'), list('CABH')
    for line in data.splitlines():
        if not line.startswith(('price ', 'logit ')):
            continue
        side, _, pos, p, z, _ = line.split()
        assert p == ''.join(prices) and z == ''.join(logits)
        rank = tuple(int(i)-1 for i in pos)
        words.append(''.join(z[p.index(i)] for i in 'HABC'))
        events.append((len(events)+1, side, rank))
        swap(prices if side == 'price' else logits, rank)
    assert ''.join(prices) == 'ACHB'[::-1] and ''.join(logits) == 'CABH'[::-1]
    assert len(events) == 12
    words.append(''.join(logits[prices.index(i)] for i in 'HABC'))
    gates = pair(list('ACHB'), events)
    assert sorted(i for l,r,_ in gates for i in [l,r]) == list(range(1,13))
    print('recursive gates from left to right')
    for item in gates:
        print(*item)
    print('cut count and permutation')
    for k, word in enumerate(words):
        assert apply(words[0], gates, k) == word
        print(k, word)

if __name__ == '__main__':
    main()
