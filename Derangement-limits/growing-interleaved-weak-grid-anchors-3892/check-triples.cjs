"use strict";
function* words(m,k,a=[]){if(!m){yield a.slice();return}for(let i=0;i<k;i++){a.push(i);yield*words(m-1,k,a);a.pop()}}
function* cuts(m,D,a=[]){if(!D){yield a.slice();return}for(let i=a.at(-1)??0;i<=m;i++){a.push(i);yield*cuts(m,D-1,a);a.pop()}}
function construct(w,c,k){
 const seq=Array.from({length:k},()=>[]);let rank=0,h=0;
 for(let i=0;i<=w.length;i++){
  while(h<c.length&&c[h]===i){seq[k-1].push(rank+3,rank+2,rank+1);rank+=3;h++}
  if(i<w.length)seq[w[i]].push(++rank);
 }return seq.flat();
}
function decode(p,k,D){
 const gone=new Set(), anchors=[], boundary=[];
 for(let i=0;i+1<p.length;i++){
  if(p[i]<p[i+1])continue;
  let j=i;while(j+1<p.length&&p[j]>p[j+1])j++;
  if(j-i===2){for(let l=i;l<=j;l++)gone.add(l);anchors.push(p[j]);}
  else if(j-i===3){boundary.push(i);for(let l=i+1;l<=j;l++)gone.add(l);anchors.push(p[j]);}
  else if(j-i===1)boundary.push(i);
  else return null;
  i=j-1;
 }
 if(anchors.length!==D||boundary.length!==k-1)return null;
 const w=[];let seen=0;
 p.forEach((v,i)=>{if(!gone.has(i))w.push([v,seen]);if(boundary.includes(i))seen++;});
 return [w.sort((a,b)=>a[0]-b[0]).map(x=>x[1]),anchors.map((v,h)=>v-1-3*h)];
}
const files=[[2,9,4],[2,7,7],[3,8,3],[3,6,5]];
let records=0,good=0,repeatedGood=0,merged=0,outputs=0;
for(const[k,m,D]of files){
 const O=new Set(),G=new Set();
 for(const w of words(m,k))for(const c of cuts(m,D)){
  const p=construct(w,c,k),s=p.join(",");O.add(s);records++;
  const half=Math.floor(m/2), enough=[...Array(k).keys()].every(j=>w.slice(0,half).includes(j)&&w.slice(half).includes(j));
  if(!enough)continue;
  if(JSON.stringify(decode(p,k,D))!==JSON.stringify([w,c]))throw Error("decode");
  if(!w.slice(0,c[0]).includes(k-1))merged++;
  if(G.has(s))throw Error("collision");G.add(s);good++;
  if(c.some((x,i)=>i>0&&x===c[i-1]))repeatedGood++;
 }outputs+=O.size;
}
console.log({records,good,repeatedGood,merged,outputs});
