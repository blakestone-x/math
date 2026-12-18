function* perms(n, a = []) { if (a.length === n) { yield a; return; } for (let i=0;i<n;i++) if (!a.includes(i)) yield* perms(n,[...a,i]); }
function* cuts(n,k,lo=0) { if (k===1) {yield [];return;} for(let j=lo;j<=n;j++) for(const z of cuts(n,k-1,j)) yield [j,...z]; }
function profiles(p,M) {
 const out=new Map(),n=p.length;
 for(const x of cuts(n,M[0].length))for(const y of cuts(n,M.length)){
  const cells=new Map(), R=[],C=[];let ok=true;
  for(let j=0;j<n;j++){const r=y.filter(a=>a<=p[j]).length,c=x.filter(a=>a<=j).length,s=M[r][c],id=r*M[0].length+c;
    if(!s||(cells.has(id)&&(p[j]-cells.get(id))*s<0)){ok=false;break;} cells.set(id,p[j]);R.push(r);C.push(c);
  }
  if(ok){const l=Math.min(...R),u=Math.max(...R),f=Math.min(...C),t=Math.max(...C),v=[l,u,f,t,+cells.has(l*M[0].length+f),+cells.has(u*M[0].length+t)];out.set(v.join(),v);}
 }
 return [...out.values()];
}
function factors(p){const out=[];let lo=0, hi=-1;for(let j=0;j<p.length;j++){hi=Math.max(hi,p[j]);if(hi===j){out.push(p.slice(lo,j+1).map(v=>v-lo));lo=j+1;}}return out;}
function compat(p,M){
 let states=[[0,0,0]];
 for(const q of factors(p)){
  const next=new Map();
  for(const [l,u,f,t,sw,ne] of profiles(q,M)) for(const [r,c,occ] of states) if(l>=r&&f>=c&&!(l===r&&f===c&&occ&&sw&&M[r][c]<0)) next.set([u,t,ne].join(),[u,t,ne]);
  states=[...next.values()];
 }
 return states.length>0;
}
let tested=0;
for(let k=0;k<81;k++){
 const v=[0,1,2,3].map(j=>Math.floor(k/3**j)%3-1),M=[v.slice(0,2),v.slice(2)];
 for(let n=1;n<=6;n++)for(const p of perms(n)){
  if(compat(p,M)!==(profiles(p,M).length>0)) throw Error([k,n,p]);tested++;
 }
}
function desc(q){let r=0;for(let i=1;i<q.length;i++)r+=q[i-1]>q[i];return r}
function greedy(w,c){let i=0;for(const cap of c){let u=0;while(i<w.length&&u+w[i]<=cap)u+=w[i++];}return i===w.length;}
function brute(w,c,i=0){if(i===c.length)return w.length===0;let s=0;for(let j=0;j<=w.length;j++){if(j)s+=w[j-1];if(s>c[i])break;if(brute(w.slice(j),c,i+1))return true;}return false}
const e={};let skinny=0;
for(const c of [[1,1],[1,1,1],[1,2,1],[2,1,2],[0,2,0]]){const a=[1];for(let n=1;n<=7;n++){let count=0;for(const p of perms(n)){const w=factors(p).map(desc),b=greedy(w,c);if(b!==brute(w,c))throw Error([c,p]);count+=b;skinny++;}a.push(count)}e[c]=a;}
console.log(JSON.stringify({tested,skinny,e}));
