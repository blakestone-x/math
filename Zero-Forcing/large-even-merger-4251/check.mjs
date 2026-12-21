const p=new Map([[-1,[1n]],[0,[1n]],[1,[1n,1n]]]);
function plus(a,b){return Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??0n)+(b[i]??0n));}
function times(a,b){const r=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)r[i+j]+=a[i]*b[j];return r;}
function shift(a,k,m=1n){return Array(k).fill(0n).concat(a.map(x=>x*m));}
for(let n=2;n<=205;n++)p.set(n,plus(p.get(n-1),shift(p.get(n-2),1)));
const P=n=>p.get(n),C=n=>plus(P(n-1),shift(P(n-3),1));
function dom(a,b){if(b.some((v,i)=>v>(a[i]??0n)))throw Error("coefficient dominance");}
let checked=0;
for(let u=5;u<=101;u+=2)for(let b=3;b<u;b+=2){
 const q=times(P(u-4),P(b-2));
 dom(plus(times(C(u),C(b)),shift(q,2,4n)),C(u+b));
 dom(plus(times(P(u-1),C(b)),shift(q,2,2n)),P(u+b-1));
 dom(plus(times(P(b-1),C(u)),shift(q,2)),P(u+b-1));
 dom(plus(times(P(u-2),C(b)),shift(times(P(u-5),P(b-2)),2)),P(u+b-2));
 checked++;
}
if(checked!==1225)throw Error(checked);
console.log({checked});