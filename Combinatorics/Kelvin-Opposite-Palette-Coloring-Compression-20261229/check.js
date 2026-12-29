// Exact author checker; run with Node.js.
const q=3, K=1<<q, n=4,N=1<<(n*q);let checks=0,canonical=0,graphs=0,strictE=0,strictV=0,partials=0;
function counts(E,vertex){
 let C=new Int32Array(N),used=[0,0,0,0];
 if(vertex){
  function rec(v,cols){if(v===4){let s=0;for(let j=0;j<4;j++)s|=(1<<cols[j])<<(q*j);C[s]++;return}
   for(let c=0;c<q;c++){if(E.some(([a,b])=>a===v&&b<v&&cols[b]===c||b===v&&a<v&&cols[a]===c))continue;cols.push(c);rec(v+1,cols);cols.pop()}}
  rec(0,[]);
 }else{
  function rec(i){if(i===E.length){let s=0;for(let j=0;j<4;j++)s|=used[j]<<(q*j);C[s]++;return}
   let [a,b]=E[i];for(let c=0;c<q;c++){let bit=1<<c;if((used[a]|used[b])&bit)continue;used[a]|=bit;used[b]|=bit;rec(i+1);used[a]^=bit;used[b]^=bit}}
  rec(0)
 }
 for(let b=0;b<n*q;b++)for(let s=0;s<N;s++)if(s>>b&1)C[s]+=C[s^(1<<b)];
 return C
}
function compress(s,a,b){let t=0;for(let v=0;v<n;v++){let x=(s>>(q*v))&(K-1),A=1<<(v<2?a:b),B=1<<(v<2?b:a);if((x&B)&&!(x&A))x^=A|B;t|=x<<(q*v)}return t}
function canon(s){let t=0;for(let v=0;v<n;v++){let x=(s>>(q*v))&(K-1),r=0;while(x){r+=x&1;x>>=1}let m=(1<<r)-1;if(v>=2)m<<=q-r;t|=m<<(q*v)}return t}
for(let z=0;z<81;z++){
 let r=z,E=[];for(let a=0;a<2;a++)for(let b=2;b<4;b++){let m=r%3;r=Math.floor(r/3);for(let i=0;i<m;i++)E.push([a,b])}
 let C=counts(E,false),V=counts(E,true);graphs++;
 for(let s=0;s<N;s++){
  let t=canon(s);if(C[t]>C[s]||V[t]<V[s])throw Error("canonical failure");canonical+=2;
  for(let a=0;a<q;a++)for(let b=a+1;b<q;b++){let t=compress(s,a,b);if(C[t]>C[s]||V[t]<V[s])throw Error("compression failure");checks+=2;strictE+=C[t]<C[s];strictV+=V[t]>V[s]}
 }
}
console.log({graphs,checks,canonical,strictE,strictV})
