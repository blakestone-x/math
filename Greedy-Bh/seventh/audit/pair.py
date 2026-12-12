"""Pure Python certificate of a reversal in the seventh greedy B_h term."""
ROWS = {
    245: (1, 246, 60271, 7443468, 1215766686, 158536544509, 14981306408989),
    246: (1, 247, 60763, 7504354, 1233215508, 161919506030, 14962890868513)
}


def certificate(h, weights, y):
    """Prove y is the next term after weights, given that prefix is correct."""
    if h < 2 or weights[0] != 1 or y <= weights[-1]:
        raise ArithmeticError("order")
    n = len(weights)
    hits = [0, 0]

    def fits(i, value, widths, m, positive, negative):
        # Bottom coefficients d_i represent value, and the costs are
        # max(d_i + m*widths[i], 0) and max(-d_i, 0), respectively.
        if i == 0:
            return -negative <= value <= positive - m*widths[0]
        w, u = weights[i], weights[i-1]
        a = m*widths[i]
        low = max(-negative, -((positive*u - value)//w))
        high = min(positive-a, (value+negative*u)//w)
        for d in range(low, high+1):
            if fits(i-1, value-d*w, widths, m, positive-max(0,d+a), negative+min(0,d)):
                return True
        return False

    zeros = (0,)*n
    for m in range(1, h*weights[-1]//y + 1):
        if fits(n-1, m*y, zeros, m, h, h-m):
            raise ArithmeticError("target collision", h, y, m)

    def cover(x, widths):
        # All numbers x + sum_i t_i*w_i with 0 <= t_i <= widths[i].
        for m in (1, 2):
            if fits(n-1, m*x, widths, m, h, h-m):
                hits[m-1] += 1
                return
        i = widths.index(max(widths))
        if widths[i] == 0:
            raise ArithmeticError("uncovered", h, y, x)
        k = (widths[i]+1)//2
        cover(x, widths[:i]+(k-1,)+widths[i+1:])
        cover(x+k*weights[i], widths[:i]+(widths[i]-k,)+widths[i+1:])

    def blocks(i, x, size, widths):
        # Offsets 0,...,size-1 plus the given higher digit ranges.
        if i == 0:
            cover(x, (size-1,)+widths)
            return
        w = weights[i]
        q, r = divmod(size, w)
        if q:
            blocks(i-1, x, w, (q-1,)+widths)
        if r:
            blocks(i-1, x+q*w, r, (0,)+widths)

    if y > weights[-1]+1:
        blocks(n-1, weights[-1]+1, y-weights[-1]-1, ())
    return hits


if __name__ == "__main__":
    for h, row in ROWS.items():
        if row[0] != 1:
            raise ArithmeticError("unit weight")
        print("h =", h)
        print("k term boxes(m=1) boxes(m=2)")
        for k in range(2, 8):
            print(k, row[k-1], *certificate(h, row[:k-1], row[k-1]), flush=True)
    decrease = ROWS[245][-1] - ROWS[246][-1]
    if decrease <= 0:
        raise ArithmeticError("no decrease")
    print("Decrease", decrease)
