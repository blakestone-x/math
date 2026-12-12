'use strict';
const P=[13,26,5,18,31,10,23,2,15,28,7,20,33,12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21], witnesses=[{"left":[0,5,7,10,11,12,15,17,19,20,24,25,26,27,31,33],"right":[4,5,6,10,14,16,17,19,20,21,24,26,27,28,29,32]},{"right":[1,5,7,9,10,11,12,13,20,21,24,25,26,28,31,32],"left":[0,6,7,14,16,17,18,19,20,21,25,26,28,29,31,32]}], checks=(x,m)=>{if(!x)throw Error(m)}, host=g=>[...P.slice(0,g),34,...P.slice(g)], lang=(P,k)=>{let n=P.length,out=new Set; function rec(i,sel){if(sel.length===k){let sorted=sel.slice().sort((a,b)=>a-b),r=new Map(sorted.map((v,i)=>[v,i]));out.add(String.fromCharCode(...sel.map(v=>r.get(v))));return;}for(let j=i;j<=n-(k-sel.length);j++){sel.push(P[j]);rec(j+1,sel);sel.pop()}}rec(0,[]);return out};
function contains(H,w){let k=w.length,n=H.length,lo=[],hi=[],src=[];for(let i=0;i<k;i++){let a=-1,b=-1;for(let j=0;j<i;j++){if(w[j]<w[i]&&(a<0||w[j]>w[a]))a=j;if(w[j]>w[i]&&(b<0||w[j]<w[b]))b=j}lo[i]=a;hi[i]=b}function go(i,s){if(i==k)return src.slice();let a=lo[i]<0?0:H[src[lo[i]]],b=hi[i]<0?35:H[src[hi[i]]];for(let j=s;j<=n-k+i;j++)if(H[j]>a&&H[j]<b){src[i]=j;let v=go(i+1,j+1);if(v)return v}return null}return go(0,0)}
for(let g of [19,20]){
 let L=host(g),R=host(g+1),H=L.filter((_,i)=>i!==g+1);
 for(let [side,I] of Object.entries(witnesses[g-19])){
  checks(I.length===16 && new Set(I).size===16 && I.every((i,j)=>i>=0&&i<34&&(j===0||i>I[j-1]))&&I.includes(g)&&I.includes(g+1),'witness');
  let w=I.map(i=>L[i]),v=I.map(i=>R[i]),old=z=>!!(contains(P,z)||contains(H,z)); checks(old(w)===(side==='left')&&old(v)===(side==='right'),'overlap');
 }
 console.log('edge',g,g+1,': both exclusive old-overlap directions certified at length 16');
}
for(let k=34;k>=30;k--){let b=lang(host(20),k);for(let g of [19,21]){
 let a=lang(host(g),k),both=0;for(let w of a)if(b.has(w))both++;let d=34-k;
 checks(b.size===[1,34,561,5984,46376][d]&&a.size===b.size&&a.size-both===[1,32,496,4960,35960][d],'high layers');
}}
console.log('lengths 30..34: all ten equal-size/exclusive-size checks passed');
for(let [g,n] of [[19,278255],[20,278256],[21,278256]]) checks(lang(host(g),29).size===n,'k29');
console.log('length 29 scores at slots 19,20,21: 278255, 278256, 278256');
