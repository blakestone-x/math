# A sharp golden-ratio threshold for the third-distance middle-contact rule

Let S be a finite set of distinct planar points with three largest
distinct distances D>L>d. Write φ=(1+√5)/2. All angles below
are in degrees.

**Theorem.** If D≤φd, the directions at any pin X to its neighbors
at distance d fit in an arc of width at most 108°. In their angular
order take any three E,W,F. Every site P satisfying |PW|=L has

    max(|PE|,|PF|) = D.                                      (1)

The constant φ is best possible, including for these *actual*
three ranks: examples with D/d arbitrarily close to φ from above
violate (1). This concerns the local middle-target rule with
unrestricted targets, not an example violating a rarity conjecture.

## Proof

Rescale d to 1. We give the argument up to D≤2 sin 55°, to include
a quantitative variant. Put σ=arcsin(D/2)≤55°. Every minor angular
gap is at most 2σ by the chord bound. Unwrap about one target in
[−2σ,2σ]. A difference exceeding 2σ here cannot occur because the
complementary angle is at least 360°−4σ>2σ. This gives an arc of
width at most 2σ, which is at most 108° when D≤φ=2 sin 54°.

Put X at the origin and take E,W,F in order, with angular gaps
2a,2b>0, so s=a+b≤σ. Suppose (1) fails; then |PE|,|PF|≤L.
Write p for the position of P, ρ=|p|>0. For a unit direction v,

    |p−v|≤1  iff  p·v≥ρ²/2>0.

As W is a positive linear combination of E and F with coefficient
sum greater than one, |PW|=L>1 forces at least one extreme to
be farther than 1 from P. Reversing the order if necessary,
|PE|>1, and hence |PE|=L. The equal distances to E and W put
P on their bisector. It cannot be on the positive ray of E+W:
the direction F has a strictly larger angular separation, forcing
|PF|>L. On the negative ray, |PF| cannot also equal L since the
two circles then have three common points. Thus |PF|≤1. This
gives

    0<ρ≤−2 cos(a+2b)=−2 cos(s+b),
    L²=1+ρ²+2ρ cos a.                                        (2)

We have s+b>90°, so b>35° and s>45°. In particular |WF|=2 sin b
is strictly between 1 and |EF|≤D. This is where we use that d
is the actual third rank: |WF|=L. Substitute the upper bound on
ρ into the increasing quadratic in (2); with α=s+b,

    4 sin² b ≤ 1+4 cos α(cos α−cos a)
             = 1−8 cos(s+b) sin s sin b,

or equivalently

    4 sin b sin(2s+b) ≤ 1,
    cos(2s)−cos(2s+2b) ≤ 1/2.                               (3)

Since 180°<2s+2b<4s≤220°, it follows that

    1+t−2t² = cos(2s)−cos(4s) < 1/2,       t=cos(2s).

This is impossible for 45°<s≤54°, when (1−√5)/4≤t<0.
Thus (1) holds whenever D≤φ.

A quantitative consequence in the same normalization: if (1)
fails and D≤2 sin 55°, then for the minimum separation m,

    m ≤ (10/3) [1/2 − (1+T−2T²)],         T=1−D²/2.

Indeed s>54° and a<2s−90°, so 198°<4s−a≤220°. Therefore

    cos(4s)−cos(4s−2a)=−2 sin(4s−a) sin a ≥ (3/5) sin a.

Now use (3), m≤2 sin a, and 1+t−2t²≥1+T−2T² since
T≤t<0. In unscaled notation replace m,D here by m/d,D/d.

## Sharpness

Take any 0<ε≤1°. Set a=ε, b=54°, s=a+b, L=φ and let X be the
origin. Place E,W,F at unit radius with respective arguments
−a,a,a+2b. Put

    ρ=√(L²−sin² a)−cos a,       P=(−ρ,0).

Here 0<ρ<1: the quadratic in (2) takes values 1 and 2+2 cos a
at zero and one, bracketing L². We have |PE|=|PW|=|WF|=L.
Also 4 sin b sin(2s+b)<1, since equality holds at ε=0 and
the sine decreases as the angle increases from 162° to 164°.
Reversing the algebra of (3), with −2 cos(s+b)>0 and the
quadratic strictly increasing, gives ρ<−2 cos(s+b). Thus
|PF|<1. Finally |EW|<1, |XP|<1, and |EF|=2 sin s>φ. The three
largest lengths of the five distinct points are exactly
2 sin s, φ and 1. They violate (1) and their diameter tends
to φ as ε tends to zero.
