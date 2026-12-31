// Independent finite arithmetic diagnostic; not proof of general theorem.
function rank(A) {
  A=A.map(r=>r.map(BigInt)); let m=A.length,n=A[0].length,k=0;
  for(let j=0;j<n && k<m;j++){
    let i=k;while(i<m&&A[i][j]===0n)i++;
    if(i===m)continue;[A[i],A[k]]=[A[k],A[i]];
    for(let r=k+1;r<m;r++)if(A[r][j]!==0n){
      const a=A[k][j],b=A[r][j];for(let l=j;l<n;l++)A[r][l]=a*A[r][l]-b*A[k][l];
      // Divide common gcd to limit exact integer growth.
      let g=0n;for(let l=j+1;l<n;l++)g=gcd(g,A[r][l]);if(g>1n)for(let l=j+1;l<n;l++)A[r][l]/=g;
    }k++;
  }return k;
}
function gcd(a,b){if(a<0)a=-a;if(b<0)b=-b;while(b){[a,b]=[b,a%b]}return a;}
function chord(a,b,n){return a>b?chord(b,a,n):(b-a>1&&!(a===0&&b===n-1)?[a,b]:null);}
function tris(a,b,n){
  if(b-a<2)return [[]]; const out=[];
  for(let c=a+1;c<b;c++)for(const L of tris(a,c,n))for(const R of tris(c,b,n)){
    let e=chord(a,c,n),f=chord(c,b,n);out.push([...L,...R,...(e?[e]:[]),...(f?[f]:[])]);
  }return out;
}
function matrix(t,edges){return t.map((x,i)=>[1,x,x*x,...edges.map(([a,b])=>(a<i&&i<b?-1:1)*(x-t[a])*(x-t[b]))]);}
let triChecks=0,earChecks=0,rankCounts={};
for(let n=3;n<=10;n++){
  const ts=tris(0,n-1,n);for(let family=0;family<3;family++){
    // All slope lists pairwise distinct; vary cyclic/projective order.
    const t=Array.from({length:n},(_,i)=>family===0?i:family===1?(i%2===0?i+1:-i-1):(n-i)*(n-i)+1);
    for(const E of ts){if(E.length!==n-3||rank(matrix(t,E))!==n)throw Error("tri fail "+n);triChecks++;}
  }
  if(n>=5&&n%2===1){
    const full=Array.from({length:n},(_,i)=>chord((i+n-1)%n,(i+1)%n,n));
    const t=Array.from({length:n},(_,i)=>i%2===0?i+1:-i-1);
    for(let b=1;b<(1<<n);b++){
      const E=full.filter((_,i)=>b&(1<<i));const r=rank(matrix(t,E));
      if(r!==3+Math.min(E.length,n-3))throw Error("ear fail "+n+" "+b);
      earChecks++;rankCounts[n+":"+E.length]=(rankCounts[n+":"+E.length]||0)+1;
    }
  }
}
console.log(JSON.stringify({triChecks,earChecks,rankCounts}));
