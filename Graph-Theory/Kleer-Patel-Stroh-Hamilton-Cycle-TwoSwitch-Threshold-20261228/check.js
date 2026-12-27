function* perms(a){if(!a.length)yield[];else for(let i=0;i<a.length;i++)for(let p of perms(a.filter((_,j)=>j!==i)))yield[a[i],...p]}
const E=(x,y)=>Math.min(x,y)*32+Math.max(x,y)
function es(p,mas){let n=p.length;return p.map((a,i)=>{let b=p[(i+1)%n];return E(2*a+1-((mas>>a)&1),2*b+((mas>>b)&1))}).sort((a,b)=>a-b)}
function pc(x){let n=0;while(x){x&=x-1;n++}return n}
function minimalMasks(m,s,C,D,kmax){let k=m+1,xa=2*k-2,yb=2*k-1,mate=Array(2*k);for(let j=0;j<m;j++){if(j!==s){mate[2*j]=2*j+1;mate[2*j+1]=2*j;}else{mate[2*j]=xa;mate[xa]=2*j;mate[2*j+1]=yb;mate[yb]=2*j+1;}}
function cycle(arr){let a=Array(2*k);for(let e of arr){let x=e>>5,y=e&31;if(x===mate[y])return false;a[x]=y;a[y]=x;}let z=0,c=0;do{z=a[mate[z]];c++;if(c>k)return false;}while(z!==0);return c===k}
let base=C.concat(E(xa,yb)).sort((a,b)=>a-b),target=D.concat(E(xa,yb)).sort((a,b)=>a-b),old=new Set([...base,...target]),bits=new Map();for(let x of [xa,yb])for(let j=0;j<2*m;j++)bits.set(E(x,j),1<<((x===xa?0:2*m)+j));let candidates=[];
function match(rem,a){if(!rem.length){if(cycle(a))candidates.push({a:a.slice().sort((x,y)=>x-y),mask:a.reduce((r,e)=>r|(bits.get(e)||0),0)});return}let x=rem[0];for(let j=1;j<rem.length;j++){let e=E(x,rem[j]);if((old.has(e)||bits.has(e))&&mate[x]!==rem[j])match(rem.filter((_,i)=>i!==0&&i!==j),a.concat(e))}}
match(Array.from({length:2*k},(_,i)=>i),[]);
let q=[{a:base,ms:0}],seen=new Map([[base.join(","),[0]]]),solutions=[];for(let z=0;z<q.length;z++){let {a,ms}=q[z];if(solutions.some(r=>(r&ms)===r))continue;if(a.join(",")===target.join(",")){solutions=solutions.filter(r=>(r&ms)!==ms).concat(ms);continue}for(let {a:b,mask} of candidates){if(a.filter(x=>!b.includes(x)).length>kmax)continue;let key=b.join(","),ms2=ms|mask,prior=seen.get(key)||[];if(prior.some(r=>(r&ms2)===r))continue;seen.set(key,prior.filter(r=>(r&ms2)!==ms2).concat(ms2));q.push({a:b,ms:ms2});}}
return solutions}
function badMasks(sols,b){let out=[];for(let bad=0;bad<1<<b;bad++)if(sols.every(r=>r&bad)&&!out.some(r=>(r&bad)===r))out.push(bad);return out}
function cases(m){let C=es(Array.from({length:m},(_,i)=>i),0),out=[];for(let p of perms(Array.from({length:m-1},(_,i)=>i+1)))for(let j=0;j<1<<(m-1);j++){let D=es([0,...p],j<<1);if(!D.some(x=>C.includes(x)))out.push({C,D})}return out}
const weights3=[[2,0,2,2,0,0,0,2,0,0,2,2],[0,1,0,1,0,1,1,0,1,0,1,0],[0,0,2,0,2,2,2,2,0,2,0,0],[2,2,0,0,2,0,0,0,2,2,0,2]];
const weights4=[[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,1,1,0,0,0,1,1,1,0,0,2,2,0,0],[0,0,0,1,0,1,0,0,1,1,0,0,1,0,1,0],[1,0,1,1,0,1,0,0,0,1,0,0,1,0,1,0],[0,2,0,0,0,0,0,0,0,0,2,0,0,0,2,0],[1,1,0,1,0,1,0,0,0,0,0,0,1,0,1,0],[0,0,0,2,0,0,0,0,2,0,0,0,2,0,0,0],[1,0,0,1,0,1,0,0,0,1,0,0,1,0,1,1],[0,1,0,1,0,0,1,1,0,0,1,0,1,0,0,0],[0,0,1,0,0,1,0,1,1,1,0,1,0,0,1,0],[0,1,0,0,0,0,0,1,1,0,1,0,1,1,0,0],[0,0,0,0,0,2,0,0,0,0,2,0,0,0,2,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,1,1,0,1,0,1,1,0,0,0,0,0,1,0],[0,1,0,0,1,1,0,1,1,0,1,0,0,0,0,0],[0,0,0,0,0,1,0,1,1,0,1,1,0,0,1,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,2,2,0,0,0,2,0,0,0],[0,0,1,0,1,1,0,1,1,0,0,1,0,0,1,0],[0,1,0,1,0,0,0,0,0,0,1,0,1,0,1,1],[0,0,0,0,0,2,0,2,2,0,2,0,0,0,0,0],[0,1,0,0,1,1,0,0,0,0,1,1,0,0,2,2],[0,0,0,1,0,0,1,1,2,2,0,0,1,1,0,0],[1,1,0,0,0,1,0,0,0,0,2,2,0,0,1,1],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]];
for(const [m,table,kmax] of [[3,weights3,2],[4,weights4,3]]) {
 const list=cases(m); if(list.length!==table.length)throw Error("case count");
 let checked=0,patterns=0,maxW=0;
 for(let i=0;i<list.length;i++){let {C,D}=list[i],w=table[i];let W=w.reduce((a,b)=>a+b,0);if(w.length!==4*m||w.some(a=>!Number.isInteger(a)||a<0)||W>12)throw Error("invalid weights");maxW=Math.max(maxW,W);
 for(let s=0;s<m;s++){let sols=minimalMasks(m,s,C,D,kmax);patterns++;for(let bad=0;bad<1<<(4*m);bad++)if(sols.every(r=>r&bad)){let total=w.reduce((a,b,j)=>a+((bad>>j&1)?b:0),0);if(total<2)throw Error(JSON.stringify({m,i,s,bad,w,sols}));checked++;}}}
 console.log({m,cases:list.length,patterns,checked,maxWeightNumerator:maxW});
}
