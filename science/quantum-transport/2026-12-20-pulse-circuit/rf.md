# A real-signal radio-frequency test of the proposed routing

## 1. Two tones can reject the model

Use a calibrated vector network analyzer with a 50-ohm reference at the device plane. Use ports $1,2,3,4=L,A,B,R$ and match every port other than the single driven input, including both probe ports. Here the letter $R$ labels the right lead. Use **linear power fractions** $|S_{ji}|^2$ for input $i$ and output $j$. The exact passive RF design is given below. All data are synthetic.

Measure $1\to2$ near 5 GHz. Moving by only 8,256 Hz takes the predicted response from a null to a peak. An initially flat readout can miss both. Use the first two rows for a quick rejection test. The next two independently test the shifted contact and the internal contact.

| Input to output | Center in Hz | Ideal power over the whole band | Reject on this reading |
|---|---:|---:|---:|
| 1 to 2 | 5,000,000,000 | below $3.38\times10^{-10}$ | $\ge0.001001$ |
| 1 to 2 | 5,000,008,256 | above 0.99996316 | $\le0.98895$ |
| 1 to 2 | 5,020,043,091 | above 0.99968435 | $\le0.9886$ |
| 2 to 3 | 5,100,999,900 | above 0.99999999 | $\le0.98899$ |

The test assumes each tone, including its frequency uncertainty and any power averaging, stays within **25 Hz** of the indicated center. Allow at most 0.001 additive error in each reported power fraction, and allow an independent fraction between zero and 1% of transmitted power to return incoherently to its input at each frequency. Thus the lower test bound for an ideal lower bound $b$ is $0.99b-0.001$. The upper bound increases by 0.001. If those budgets cannot be demonstrated, report an inconclusive test. The null criterion needs an absolute error budget at low power, even if the instrument display uses decibels.

One rejection contradicts that routing model and the stated error assumptions jointly. Passing all four measurements does not certify the full spectrum, internal thermalization, transit times, autonomous pulsing, conversion efficiency or loss physics. No RF experiment has been performed.

## 2. A real, causal four-port

A direct frequency translation of a complex amplitude need not respect the symmetry of a real impulse response. Instead start from the [26-pole circuit](rational.md) and change variables separately at the three centers. Set $f_0=5\times10^9$ Hz, $F=10^7$ Hz and write
$$
 E(f)=\frac{f^2-f_0^2}{2Ff},\qquad
 f_i=i F+\sqrt{f_0^2+i^2 F^2},\qquad
 F_i=\frac{2F}{1+f_0^2/f_i^2},\qquad
 X_i(f)=\frac{f^2-f_i^2}{2F_i f}.
$$
Use $i$ here as a real index. Thus $E(f_i)=i$, $X_0=E$, and $X_i$ and $E-i$ have the same first derivative at $f_i$.

Use the central matrix $B(E(f))$ of the rational proof exactly. The map $f\mapsto E$ takes the upper half-plane into itself. This matrix is proper with $20$ determinant poles since the ten poles of $B$ each have two lower preimages counting multiplicity. Its apparent singularity at zero is removable. It obeys $B(E(-f))=\overline{B(E(f))}$ on the real axis by parity of $P$ and $W$ and the specific five lower factors.

On the side pairs $L,A$ and $R,B$, in those respective orders, use $i=2$ and $i=-2$. Use the two-port $U$ of the same proof, with the real polynomials now given by
$$
 \begin{aligned}
 p_i(f)&=(f^2-f_0^2)^2(f^2-f_i^2)^2,\\
 q_i(f)&=f^2\left[(2aF)^2(f^2-f_i^2)^2+(2bF_i)^2(f^2-f_0^2)^2\right].
 \end{aligned}
$$
Then $q_i/p_i=a^2/E(f)^2+b^2/X_i(f)^2$. Use the monic degree-eight lower spectral factor of $p_i^2+q_i^2$ as denominator. There are no real zeros, and each lower root $z$ is paired with $-\bar z$ by the even real coefficients. Thus each two-port is proper, stable, unitary on the real line and respects real-signal symmetry.

