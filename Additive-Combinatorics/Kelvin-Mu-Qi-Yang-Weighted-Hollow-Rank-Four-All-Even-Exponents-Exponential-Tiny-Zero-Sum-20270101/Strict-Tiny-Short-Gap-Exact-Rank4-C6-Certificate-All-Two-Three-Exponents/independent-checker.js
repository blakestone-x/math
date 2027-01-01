"use strict";
const V=[];for(let i=0;i<3;i++)for(let a of [1,2])for(let b of [1,2]){let u=[0,0,0,b];u[i]=a;V.push(u)}for(let a of [1,2])for(let b of [1,2])for(let c of [1,2])V.push([a,b,c,0]);
const n=20,sums=Array.from({length:81},()=>[]),code=v=>v.reduce((s,x,i)=>s+x*3**i,0),add=(v,w)=>v.map((x,i)=>(x+w[i])%3);
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)sums[code(add(V[i],V[j]))].push((1<<i)|(1<<j));
const all=(1<<20)-1,patterns=[],cnt=new Uint8Array(n);
function gen(i,left,v,odd,used){if(left===0){if(code(v)===0)patterns.push({odd,used,cnt:[...cnt]});return;}for(let j=i;j<n;j++){cnt[j]++;gen(j,left-1,add(v,V[j]),odd^(1<<j),used|(1<<j));cnt[j]--}}
gen(0,6,[0,0,0,0],0,0);
let hist={};for(let x=0;x<81;x++){let v=Array.from({length:4},(_,i)=>Math.floor(x/3**i)%3),Q=sums[code(v.map(t=>(3-t)%3))];if(V.some(w=>code(v)===code(w))){if(Q.length)throw Error("not cap");continue;}let z=Q.length;if(z<3)throw Error("few secants");hist[z]=(hist[z]||0)+1}
console.log(JSON.stringify({size:patterns.length,hist}));
let layouts=0,pre=0,good=0,flagcount=0,bij=0,pairs=0,survive=0;
const bits=x=>{let a=[];while(x){let t=x&-x;a.push(31-Math.clz32(t));x^=t}return a};
for(let a=0;a<17;a++)for(let b=a+1;b<18;b++)for(let c=b+1;c<19;c++)for(let d=c+1;d<20;d++){
layouts++;let light=[a,b,c,d],L=light.reduce((x,j)=>x|(1<<j),0),heavy=bits(all^L);
const safe=(l,h,A)=>sums[code(add(V[l],V[h]))].every(m=>(m&((1<<l)|(1<<h)))!==0||(m&A)!==0);
let partners=light.map(l=>heavy.filter(h=>safe(l,h,L)));if(partners.some(x=>x.length===0))continue;pre++;
let ok=0;for(let mask=0;mask<16;mask++){let A=light.reduce((x,l,i)=>x|((mask>>i&1)<<l),0);if(light.every((l,i)=>heavy.filter(h=>safe(l,h,A)).length>=1+(mask>>i&1)))ok++}if(!ok)continue;good++;flagcount+=ok;
let prohib=new Set;for(let p of patterns){if(!(p.used&L)&&p.cnt.every(x=>x<=5)){if(!p.odd)throw Error("empty odd");prohib.add(p.odd)}}
let order=[],unassigned=all^L,assigned=0;
while(unassigned){let choices=bits(unassigned);choices.sort((x,y)=>{let f=j=>[...prohib].filter(m=>(m&(1<<j))&&!(m&~(assigned|(1<<j)))).length;return f(y)-f(x)||x-y});let j=choices[0];order.push(j);assigned|=1<<j;unassigned^=1<<j}
let forb=order.map((j,i)=>[...prohib].filter(m=>(m&(1<<j))&&bits(m).every(u=>order.indexOf(u)<=i)).map(m=>bits(m^(1<<j))));
let l=light[0],lp=patterns.filter(p=>(p.used&L)===(1<<l)&&p.cnt[l]<=2&&p.cnt.every((v,j)=>j===l||v<=5));let pval=new Uint8Array(20);
function dfs(i,used,span){if(i===16){bij++;let P=partners[0];for(let u=0;u<P.length;u++)for(let v=u;v<P.length;v++){pairs++;let x=pval[P[u]],y=pval[P[v]];if(!lp.some(p=>{let z=0;for(let j of bits(p.odd&~L))z^=pval[j];return p.cnt[l]===1?z===x||z===y:z===(x^y)})){survive++;console.log({light,order,pval:[...pval],x,y})}}return;}let j=order[i],f=0;for(let a of forb[i]){let z=0;for(let u of a)z^=pval[u];f|=1<<z}for(let v=0;v<=span&&v<16;v++){if((used|f)&(1<<v))continue;pval[j]=v;dfs(i+1,used|(1<<v),v===span?span*2:span)}}
pval[order[0]]=0;dfs(1,1,1);
}
console.log(JSON.stringify({layouts,pre,good,flagcount,bij,pairs,survive}));
if(layouts!==4845||pre!==780||good!==60||flagcount!==300||bij!==8640||pairs!==181440||survive!==0)throw Error("count mismatch");
