# Independent replay

The independently audited theorem is unchanged. From this directory, run:

```sh
python3 -IB independent-profiles.py . | diff -u independent-profiles.txt -
python3 -IB independent-caps.py | diff -u independent-caps.txt -
python3 -IB independent-polygon.py | diff -u independent-polygon.txt -
```

The tools prefixed here by `independent-` are referred to by their original basenames in the audit memo. The cold author transcript in that memo is byte-identical to `replay.txt`.