Place both side matrices in $V$ in the same port order as before and form $V^\top\operatorname{diag}(-1,B,-1)V$. This gives a reciprocal lossless rational four-port with **52 determinant poles**, counting $20+2(8+8)$. The positive-frequency values are part of an exact real-signal scattering law. Its impulse response is causal in the upper-half-plane convention. The exported file conjugates the full matrix on real frequencies for engineering phasors $\exp(+j\omega t)$.

## 3. Which feature of the mathematical circuit is reproduced?

On 4.8 to 5.2 GHz, every off-diagonal power fraction differs from that of the mathematical circuit at $E(f)$ by less than $2.3\times10^{-8}$. This comparison does not apply to phases. To see it, put $t=f_0/f_i$. For either side index,
$$
    L_i=\frac{X_i}{E-i}=\frac{1+t^2}{2}\frac{f+f_i}{f+t^2 f_i},
    \qquad L_i-1=\frac{(t^2-1)(f-f_i)}{2(f+t^2 f_i)}.
$$
Use the continuous value at $f=f_i$. We have $|1-t^2|<0.0081$, $f+t^2 f_i>9.7$ GHz and $|f-f_i|\le2F|E-i|$. Thus $|L_i-1|<8.4\times10^{-6}|E-i|$ off the zero and $|L_i^{-2}-1|\le1.7\times10^{-5}|E-i|$ throughout, since $|E-i|<23$.

Let $Y=a^2/E^2+b^2/(E-i)^2$. If $|E-i|\ge b$, the change in $Y$ is at most $1.7\times10^{-5}b$ and the derivative of $y=Y^2/(1+Y^2)$ is bounded by one. If $|E-i|<b$, the relative change in $Y$ is bounded by $1.7\times10^{-5}b$ and the derivative of $y$ with respect to $\log Y$ is bounded by $1/2$. Both estimates give $|\Delta y|<5.3\times10^{-9}$, including removable cases by continuity. The six probability formulas (1) of the rational proof apply with both modified side fractions. Their changes are bounded by four times this amount.

## 4. Verification and files

The [tone checker](tones.py) uses integer square roots and rational endpoints to cover the whole continuous frequency intervals, without taking the exported file as input. Both $X_i$ and $E$ are increasing functions of positive frequency. To bracket $X_i$ at each endpoint vary $f_i$ over its rational enclosure. In the expanded expression $(f^2-f_i^2)(1+f_0^2/f_i^2)/(4Ff)$ this dependence is decreasing. Apply monotonicity on either side of the maximum of $4Y^2/(1+Y^2)^2$ and the explicit diagonal factor $|1+r|^2/4$ of the central stage. The internal band uses $t(1-y)(1-y_-)$ directly.

Use Python 3 with mpmath and NumPy. The last flag adds an optional independent file read with scikit-rf. Supply a new output directory.

~~~sh
python3 -B tones.py
python3 -B rf.py targets --skrf
python3 -B response.py targets/pulse52.s4p
~~~

See the [calculated frequency response](response.pdf). Rebuilding the plot with [response.py](response.py) needs Matplotlib.

The [exporter](rf.py) builds the amplitude from its complex factors, separately checks the probability formulas and writes pulse52.s4p and pulse52.csv. The latter lists pole frequencies before engineering conjugation. The grid covers 4.8 to 5.2 GHz, with additional close spacing about the five centers and the four test tones. For the side roots it solves a quartic in a shifted squared frequency using 82-digit arithmetic. Its tests are numerical. The optional trace delay estimate sums $m/(\pi|\Im z|)$ over the listed poles of multiplicity $m$. This is an upper estimate from summing the individual phase-derivative maxima, with no claim that they occur together.

Compare the [exact frequency brackets](tones.txt) and [numerical file checks](rf.txt). Hardware synthesis, component tolerance, resonator quality factors and packaging are open. The 52-pole network is a simulated RF test target for the power fractions of the scattering law. It is not being used in place of the 26-pole circuit in the inventory proof.
