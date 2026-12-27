# FCFS shot-noise queues: exact length and tagged waiting/sojourn distributions for general service requirements; sharp factorial M/M/1 tail

Candidate, provisional priority, independent audit required. No publication or device claim.

## Source
O. Boxma and M. Mandjes, *Shot-noise queueing models*, Queueing Systems 99 (2021)121–159, DOI10.1007/s11134-021-09708-9, https://link.springer.com/article/10.1007/s11134-021-09708-9 and version of record https://pure.tue.nl/ws/portalfiles/portal/190228239/Boxma_Mandjes2021_Article_Shot_noiseQueueingModels.pdf. Open Problem 2.12 printed pp131–132 requests queue-length distribution under FCFS, even M/M/1; credits Koops pp11–12 of ref72 for exact P(N=1). Open Problem 2.13 printed pp132–133 asks for waiting/sojourn distribution under nontrivial shot-noise models; source Eq28–30 already derives the deterministic-arrival workload bookkeeping for this purpose, so credit this identity as prior. Here extend it to stationary Poisson input, obtaining all queue-length probabilities, joint workload-length tails, all tagged waiting/sojourn distributions, generating function, sharp M/M/1 tail and long tagged survival. Standard stationary shot-noise law (including gamma for exponential requirements), Campbell/Mecke, exponential tilting and Laplace method are prior tools. Current repo exact author and DOI search both zero at observed main6bc4cc0; related Brémont shot-noise first-passage packet distinct. Conventional current author/title and question-specific searches returned original article and distinct Cox infinite-server models, no exact solution; indexed specialty exact DOI WRS/Hexagon/LTS/clopen/AIProofWatch/certXiv no matching result surfaced; not exhaustive.

## 1. Queue construction and exact suffix identity
Arrivals are stationary two-sided homogeneous Poisson rate λ>0, independent iid service requirements B>0 a.s., E B finite, service consumed at rate r W(t), r>0, whenever workload W(t)>0, strict FCFS, include currently serving customer in length. Service *time* is not requirement divided by a fixed speed. W decreases between arrivals exponentially and jumps by B; unique stationary workload
W(t)=Σ_{s_i≤t} B_i exp[-r(t−s_i)].
Finite a.s. by E W=λ E B/r. Positive a.s. by infinite past positive requirements. Laplace transform
ω(q)=exp[-λ∫_0^∞ (1−β(qe^{-ru}))du], β(q)=E exp(-qB).
These stationary workload facts already known in source.

Order arrivals backward from t, with sizes B_1,B_2,... and ages 0<A_1<A_2<... . Put S_k=Σ_{j≤k}B_j (S_0=0). Define N(t)=min{k≥1:S_k≥W(t)}. Finite because S_k→∞ a.s. (positive iid). This defines the actual queue state: k−1 youngest jobs have their full requirements, oldest remaining job has residual W−S_{k−1}>0, no earlier job survives. At equality S_k=W, the kth job has its full requirement and the previous older job has just departed; if W=S_{k−1} the correct minimum is ≤k−1. During no-arrival interval W decreases continuously, so jobs successively depart exactly as W crosses thresholds S_j; only head is consumed. At arrival the new job's full B joins the youngest end; workload and all suffix thresholds shift correspondingly. Thus state evolves exactly as FCFS queue, is stationary by shift of underlying marked process, and agrees with any finite-past empty construction in the limit for each deterministic observation time. To see latter, W from past truncation increases to W and thresholds finite. Probability W equals any S_k at fixed time is zero: condition on backward gaps and sizes except the age of latest arrival; W is fixed positive postarrival workload times independent exp(-rA_1), whereas S_k unchanged. Consequently eventually same k under truncation; no equality issue. Pathwise exact identity including ties is
{N≥n}={W>S_{n−1}}.
This choice avoids falsely assigning each shot to the individual residual job; exponential shot contributions are workload bookkeeping only, while physical FIFO allocates all processing to head.

Let Y be stationary postarrival workload, distributed W+B with independent B, by PASTA or independence of prior Poisson history from arrival mark. Given nth backward arrival age t, Y at that arrival is independent of the younger arrivals and age, and has this law (independent backwards Poisson gaps beyond nth). Conditional ages of younger n−1 arrivals iid uniform on (0,t) as unordered points, independent B. Therefore
W=e^{-rt}Y+Σ_{j=1}^{n−1} B_j e^{-r t U_j}, 
S_{n−1}=Σ B_j,
where U_j iid Uniform(0,1). Define D_{t,j}=B_j(e^{rt}−e^{rt(1−U_j)})≥0. Then for every n≥1,
q_n=P(N≥n)
= λ^n/(n−1)! ∫_0^∞ t^{n−1} e^{-λt} E[bar F_Y(Σ_{j=1}^{n−1} D_{t,j})]dt.   (1)
Here bar F_Y(x)=P(Y>x), empty sum 0, q_1=1. Exact probabilities q_n−q_{n+1}. This is a one-dimensional integral in t plus n−1-fold convolution of a specified single-defect variable; it is not an unknown joint stationary law. Defect Laplace transform
d_t(s)=∫_0^1 β(s(e^{rt}−e^{rt(1−u)}))du.
Y transform ω(s)β(s). Ordinary Laplace inversion identifies both distributions for any B, including atoms; alternatively Fourier/Stieltjes convolution. No assumption of density of B. Joint workload-length tail uses same conditioning, replacing argument of bar F_Y by max{ΣD_{t,j}, e^{rt}x−Σ B_j e^{rt(1−U_j)}} for P(N≥n,W>x), giving computable full joint law. Thus workload-conditioned length asked in 2.12 is determined exactly, though no universal asymptotic claim for all heavy tails.

