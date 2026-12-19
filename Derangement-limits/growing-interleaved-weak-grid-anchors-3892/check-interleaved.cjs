"use strict";
function* words(m,k,v=[]){if(v.length===m){yield v;return}for(let j=0;j<k;j++)yield*words(m,k,[...v,j]);}
function* cuts(m,D,v=[]){if(v.length===D){yield v;return}for(let i=v.at(-1)??0;i<=m;i++)yield*cuts(m,D,[...v,i]);}
function construct(w,c,blocks,k){
 const stage=Array.from({length:k},()=>[]);let rank=0,h=0;
 for(let i=0;i<=w.length;i++){
  while(h<c.length&&c[h]===i){
   const at=Array.from({length:k},()=>[]);
   for(const j of blocks[h])at[j].push(++rank);
   for(let j=0;j<k;j++)stage[j].push(...at[j].reverse());
   h++;
  }
  if(i<w.length)stage[w[i]].push(++rank);
 }return stage.flat();
}
function decode(p,k,sizes,blocks){
 const gone=new Set(),seams=new Set(),pins=Array.from({length:k},()=>[]);
 const mark=(a,b,j)=>{pins[j].push(Math.min(...p.slice(a,b+1)));for(let i=a;i<=b;i++)gone.add(i);};
 let stage=0;
 for(let i=0;i+1<p.length;i++){
  if(p[i]<p[i+1])continue;
  let j=i;while(j+1<p.length&&p[j]>p[j+1])j++;
  const len=j-i,iso=sizes.findIndex(x=>x-1===len),sing=sizes.indexOf(len);
  if(iso>=0){if(iso!==stage)throw Error("wrong block stage");mark(i,j,iso);}
  else if(len===1){seams.add(i);stage++;}
  else if(sing>=0){if(sing===stage){mark(i,j-1,stage);seams.add(j-1);}else if(sing===stage+1){mark(i+1,j,stage+1);seams.add(i);}else throw Error("wrong single");stage++;}
  else {if(len!==sizes[stage]+sizes[stage+1]-1)throw Error("wrong double");mark(i,i+sizes[stage]-1,stage);mark(i+sizes[stage],j,stage+1);seams.add(i+sizes[stage]-1);stage++;}
  i=j-1;
 }
 if(stage!==k-1)throw Error("seam count");
 let st=0;const v=[];p.forEach((x,i)=>{if(!gone.has(i))v.push([x,st]);if(seams.has(i))st++;});
 let earlier=0;const n=Array(k).fill(0),c=[];
 for(const B of blocks){const at=[...new Set(B)].map(j=>pins[j][n[j]++]);c.push(Math.min(...at)-earlier-1);earlier+=B.length;}
 return [v.sort((a,b)=>a[0]-b[0]).map(x=>x[1]),c];
}
let records=0,good=0,doubleTouch=0;
for(const [k,m,templates] of [[2,8,[[0,1],[0],[1],[1,0]]],[3,6,[[2,1,0],[0,2],[1]]],[2,7,[[0,1],[1,0],[0,1],[0,1]]]]){
 const sizes=Array.from({length:k},(_,j)=>4**(j+1));
 const blocks=templates.map(js=>{const out=[];for(let i=0;i<Math.max(...sizes);i++)for(const j of js)if(i<sizes[j])out.push(j);return out;});
 const O=new Set();
 for(const w of words(m,k)){
  const mid=Math.floor(m/2),enough=sizes.every((_,j)=>w.slice(0,mid).includes(j)&&w.slice(mid).includes(j));
  for(const c of cuts(m,templates.length)){
   records++;if(!enough)continue;
   const p=construct(w,c,blocks,k),s=p.join(",");
   if(O.has(s)||JSON.stringify(decode(p,k,sizes,blocks))!==JSON.stringify([w,c]))throw Error("collision or wrong decode");
   O.add(s);good++;
   let len=0;for(let i=1;i<p.length;i++){len=p[i-1]>p[i]?len+1:0;if(sizes.some((s,j)=>len===s+sizes[j+1]-1)){doubleTouch++;break;}}
  }
 }
}
console.log({records,good,doubleTouch});
