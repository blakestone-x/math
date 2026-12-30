'use strict';
console.log(JSON.stringify((()=>{
const assert=(v,m)=>{if(!v)throw new Error(m)};
function parts(n,max=n){if(!n)return [[]];let ans=[];for(let x=Math.min(n,max);x>=1;x--)for(const a of parts(n-x,x))ans.push([x,...a]);return ans}
function permutations(a){if(!a.length)return [[]];return a.flatMap((x,i)=>permutations(a.filter((_,j)=>i!==j)).map(p=>[x,...p]))}
function graphs(degs,cb){let r=degs.slice(),e=[],v=r.length;function row(i){if(i===v){cb(e.slice());return}if(r[i]<0)return;for(let l=0;2*l<=r[i];l++){let rr=r[i]-2*l,old=e.length;for(let z=0;z<l;z++)e.push([i,i]);function cols(j,k){if(j===v){if(k===0){let s=r[i];r[i]=0;row(i+1);r[i]=s}return}for(let t=0;t<=Math.min(r[j],k);t++){let len=e.length;for(let x=0;x<t;x++)e.push([i,j]);r[j]-=t;cols(j+1,k-t);r[j]+=t;e.length=len}}cols(i+1,rr);e.length=old}}row(0)}
const tab=[];
for(let k=0;k<=4;k++){let pairs=[];for(let i=0;i<k;i++)for(let j=0;j<i;j++)pairs.push([i,j]);tab[k]=[];for(let mask=0;mask<1<<pairs.length;mask++){let Q=Array(7).fill(0);for(let s=0;s<1<<pairs.length;s++){if(s&~mask)continue;let cover=0,j=0;for(let t=0;t<pairs.length;t++)if(s>>t&1){cover|=1<<pairs[t][0]|1<<pairs[t][1];j++}if(cover===(1<<k)-1)Q[j]++}tab[k][mask]=Q}}
const result={};
let lcount=0,gcount=0,markcount=0,deletedChoices=0;
function check(v,edges,mark,degs,Ds){let n=v,E=[];for(let i=0;i<edges.length;i++){let[u,w]=edges[i];if(mark[i])E.push([u,w]);else if(u===w){E.push([u,n],[n,n+1],[n+1,u]);n+=2}else{E.push([u,n],[n,w]);n++}}
let shocks=[];for(let i=0;i<E.length;i++)for(let j=0;j<i;j++)if(E[i].some(x=>E[j].includes(x)))shocks.push((1<<i)|(1<<j));let Q=Array(7).fill(0);Q[0]=1;let memo=new Map(),full=(1<<n)-1;function pop(x){let k=0;while(x){x&=x-1;k++}return k}function conn(U){if(memo.has(U))return memo.get(U);let z=1,old;do{old=z;for(let i=0;i<E.length;i++)if(!(U>>i&1)){let [a,b]=E[i];if((z>>a&1)||(z>>b&1))z|=(1<<a)|(1<<b)}}while(z!==old);let ret=z===full;memo.set(U,ret);return ret}function dfs(start,U,k){for(let i=start;i<shocks.length;i++){let W=U|shocks[i];if(pop(W)>4)continue;deletedChoices++;if(!conn(W))continue;Q[k]++;if(k<6)dfs(i+1,W,k+1)}}dfs(0,0,1);let a=shocks.length-n;let expected=12+degs.reduce((r,d)=>r+(d-2)*(d-3)/2,0);assert(a===expected,"exponent");let key=[n,mark.includes(false),a,Q].join("|");if(!result[key])result[key]={n,sub:mark.includes(false),a,Q,edges:edges.map(x=>x.join("-")),mark,deg:degs};}
for(const P of parts(6)){let degs=P.map(x=>x+2),v=degs.length,seen=new Set(),perms=permutations(Array.from({length:v},(_,i)=>i)).filter(p=>p.every((x,i)=>degs[x]===degs[i]));
graphs(degs,edges=>{lcount++;let adj=Array.from({length:v},()=>Array(v).fill(0));for(const [u,w] of edges){adj[u][w]++;if(u!==w)adj[w][u]++}let keyOf=p=>p.flatMap((x,i)=>p.slice(i).map(y=>adj[x][y])).join(",");let keys=perms.map(keyOf).sort(),key=keys[0];if(seen.has(key))return;seen.add(key);
const m=edges.length;function conn(mask){let seen=1;for(let k=0;k<v;k++)for(let i=0;i<m;i++)if(!(mask>>i&1)){let [u,w]=edges[i];if(seen>>u&1||seen>>w&1)seen|=(1<<u)|(1<<w)}return seen===(1<<v)-1}if(!conn(0))return;gcount++;
let Ds=[];for(let mask=0;mask<1<<m;mask++){let D=[];for(let i=0;i<m;i++)if(mask>>i&1)D.push(i);if(D.length<=4&&conn(mask))Ds.push(D)}
let groups=[];for(let i=0;i<edges.length;i++)if(edges[i][0]!==edges[i][1]&&(i===0||String(edges[i])!==String(edges[i-1])))groups.push(i);
for(let mask=0;mask<(1<<groups.length);mask++){let mark=edges.map(()=>false);for(let i=0;i<groups.length;i++)if(mask>>i&1)mark[groups[i]]=true;markcount++;check(v,edges,mark,degs,Ds)}
})}
const strata=Object.values(result);
function expand(r){let z=r.Q.slice();for(let i=r.a;i<27;i++){let t=Array(z.length+1).fill(0);for(let j=0;j<z.length;j++){t[j]+=z[j];t[j+1]+=z[j]}z=t}while(z.length<34)z.push(0);return z}
function cmp(a,b,back=false){for(let k=0;k<a.length;k++){let i=back?a.length-1-k:k;if(a[i]!==b[i])return Math.sign(a[i]-b[i])}return 0}
const winners=[];for(let n=5;n<=25;n++){let rs=strata.filter(r=>r.n===n||r.n<n&&r.sub);for(let r of rs)r.P=expand(r);let a=rs.reduce((x,y)=>cmp(x.P,y.P)>0?x:y),b=rs.reduce((x,y)=>cmp(x.P,y.P,true)>0?x:y);let eq=cmp(a.P,b.P)===0,dom=eq&&rs.every(r=>r.P.every((v,i)=>v<=a.P[i]));let notAB=rs.filter(r=>!r.P.every((v,i)=>v<=a.P[i])&&!r.P.every((v,i)=>v<=b.P[i]));let notA=rs.filter(r=>!r.P.every((v,i)=>v<=a.P[i]));winners.push({n,notAB:notAB.map(r=>({a:r.a,Q:r.Q,edges:r.edges,mark:r.mark})),notA:notA.length,one:{a:a.a,Q:a.Q,edges:a.edges,mark:a.mark},zero:{a:b.a,Q:b.Q,edges:b.edges,mark:b.mark},eq,dom,types:rs.length})}
assert(lcount===5445&&gcount===111&&markcount===4759&&strata.length===857,"census counts");
for(const w of winners){assert(w.notAB.length===0,"coefficientwise failure n="+w.n);if(w.n===5){assert(w.one.a===13&&String(w.one.Q)==="1,18,106,136,53,8,0"&&w.notA===0,"n=5 matching")}else if(w.n===6){assert(w.one.a===12&&String(w.one.Q)==="1,18,90,72,9,0,0"&&w.notA===0,"n=6 K33")}else{assert(w.one.a===12&&String(w.one.Q)==="1,18,86,56,5,0,0"&&w.zero.a===13&&String(w.zero.Q)==="1,18,102,119,44,6,0"&&w.notA===1,"n>=7 A/B")}}
return {lcount,gcount,markcount,deletedChoices,strata:strata.length,winners};
})(),null,2));
