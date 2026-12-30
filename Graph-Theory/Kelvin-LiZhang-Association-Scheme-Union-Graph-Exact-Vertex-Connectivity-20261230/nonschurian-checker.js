const assert=require('assert');
const V=[]; for(let i=0;i<8;i++)for(let j=i+1;j<8;j++)V.push([i,j]);
const S=new Set(V.flatMap((v,i)=>v[0]%2===0&&v[1]===v[0]+1?[i]:[]));
const A=V.map((x,i)=>V.map((y,j)=>i!==j&&(Boolean(x.some(a=>y.includes(a)))!==(S.has(i)!==S.has(j)))));
let pairChecks=0, cliqueChecks=0;
for(let i=0;i<28;i++){assert.equal(A[i].filter(Boolean).length,12);
 for(let j=i+1;j<28;j++){assert.equal(A[i].filter((x,k)=>x&&A[j][k]).length,A[i][j]?6:4);pairChecks++;}
 let Ns=A[i].flatMap((x,j)=>x?[j]:[]),count=0;
 for(let a=0;a<Ns.length;a++)for(let b=a+1;b<Ns.length;b++)for(let c=b+1;c<Ns.length;c++){
 if(A[Ns[a]][Ns[b]]&&A[Ns[a]][Ns[c]]&&A[Ns[b]][Ns[c]])count++; cliqueChecks++;
 } assert.equal(count,S.has(i)?32:36);
}
const N=112, M=6;
function rel(x,y){let l=Math.floor(x/28),h=Math.floor(y/28),a=x%28,b=y%28;if(l===h)return a===b?0:A[a][b]?1:2;return 2+(h-l+4)%4;}
const P=Array(M).fill(null),vals=Array(M).fill(0),star=[0,1,2,5,4,3];
for(let y=0;y<N;y++)vals[rel(0,y)]++;
let intersectionChecks=0;
for(let x=0;x<N;x++)for(let y=0;y<N;y++){
 const h=rel(x,y),p=Array(M*M).fill(0);
 for(let z=0;z<N;z++)p[rel(x,z)*M+rel(z,y)]++;
 if(P[h]===null)P[h]=p;else assert.deepEqual(p,P[h]); intersectionChecks++;
}
let Jeligible=[],min=Infinity,closedChecks=0,I=[1,3,5];
for(let mask=1;mask<(1<<M);mask+=2){
 let J=Array.from({length:M},(_,i)=>i).filter(i=>mask>>i&1);
 if(J.some(i=>!J.includes(star[i])))continue;
 if(J.some(i=>J.some(j=>P.some((p,h)=>p[i*M+j]>0&&!J.includes(h)))))continue;
 closedChecks++;
 let F=Array.from({length:M},(_,i)=>i).filter(h=>J.some(j=>I.some(i=>P[h][j*M+i]>0)));
 if(new Set([...J,...F]).size===M)continue;
 let boundary=F.filter(i=>!J.includes(i)).reduce((a,i)=>a+vals[i],0);
 Jeligible.push({J,boundary});min=Math.min(min,boundary);
}
assert.equal(min,56);assert(Jeligible.some(x=>x.J.join(',')==='0,1,2'&&x.boundary===56));assert.equal(vals[1]+vals[3]+vals[5],68);
console.log(JSON.stringify({vertices:N,pairChecks,cliqueChecks,intersectionChecks,closedChecks,Jeligible,min,valencies:vals}));
