/* Independent audit checker. Run with node. */
console.log((()=>{

const e=[[1,0,0],[0,1,0],[0,0,1]],o=[0,0,0];
const add=(a,b)=>a.map((x,i)=>x+b[i]),sub=(a,b)=>a.map((x,i)=>x-b[i]),neg=a=>a.map(x=>-x);
const cmp=(a,b)=>a[0]-b[0]||a[1]-b[1]||a[2]-b[2], vk=a=>a.join(','),canonV=a=>cmp(a,o)>0?a:neg(a);
const ck=p=>p.map(vk).join(';');
const norm=p=>{p=p.slice().sort(cmp);return p.map(a=>sub(a,p[0]));};
const key=p=>ck(norm(p));
const det3=(a,b,c)=>a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]);
const det=p=>det3(sub(p[1],p[0]),sub(p[2],p[0]),sub(p[3],p[0]));
function comb(a,k){if(!k)return [[]];let r=[];for(let i=0;i+k<=a.length;i++)for(let b of comb(a.slice(i+1),k-1))r.push([a[i],...b]);return r;}
const uniq=a=>[...new Map(a.map(v=>[vk(v),v])).values()].sort(cmp);
const dirs=p=>uniq(comb(p,2).map(([a,b])=>canonV(sub(a,b))));
const parity=v=>v.reduce((s,x,i)=>s+(((x%2+2)%2)<<i),0);
const hasParity=S=>new Set(S.map(parity)).size-(S.some(v=>parity(v)===0)?1:0)===7;
const signed=S=>S.flatMap(v=>[v,neg(v)]);
const contains=(S,v)=>S.some(w=>vk(w)===vk(canonV(v)));
const includes=(S,p)=>dirs(p).every(v=>contains(S,v));
function tets(S){let M=new Map;for(let p of comb(signed(S),3).map(p=>[o,...p])){if(includes(S,p)){let q=norm(p);M.set(ck(q),q)}}return [...M.values()];}
const T=[o,...e],S0=dirs(T),F=comb(T,3),first7=new Map,first8=new Map;
for(let f of F) for(let p of f)for(let v of signed(S0)){
  let x=add(p,v);if(T.some(y=>vk(y)===vk(x)))continue;
  let tet=[...f,x];if(!det(tet))continue;
  let S=uniq([...S0,...dirs(tet)]);if(S.length>8)continue;
  if(S.length===6)throw Error('no added');
  if(S.length===7){let w=S.find(v=>!contains(S0,v));if(parity(w)!==7)throw Error('wrong parity');first7.set(ck(S),S);}
  if(S.length===8&&hasParity(S))first8.set(ck(S),S);
}
const cases=new Map([...first7,...first8]);
for(let S of first7.values()){
  let ts=tets(S);if(ts.length!==6)throw Error('7set not6');
  for(let T of ts)for(let F of comb(T,3))for(let p of F)for(let v of signed(S)){
    let x=add(p,v);if(T.some(y=>vk(y)===vk(x)))continue;
    let tet=[...F,x],S1=uniq([...S,...dirs(tet)]);
    if(S1.length===8)cases.set(ck(S1),S1);
  }
}
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){let t=a%b;a=b;b=t;}return a;}
function rank(A){A=A.map(r=>r.map(BigInt));if(!A.length||!A[0].length)return 0;let k=0,C=A[0].length;for(let j=0;j<C&&k<A.length;j++){let i=k;while(i<A.length&&!A[i][j])i++;if(i===A.length)continue;[A[k],A[i]]=[A[i],A[k]];
 for(let l=k+1;l<A.length;l++)if(A[l][j]){let b=A[l][j],a=A[k][j];for(let j1=j;j1<C;j1++)A[l][j1]=A[l][j1]*a-A[k][j1]*b;let g=A[l].reduce(gcd,0n);if(g>1n)A[l]=A[l].map(x=>x/g);}k++;}return k;}
const perms=a=>a.flatMap((v,i)=>a.filter((_,j)=>j!==i).map((w,j,arr)=>[v,w,arr[1-j]]));
let nullities={},total=0,maxFam=0,checked7=0,skips=0,details=[];
for(let S of cases.values()){
 let ts=tets(S), idx=new Map(ts.map((t,i)=>[ck(t),i])),N=ts.length,rows=new Map;
 const row=(id)=>{if(!rows.has(id))rows.set(id,Array(N).fill(0));return rows.get(id)};
 ts.forEach((t,i)=>{for(let j=0;j<4;j++)row('f'+key(t.filter((_,k)=>k!==j)))[i]+=(-1)**j;let j=idx.get(key(t.map(neg)));if(j===undefined)throw Error('reflect');row('s'+i)[i]++;row('s'+i)[j]++});
 let M=[...rows.values()],d=ts.map(det),r=rank(M),r1=rank([...M,d]);
 nullities[N-r]=(nullities[N-r]||0)+1;if(r===r1){skips++;continue;}
 let fams=new Map;
 for(let B of comb(signed(S),3)){if(Math.abs(det3(...B))!==1)continue;let f=perms(B).map(([a,b,c])=>idx.get(key([o,a,add(a,b),add(add(a,b),c)])));
  if(f.some(x=>x===undefined))continue;f=[...new Set(f)].sort((a,b)=>a-b);if(f.length!==6)throw Error('not 6');fams.set(f.join(','),f);}
 if(!fams.size)throw Error('no family');
 if(S.length===7){if(N!==6||fams.size!==1)throw Error('7case');checked7++}
 maxFam=Math.max(maxFam,fams.size);
 let picks=new Set;
 const rec=(F,J)=>{if(!F.length){let K=[...new Set(J)].sort((a,b)=>a-b).join(',');picks.add(K);return}for(let j of F[0])rec(F.slice(1),[...J,j])};rec([...fams.values()],[]);
 for(let J of picks){let del=new Set(J.split(',').map(Number)),M0=M.map(row=>row.filter((_,j)=>!del.has(j))),d0=d.filter((_,j)=>!del.has(j));if(rank(M0)!==rank([...M0,d0]))throw Error('FAIL '+ck(S)+' '+J);total++}
 details.push([S.length,N,fams.size,picks.size]);
}
return {first7:first7.size,first8:first8.size,cases:cases.size,nullities,total,maxFam,skips,checked7,details};

})());
