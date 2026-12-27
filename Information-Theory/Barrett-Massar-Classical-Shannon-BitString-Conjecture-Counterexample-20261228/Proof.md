# Classical bit-string generation beats the conjectured asymptotic Shannon bound: exact two-bit minimax and sequential direct sum

Two independent cold mathematical/source audits passed on the exact frozen proof. J. Barrett and S. Massar, Security of Quantum Bit-String Generation, Physical Review A 70, 052310 (2004), DOI10.1103/PhysRevA.70.052310, https://arxiv.org/pdf/quant-ph/0408120v1, latest and only arXiv version. Section II p3 defines correctness and Eq5–7 Shannon security H_A=min over all cheating Alice strategies of Shannon entropy of honest Bob's output, H_B analogous (unconditional output, logarithms base2). For this criterion if the protocol's honest party would abort upon malformed/missing messages, replace abort by independent uniform n-bit output. Section III p5 explicitly conjectures H_A+H_B≤n+o(n) for every classical protocol, even though their own finite elimination construction at four bits reportedly gives H_A≈2.39,H_B≈2.78. We directly use the authors' elimination-game idea, with two-bit blocks and exact minimax, followed by Shannon chain-rule amplification. No claim to invent the finite game or refute source average bias/min-entropy bounds. The companion PRL experiment quant-ph/0408121v2 p3 repeats that classical Shannon asymptotic conjecture but rigorously demonstrates quantum separation for average bias, not this conjectural Shannon ceiling; our result does not invalidate their experiment. We credit standard Shannon chain rule, concavity and majorization.

Priority provisional: broad live repo exact quant-ph/0408120, Barrett Massar bit string, classical bit-string Shannon entropy all zero. Direct title/conjecture/repetition/entropy and registry search returned original, companion experiment and general quantum protocols, no exact sequential direct-sum disproof or two-bit exact fallback analysis. The source's own finite example makes this a particularly natural correction; no priority claimed for finite elimination. No external contact or public edits.

## Theorem

For every n=4m, there is a classical bit-string generation protocol with honest outputs identical and exactly uniform on {0,1}^n satisfying
 H_A=H_B=m K,
 K=25/12+(1/4)log₂ 3 ≈2.47957 >2.
In particular (H_A+H_B)/n=K/2≈1.23979>1, and both separate entropy rates H_A/n=H_B/n=K/4≈.61989>1/2. This contradicts the 2004 asymptotic conjecture with a fixed linear gap. All cheating strategies may be arbitrary adaptive classical strategies, not just independent repetitions. The result concerns the exact unconditional Shannon criterion, not entropy conditional on a cheater's final private view (which is a different security definition), or min-entropy and average bias.

## 1. An exact two-bit block

Let labels be {0,1,2,3}, interpreted as two bits. Three sequential messages eliminate one still-available label: Alice eliminates one initially, Bob eliminates one of the remaining three, Alice eliminates one of the remaining two. The sole surviving label is their output. Every honest elimination is uniform among available labels, with fresh private randomness. Honest output is exactly uniform by label permutation symmetry. For every malformed, out-of-order or missing expected message (including silence when a round ends), the honest receiver uses an independent uniform label for this block, instead of aborting. A fixed round schedule, independent across blocks, means a cheating party cannot defer a round until later-block randomness is revealed; no simultaneous messages or secret shared resource is needed. Honest messages are only these selected labels; after a malformed/missing message honest party can skip the rest of this block, output fallback and proceed to next scheduled block. Honest runs never fall back. This is precisely a protocol with the source's Shannon replacement convention at block level and a definite output even with deliberate nonparticipation.

For any fixed prior history a cheater's pure deterministic strategy suffices to minimize entropy: arbitrary randomized strategies are mixtures of deterministic contingent choices, and Shannon entropy is concave in the finite output distribution. A full deterministic strategy need only specify elimination or invalid/missing message at each reachable branch. All malformed choices can be consolidated as the same independent uniform fallback; no timing or extra transcripts are exposed to future fresh honest randomness.

## 2. Exact H_A for the block (Alice cheats)

If Alice's first message is invalid/missing, honest Bob outputs uniform with entropy2. Otherwise by relabeling suppose Alice first eliminates label0. Bob then eliminates j=1,2,3, each probability1/3, and communicates j. At each branch Alice can force either of the two surviving labels, or issue malformed/missing final message yielding uniform fallback. There are 3³=27 deterministic continuation patterns. The output distribution has denominator12: each valid branch adds count4 to its chosen label, each fallback branch adds count1 to all four labels.

Let m be number of fallback branches.
* If m=0, any fixed label can be selected in at most two branches, so max count≤8. Vector (8,4,0,0) majorizes every four-entry nonnegative count vector of total12 with maximum≤8; it is attainable by choosing one label in both branches when available and another in the remaining branch.
* If m≥2, maximum count≤m+4(3−m)≤6, so the same majorization applies.
* If m=1, maximum count≤9. If maximum≤8, same. Otherwise it is9 and all other counts≥1, so sorted vector exactly (9,1,1,1). Its entropy is strictly higher than that of (8,4,0,0). To verify without decimals, at fixed denominator d the entropy of counts n_i is log₂ d−(1/d)log₂(∏ n_i^{n_i}), where 0^0=1. Here 9^9=387420489 <8^8·4^4=4294967296.

