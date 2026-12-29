/* Exact Schur hypergraph CSP checker. Run with node (no dependencies). */

function solver(lo,hi,colors=4,initial=null,maxNodes=2e7,all=false){
 const n=hi-lo+1,edges=[],inc=Array.from({length:n},()=>[]);
 for(let x=lo;x<=hi;x++)for(let y=x;y+x<=hi;y++){let e=x==y?[x-lo,x+y-lo]:[x-lo,y-lo,x+y-lo];let id=edges.length;edges.push(e);for(let v of e)inc[v].push(id)}
 let D=new Uint8Array(n).fill((1<<colors)-1),trail=[],nodes=0,sols=[],aborted=false;
 function set(v,m,Q){if(D[v]===m)return true;trail.push([v,D[v]]);D[v]=m;if(!m)return false;if((m&(m-1))===0)Q.push(v);return true}
 function prop(Q){for(let p=0;p<Q.length;p++){let v=Q[p],k=D[v];for(let id of inc[v]){let e=edges[id],same=0,w=-1;for(let j of e){if(D[j]===k)same++;else w=j}if(same===e.length)return false;if(same===e.length-1&& D[w]&k){if(!set(w,D[w]&~k,Q))return false;}}}return true}
 function undo(t){while(trail.length>t){let [v,m]=trail.pop();D[v]=m}}
 const pop=m=>m.toString(2).split('1').length-1;
 if(initial){let Q=[];for(let [i,c] of initial){if(!set(i-lo,1<<c,Q))return {sols,nodes,aborted}}if(!prop(Q))return {sols,nodes,aborted}}
 else{let Q=[];set(0,1,Q);if(!prop(Q))return {sols,nodes,aborted}}
 function go(){if(++nodes>maxNodes){aborted=true;return true}let v=-1,best=5,score=-1,used=0;for(let i=0;i<n;i++){let m=D[i],p=pop(m);if(p===1){used|=m;continue}let s=0;for(let id of inc[i]){let e=edges[id]; if(e.some(j=>j!==i&&(D[j]&(D[j]-1))===0))s+=2;else s++}if(p<best||p===best&&s>score){best=p;score=s;v=i}}
 if(v<0){sols.push(Array.from(D,x=>Math.log2(x)));return !all}
 let m=D[v],unused=m&~used; if(unused)m=(m&used)|(unused&-unused);
 while(m){let k=m&-m;m^=k;let t=trail.length,Q=[];if(set(v,k,Q)&&prop(Q)&&go())return true;undo(t)}
 return false}
 go();return {sols,nodes,aborted}
}

function check(s,lo,hi){for(let x=lo;x<=hi;x++)for(let y=x;x+y<=hi;y++)if(s[x-lo]===s[y-lo]&&s[x-lo]===s[x+y-lo])return false;return true}
function canon(s){let map=new Map;return s.map(c=>{if(!map.has(c))map.set(c,map.size);return map.get(c)}).join('')}
const base=solver(1,44,4,null,20000000,true);
if(base.aborted || base.sols.length!==273 || base.nodes!==70305)throw Error("Base enumeration mismatch");
if(!base.sols.every(s=>check(s,1,44))||new Set(base.sols.map(canon)).size!==273)throw Error("Base witnesses invalid or duplicate");
let extNodes=0,extensions=0;
for(const s of base.sols){
  const init=s.map((c,i)=>[2*(i+1),c]);
  const r=solver(2,88,4,init,2000000,false);
  if(r.aborted)throw Error("Extension enumeration aborted");
  extNodes+=r.nodes;extensions+=r.sols.length;
}
if(extensions!==0||extNodes!==1143)throw Error("Extension check mismatch");
console.log(JSON.stringify({baseOrbits:base.sols.length,baseNodes:base.nodes,extensionNodes:extNodes,extensions,grid:[2,88],colorCount:4}))

