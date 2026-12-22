// Exact BigInt interval certificate; supersedes 2046 (sharper log bound).
const result=(()=>{const Q=1n<<32n;const ceil=(a,b)=>(a+b-1n)/b,mL=(a,b)=>a*b/Q,mU=(a,b)=>ceil(a*b,Q),dU=(a,b)=>ceil(a*Q,b),dL=(a,b)=>a*Q/b;
function pow(x,n,m){let r=Q;while(n){if(n%2)r=m(r,x);n>>=1;if(n)x=m(x,x)}return r}
const pL=(x,n)=>pow(x,n,mL),pU=(x,n)=>pow(x,n,mU);
function bin(test,lo=0n,hi=Q+1n){while(hi-lo>1n){let x=(lo+hi)>>1n;if(test(x))lo=x;else hi=x}return lo}
function sqrtU(x){if(!x)return 0n;const n=x*Q;let y=1n<<BigInt(Math.ceil(n.toString(2).length/2));while(true){let z=(y+n/y)>>1n;if(z>=y)return y*y===n?y:y+1n;y=z}}
function lambda(q,m){let a=q===Q?Q:bin(x=>pL(x,m-1)<q)+1n,S=Q,ak=Q;for(let k=1;k<m-1;k++){ak=mL(ak,a);S+=ak}return pL(dL(S,S+pU(a,m-1)),m-1)}
function pol(q,r,J,l,upper){const mul=upper?mU:mL,pow=upper?pU:pL,z=Q-(upper?mL:mU)(q,Q-r),tl=pow(r,l),t=pow(r,l+1);let P=Q,tk=Q;for(let k=1;k<l;k++){tk=mul(tk,r);P=mul(P,z)+tk}let S=mul(Q-r,tl+P),B=t+mul(Q-q,S);if(B>Q)B=Q;return{S,B,t}}
function normGain(q,r,J,l){let {S,B,t}=pol(q,r,J,l,true),sum=Q,tk=Q;for(let k=1;k<J;k++){tk=mU(tk,t);sum=mU(sum,B)+tk}return mU(S,sum)}
let pass=[],fail=[],checked=0,maxD=0;
function pair(J,l){let L=l+1,m=J*L,alpha=ceil(Q,BigInt(l)),beta=ceil(BigInt(l)*Q,BigInt(L)),C=ceil(BigInt(l)*Q,BigInt(2*L*J))+ceil(BigInt((J-1)*l*l)*Q,BigInt(J*(l*l-1)));let stack=[[0n,Q,0]],bins=0,cache=new Map();
while(stack.length){let [ql,qh,depth]=stack.pop();checked++;maxD=Math.max(maxD,depth);
if(10n*qh<=Q&&27n*BigInt(J)*qh<=Q){bins++;continue} // qJ<=.03 proposed extension
const safe=r=>{let t=pL(r,L);if(t<Q/2n)return false;let w=Q-t,x=BigInt(J)*mU(qh,w),k=dU(w,mL(t,t)),logFac=Q+ceil(w,2n)+ceil(dU(pU(w,2),t),3n),kl=mU(w,pU(logFac,2)),sr=sqrtU(alpha+mU(beta,kl))+sqrtU(k),V=ceil(mU(beta,mU(sr,sr))*BigInt(J-1),BigInt(J));return mU(x,V+mU(C,kl))<Q};
let r0=bin(r=>!safe(r))+1n,loPol=pol(qh,r0,J,l,false),hiPol=pol(ql,r0,J,l,true),ok=false;
if(r0<=Q&&hiPol.B){let v=dL(loPol.t,hiPol.B),sum=Q,tk=Q;for(let k=1;k<J-1;k++){tk=mL(tk,v);sum+=tk}let monotone=mL(dL(loPol.S,hiPol.B),sum)>=Q;
let lam=cache.get(qh);if(lam===undefined){lam=lambda(qh,m);cache.set(qh,lam)}
if(monotone&&normGain(ql,r0,J,l)<lam){ok=true;bins++}}
if(ok)continue;
if(depth>=18||bins>20000)return{J,l,bins,depth,ql:ql.toString(),qh:qh.toString(),r0:r0.toString()};
let mid=(ql+qh)>>1n;stack.push([ql,mid,depth+1],[mid,qh,depth+1]);
}
return{J,l,bins,pass:true}}
for(let J=4;J<60;J++){for(let l=2;l<=J-2;l++){let v=pair(J,l);if(v.pass)pass.push(v);else fail.push(v)}}
return{Q:Q.toString(),checked,maxD,pass,fail};})();
console.log(JSON.stringify(result,null,2));
