// Independent exact weak-cut check for a signed elementary triple merger.
function* pmt(a,k=0){if(k===a.length){yield a.slice();return;}for(let j=k;j<a.length;j++){[a[k],a[j]]=[a[j],a[k]];yield* pmt(a,k+1);[a[k],a[j]]=[a[j],a[k]];}}
function widths(n,k){
  const out=[];
  function visit(cuts,min){if(cuts.length===k-1){out.push(Array.from({length:n},(_,i)=>cuts.filter(c=>i>=c).length));return;}for(let j=min;j<=n;j++)visit([...cuts,j],j);}
  visit([],0);return out;
}
function count(n,M){
  const h=M.length,k=M[0].length,xx=widths(n,k),yy=widths(n,h);let a=0,b=0;
  for(const x of pmt(Array.from({length:n},(_,i)=>i))){let g=0;
    for(const u of xx)for(const v of yy){const last=Array(h*k).fill(-1);let ok=true;for(let i=0;i<n;i++){const row=v[x[i]],col=u[i],s=M[row][col],c=row*k+col;if(s===0||(last[c]>=0&&s*(x[i]-last[c])<=0)){ok=false;break;}last[c]=x[i];}if(ok)g++;}
    a+=Number(g>0);b+=g;
  }return[a,b];
}
const A=[[1,1],[1,-1]],M=Array.from({length:6},()=>Array(6).fill(0));
for(let v=0;v<2;v++)for(let u=0;u<2;u++){
 const s=A[v][u],r=3*v+1,c=3*u+1;
 M[r][c]=s;M[r-s][c-1]=s;M[r+s][c+1]=s;
}
const res=[];
for(let n=0;n<=5;n++){const a=count(n,A),b=count(n,M);if(a[0]!==b[0])throw Error(JSON.stringify({n,a,b}));res.push([n,a[0],a[1],b[1]]);}
console.log(JSON.stringify(res));
