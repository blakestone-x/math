# Independent cold audit: ISPU diagonal-entropy Eq9 five-phase Sidon counterexample

Exact9929B candidate Ikeda-Sakumichi-Polkovnikov-Ueda-DiagonalEntropy-Eq9-Conjecture-Disproof-FullPairGapAndExponentialEffectiveDimension-Exact-FivePhase-Sidon-Fourier-Blocks-Laurent-Certificate-Review-20261228.md. Verdict mathematical, finite certificate and primary source PASS. No priority or external peer-review claim.

Direct primary https://arxiv.org/pdf/1303.5471v2: §II physical p2 Assumption1(A) both spectra nondegenerate; (B) equality of ordered nonzero spacings implies identical ordered pair, both spectra. States pure or mixed, arbitrary unitary V and cyclic allowed, time-independent H. §IV p3 Assumption2 total space tensor product equal d≥2 and initial effective dimension (Σρ_nn²)^−1=e^{+O(N)}. §VI p4 Eq9 explicitly conjectures time-mean deficit ≤1−γ_E, and scalar moments over ε∈[0,1]. It says equality for pure state and operation causing numerous transitions, not additional quantified restriction on upper inequality. No locality or bounded-range term for universal setting. Counterexample arbitrary global H/V exactly as assumed, not a claim about local thermal Hamiltonians or second law extensive bounds.

Independent polynomial check: a=(0,1,3,7,12) ten positive differences sorted 1,2,3,4,5,6,7,9,11,12 distinct. c sign vector [1,1,−1,−1,1]. A=P(z)P(z^-1), E q=1 and q∈[0,5] by triangle. For y=1−q/5, tail qΣ_{k≥61}y^k/k≤5 y^61/61 by geometric sum; bound extend q=0 by continuity. Thus E qlogq≥log5−Σ_{k≤60} E(qy^k)/k−5E(y^60)/61. Orthogonality coefficient convolution exact. Independently computed dense BigInt arrays, common denominator 5·60!·25^60 (no author's JS, no gcd recurrence). Confirmed both strict rational bounds and all three log/gamma auxiliary rational tests. Approx diagnostic only: sum=1.1684107 truncated 7 digits, E y^60=.1293588 similarly. Exact lower numerator 262479 at denominator610000. H100>5.187 and e^4.616>101 via positive 31 partial terms, hence γ>H100−ln101>.571>.57. Lower bound .43029> .43>1−γ. Code of independent arithmetic below. All BigInt assertions exact.

Independent quantum reconstruction: B=2^ceil(N/2), L=2^floor(N/2)≥16 for N≥8, D=BL. Active labels fit distinct mod L; eigenvalues at active states α_b+jβ_b with α,β,all extra η rationally independent. Distinct positive square roots of distinct primes linearly independent by sign-change automorphisms. Difference vectors: same-block active cancels α leaving single signed odd/even positive integer difference β, unique by Sidon (including no ambiguity due to a0=0); across blocks active α signs pin both ordered blocks and β coefficients pin labels, zero β uniquely label0; unused endpoints have unique η coordinate with sign and pin paired energy via subtraction. All nonzero ordered differences unique; no issue H'=H cyclic. Pure state normalized c_i/sqrt(5B), Deff=5B exponential, S0=ln(5B) extensive. Fourier block V each L×L unitary by orthogonality, each active input transitions to L final states (exponential). Amplitude after waiting phase e^-iα_b τ times polynomial at e^{i(2πj/L−β_b τ)} divided sqrt(5BL). Probability p=q/D, time averages q individually uniform because β_b≠0; no joint phase independence needed. S_DE'=ln D and entropy deficit weighted (1/D) sum of exact E q log q = same polynomial value at all N. Nonnegative entropy probabilities, zero conventions legitimate. Violates upper even in asymptotic thermodynamic limit by fixed positive constant; source extensive law unaffected. Scalar fractional moment derivative at ε=0 equals E qlogq, dominated since q bounded and q log q continuous at0; Γ derivative1−γ; strict derivative difference gives ε>0 small. Second moment E q²=2−1/5=9/5 from Sidon distinct pair differences or Laurent constant, compatible original second moment bound. No refutation of higher-order nonresonance or diffuse per-output independent phases.

Optional robustness (not needed for printed theorem): generic dense unitaries approximate block V arbitrarily closely for fixed D and make every transition entry nonzero. Uniform in waiting time state trace distance ≤2||ΔV||, so classical diagonal entropy and diagonal-ensemble entropy continuous uniformly by finite-dimensional entropy continuity; strict positive violation persists. No claim dense matrix alone ensures diffuse amplitudes.

Independent checker, JavaScript pseudocode exactly executed (BigInt):
```
const a=[0,1,3,7,12], c=[1n,1n,-1n,-1n,1n];
const A=Array(25).fill(0n);
for(let i=0;i<5;i++)for(let j=0;j<5;j++)A[a[i]-a[j]+12]+=c[i]*c[j];
let Y=A.map(x=>-x);Y[12]+=25n;let B=[1n];let fact=1n;
for(let k=1n;k<=60n;k++)fact*=k;
let denom=5n*fact*25n**60n,num=0n;
for(let k=1;k<=60;k++){
 let BB=Array(B.length+24).fill(0n);
 for(let i=0;i<B.length;i++)for(let j=0;j<25;j++)BB[i+j]+=B[i]*Y[j];
 B=BB;let C=0n;
 for(let j=0;j<25;j++)C+=A[j]*B[12*k+12-j];
 num+=C*(fact/BigInt(k))*25n**BigInt(60-k);
}
let y60=B[720],den60=25n**60n;
let dlog=3n**39n,oddprod=1n;
for(let j=0;j<20;j++)oddprod*=BigInt(2*j+1);
let lognum=0n,logden=dlog*oddprod;
for(let j=0;j<20;j++)lognum+=2n*2n**BigInt(2*j+1)*3n**BigInt(38-2*j)*(oddprod/BigInt(2*j+1));
let Hden=1n;for(let j=1;j<=100;j++)Hden*=BigInt(j);
let Hnum=0n;for(let j=1;j<=100;j++)Hnum+=Hden/BigInt(j);
let Efact=1n;for(let j=1;j<=30;j++)Efact*=BigInt(j);
let EDen=1000n**30n*Efact,ENum=0n,smallfact=1n;
for(let j=0;j<=30;j++){if(j>0)smallfact*=BigInt(j);ENum+=4616n**BigInt(j)*1000n**BigInt(30-j)*(Efact/smallfact)}
// All five tested true:
num*10000n<11685n*denom
y60*10000n<1294n*den60
lognum*10000n>16094n*logden
Hnum*1000n>5187n*Hden
ENum>101n*EDen
```
