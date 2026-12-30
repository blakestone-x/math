const result=(()=>{
function rank(vs){let b=[];for(let x of vs){while(x){let i=31-Math.clz32(x);if(b[i])x^=b[i];else{b[i]=x;break}}}return b.filter(Boolean).length}
function* choose(v,k,i=0,cur=[]){if(!k){yield cur;return}for(let j=i;j<=v.length-k;j++)yield* choose(v,k-1,j+1,[...cur,v[j]])}
function canon(T){let b=Infinity;for(let x of T){let m=0;for(let y of T)m|=1<<(x^y);b=Math.min(b,m)}return b}
function* cyc(m,s,divs=Array.from({length:m},(_,i)=>i+1).filter(d=>m%d===0),i=0,arr=[]){if(i===divs.length){if(!s)yield arr;return}let d=divs[i];for(let n=0;n*d<=s;n++)yield* cyc(m,s-n*d,divs,i+1,[...arr,[d,n]])}
function fac(n){let a=1n;for(let i=2;i<=n;i++)a*=BigInt(i);return a}
function aut(T){return T.reduce((a,[d,n])=>a*BigInt(d)**BigInt(n)*fac(n),1n)}
// Each irreducible is given by polynomial bits, degree, root order, multiplicity. Include invisible f factors for impossible embeddings.
let mods=[[3,1,1],[7,2,3],[11,3,7],[13,3,7],[19,4,15],[25,4,15],[31,4,5]];
function gcd(a,b){return b?gcd(b,a%b):a}function lcm(a,b){return a*b/gcd(a,b)}
let rows=[],checks=0;
function* types(k,i=0,a=[]){if(i===mods.length){if(k===0)yield a;return}let d=mods[i][1];for(let n=0;n*d<=k;n++)yield* types(k-n*d,i+1,[...a,n])}
for(let k=1;k<=4;k++)for(let a of types(k)){
let m=1,basis=[],offset=0;for(let f=0;f<mods.length;f++){let [pol,d,o]=mods[f];for(let i=0;i<a[f];i++){m=lcm(m,o);for(let h=0;h<d;h++)basis.push((h+1<d?1<<(h+1):pol^(1<<d))<<offset);offset+=d}}
let g=x=>basis.reduce((y,b,i)=>x>>i&1?y^b:y,0),V=Array.from({length:(1<<k)-1},(_,i)=>i+1),S=Array.from({length:k+1},(_,s)=>[...choose(V,s)].filter(T=>rank(T)===s&&T.every(x=>T.includes(g(x)))));
function count(T,S,aug=false,triv=false){let mult=mods.map(([p,d,o])=>S.reduce((v,[z,n])=>v+(z%o===0?n:0),0)+(T?T.reduce((v,[z,n])=>v+(z%o===0?n:0),0):0));if(aug)mult[0]--;if(triv)mult[0]++;let total=0;for(let i=0;i<mult.length;i++)total+=mult[i]*mods[i][1];let size=S.reduce((v,[z,n])=>v+z*n,0)+(T?T.reduce((v,[z,n])=>v+z*n,0):0)-(aug?1:0)+(triv?1:0);if(total!==size)return 0n;let p=1n;for(let i=0;i<mult.length;i++){let d=mods[i][1];if(mult[i]>a[i])return 0n;for(let j=0;j<mult[i];j++)p*=2n**BigInt(d*a[i])-2n**BigInt(d*j)}return p}
let cmp=(actual,exp,tag)=>{checks++;if(BigInt(actual)!==exp)throw Error(JSON.stringify({k,a,actual,exp:String(exp),tag}))};
for(let s=0;s<=k;s++){let e=0n;for(let S0 of cyc(m,s))e+=count(null,S0)/aut(S0);cmp(S[s].length,e,['L',s]);if(s<k){let act=V.filter(x=>g(x)===x).reduce((z,x)=>z+S[s].filter(T=>rank([x,...T])===s+1).length,0),ee=0n;for(let S0 of cyc(m,s))ee+=count(null,S0,false,true)/aut(S0);cmp(act,ee,['B',s])}}
for(let t=3;t<=k+1;t++){let seen=new Map();for(let A of choose(V,t-1))if(rank(A)===t-1){let T=[0,...A],c=canon(T);if(!seen.has(c)&&canon(T.map(g))===c)seen.set(c,A)}for(let s=0;s<=k+1-t;s++){let act=0;for(let A of seen.values())act+=S[s].filter(T=>rank([...A,...T])===t-1+s).length;let ee=0n;for(let T0 of cyc(m,t))for(let S0 of cyc(m,s))ee+=count(T0,S0,true,false)/(aut(T0)*aut(S0));cmp(act,ee,['C',t,s])}}
rows.push({k,m,a});
}
return {types:rows.length,checks,rows};
})();
console.log(JSON.stringify(result));
if(result.types!==15||result.checks!==175)throw Error('coverage');

