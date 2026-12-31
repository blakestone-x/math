// Exact integer exponent diagnostics (not an enumeration of matrix tuples).
function mul(a,b){let r=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)r[i+j]+=a[i]*b[j];return r}
let checks=0;
for(let p of [3,5,7,11,13,17,19,23,29,31])for(let m=2;m<=25;m++){
 let S=Array(m).fill(1),K=(p-1)*(m-1),base=mul(S,Array(K).fill(1));
 let sub=m%2?mul(S,Array.from({length:m-2},(_,i)=>i%2===0?1:0)):mul(Array.from({length:m-1},(_,i)=>i%2===0?1:0),Array(m-1).fill(1));
 for(let i=0;i<sub.length;i++)base[i+1]-=sub[i];
 if(base.some(x=>x<0))throw Error("negative");
 let w=[];for(let i=0;i<base.length;i++)for(let j=0;j<base[i];j++)w.push(i+2*m);
 if(w[p-2]>=m*p)throw Error("bound");
 for(let i=1;i<p-1;i++)if(w[i]-w[i-1]>1)throw Error("gap");
 let t=[0];for(let i=0;i<p-1;i++)t.push(t[i]+w[i]);
 let E=Array.from({length:p*p},(_,n)=>m*(n%p)+t[Math.floor(n/p)]);
 for(let n=1;n<p*p;n++)for(let k=1;k<n;k++){
   checks++;if(E[k]+E[n-k]+(m-1)*k*(n-k)<=E[n])throw Error("proper split");
 }
}
console.log(JSON.stringify({checks,parameters:10*24}));

