
function perms(a){if(!a.length)return [[]];return a.flatMap((v,i)=>perms(a.filter((_,j)=>j!==i)).map(p=>[v,...p]))}
function comb(n,k){let A=[];for(let m=0;m<1<<n;m++){let a=[];for(let i=0;i<n;i++)if(m>>i&1)a.push(i);if(a.length===k)A.push([m,a]);}return A}
function std(a){return a.map(v=>a.filter(x=>x<v).length)}
const pats=perms([1,2,3,4,5,6]);
const positions=Array.from({length:10},(_,L)=>comb(L,5));
const unionPairs=Array.from({length:10},(_,L)=>positions[L].flatMap(([a,A])=>positions[L].filter(([b,B])=>(a|b)===(1<<L)-1).map(([b,B])=>[A,B])));
const subsets=Array.from({length:10},(_,L)=>comb(L,6).map(x=>x[1]));
let posChecks=0,valChecks=0,amalgams=0,containsTests=0;
function contains(p,s){for(const ix of subsets[p.length]){containsTests++;let seq=ix.map(i=>p[i]);if(std(seq).every((x,j)=>x===s[j]-1))return true}return false}
function witness(s,a,d,lower){
let ma=lower?a:a+1,md=lower?d+1:d,ra=lower?a+1:a,rd=lower?d:d+1;
let A=std(s.filter((_,i)=>i!==ra)),D=std(s.filter((_,i)=>i!==rd));ma-=ra<ma;md-=rd<md;
for(let L=5;L<=9;L++){for(let [P,Q] of unionPairs[L]){posChecks++;if(P[ma]!==Q[md])continue;
for(let[V,W]of unionPairs[L]){valChecks++;if(V[A[ma]]!==W[D[md]])continue;
let p=Array(L).fill(-1);for(let i=0;i<5;i++)p[P[i]]=V[A[i]];
let ok=true;for(let i=0;i<5;i++){let j=Q[i],v=W[D[i]];if(p[j]>=0&&p[j]!==v){ok=false;break;}p[j]=v;}if(!ok||new Set(p).size!==L)continue;
amalgams++;if(!contains(p,s))return p;
}}}return null;}
function possible(s,lower){for(let a=0;a<5;a++)if(s[a+1]-s[a]===1)for(let d=0;d<5;d++)if(s[d]-s[d+1]===1)if(witness(s,a,d,lower))return true;return false;}
function decomposable(s){for(let k=1;k<s.length;k++){let t=s.slice(0,k);if(Math.max(...t)===k||Math.min(...t)===s.length-k+1)return true;}return false;}
let prior=0,proof=0,decomp=0,remain=[];
for(let s of pats){if([1,6].includes(s[0])||[1,6].includes(s[5])||!s.some((v,i)=>s[i+1]===v+1)||!s.some((v,i)=>s[i+1]===v-1)){prior++;continue}
if(!possible(s,true)||!possible(s,false)){proof++;continue}
if(decomposable(s)){decomp++;continue}remain.push(s.join(""))}
text({prior,proof,decomp,remain,posChecks,valChecks,amalgams,containsTests});
