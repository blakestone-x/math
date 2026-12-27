// Independent signed-subset-DP determinant and full subset BigInt verification.
'use strict';
const data=[null,[[[0],[1]]],[[[0,1],[1]]],[[[0,1,2],[1]]],
[[[0,1,3,2],[1]]],
[[[0,1,2,3,4],[3,0,1,1]],[[0,2,4,1,3],[2,0,-1,-1]]],
[[[0,1,4,5,2,3],[2]],[[0,1,5,3,4,2],[1]],[[0,2,4,1,5,3],[5]]],
[[[0,1,2,3,6,5,4],[2,0,0,1,1]],[[0,1,4,6,2,5,3],[-3,0,1,-2,-2,1]],[[0,2,5,1,3,6,4],[2,0,-1,1,1,-1]]],
[[[0,1,2,6,7,4,5,3],[3,-2,0,2]],[[0,1,3,7,5,2,6,4],[-4,4,0,-4]],[[0,1,3,7,5,6,2,4],[3,-2,0,2]],[[0,2,5,7,3,1,6,4],[2]]]];
const den=[0,1,1,1,1,5,8,1,4], cycl=[null,[-1,1],[1,1],[1,1,1],[1,0,1],[1,1,1,1,1],[1,-1,1],[1,1,1,1,1,1,1],[1,0,0,0,1]];
const gcd=(a,b)=>b?gcd(b,a%b):a, lcm=(a,b)=>a/gcd(a,b)*b;
const pop=i=>i.toString(2).split('1').length-1;
let checks=0;
for(let n=1;n<=8;n++){
 const zero=()=>Array(n).fill(0n), unit=()=>{let a=zero();a[0]=1n;return a};
 const masks=[...Array(1<<n).keys()], bits=masks.map(m=>[...Array(n).keys()].filter(j=>m>>j&1));
 const red=(f)=>{f=[...f];let q=cycl[n];for(let i=f.length-1;i>=q.length-1;i--){let c=f[i];for(let j=0;j<q.length;j++)f[i-q.length+1+j]-=c*BigInt(q[j])}return f.slice(0,q.length-1)};
 const orbit=(p)=>{let o=new Map;for(let a=0;a<n;a++)if(gcd(a,n)===1)for(let sig of [-1,1])for(let t=0;t<n;t++)for(let s=0;s<n;s++){let q=p.map((_,i)=>(sig*a*p[(a*i+t)%n]+s+n*n)%n);o.set(q.join(','),q)}return Array.from(o.values())};
 const ors=data[n].map(([p,w])=>({o:orbit(p),w:w.map(BigInt)}));
 let L=ors.reduce((L,q)=>lcm(L,BigInt(den[n]*q.o.length)),1n);
 // DP coefficient vectors indexed by used column subsets. Appending a column
 // contributes an inversion for each earlier chosen column greater than it.
 const det=(J,X)=>{const k=J.length;let f=Array(1<<k).fill(null);f[0]=unit();for(let m=0;m<(1<<k)-1;m++){if(!f[m])continue;let i=pop(m);for(let j=0;j<k;j++)if(!(m>>j&1)){let u=m|(1<<j);f[u]??=zero();let eps=pop(m>>(j+1))%2?-1n:1n,e=X[i]*J[j]%n;for(let v=0;v<n;v++)f[u][(v+e)%n]+=eps*f[m][v]}}return f.at(-1)};
 let cnt=0;
 for(let j of masks){
  const accum=Array.from({length:1<<n},zero), J=bits[j], k=J.length;
  for(let {o,w} of ors){let counts=new Map;for(let p of o){let x=J.reduce((m,a)=>m|1<<p[a],0);counts.set(x,(counts.get(x)||0n)+1n)}for(let [x,v] of counts){let factor=v*L/BigInt(den[n]*o.length);for(let e=0;e<w.length;e++)accum[x][e]+=factor*w[e]}}
  for(let x of masks)if(bits[x].length===k){let d=det(J,bits[x]), sq=zero();for(let i=0;i<n;i++)for(let j=0;j<n;j++)sq[(i-j+n)%n]+=d[i]*d[j];let v=red(accum[x].map((a,i)=>a*BigInt(n)**BigInt(k)-L*sq[i]));if(v.some(z=>z!==0n))throw Error('fail n'+n+' J'+j+' X'+x);cnt++;checks++}
 }
 console.log(JSON.stringify({n,orbits:ors.map(q=>q.o.length),count:cnt,den:String(L)}));
}
console.log(JSON.stringify({checks}));
