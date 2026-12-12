# Rank 28: complete ordinary order 16

The [actual girth audit](../rank24-o16/README.md) proves the one eligible ordinary-girth-at-least-six cubic order-16 seed is ID 791. Subdividing any nineteen links once gives a thirteen-edge acyclic matching, checked here for all $\binom{24}{19}=42,504$ masks. A separate program reconstructs every induced endpoint graph literally and confirms that it is a forest with a perfect matching. No fallback was needed.

```sh
python3 -B run_o16_rank28.py "$PWD/high-seeds.txt" "$PWD/fresh-result"
cmp aggregate.txt fresh-result/aggregate.txt
```

Receipt SHA-256: `bc44a505fc33f50c69131371a5ddbcbbeda4309833e33f29215b9d1a5c3ac574`. Lower ordinary girths follow from the portable switches and sterile contraction to order 14, as in the [rank-28 reduction](../rank28-reduction/README.md).
