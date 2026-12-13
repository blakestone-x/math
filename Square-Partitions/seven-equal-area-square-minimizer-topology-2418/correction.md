# Rejected pre-freeze rule: the two- and seven-group split

This is a failure record, **not a proof input**. The preliminary rule charged $C_2(0)$ whenever the seven-group component carried no singleton flags. That would bound the isolated two-group cut at $r(a-y)$. The rule is unsound: absence of a flag in the seven-group component means that a split piece is not a singleton **there**. It does not preclude that piece being the singleton in the other component. The preliminary success report is discarded.

In fact, with eight repaired faces and the count list $(2,7)$, one group of the seven-group component is a double group, and the other six are singletons. The other component lies in the double group, splitting it into two faces. The group of the two-group component not containing its companion is one of these two faces. Therefore:

* If neither $A$ nor $B$ is a singleton of the seven-group component, the double group is $A\cup B$ up to null sets, and **either** may be cut off separately. Require the minimum over both singleton charges and the harmless further relaxation to flag zero.
* If just $A$ is a singleton there, the double group contains $B$ and one ordinary chamber, so the two-group bit may be 2 or 0. Interchange $A,B$ for the other single-bit case.
* If both are singletons there, the double group contains two ordinary chambers, so only flag zero is possible in the other component.

The [corrected gate](large.md) and [checker](eight.py) use the minimum over all compatible nonrepeated bits, never the rejected rule. Exactly four body lists needed replacement under that test. The following SHA-256 values pin each **corrected** complete line of `big7.jsonl`, including its terminating LF. Each line has one body list.

| Line | Key | Corrected SHA-256 |
|--:|:--|:--|
|61|`700:0010111`|`8323e1d524aebd3846430a759843b97a37ee531fdd66652e9defb0e22a3397f6`|
|73|`700:0011011`|`b3bd25354ede190da96563e7627a1d9e69ee69d2daf797a7d017e3d994f5da1b`|
|77|`700:0101011`|`c2bacdd0788430cb91b2fef70e51843005ac6c8d2947c0a4d3d76c86b416bb2f`|
|141|`710:011011`|`50037c642dbc6c898b24b7bdc44a925463157c6d2459d860d020263970d8136f`|

The corrected file SHA-256 is `c6661215cfd02bdfdd2bb1e95c4e644efa7640629c8cc2365975ceb8ac8beb5e`. All four line digests are checked in the cold replay, and every one of the 184 seven-group records is tested against the corrected formula. No preliminary polygon file or reported preliminary margin is used.