By Schur concavity (or convexity of xlogx), minimum is attained by (8,4,0,0)/12. Hence exactly
 h_A=H(2/3,1/3,0,0)=log₂3−2/3.
This considers selective aborts, not just valid cheating strategies.

## 3. Exact H_B for the block (Bob cheats)

Honest Alice eliminates one label j uniformly, probability1/4. Bob then eliminates one of the remaining three (leaving two labels among which Alice chooses final elimination uniformly), or issues malformed/missing message, causing Alice's independent uniform fallback. There are 4^4=256 deterministic patterns. The output distribution has denominator16: a valid branch adds count2 to each of two retained labels, fallback adds count1 to all four labels.

Let m be number of fallback branches. With t_i the number of valid branches retaining label i, counts are m+2t_i, where t_i≤min(3,4−m) since i cannot survive the first elimination in its own branch.
* If m=0, max count≤6; thus (6,6,4,0) majorizes all possibilities of total16. It is attainable: choose two favorite labels, retain both whenever both survive, and if one is eliminated retain the other plus a fixed third label. This yields probabilities (3/8,3/8,1/4,0).
* If m≥2, max count≤m+2(4−m)≤6, same majorization.
* If m=1, max count≤7 and all counts odd. If max≤6 same majorization; else one count equals7. Two counts cannot both equal7, because each would need its label present in all three valid branches, requiring both labels' distinct initial-elimination branches to be the unique fallback branch. Thus second largest≤5. All counts≥1, so (7,5,3,1) majorizes the remaining possibilities (largest≤7, largest-two sum≤12, largest-three≤15). Its entropy is strictly higher than that of (6,6,4,0) because 7^7·5^5·3^3 <6^12·4^4 (direct integer comparison).

Thus exactly
 h_B=H(3/8,3/8,1/4,0)=11/4−(3/4)log₂3.
All adversarial fallbacks accounted for. The total K=h_A+h_B=25/12+(1/4)log₂3>2 (indeed >25/12 alone). This is exact, not a numerical minimization.

A separate small integer enumeration can reproduce the same values by maximizing the product of count powers over the 27 and 256 patterns. It is optional to the preceding analytic proof; deterministic strategies selecting malformed/missing first Alice's message simply yield entropy2 and do not lower the minimum.

## 4. Sequential direct sum, including adaptive attacks

For completeness prove that concatenating no-abort blocks with disjoint fresh honest randomness and fixed order adds the exact *minimum unconditional Shannon output entropy*. Take any cheating strategy against the honest party on m sequential blocks; it may store arbitrary private state, messages and past outputs, adapt future play to them and correlate its own random choices. Let X_i be the honest block-i output. Conditional on any history of earlier outputs with positive probability, the fresh honest randomness used in block i is independent of that history and the cheater's prior private state. The conditional distribution of that private state can be any mixture; each fixed value induces an allowed single-block cheating strategy with the same honest policy. Thus the conditional output distribution of each block is a mixture of distributions admissible in the isolated block game. By entropy concavity, H(X_i | X_1,…,X_{i−1})≥h of that orientation and cheater role. Conditional on earlier honest outputs unknown to cheater is harmless: it merely changes the mixture over prior states, while fresh randomness remains independent. If cheater permanently stops, honest party supplies fresh independent uniform fallbacks on subsequent blocks, which can only increase their entropies; already frozen outputs of earlier blocks are not modified.

The Shannon chain rule gives H(X_1,…,X_m)≥Σ_i h_i for *every* adaptive attack. Equality attainable by playing each single-block minimizing strategy independently with fresh randomness, yielding independent output distributions. Thus the minimum entropy exactly adds. This is ordinary classical sequential composition for the source's unconditional criterion; no quantum simulation or composable cryptographic definition is claimed.

Use 2m two-bit blocks (n=4m), alternating original role order A,B,A eliminations and its reversed B,A,B orientation. Against cheating Alice the m original blocks have exact min h_A each and the m reversed blocks h_B each; against cheating Bob analogously. Hence both H_A,H_B equal mK. In honest play all blocks produce identical common uniform two-bit outputs independently, hence exact uniform common n-bit string. This proves the theorem. The result along n=4m alone disproves the claimed upper bound n+o(n); optional remaining ≤3 bits by trivial independently assigned tosses alters only O(1), preserving rates for all n.

## 5. Scope

The earlier source already observed finite-size Shannon advantage, but its numerical evidence motivating the universal conjecture studied a single large elimination protocol rather than the sequential direct sum of fixed blocks. We rigorously exploit that distinction with exact two-bit minimax. Source definition H_A and H_B is unconditional distribution of honest output, not conditional secrecy; attacks including random adaptive strategies and selective invalid-message fallbacks are covered. The protocol does not make every individual bit unbiased under cheating, and does not contradict the proved average-bias and min-entropy bounds or classical single-coin impossibility. It does not establish optimal classical Shannon rates, merely an exact achievable rate disproving the universal asymptotic bound. Prior finite elimination and general Shannon identities credited. No cryptographic deployment, commercial-security or experimental claim.