## 2. Tagged waiting and sojourn distributions
For tagged arrival at 0, workload before W_0, after Y=W_0+B; future independent PPP. Cumulative work served by time t equals Y+Σ_{0<s_i≤t}B_i−W(t), monotone continuous. Tagged customer still present iff this is <Y. Waiting not ended iff it is <W_0. Using explicit W(t), both reduce to
P(T_soj>t)=P(Y> Z_t),  P(T_wait>t)=P(W_0>(e^{rt}−1)B+ Z_t),
Z_t=Σ_{0<s_i≤t} B_i (e^{rt}−e^{r s_i}).
Indeed cumulative service=Y(1−e^{-rt})+Σ later B_i(1−e^{-r(t−s_i)}). For wait criterion <W_0=Y−B, rearrange Y>e^{rt}B+Z_t, equivalently W_0>(e^{rt}−1)B+Z_t. Here W_0,B,Z_t are mutually independent. At t=0 both waiting and sojourn survival one (W_0>0). 
Z_t is compound Poisson with mean count λt and iid D_{t,j}; its Laplace transform
E exp(-s Z_t)=exp[-λt(1−d_t(s))].                           (2)
Thus all tagged times determined by known independent marginals (W_0,B,Z_t). They are finite a.s.: choose one future arrival at strictly positive finite s with B>0; its defect diverges as t→∞, whereas Y finite. This exact law generalizes source deterministic-arrival identities Eq28–30. Distinguish waiting threshold from sojourn threshold and never assume ordinary distributional Little's law conditional independence with future arrivals. The (unconditional) stationary mean Little identity E N=λ E T_soj follows by Campbell, possibly infinite for arbitrary heavy requirements.

For 0≤z≤1, exact stationary PGF:
E z^N = 1+(z−1)λ∫_0^∞ exp[-λt(1−z)] P(Y>Z_t^{(λz)}) dt,    (3)
where Z_t^{(λz)} uses tilted future PPP rate λz, same service law. At z=1 take continuous limit, integral possibly infinite; for z<1 converges. Proof pathwise z^N=1+(z−1)Σ_{j=1}^N z^{j−1}. Each arriving tag present now means every younger arrival also present. Campbell insertion of tag at age t, younger count M∼Poisson(λt), event Y>Z_t, and Poisson factor z^M changes rate to λz with scalar exp[-λt(1−z)], yield (3). Also holds z>1 whenever integral finite by Tonelli. For z=0 gives zero correctly since Y>0 and Z at rate0 vanishes, λ∫e^-λt=1.

## 3. Exponential requirements: explicit formulas
Let B exponential rate μ>0. Scale all work by μ; N and times independent of μ because service speed proportional to W. Set α=λ/r>0, y=rt. Workload transform ω(s)=(1+s)^−α, known gamma Γ(α,1) after rescaling. Y∼Γ(α+1,1). Define C_y=e^y−e^{y(1−U)}, U uniform, E unit exponential, D_y=C_y E. Then (1) becomes
q_n= α^n/Γ(n) ∫_0^∞ y^{n−1} e^{-αy} E[Q(α+1,Σ_{j=1}^{n−1}D_{y,j})]dy,    (4)
where Q(a,x)=Γ(a,x)/Γ(a), normalized upper incomplete gamma. D_y has explicit one-variable Laplace transform d_y(s)=∫_0^1(1+s C_y)^{-1}du. In particular
h(y):=y d_y(1)=2y/(1+e^y).                                 (5)
For integer α=m≥1, Q(m+1,x)=e^-xΣ_{k=0}^m x^k/k!, so expectation in (4) is Σ_{k=0}^m (-1)^k/k! (d/ds)^k[d_y(s)^{n−1}] at s=1. No high-dimensional convolution needed. Same derivative formula with exponentiated transform (2) gives tagged sojourn survival, and waiting uses Γ(m,1) and extra independent exponential threshold (e^y−1)E. For real α>0, exact laplace inversion or scalar gamma integration over convolution suffices. These explicit computable formulas give all probabilities and derivatives of PGF when finite.

