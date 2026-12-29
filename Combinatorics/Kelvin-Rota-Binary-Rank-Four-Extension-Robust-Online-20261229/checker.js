
const range=[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],I=[1,2,4,8];let parity=x=>{x^=x>>2;x^=x>>1;return x&1};function rank(B){let a=[0,0,0,0],r=0;for(let v of B){for(let p=3;p>=0;p--)if(v>>p&1){if(a[p])v^=a[p];else{a[p]=v;r++;break}}}return r}let P=[];function perm(v=[]){if(v.length===4){P.push(v);return}for(let i=0;i<4;i++)if(!v.includes(i))perm([...v,i])}perm();let bases=[];for(let a=1;a<=15;a++)for(let b=a+1;b<=15;b++)for(let c=b+1;c<=15;c++)for(let d=c+1;d<=15;d++){let v=[a,b,c,d];if(rank(v)===4)bases.push(v)}let bm=v=>v.reduce((s,x)=>s|1<<x,0);function map(v,p){let x=0;for(let i=0;i<4;i++)if(v>>i&1)x|=1<<p[i];return x}let b2s=bases.filter(B=>P.every(p=>bm(B.map(x=>map(x,p)))>=bm(B)));let N=Array.from({length:16},()=>Array.from({length:16},()=>Array(16).fill(0)));for(let a of range)for(let b of range)for(let c of range)if(rank([a,b,c])===3){let v=range.find(u=>![a,b,c].some(x=>parity(x&u)));N[a][b][c]=v}
function witness(h,E){let flags=E.map(v=>h.reduce((m,x,j)=>m|(parity(v&x)<<j),0));let R=15;while(R){let s=flags.map(t=>t&R).find(x=>x&&!(x&(x-1)));if(!s)return false;R^=s}return true}
let tests=0,placements=0,normals=0,failed=[],oldfail=[],onlineFail=[],cert=[];for(let B of b2s){let goodps=Array(24).fill(true);for(let C of bases){let E=[...new Set([...I,...B,...C])],found=false,foundn=false;for(let h=0;h<24;h++){let p=P[h],okThis=false;for(let q of P){let z=I.map((x,i)=>N[x][B[p[i]]][C[q[i]]]);placements++;if(z.some(x=>!x)||rank(z)!==4)continue;normals++;foundn=true;if(witness(z,E)){found=true;okThis=true;break}}if(!okThis)goodps[h]=false}tests++;if(!found)failed.push({B,C});if(!foundn)oldfail.push({B,C})}if(!goodps.some(Boolean))onlineFail.push(B);else cert.push([B,P[goodps.indexOf(true)].map(i=>B[i])])}
console.log({baseCount:bases.length,b2:b2s.length,tests,placements,normals,failed:failed.slice(0,3),nfail:failed.length,oldfail:oldfail.length,onlineFail:onlineFail.length,onlineExample:onlineFail.slice(0,1),cert:cert.map(x=>x.map(a=>a.join(',')).join(':'))})

if (bases.length!==840||b2s.length!==51||tests!==42840||failed.length||onlineFail.length) throw Error("rank4 failed");
const V3=[1,2,3,4,5,6,7],I3=[1,2,4],P3=[[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]];
let b3=0, tests3=0, normal3=0, successes3=0;
for(let a=1;a<=7;a++)for(let b=a+1;b<=7;b++)for(let c=b+1;c<=7;c++){
 const B=[a,b,c];if(rank(B)!==3)continue;b3++;let ok=false;
 for(const p of P3){tests3++;let h=I3.map((x,i)=>V3.find(u=>!parity(x&u)&&!parity(B[p[i]]&u))||0);
 if(I3.some((x,i)=>x===B[p[i]])||h.some(x=>!x)||rank(h)!==3)continue;normal3++;
 let R=7,E=[...new Set([...I3,...B])],flags=E.map(v=>h.reduce((m,x,j)=>m|(parity(v&x)<<j),0));
 while(R){let s=flags.map(t=>t&R).find(x=>x&&!(x&(x-1)));if(!s)break;R^=s}
 if(!R){ok=true;successes3++;break}}
 if(!ok)throw Error("rank3 failed "+B);}
if(b3!==28||successes3!==28)throw Error("rank3 enumeration failed");
console.log({rank3Bases:b3,rank3Placements:tests3,rank3IndependentNormals:normal3,rank3WitnessSuccesses:successes3});
