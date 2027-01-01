// Exact tangent Hessian and unequal disjoint-row determinant diagnostics.
let rankCases=0,tangentCases=0,exceptional=0,r2cases=0,fullRankChecks=0,upperCases=0,productCases=0,maxSize=0;
function field(q){
 if(q===4){return {q,add:(a,b)=>a^b,neg:a=>a,mul:(a,b)=>{let c=0;for(let i=0;i<2;i++)if(b&(1<<i))c^=a<<i;if(c&4)c^=7;return c;}};}
 return {q,add:(a,b)=>(a+b)%q,neg:a=>(q-a)%q,mul:(a,b)=>a*b%q};
}
const zero=(n,m)=>Array.from({length:n},()=>Array(m).fill(0));
function inv(F,a){for(let i=1;i<F.q;i++)if(F.mul(a,i)===1)return i;throw Error("inverse");}
function matmul(F,A,B){let C=zero(A.length,B[0].length);for(let i=0;i<A.length;i++)for(let k=0;k<B.length;k++)if(A[i][k])for(let j=0;j<B[0].length;j++)C[i][j]=F.add(C[i][j],F.mul(A[i][k],B[k][j]));return C;}
function tr(A){return Array.from({length:A[0].length},(_,j)=>A.map(r=>r[j]));}
function rank(F,A){A=A.map(r=>r.slice());let n=A.length,m=A[0]?.length||0,r=0;for(let c=0;c<m&&r<n;c++){let j=r;while(j<n&&!A[j][c])j++;if(j===n)continue;[A[r],A[j]]=[A[j],A[r]];let iv=inv(F,A[r][c]);for(let i=r+1;i<n;i++)if(A[i][c]){let a=F.neg(F.mul(A[i][c],iv));for(let k=c;k<m;k++)A[i][k]=F.add(A[i][k],F.mul(a,A[r][k]));}r++;}return r;}
function det(F,A){A=A.map(r=>r.slice());let out=1,n=A.length;for(let c=0;c<n;c++){let j=c;while(j<n&&!A[j][c])j++;if(j===n)return 0;if(j!==c){[A[c],A[j]]=[A[j],A[c]];out=F.neg(out);}out=F.mul(out,A[c][c]);let iv=inv(F,A[c][c]);for(let i=c+1;i<n;i++)if(A[i][c]){let a=F.neg(F.mul(A[i][c],iv));for(let k=c;k<n;k++)A[i][k]=F.add(A[i][k],F.mul(a,A[c][k]));}}return out;}
let rng=0xb25f19;function rand(q){rng=(Math.imul(rng,1664525)+1013904223)|0;return (rng>>>0)%q;}
for(const q of [2,4,3,5,7,11]){
 let F=field(q),p=q===4?2:q;
 for(let r=2;r<=9;r++){
  if(q===2&&r%2)continue; // use F4 for odd r in characteristic 2
  let rows=[];
  if(r%2){rows.push(1, q===4?2:1,q===4?3:F.neg(2%q));}
  while(rows.length<r){let a=1+rand(q-1);rows.push(a,F.neg(a));}
  if(rows.reduce(F.add,0)!==0||rows.some(x=>!x))throw Error("nonzero row sum");
  for(let b=1;b<=8;b++){
   rankCases++;let n=r*b,H=zero(n,n),G=[];
   for(let j=0;j<r;j++)for(let x=0;x<b;x++){G.push(rows[j]);for(let y=0;y<b;y++)if(x!==y)H[j*b+x][j*b+y]=rows[j];}
   let want=r*(b-((b-1)%p===0?1:0)),got=rank(F,H);fullRankChecks++;if(got!==want)throw Error("full rank");
   let T=zero(n,n-1),iv=inv(F,G[0]);for(let j=1;j<n;j++){T[j][j-1]=1;T[0][j-1]=F.neg(F.mul(G[j],iv));}
   let HT=matmul(F,matmul(F,tr(T),H),T),rt=rank(F,HT);tangentCases++;
   if(r===2){r2cases++;if(rt>2*(b-1))throw Error("r2 capacity");}
   if(r>=3&&b>=2&&rt<=2*(b-1))throw Error(JSON.stringify({r,b,q,rt}));
   if(r===3&&b===3&&p===2){exceptional++;if(got!==6||rt!==6)throw Error("exception");}
  }
 }
}
function upper(F,rows){
 let r=rows.length,f=0;for(let row of rows)f=F.add(f,row.reduce(F.mul,1));
 if(r===2){
  let s=Math.max(rows[0].length,rows[1].length);if(s===1)return {A:[[f]],f};
  let A=zero(s,s);for(let j=0;j<s;j++){A[j][j]=rows[0][j]??1;A[j][(j+1)%s]=rows[1][j]??1;}
  if(s%2===0)A[0][1]=F.neg(A[0][1]); // full cycle determinant sign (-1)^(s-1)
  return {A,f};
 }
 let s=1+rows.reduce((n,row)=>n+row.length-1,0),A=zero(s,s),off=1;for(let j=1;j<s;j++)A[j][j]=1;
 for(let row of rows){if(row.length===1){A[0][0]=F.add(A[0][0],row[0]);continue;}A[0][off]=row[0];for(let j=1;j<row.length-1;j++)A[off+j-1][off+j]=F.neg(row[j]);A[off+row.length-2][0]=F.neg(row[row.length-1]);off+=row.length-1;}
 if(off!==s)throw Error("path size");return {A,f};
}
function dims(r,ds,cb){let a=Array(r).fill(1);function rec(i){if(i===r){cb(a.slice());return;}for(let d=1;d<=ds;d++){a[i]=d;rec(i+1);}}rec(0);}
for(let q of [2,4,3,5,7,11]){
 let F=field(q);
 for(let r=2;r<=5;r++)dims(r,4,ds=>{
  let rows=ds.map(d=>Array.from({length:d},()=>rand(q))),B=upper(F,rows);if(det(F,B.A)!==B.f)throw Error(JSON.stringify({q,ds,rows,B}));upperCases++;maxSize=Math.max(maxSize,B.A.length);
 });
 for(let trial=0;trial<100;trial++){
  let factors=[],f=1,s=0;for(let i=0;i<3;i++){let r=2+rand(4),rows=Array.from({length:r},()=>Array.from({length:1+rand(5)},()=>rand(q))),B=upper(F,rows);f=F.mul(f,B.f);s+=B.A.length;factors.push(B.A);}
  let c=trial%4,gates=Array.from({length:c},()=>rand(q));for(let z of gates){f=F.mul(f,z);s++;factors.push([[z]]);}
  let M=zero(s,s),off=0;for(let A of factors){for(let i=0;i<A.length;i++)for(let j=0;j<A.length;j++)M[off+i][off+j]=A[i][j];off+=A.length;}
  if(det(F,M)!==f)throw Error("product");productCases++;
 }
}
console.log(JSON.stringify({PASS:true,rankCases,tangentCases,exceptional,r2cases,fullRankChecks,upperCases,productCases,maxSize}));
