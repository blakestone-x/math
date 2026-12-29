
const p=65537, I=256, mod=x=>((x%p)+p)%p;
function inv(a){let x=1,e=p-2;while(e){if(e&1)x=mod(x*a);a=mod(a*a);e>>=1;}return x}
function rank(M,n){let r=0;for(let j=0;j<n&&r<M.length;j++){let k=r;while(k<M.length&&!M[k][j])k++;if(k===M.length)continue;[M[k],M[r]]=[M[r],M[k]];let a=inv(M[r][j]);for(let z=j;z<n;z++)M[r][z]=mod(M[r][z]*a);for(let i=r+1;i<M.length;i++)if(M[i][j]){let b=M[i][j];for(let z=j;z<n;z++)M[i][z]=mod(M[i][z]-b*M[r][z]);}r++}return r}
function gcd(a,b){return b?gcd(b,a%b):a}
function mat(d,fun){return Array.from({length:d},(_,i)=>Array.from({length:d},(_,j)=>mod(fun(i,j))))}
function blocks(a){let d=a.length-1,b=mod(a[d][0]+I*a[d][1]),bb=mod(a[d][0]-I*a[d][1]);if(!b||!bb)return null;
const c=k=>k> d||k< -d?0:mod(a[Math.abs(k)][0]+Math.sign(k)*I*a[Math.abs(k)][1]);
let C=mat(d,(i,j)=>c(i-j)), B=mat(d,(i,j)=>c(d+i-j)*inv(b)), Bs=mat(d,(i,j)=>c(-d+i-j)*inv(bb));
return [C,B,Bs]}
function nullity(L,R){let d=L[0].length, rows=[];for(let m=0;m<L.length;m++)for(let i=0;i<d;i++)for(let j=0;j<d;j++){let row=Array(d*d).fill(0);for(let k=0;k<d;k++){row[i*d+k]=mod(row[i*d+k]+L[m][k][j]);row[k*d+j]=mod(row[k*d+j]-R[m][i][k])}rows.push(row)}return d*d-rank(rows,d*d)}
let seed=123456789,rnd=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed};let checks=0,verts=0,rot=0,non=0;for(let d=1;d<=8;d++)for(let z=0;z<30;z++){let g=Array.from({length:d},(_,i)=>i+1).filter(x=>d%x===0)[rnd()%Array.from({length:d},(_,i)=>i+1).filter(x=>d%x===0).length];let a=Array.from({length:d+1},(_,i)=>i%g?[0,0]:[(rnd()%7)-3,i?(rnd()%7)-3:0]);a[d]=[1,(rnd()%5)-2];let G=0;for(let i=1;i<=d;i++)if(a[i][0]||a[i][1])G=gcd(G,i);let L=blocks(a);if(!L)continue;let m=nullity(L,L);if(m!==G*G)throw Error(JSON.stringify({d,a,G,m}));checks++;verts+=d;
let aa=a.map(([x,y],k)=>{switch(k%4){case 0:return[x,y];case 1:return[-y,x];case 2:return[-x,-y];case 3:return[y,-x]}});let R=blocks(aa);if(nullity(L,R)!==G*G)throw Error("rotation");rot++;
let ab=a.map(t=>t.slice());ab[0][0]+=1;R=blocks(ab);if(nullity(L,R)!==0)throw Error("offset");non++;
}console.log({checks,verts,rot,non,prime:p})
