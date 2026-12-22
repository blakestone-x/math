// Standalone exact BigInt fixed-point certificate; node this file.

// Exact rational analytic comparisons.
if(!(43n<44n))throw Error("log bound");
{const x=177n,y=200n,den=120n*y**5n;let num=0n,fac=1n;for(let k=0n;k<=5n;k++){if(k)fac*=k;num+=(120n/fac)*x**k*y**(5n-k)}if(413n*num<=1000n*den)throw Error("exp bound")}
if(4n*413n*587n*60n>=1000n**2n*59n)throw Error("exp ratio");
{const x=12n,y=5n,den=120n*y**5n;let num=0n,fac=1n;for(let k=0n;k<=5n;k++){if(k)fac*=k;num+=(120n/fac)*x**k*y**(5n-k)}if(num<=10n*den)throw Error("log10 bound")}

const result=(()=>{const Q=1n<<42n;
const ceil=(a,b)=>(a+b-1n)/b, mulL=(a,b)=>a*b/Q,mulU=(a,b)=>ceil(a*b,Q),divL=(a,b)=>a*Q/b;
function pow(x,n,mul){let r=Q;while(n){if(n%2)r=mul(r,x);n>>=1;if(n)x=mul(x,x)}return r}
const pL=(x,n)=>pow(x,n,mulL),pU=(x,n)=>pow(x,n,mulU);
function binary(test,lo=0n,hi=Q+1n){while(hi-lo>1n){let x=(lo+hi)>>1n;if(test(x))lo=x;else hi=x}return lo}
function sqrtU(x){if(!x)return 0n;const n=x*Q;let y=1n<<BigInt(Math.ceil(n.toString(2).length/2));while(true){let z=(y+n/y)>>1n;if(z>=y)return y*y===n?y:y+1n;y=z}}
function rootL(x,n){return binary(a=>pU(a,n)<=x)}
function rootU(x,n){if(x===Q)return Q;return binary(a=>pL(a,n)<x)+1n}
function lowerLambda(q,m){let a=rootU(q,m-1),S=Q,ak=Q;for(let k=1;k<m-1;k++){ak=mulL(ak,a);S+=ak}return pL(divL(S,S+pU(a,m-1)),m-1)}
function tLower(ql,qh,J){let L=lowerLambda(qh,2*J);let b=rootL(ql,J-1),star=b*(Q-ql)/(Q-mulL(ql,b));let hU=t=>{let z=Q-mulL(ql,Q-t),sum=Q,tk=Q;for(let k=1;k<J;k++){tk=mulU(tk,t);sum=mulU(sum,z)+tk}return mulU(Q-t,sum)};
if(hU(0n)>=L)return 0n;
return binary(t=>hU(t)<L,0n,star+1n);
}
let checked=0,accepted=0,empty=0,qBins=0,maxD=0,maxQ=0,minGap=Q,worst=null;
function testD(lo,hi,qh,t0,T,J){checked++;const e=Q-lo;
const e2=pU(e,2),ep=pU(e,J-1),eP=pU(e,J-2);
let v=0n;
if(ep){v=divL(T,ep)-e2;if(v<0n)v=0n}
const num=T-pU(e,2*J);
if(num>0n){const b=e+sqrtU(mulU(hi,e)),den=BigInt(J)*ep+BigInt(J*(J-1)/2)*mulU(eP,pU(b,2));if(den){const v2=divL(num,den);if(v2>v)v=v2}}
let rad=mulU(hi,e)-2n*v;
if(rad<0n){empty++;return true}
let C=hi-v+2n*mulU(hi,sqrtU(rad));if(C<0n){empty++;return true}
let R=2n*Q*pL(Q-mulU(qh,pU(hi,2)),J-1),L=qh*BigInt(J-1)*C;
if(100n*L<99n*R){accepted++;const g=(R-L)*Q/R;if(g<minGap){minGap=g;worst={J,lo:lo.toString(),hi:hi.toString(),qh:qh.toString(),t0:t0.toString(),V:v.toString()}}return true}
return false}
function runQ(ql,qh,J,dq){maxQ=Math.max(maxQ,dq);const t0=tLower(ql,qh,J),T=pL(t0,J);let stack=[[0n,Q-t0,0]];while(stack.length){let [lo,hi,d]=stack.pop();maxD=Math.max(maxD,d);if(testD(lo,hi,qh,t0,T,J))continue;if(d>=13||lo+1n>=hi){if(dq>=10||ql+1n>=qh)throw Error("FAIL J="+J+" q="+Number(ql)/Number(Q)+","+Number(qh)/Number(Q)+" d="+Number(lo)/Number(Q)+","+Number(hi)/Number(Q)+" t0="+Number(t0)/Number(Q));const mid=(ql+qh)>>1n;runQ(ql,mid,J,dq+1);runQ(mid,qh,J,dq+1);return}let mid=(lo+hi)>>1n;stack.push([lo,mid,d+1],[mid,hi,d+1])}qBins++}
const base=16n,L0=Q/10n,span=Q-L0,rows=[];
for(let J=2;J<60;J++){let c0=checked,q0=qBins;for(let k=0n;k<base;k++){let ql=L0+k*span/base,qh=L0+(k+1n)*span/base;runQ(ql,qh,J,0)}rows.push({J,checked:checked-c0,qBins:qBins-q0});if(J%10===0){} }
return{Q:Q.toString(),checked,accepted,empty,qBins,maxD,maxQ,minGap:minGap.toString(),worst,rows};
})();
console.log(JSON.stringify(result,null,2));
