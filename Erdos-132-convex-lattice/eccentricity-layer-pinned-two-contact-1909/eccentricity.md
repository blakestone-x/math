# Eccentricity-layer transfer: every consecutive pair below the diameter

Let S be a finite planar set of n distinct points. Write its
distinct positive distances in decreasing order D₁>⋯>D_r
and the eccentricity of X as max_{Y∈S}|XY|. Fix **any**
3≤k≤r, and put L=D_{k−1}, d=D_k. Partition the sites:

* A: eccentricity strictly larger than L;
* B: eccentricity exactly L;
* I: eccentricity at most d.

**Theorem.** Every site of S has at most two neighbors in B
at distance d. In any list of at least three d-neighbors in
B∪I, the directions fit in an open semicircle and only the
two extremes can belong to B.

Furthermore, take I₁ to be the sites of I incident to a d-pair
in I; let I₀ be the others and ℓ the number of degree-one sites
in the d-graph induced on I. As in the [third-rank case](theorem.md),
write a,b,i₀,i₁ for the sizes of A,B,I₀,I₁, and let c₀ bound the
number of d-neighbors in A at each pin in I₀. With e_A the number
of d-pairs inside A, the same conclusions hold:

* pins outside I₁ have at most two d-neighbors in B∪I₁;
* the d-graph on B∪I₁ has at most b+i₁+ℓ/2 edges;
* the total number of d-pairs is at most
```
         e_A + b+i₁+ℓ/2 + 2a + 2i₀ + min(c₀ i₀, a+i₀).
```

**Proof.** Divide all lengths by L, and throughout the companion
proof read “nonactive” as “in B∪I”. The only properties required
by §1 are that the targets are at most one from every site, no
length occurs between d/L and one, and the diameter is strictly
greater than one. In particular, in a wrapping triangle the pin
is strictly within one of *every* site regardless of its original
layer, by the same convex combination. The equilateral and
two-unit cases both contradict a diameter greater than one,
not any prescribed value of it. In §2 the unit witness exists
precisely as needed for any B target, and the bracketing
nonactive targets remain within one of that witness. In §3 a
witness in I has all its incident lengths at most d/L after
rescaling. Finally the disk count for I₀ uses only the bound
on distances from I₀ to A. This proves all three counts with
no requirement on the number or arrangement of larger lengths.

For k=3 this specializes to the original partition by diameter
and unit incidence. Equivalently, every eccentricity layer other
than the diameter layer has maximum pinned multiplicity two at
the next smaller distinct length, whenever that length exists.
No such claim for all smaller ranks is implied.
