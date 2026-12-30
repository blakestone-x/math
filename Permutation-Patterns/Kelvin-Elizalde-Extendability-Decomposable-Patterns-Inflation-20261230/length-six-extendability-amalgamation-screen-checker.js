function perms(a){if(!a.length)return [[]];let z=[];for(let i=0;i<a.length;i++)for(let b of perms([...a.slice(0,i),...a.slice(i+1)]))z.push([a[i],...b]);return z}
function contains(p,s){let k=s.length,ix=[];function rec(start){let t=ix.length;if(t===k)return true;for(let i=start;i<=p.length-(k-t);i++){let good=true;for(let j=0;j<t;j++)if((p[ix[j]]<p[i])!==(s[j]<s[t])){good=false;break}if(good){ix.push(i);if(rec(i+1))return true;ix.pop()}}return false}return rec(0)}
let checks=0, merges=0;
function compatible(s,ai,di,lower){let remA=lower?ai+1:ai, remD=lower?di:di+1;let markA=lower?ai:ai+1,markD=lower?di+1:di;
 let A=s.map((v,i)=>[v,i===markA]).filter((_,i)=>i!==remA), D=s.map((v,i)=>[v,i===markD]).filter((_,i)=>i!==remD);
 let n=A.length,mapA=[],mapD=[];
 function run(i,j,L){
 if(i===n&&j===n){merges++;let pred=Array(L).fill(0);
 for(let [arr,map] of [[A,mapA],[D,mapD]]){let so=arr.map((v,i)=>[v[0],map[i]]).sort((a,b)=>a[0]-b[0]);for(let k=1;k<n;k++){let from=so[k-1][1],to=so[k][1];if(from===to)return false;pred[to]|=1<<from;}}
 let p=Array(L),all=(1<<L)-1;function topo(mask,v){if(mask===all){checks++;return !contains(p,s)}for(let h=0;h<L;h++)if(!(mask>>h&1)&&(pred[h]&mask)===pred[h]){p[h]=v;if(topo(mask|1<<h,v+1))return true}return false}
 return topo(0,1)}
 if(i<n && !A[i][1]){mapA[i]=L;if(run(i+1,j,L+1))return true}
 if(j<n && !D[j][1]){mapD[j]=L;if(run(i,j+1,L+1))return true}
 if(i<n&&j<n&&A[i][1]===D[j][1]){mapA[i]=mapD[j]=L;if(run(i+1,j+1,L+1))return true}
 return false}
 return run(0,0,0)
}
function blocks(s,lower){let as=[],ds=[];for(let i=0;i<s.length-1;i++){if(s[i+1]-s[i]===1)as.push(i);if(s[i+1]-s[i]===-1)ds.push(i)}for(let a of as)for(let d of ds)if(compatible(s,a,d,lower))return true;return false}
let residual=[],prior=0,proof=0;for(let s of perms([1,2,3,4,5,6])){let k=s.length;if([1,k].includes(s[0])||[1,k].includes(s[k-1])||!s.some((v,i)=>s[i+1]===v+1)||!s.some((v,i)=>s[i+1]===v-1)){prior++;continue}if(!blocks(s,true)||!blocks(s,false)){proof++;continue}residual.push(s.join(''))}
const dec=s=>{let p=s.split('').map(Number),n=p.length;return Array.from({length:n-1},(_,k)=>k+1).some(k=>Math.max(...p.slice(0,k))===k||Math.min(...p.slice(0,k))===n-k+1)};let decomposable=residual.filter(dec),unknown=residual.filter(s=>!dec(s));console.log({prior,proof,residual,checks,merges,decomposable,unknown});
