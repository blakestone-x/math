function eachPerm(n,y){let p=[],r=Array.from({length:n},(_,i)=>i+1);function f(i){if(i===n)return y(p);for(let j=i;j<n;j++){[r[i],r[j]]=[r[j],r[i]];p.push(r[i]);f(i+1);p.pop();[r[i],r[j]]=[r[j],r[i]]}}f(0)}
function calc(n,s){let R=0, out=[{N:0,P:0,E:0,bad:0},{N:0,P:0,E:0,bad:0}];eachPerm(n,p=>{
let seg=Array.from({length:n+1},()=>Array.from({length:n+1},()=>[new Set(),new Set()]));
for(let h=0;h<=n;h++)for(let l=0;l<=n;l++){let b=0,t=n+1,st=true,bt=true;seg[l][l][0].add(h);seg[l][l][1].add(h);for(let r=l;r<n;r++){let x=p[r];if(x<=h){if(x<=b)break;b=x}else{if(x>=t)break;t=x;bt=false}seg[l][r+1][0].add(h);if(bt)seg[l][r+1][1].add(h);}}
function intersect(...sets){let a=sets[0];return [...a].filter(v=>sets.every(s=>s.has(v)))}
function cuts(k,b,cs,f){if(k===1)f([...cs,n]);else for(let e=b;e<=n;e++)cuts(k-1,e,[...cs,e],f)}
cuts(s,0,[0],cs=>{for(let h of intersect(...cs.slice(0,-1).map((x,i)=>seg[x][cs[i+1]][0]))){let j=n-1;while(j>=cs[s-1]&&p[j]<=h)j--;R+=n-1-j}});
for(let side=0;side<2;side++){let edges=new Set(),marks=new Map(), groups=new Map();cuts(s+1,0,[0],cs=>{let h=intersect(...cs.slice(0,-1).map((x,i)=>seg[x][cs[i+1]][side===0?(i===s?1:0):(i===0?1:0)]));if(h.length===0)return;const c=side===0?s:1,g=cs.filter((_,i)=>i!==c).join(',');if(!groups.has(g))groups.set(g,new Map());groups.get(g).set(cs[c],h);marks.set(cs.join(','),h)})
if(marks.size)out[side].N++;out[side].P+=marks.size;if(groups.size>1)out[side].bad++;
for(let g of groups.values())for(let [x,h] of g)if(g.has(x+1)&&h.some(y=>g.get(x+1).includes(y)))out[side].E++;
}
});return {n,s,R,out}}

for(let s=2;s<=3;s++){let prev=0;for(let n=0;n<=7;n++){const r=calc(n,s),[right,left]=r.out;if(right.E!==r.R-(s-1)*prev||left.E!==r.R-s*prev||right.P!==left.P||right.P-right.N<right.E||left.P-left.N<left.E)throw Error(JSON.stringify(r));prev=r.R;console.log(JSON.stringify(r))}}
