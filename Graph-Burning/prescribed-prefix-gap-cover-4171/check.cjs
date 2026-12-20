'use strict';

function caseCheck(graph,T){
 let n=graph.length,all=(1<<n)-1,balls=Array.from({length:n},(_,v)=>{let r=[1<<v];for(let i=1;i<T;i++)r.push(prop(r[i-1]));return r;});
 function prop(b){let u=b;for(let w=0;w<n;w++)if((b>>w)&1)u|=graph[w];return u;}
 let directMemo=new Map,coverMemo=new Map,visitMemo=new Set,checked=0;
 function direct(i,b){
  if(b===all)return true;if(i>T)return false;
  const key=i+":"+b;if(directMemo.has(key))return directMemo.get(key);
  b=prop(b);if(b===all)return true;
  for(let v=0;v<n;v++)if(!((b>>v)&1)&&direct(i+1,b|(1<<v))){directMemo.set(key,true);return true;}
  directMemo.set(key,false);return false;
 }
 function len(b){let k=0;while(b){b&=b-1;k++;}return k;}
 function cc(b){const d=[];while(b){let a=b&-b;while(true){let a2=prop(a)&b;if(a2===a)break;a=a2;}d.push(len(a));b&=~a;}return d;}
 function cv(m,g){
  g=g.filter(x=>x>0).sort((a,b)=>a-b);if(!g.length)return true;if(!m||g.reduce((a,b)=>a+b,0)>m*m)return false;
  let key=m+":"+g;if(coverMemo.has(key))return coverMemo.get(key);
  let y=false;for(let j=0;j<g.length&&!y;j++){if(j&&g[j]===g[j-1])continue;const h=g.slice();h[j]-=2*m-1;y=cv(m-1,h);}
  coverMemo.set(key,y);return y;
 }
 function visit(i,b,f){
  const key=i+":"+b+":"+f;if(visitMemo.has(key))return;
  visitMemo.add(key);checked++;
  if(direct(i,b)!==cv(T-i+1,cc(all&~f)))throw Error(JSON.stringify({graph,T,i,b,f}));
  if(i>T||b===all)return;
  b=prop(b);visit(i+1,b,f);
  for(let v=0;v<n;v++)if(!((b>>v)&1))visit(i+1,b|(1<<v),f|balls[v][T-i]);
 }
 visit(1,0,0);return checked;
}
function graph(spec){let z=0,a=[];for(const l of spec){const d=Math.abs(l);for(let i=0;i<d;i++)a.push((i>0?1<<(z+i-1):l<0?1<<(z+d-1):0)|(i<d-1?1<<(z+i+1):l<0?1<<z:0));z+=d;}return a;}
function specs(n){if(!n)return [[]];let out=[];for(let q=1;q<=n;q++)for(let s of specs(n-q)){if(s.length&&q<Math.abs(s[0]))continue;out.push([q,...s]);if(q>=3)out.push([-q,...s]);}return out;}
let cc=0,ss=0;
for(let n=1;n<=10;n++)for(let s of specs(n))for(let T=1;T<=4;T++){cc+=caseCheck(graph(s),T);ss++;}
console.log(JSON.stringify({graphHorizonPairs:ss,prefixStates:cc}));
