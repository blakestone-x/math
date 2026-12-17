# Leaderboard: nuclear masses (rules v1)

Total bits = program bits + data bits, for 2,549 measured masses. Lower is better.

| # | Model | Total bits | Program | Data | Bits per nuclide | Median error (keV) |
|---|---|---|---|---|---|---|
| 1 | `fleet/macro/model.py` | 20,409 | 1,875 | 18,534 | 7.27 | 94.0 |
| 2 | `fleet/macro/model_local_nokinks.py` | 20,546 | 1,597 | 18,949 | 7.43 | 102.0 |
| 3 | `fleet/local/model.py` | 20,809 | 2,564 | 18,245 | 7.16 | 77.2 |
| 4 | `fleet/local/model_ldm.py` | 21,811 | 3,523 | 18,288 | 7.17 | 76.5 |
| 5 | `fleet/coder/model.py` | 22,788 | 2,880 | 19,908 | 7.81 | 126.7 |
| 6 | `fleet/local/model_v1.py` | 23,600 | 4,490 | 19,110 | 7.50 | 84.1 |
| 7 | `fleet/shell/model.py` | 23,643 | 3,362 | 20,281 | 7.96 | 145.6 |
| 8 | `fleet/symmetry/model.py` | 23,827 | 2,969 | 20,858 | 8.18 | 167.7 |
| 9 | `fleet/order/model.py` | 23,862 | 2,919 | 20,943 | 8.22 | 149.4 |
| 10 | `fleet/order/model_v7.py` | 23,862 | 2,919 | 20,943 | 8.22 | 149.4 |
| 11 | `fleet/symmetry/model_mirror.py` | 24,033 | 3,502 | 20,531 | 8.05 | 153.1 |
| 12 | `fleet/order/model_c1.py` | 24,377 | 3,068 | 21,309 | 8.36 | 156.5 |
| 13 | `fleet/order/model_v4.py` | 24,776 | 3,611 | 21,165 | 8.30 | 152.1 |
| 14 | `fleet/symmetry/model_mirrorfit.py` | 25,930 | 4,497 | 21,433 | 8.41 | 199.4 |
| 15 | `fleet/order/model_v1.py` | 27,294 | 3,673 | 23,621 | 9.27 | 174.5 |
| 16 | `fleet/shell/model_fit_shell.py` | 28,659 | 3,127 | 25,532 | 10.02 | 705.0 |
| 17 | `fleet/macro/model_global12.py` | 29,672 | 1,769 | 27,902 | 10.95 | 1,606.4 |
| 18 | `fleet/macro/model_global6.py` | 30,660 | 1,318 | 29,342 | 11.51 | 2,322.4 |
| 19 | `models/ldm_online.py` | 31,527 | 1,878 | 29,649 | 11.63 | 2,370.7 |
| 20 | `models/ldm_static.py` | 32,392 | 891 | 31,501 | 12.36 | 1,734.5 |
| 21 | `models/uniform.py` | 40,833 | 96 | 40,737 | 15.98 | 71,479.0 |

Rejected or failed:

- `fleet/order/model_c2.py`: FileNotFoundError: [Errno 2] No such file or directory: 'fleet/order/model_c2.py'
- `fleet/order/model_tmp.py`: FileNotFoundError: [Errno 2] No such file or directory: 'fleet/order/model_tmp.py'
- `fleet/order/model_v2.py`: FileNotFoundError: [Errno 2] No such file or directory: 'fleet/order/model_v2.py'
- `fleet/order/model_v3.py`: FileNotFoundError: [Errno 2] No such file or directory: 'fleet/order/model_v3.py'
- `fleet/order/model_v5.py`: FileNotFoundError: [Errno 2] No such file or directory: 'fleet/order/model_v5.py'
- `fleet/order/model_v6.py`: FileNotFoundError: [Errno 2] No such file or directory: 'fleet/order/model_v6.py'
