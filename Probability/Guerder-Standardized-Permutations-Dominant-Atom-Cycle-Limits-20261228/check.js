console.log((()=>{
// Exact finite replay of Guerder primitive-split coupling (no stochastic simulation).
// Alphabet {0,1,2}; dominant letter 1; all fixed K conditional words equiprobable.
function perms(a){if(!a.length)return [[]];let out=[];for(let i=0;i<a.length;i++)for(let t of perms(a.filter((_,j)=>j!==i)))out.push([a[i],...t]);return out}
function* comp(m,k){if(k===1){yield [m];return}for(let g=0;g<=m;g++)for(let t of comp(m-g,k-1))yield [g,...t]}
function* words(n,a,p=[]){if(!n){yield p;return}for(let x of a)yield* words(n-1,a,[...p,x])}
function cycles(pi){let s=new Set(),out=[];for(let i=0;i<pi.length;i++){if(s.has(i))continue;let c=[],j=i;do{c.push(j);s.add(j);j=pi[j]}while(j!==i);out.push(c)}return out}
function canon(w){let a=w.join(''),best=a;for(let j=1;j<a.length;j++){let b=a.slice(j)+a.slice(0,j);if(b<best)best=b}return best}
function split(w){for(let d=1;d<=w.length;d++)if(w.length%d===0&&w.every((x,j)=>x===w[j%d]))return Array(w.length/d).fill(canon(w.slice(0,d)));throw Error('impossible')}
function std(w){let ids=w.map((_,i)=>i).sort((i,j)=>w[i]-w[j]||i-j),p=[];for(let i=0;i<ids.length;i++)p[ids[i]]=i;return p}
function key(a){return a.sort().join('|')}
function add(m,k){m.set(k,(m.get(k)||0n)+1n)}
let totalWords=0n,totalConfigs=0n,cases=0,distinct=0;
for(let n=1;n<=6;n++){
 let by=Array.from({length:n+1},()=>new Map());
 for(let w of words(n,[0,1,2])){let k=w.filter(x=>x!==1).length;let t=key(cycles(std(w)).map(c=>canon(c.map(i=>w[i]))));add(by[k],t);totalWords++}
 for(let k=0;k<=n;k++){
  let out=new Map(),ps=perms(Array.from({length:k},(_,i)=>i));
  for(let p of ps)for(let gs of comp(n-k,k+1))for(let bs of words(k,[0,2])){
   let ms=Array(gs[0]).fill('1');
   for(let c of cycles(p)){let w=[];for(let i of c)w.push(...Array(gs[i+1]).fill(1),bs[i]);ms.push(...split(w))}
   add(out,key(ms));totalConfigs++
  }
  if(out.size!==by[k].size)throw Error('sizes '+n+' '+k);
  for(let [t,c] of by[k]){if(out.get(t)!==c*BigInt(ps.length))throw Error('weight '+n+' '+k+' '+t)}
  cases++;distinct+=out.size;
 }
}
return {cases,distinct,totalWords:String(totalWords),totalConfigs:String(totalConfigs)};

})());
