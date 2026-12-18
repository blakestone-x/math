// Exact coefficient algorithm for top (--0), bottom (++-).
// No permutation enumeration: use cube patterns and finite multinomial sums.
const S=[[1,1,-1],[-1,1,0]];
function perms(x){if(!x.length)return [[]];return x.flatMap((a,i)=>perms(x.filter((_,j)=>i!==j)).map(p=>[a,...p]));}
function templates(mask) {
 const mx=mask&1?'P':null,mz=mask&2?'Q':null;
 let ys=mask&4?['R',...(mx?[mx]:[]),...(mz?[mz]:[])]:[null];
 const out=[];
 for(const my of ys){
 const xbase=[['X',mx],['Z',mz]].map(b=>b.filter(Boolean));
 const ybase=[['Y',my].filter(Boolean)];
 const xl=my==='R'?Array.from({length:3},(_,i)=>[...xbase.slice(0,i),['R'],...xbase.slice(i)]):[xbase];
 const yl=perms([...ybase,...[mx,mz].filter(a=>a&&a!==my).map(a=>[a])]);
 const names=[...new Set([mx,mz,my].filter(Boolean))];
 for(const X of xl)for(const Y of yl){
  const xi=Object.fromEntries(X.flatMap((b,i)=>b.map(name=>[name,i])));
  const yi=Object.fromEntries(Y.flatMap((b,i)=>b.map(name=>[name,i])));
  const cb=(i)=>+(i>xi.X)+ +(i>xi.Z), rb=(j)=>+(j>yi.Y);
  function cell(a,k){return [
    +(yi[a]>yi.Y||(my===a&&!(k&4))),
    +(xi[a]>xi.X||(mx===a&&!(k&1))) + +(xi[a]>xi.Z||(mz===a&&!(k&2)))
  ];}
  let ok=true;
  const cs=[];
  for(let k=0;k<=7;k++)if(!(k&~mask)){
   const view=names.map(a=>{const [r,c]=cell(a,k);return [r,c,S[r][c]];});
   if(view.some(a=>!a[2])){ok=false;break;}
   for(let a=0;a<names.length;a++)for(let b=a+1;b<names.length;b++){
    if(view[a][0]===view[b][0]&&view[a][1]===view[b][1]&&
      (xi[names[a]]-xi[names[b]])*(yi[names[a]]-yi[names[b]])*view[a][2]<0)ok=false;
   }
   if(!ok)break;
   cs.push(view);
  }
  if(!ok)continue;
  const boxes=[];
  for(let i=0;i<=X.length;i++)for(let j=0;j<=Y.length;j++){
   const r=rb(j),c=cb(i),s=S[r][c];if(!s)continue;
   if(cs.some(view=>view.some(([u,v],a)=>u===r&&v===c&&
      (i>xi[names[a]]?1:-1)*(j>yi[names[a]]?1:-1)*s<0)))continue;
   boxes.push({i,j,c,r,s});
  }
  const bad=boxes.map((a,i)=>boxes.slice(0,i).flatMap((b,j)=>a.r===b.r&&a.c===b.c&&(a.i-b.i)*(a.j-b.j)*a.s<0?[j]:[]));
  out.push({m:names.length,boxes,bad,nx:X.length+1,ny:Y.length+1,X,Y});
 }
 }
 return out;
}
const tls=Array.from({length:8},(_,m)=>templates(m));
function face(n,t){
 let N=n-t.m;if(N<0)return 0n;
 const {boxes,bad,nx,ny}=t;
 const f=[1n];for(let i=1;i<=N;i++)f.push(f.at(-1)*BigInt(i));
 const xs=Array.from({length:nx},()=>[0,0]),ys=Array.from({length:ny},()=>[0,0,0]);
 const arr=[];let total=0n;
 function go(i,left){
   if(i===boxes.length){if(left)return;let w=1n;
    for(const g of [...xs,...ys])w*=f[g.reduce((a,b)=>a+b,0)]/g.reduce((a,b)=>a*f[b],1n);
    total+=w;return;
   }
   const a=boxes[i],cap=bad[i].some(j=>arr[j])?0:left;
   for(let k=0;k<=cap;k++){arr[i]=k;xs[a.i][a.r]+=k;ys[a.j][a.c]+=k;
    go(i+1,left-k);xs[a.i][a.r]-=k;ys[a.j][a.c]-=k;}
 }
 go(0,N);return total;
}
const Kmax=12;
function mul(a,b){return Array.from({length:Kmax+1},(_,n)=>Array.from({length:n+1},(_,i)=>(a[i]??0n)*(b[n-i]??0n)).reduce((x,y)=>x+y,0n));}
function div(a,b){const c=[];for(let n=0;n<=Kmax;n++){let v=a[n]??0n;for(let i=1;i<=n;i++)v-=(b[i]??0n)*c[n-i];if(v%b[0])throw Error('noninteger quotient');c[n]=v/b[0];}return c;}
const P=mul(mul([1n,-2n],[1n,-3n]),[1n,-5n,2n]), A2=div([1n],P), A=[1n];
for(let n=1;n<=Kmax;n++){let c=A2[n];for(let j=1;j<n;j++)c-=A[j]*A[n-j];if(c%2n)throw Error('noninteger square root');A[n]=c/2n;}
const zden=mul(mul([1n,1n],[1n,-2n]),A);zden[0]++;
const Z=div(mul([2n,-4n],A2),zden);
const Y=div([1n],[1n,-5n,5n]), K=div([1n],mul([1n,-1n],[1n,-3n])),W=div([1n],mul(mul([1n,-1n],[1n,-2n]),[1n,-3n])), RB=div([1n],mul([1n,-2n],[1n,-4n,2n])),ZT=div([1n],mul([1n,-2n],[1n,-4n,1n]));
const G=mul([0n,1n],K), J=mul([0n,0n,1n],W);
const f=[A,mul([0n,1n],A.map((a,i)=>a+RB[i])),mul([0n,1n],Z),mul([0n,0n,1n],RB.map((a,i)=>a+Z[i])),mul([0n,1n],A.map((a,i)=>a+Y[i])),G.map((a,i)=>a+J[i]),mul([0n,0n,1n],Z),Array(Kmax+1).fill(0n)];
const expected=[1,1,2,6,24,114,580,2982];
for(let n=0;n<=12;n++){
 const ledger=tls.map(q=>q.reduce((a,t)=>a+face(n,t),0n));
 if(ledger.some((x,i)=>x!==f[i][n]))throw Error('symbolic ledger mismatch '+[n,ledger,f.map(g=>g[n])]);
 const out=ledger.reduce((a,b,i)=>a+(((i&1)+((i>>1)&1)+((i>>2)&1))%2?-b:b),0n);
 if(n<expected.length&&out!==BigInt(expected[n])) throw Error('exact check mismatch at '+n+' '+out+' '+ledger);
 console.log(n,out.toString(),ledger.map(String));
}
