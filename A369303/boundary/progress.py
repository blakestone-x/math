"""Distances from the exact positions in exchange/trials.txt, at a common scale."""
from verify import DIGITS, marker

# Columns are the old symbolic marker, K from groups and the last reported
# step of that trial since its split. For q=8 use the end of batch 91.
PRIOR = [
    (1969492939597989,388599514,59660409754),
    (1611412131517181,620095980,80136951885),
    (2622421232527282,595784767,76350447677),
    (3633431323537383,571628724,76251360341),
    (4644541424347484,559684162,76996637793),
    (5655451525357585,556941207,77740563864),
    (6766461626365686,556699505,80562273724),
    (7677471727375787,556697791,8801254211200),
]


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    gain = splits = exchanges = 0
    for q, (F,K,t) in enumerate(PRIOR, 1):
        B = q*10**31
        oldX = B-10**28+(F+1)*10**12
        E = (oldX//10**14+1)*10**14
        newX = B-10**27+(int(marker(DIGITS[q-1]))+1)*10**11
        assert oldX < B-10**27 and E+10**14 < newX
        steps = newX-E-K-t
        print('q', q, 'new record', newX-1, 'additional outputs', steps)
        gain += steps
        splits += E-oldX+K
        exchanges += t
    assert splits == 115004406131650 and exchanges == 9328952856238
    print('prior splits', splits, 'exchange', exchanges)
    print('additional outputs', gain)
