# Rank 22, ordinary order 12: exact ten-edge matching theorem

Every connected bridgeless simple cubic graph on 12 ordinary vertices has a ten-edge acyclic matching after subdividing any 15 distinct links once. This is one finite seed class, not an unrestricted rank-22 result.

An exact breadth-first generator exhausts all 85 connected simple cubic order-12 types and retains the 81 bridgeless ones after checking connectivity under every single edge deletion. The exact labeled catalogue is unchanged from the previous order-12 proof. The fixed-weight successor enumerates all 816 choices of 15 of the 18 seed edges on each type.

Out of 66,096 cases, 66,095 give a ten-edge forest matching in the greedy passes and one is settled by the exact deterministic search. Independently, the second program reads the selected endpoints in mask order, recomputes every induced graph from literal subdivided edges, and checks that it is a forest with a perfect matching by removing leaves in matched pairs. It agrees in all 66,096 cases and checks stream and catalogue exhaustion.

```sh
set -eu
g++ -std=c++20 -O3 -Wall -Wextra -pedantic -Werror verify.cpp -o verify
g++ -std=c++20 -O3 -Wall -Wextra -pedantic -Werror audit.cpp -o audit
(ulimit -Sv 180000 -t 40; timeout -k 1 45 ./verify) > fresh-verify.txt
(ulimit -Sv 180000 -t 40; timeout -k 1 45 ./audit) > fresh-audit.txt
cmp verify.txt fresh-verify.txt
cmp audit.txt fresh-audit.txt
echo '86a1c4c0cf10822f00734d3c5572c642099daa22b26e1e3612aca9d580db3454  endpoints.bin' | sha256sum -c
echo '3c83c0a2784bbded65106a3c23db762fc4ee5504263b2d6fdab91dd0076b474f  bridgeless-seeds.txt' | sha256sum -c
```