Reproduce Koops prior P(N=1). Let U_1,U_2 independent Beta(α,1) for the exponentials of two successive backward age gaps. Older postarrival Y gamma(α+1); Y U_2∼Gamma(α) by beta-gamma identity (can verify LT or density). N=1 iff B_1(1−U_1)≥Y U_1 U_2. Conditioning gives E exp[−Γ(α)U_1/(1−U_1)]=E[(1−U_1)^α]=α B(α,α+1)=Γ(α+1)^2/Γ(2α+1), equivalently √π Γ(α+1)/(4^α Γ(α+1/2)) by duplication. For α=1 gives1/2 as source. This verifies normalization.

## 4. Sharp factorial queue-length tail
For fixed α>0, define y_*>1 unique solution (y_*−1)e^{y_*}=1, equivalently y_*=1+W_Lambert(e^-1). Set h_*=2(y_*−1), κ=1/y_*,
g_y= [∫_0^1 C_y/(1+C_y)^2 du]/d_y(1), g_*=g_{y_*}>0.
Then
q_n ~ [α^n h_*^{n−1}/Γ(n)] n^{α−1/2} 
       [e^{-α y_*} g_*^α sqrt(2π y_*)/Γ(α+1)] .            (6)
Hence P(N=n)∼q_n, n q_{n+1}/q_n→α h_*, PGF entire, all moments finite. This is a genuinely sharp all-large-n distributional result, not a tautological path representation.

Proof: Exponential tilt each D_y by exp(-D_y)/d_y(1). Under tilted measure the conditional U density is proportional to (1+C_y)^−1, and given U the variable D_y exponential of rate (1+C_y)/C_y≥1 (at C_y=0 degenerate zero); uniformly stochastically bounded by unit exponential. Its mean equals g_y, continuous positive y>0. Then
E Q(α+1,ΣD)=d_y(1)^{n−1} E_tilt[e^{S} Q(α+1,S)].
For S≥0, e^S Q(α+1,S)=Γ(α+1)^−1∫_0^∞ (S+u)^α e^-u du ≤Cα(1+S^α), and ∼S^α/Γ(α+1) as S→∞. Tilted mean g_y and variance≤2, uniform exponential domination imply S/n−g_y→0 in probability uniformly y in compact subsets of (0,∞), and all positive moments uniformly bounded, with higher moment UI. Thus n^-α tilted expectation→g_y^α/Γ(α+1) uniformly on compact subsets, bounded globally by Cα. Formula (4) now integrand h(y)^{n−1} e^-αy n^α times bounded normalized expectation. Function h smooth positive for y>0, zero at 0 and tends zero infinity, has unique interior maximum solving 1+e^y(1−y)=0. At maximum h_*=2(y_*−1) and −(log h)''=1/y_* because derivative log h is 1/y−e^y/(1+e^y). Outside fixed neighborhood of y_* strict supremum gap and ∫ e^-αy finite, giving exponentially negligible integral. Inside compact neighborhood uniform expectation convergence and ordinary Gaussian Laplace expansion give (6), including exact constant. n vs n−1 in powers only relative 1+o(1). Applying (6) at n and n+1 yields ratio αh_*/n(1+o(1)). 

## 5. Tagged M/M/1 large-time survival
For y=rt→∞ at fixed α, tilted compound Poisson Z_t under e^-Z has rate αy d_y(1)=α h(y)→0; marks tilted as above, uniformly dominated by Exp1. Its normalized tilted law thus converges in all moments to zero, and E_tilt[e^{Z_t}Q(α+1,Z_t)]→1 (bound as before). Original normalization E exp(-Z_t)=exp[-αy+α h(y)]. Hence P(T_soj>t)∼e^-λt. Exact leading coefficient 1, capturing rare long gap without arrivals; tag remains in service whenever no new arrivals, because service speed decreases exponentially with remaining workload. Waiting survival uses independent threshold (e^y−1)E_0 in addition to Z_t and gamma(α) prior workload. Exponential tilt of this threshold has normalization e^-y (since 1+C=e^y), and normalized tilted threshold converges to Exp1. With Z_t tilted tending zero all moments, e^S Q(α,S) expectation converges to E[e^E Q(α,E)]=∫_0^∞ Q(α,x)dx=α. Need domination for α≥1 by polynomial, α<1 bounded by1 from integral representation; uniform exponential bound. Hence P(T_wait>t)∼α e^{-(λ+r)t}. These constants also give finite positive moments for both at fixed α. Waiting and sojourn distinct.

## Limits
Stationary Poisson arrivals, finite positive service requirements, fixed linear rate rW, FCFS. All exact distribution formulas for this entire model; sharp tail only exponential requirements. No general workload-dependent speed or arrival modulation theorem. Source Problem2.13 also mentions deterministic arrival model already partially treated there; no claim all renewal models. Priority and independent audit pending.
