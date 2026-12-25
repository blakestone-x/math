// Exact BigInt rational reference checker, standalone JS. All matrix data integers in tests.
const abs=a=>a<0n?-a:a;
function gcd(a,b){a=abs(a);b=abs(b);while(b){let t=a%b;a=b;b=t}return a;}
function Q(a,b=1n){a=BigInt(a);b=BigInt(b);if(!b)throw Error("zero denom");if(b<0n){a=-a;b=-b}const g=gcd(a,b);return [a/g,b/g]}
const z=Q(0),one=Q(1), add=(a,b)=>Q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>Q(-a[0],a[1]),sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]),div=(a,b)=>Q(a[0]*b[1],a[1]*b[0]),eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],nz=a=>a[0]!==0n;
function rank(M){if(!M.length)return 0;M=M.map(r=>r.slice());let i=0;for(let j=0;j<M[0].length&&i<M.length;j++){let h=i;while(h<M.length&&!nz(M[h][j]))h++;if(h===M.length)continue;[M[i],M[h]]=[M[h],M[i]];for(let r=i+1;r<M.length;r++){if(!nz(M[r][j]))continue;let c=div(M[r][j],M[i][j]);for(let l=j;l<M[0].length;l++)M[r][l]=sub(M[r][l],mul(c,M[i][l]));}i++;}return i;}
function solve(A,b){const d=A.length,n=A[0]?.length||0;if(!n)return b.every(x=>!nz(x))?[]:null;let M=A.map((r,i)=>[...r,b[i]]),i=0,pcs=[];for(let j=0;j<n&&i<d;j++){let h=i;while(h<d&&!nz(M[h][j]))h++;if(h===d)continue;[M[i],M[h]]=[M[h],M[i]];let piv=M[i][j];for(let l=j;l<=n;l++)M[i][l]=div(M[i][l],piv);for(let r=0;r<d;r++)if(r!==i){let c=M[r][j];for(let l=j;l<=n;l++)M[r][l]=sub(M[r][l],mul(c,M[i][l]));}pcs.push(j);i++;}for(let r=i;r<d;r++)if(nz(M[r][n]))return null;let ans=Array(n).fill(z);for(let r=0;r<i;r++)ans[pcs[r]]=M[r][n];return ans;}
function dot(a,b){return a.reduce((s,x,i)=>add(s,mul(x,b[i])),z);}
function signs(v){let a=[[]];for(let x of v){let arr=[];for(let row of a){arr.push([...row,x]);if(nz(x))arr.push([...row,neg(x)])}a=arr;}return a;}
function lift(w){let x=[];for(let i=0;i<w.length;i++)for(let j=i;j<w.length;j++)x.push(mul(w[i],w[j]));return x;}
let stats={anchors:0,inner:0,obstructions:0};
function anchored(M,I,J,C){
  const m=M.length,n=M[0].length,k=I.length;let rows=M.map((row,i)=>I.includes(i)?[C[I.indexOf(i)]]:signs(J.map(j=>row[j]))),cols=Array.from({length:n},(_,j)=>J.includes(j)?[Array.from({length:k},(_,i)=>i===J.indexOf(j)?one:z)]:signs(I.map(i=>M[i][j])).map(c=>solve(C,c)));
  const sq=M.map(r=>r.map(a=>mul(a,a)));
  function go(sel,ws){stats.inner++;
    // sel contains anchor rows and all chosen at this node; their lifts are independent.
    let allowed=cols.map((cs,j)=>cs.filter(h=>sel.every((i,t)=>eq(mul(dot(ws[t],h),dot(ws[t],h)),sq[i][j]))));
    for(let j=0;j<n;j++)if(!allowed[j].length){stats.obstructions++;return{R:new Set(sel),S:new Set([...J,j])}}
    const lifts=ws.map(lift), A=Array.from({length:k*(k+1)/2},(_,d)=>lifts.map(v=>v[d]));
    let pick=Array(m), bad=-1, mismatch=[],out=[];
    for(let i=0;i<m;i++){let t=sel.indexOf(i);if(t>=0){pick[i]=ws[t];continue;}let mis=[],outs=[];for(let w of rows[i]){let co=solve(A,lift(w));if(!co){outs.push(w);continue;}let j=0;for(;j<n;j++)if(!eq(dot(co,sel.map(q=>sq[q][j])),sq[i][j]))break;if(j===n){pick[i]=w;break;}mis.push(j);}if(!pick[i]){bad=i;mismatch=mis;out=outs;break;}}
    if(bad<0){let hs=allowed.map(a=>a[0]);return{Y:pick.map(w=>hs.map(h=>dot(w,h)))}}
    let R=new Set([...sel,bad]),S=new Set([...J,...mismatch]);for(let w of out){let v=go([...sel,bad],[...ws,w]);if(v.Y)return v;for(let i of v.R)R.add(i);for(let j of v.S)S.add(j);}return{R,S};
  }
  return go(I,C);
}
function rec(M,r,I,J,C){stats.anchors++;const k=I.length;let x=anchored(M,I,J,C);if(x.Y)return x;if(k===r)return x;let R=new Set(x.R),S=new Set(x.S);for(let i of x.R)if(!I.includes(i))for(let j of x.S)if(!J.includes(j)){for(let rw of signs([...J.map(q=>M[i][q]),M[i][j]]))for(let cw of signs(I.map(q=>M[q][j]))){let D=C.map((c,l)=>[...c,cw[l]]);D.push(rw);if(rank(D)!==k+1)continue;let y=rec(M,r,[...I,i],[...J,j],D);if(y.Y)return y;for(let a of y.R)R.add(a);for(let a of y.S)S.add(a);}}return{R,S};}
function run(M,r){let i=M.findIndex(row=>row.some(nz));if(i<0)return{Y:M};let j=M[i].findIndex(nz);if(r===0)return{R:new Set([i]),S:new Set([j])};return rec(M,r,[i],[j],[[M[i][j]]]);}
function brute(M,r){let nzs=[];let X=M.map(r=>r.slice());for(let i=0;i<M.length;i++)for(let j=0;j<M[i].length;j++)if(nz(M[i][j]))nzs.push([i,j]);for(let mask=0;mask<(1<<nzs.length);mask++){for(let h=0;h<nzs.length;h++){let [i,j]=nzs[h];X[i][j]=mask>>h&1?neg(M[i][j]):M[i][j];}if(rank(X)<=r)return true;}return false;}
function verify(M,r){const x=run(M,r),b=brute(M,r);if(Boolean(x.Y)!==b)throw Error("decision mismatch");if(x.Y){if(rank(x.Y)>r||x.Y.some((row,i)=>row.some((q,j)=>abs(q[0])*M[i][j][1]!==M[i][j][0]*q[1])))throw Error("invalid fit");}else{let N=[...x.R].map(i=>[...x.S].map(j=>M[i][j]));if(brute(N,r))throw Error("invalid witness");}}
let tests=0;for(let mask=0;mask<512;mask++){let M=Array.from({length:3},(_,i)=>Array.from({length:3},(_,j)=>Q(mask>>(3*i+j)&1)));for(let r=0;r<=3;r++){verify(M,r);tests++;}}
let seed=123456789;function rand(n){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n;}
for(let t=0;t<250;t++){let m=2+rand(2),n=2+rand(3),M=Array.from({length:m},()=>Array.from({length:n},()=>Q(rand(4),1+rand(3))));for(let r=0;r<=Math.min(m,n);r++){verify(M,r);tests++;}}
for(let t=0;t<45;t++){let m=4,n=4,M=Array.from({length:m},()=>Array.from({length:n},()=>Q(rand(3)?rand(3):0)));for(let r=1;r<=3;r++){verify(M,r);tests++;}}
const result={tests,...stats,status:"PASS"}; if(typeof nodeOutput==="function") nodeOutput(result); else console.log(JSON.stringify(result));