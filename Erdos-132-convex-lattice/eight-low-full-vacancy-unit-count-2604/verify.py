"""Supplementary half-period and equality diagnostics, not a realizability test."""
from itertools import product

WORDS = ("", "x", "y", "xx", "xy", "yx", "yy")


def one_word_list(words):
    x = y = 0
    blocks = []
    for word in words:
        board = [(x, y)]
        for letter in word:
            x += letter == "x"
            y += letter == "y"
            board.append((x, y))
        blocks.append(board)
        x += 1
        y += 1
    active = [("x", j) for j in range(x)] + [("y", j) for j in range(y)]
    return blocks, active


def at(pair):
    return (("x", pair[0]), ("y", pair[1]))


def incidence():
    lists = 0
    shapes = [0, 0]
    # The half-period start is placed at another jump. Thus each tested
    # vacancy is an interior transition, including representations of a
    # geometrical wrap after a permitted change of the start.
    for h in range(3, 6):
        for words in product(WORDS, repeat=h):
            blocks, active = one_word_list(words)
            index = {v: n for n, v in enumerate(active)}
            lists += 1
            edge_set = {frozenset(at(pair)) for board in blocks for pair in board}
            for j in range(h - 1):
                if not words[j]:
                    continue
                pre = at(blocks[j][-2])
                end = at(blocks[j][-1])
                nxt = at(blocks[j+1][0])
                direction = int(words[j][-1] == "y")
                W, R = end[direction], end[1-direction]
                N, S = nxt[direction], nxt[1-direction]
                Z = pre[direction]
                assert pre[1-direction] == R
                assert len({W, R, N, S, Z}) == 5
                assert all(frozenset(edge) in edge_set for edge in [(W,R), (Z,R), (N,S)])
                role_order = sorted((index[v] - index[W]) % len(active)
                                    for v in (W, N, R, S, Z))
                assert role_order == [(index[v] - index[W]) % len(active)
                                      for v in (W, N, R, S, Z)]
                assert (index[N] - index[W]) % len(active) == 1
                assert (index[S] - index[R]) % len(active) == 1
                shapes[direction] += 1
    return lists, shapes


def accounting():
    slots = [(x,y) for x in range(3) for y in range(3) if (x,y) != (2,2)]
    assert max(x+y for x,y in slots) == 3
    assert [(x,y) for x,y in slots if x+y == 3] == [(1,2),(2,1)]
    cases = saturated = 0
    for h in range(3, 13):
        for q in range(h+1):
            v = h-q
            gs = range(q,q+3) if q else (0,)
            arm_losses = range(5) if q else range(1)
            for single, g, u, i, missing_sw, missing_arms, missing_v in product(
                range(2), gs, range(3), range(3), range(3), arm_losses, range(3*v+1)
            ):
                b = h-single
                a = 4*h+u
                e = a-u-2*h-b-missing_sw
                vac = 3*v-missing_v
                arms = 4*q-missing_arms
                delta = -a-i-g+e+vac+arms
                assert delta == single+q-g-u-i-missing_sw-missing_arms-missing_v
                assert delta <= single
                if delta == 1:
                    assert single == 1 and g == q
                    assert u == i == missing_sw == missing_arms == missing_v == 0
                    saturated += 1
                cases += 1
    hq = [(h,q) for h in range(3,12) for q in range(h+1) if 4*h-1+q <= 21]
    assert max(h for h,q in hq) == 5
    return cases, saturated, [q for h,q in hq if h==5]


def main():
    lists, shapes = incidence()
    cases, saturated, qmax = accounting()
    print("half-period lists:", lists)
    print("actual F2 positional readings (first/second coordinate):", *shapes)
    print("bookkeeping cases:", cases)
    print("equality bookkeeping cases:", saturated)
    print("n=21 allowed q at h=5 from population bound:", *qmax)


if __name__ == "__main__":
    main()
