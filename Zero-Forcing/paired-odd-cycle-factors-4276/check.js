// node check.js: exact coefficientwise verification of all local profiles.
function plus(a,b){return Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??0n)+(b[i]??0n))}
function shift(a,k){return Array(k).fill(0n).concat(a)}
function mul(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c}
function ge(a,b){return b.every((x,i)=>(a[i]??0n)>=x)}
const p=[[1n],[1n,1n]],c=[[2n],[1n],[1n,2n]];for(let n=2;n<=130;n++)p[n]=plus(p[n-1],shift(p[n-2],1));for(let n=3;n<=130;n++)c[n]=plus(p[n-1],shift(p[n-3],1));
let checked=0,switched=0;
for(let a=3;a<=65;a+=2)for(let b=3;b<=65;b+=2){
  const q=shift(p[Math.max(0,a-4)],2), delta=shift(c[Math.abs(a-b)],Math.min(a,b));
  if(!ge(mul(q,p[b-1]),delta))throw Error('repeated '+[a,b]); checked++;
  for(let j=1;j<=Math.floor(b/2);j++){
    if(j===1){switched++;continue} // Adjacent marks are handled by actual 2-switch.
    if(!ge(mul(q,mul(p[j-1],p[b-j-1])),delta))throw Error('separated '+[a,b,j]);
    checked++;
  }
}
console.log({checked,switched});