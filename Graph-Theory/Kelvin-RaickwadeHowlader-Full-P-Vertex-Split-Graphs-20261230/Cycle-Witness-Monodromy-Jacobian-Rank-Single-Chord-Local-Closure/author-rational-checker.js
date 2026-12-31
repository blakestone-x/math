// Exact rational diagnostic, no proof substitute.
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a}
function Q(a,b=1n){a=BigInt(a);b=BigInt(b);if(!b)throw Error("zero denom");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return [a/g,b/g]}
const Z=Q(0),O=Q(1),add=(x,y)=>Q(x[0]*y[1]+y[0]*x[1],x[1]*y[1]),neg=x=>Q(-x[0],x[1]),sub=(x,y)=>add(x,neg(y)),mul=(x,y)=>Q(x[0]*y[0],x[1]*y[1]),div=(x,y)=>Q(x[0]*y[1],x[1]*y[0]),nz=x=>x[0]!==0n,eq=(x,y)=>x[0]===y[0]&&x[1]===y[1];
function M(n,m,f=()=>Z){return Array.from({length:n},(_,i)=>Array.from({length:m},(_,j)=>f(i,j)))}
function inv(A){let n=A.length,B=A.map((r,i)=>r.concat(M(1,n,(_,j)=>i===j?O:Z)[0]));for(let j=0;j<n;j++){let k=j;while(k<n&&!nz(B[k][j]))k++;if(k===n)return null;[B[j],B[k]]=[B[k],B[j]];let v=B[j][j];B[j]=B[j].map(x=>div(x,v));for(let i=0;i<n;i++)if(i!==j){v=B[i][j];if(nz(v))B[i]=B[i].map((x,l)=>sub(x,mul(v,B[j][l])));}}return B.map(r=>r.slice(n))}
function rank(A){A=A.map(r=>r.slice());let n=A.length,m=A[0].length,k=0;for(let j=0;j<m&&k<n;j++){let a=k;while(a<n&&!nz(A[a][j]))a++;if(a===n)continue;[A[k],A[a]]=[A[a],A[k]];let v=A[k][j];A[k]=A[k].map(x=>div(x,v));for(let i=k+1;i<n;i++){v=A[i][j];if(nz(v))A[i]=A[i].map((x,l)=>sub(x,mul(v,A[k][l])))}k++;}return k}
function cycle(ts){let n=ts.length,v=i=>i<0?[Q(-1),Q(-ts[i+n])]:i>=n?[Q(-1),Q(-ts[i-n])]:[O,Q(ts[i])],det=(x,y)=>sub(mul(x[0],y[1]),mul(x[1],y[0])),a=i=>div(O,det(v(i),v(i+1))),A=M(n,n);for(let i=0;i<n;i++){A[i][i]=neg(div(add(mul(a(i-1),v(i-1)[0]),mul(a(i),v(i+1)[0])),v(i)[0]));let j=(i+1)%n;A[i][j]=A[j][i]=a(i)}return A}
function deriv(B,edges){let n=B.length;return M(n,n+edges.length,(i,j)=>j<n?mul(B[i][j],B[i][j]):mul(Q(2),mul(B[i][edges[j-n][0]],B[i][edges[j-n][1]])))}
function cEdges(n){return Array.from({length:n},(_,i)=>[i,(i+1)%n])}
function check(cond,msg){if(!cond)throw Error(msg)}
let stats={oddFixtures:0,oddChordChecks:0,evenFixtures:0,earChecks:0};
for(let n of [3,5,7,9,11]){
  let fixtures=[Array.from({length:n},(_,i)=>i)];
  if(n>=5){fixtures.push(Array.from({length:n},(_,i)=>i<4?i%2:i-2));fixtures.push(Array.from({length:n},(_,i)=>i%3));if(fixtures.at(-1)[0]===fixtures.at(-1).at(-1))fixtures.pop()}
  for(let ts of fixtures){let A=cycle(ts),B=inv(A);check(B&&B.every((r,i)=>!nz(r[i])),"hollow odd");let E=cEdges(n),R=rank(deriv(B,E));check(R===3,"rank odd");stats.oddFixtures++;
    for(let j=0;j<n;j++)for(let k=j+2;k<n;k++){if(j===0&&k===n-1)continue;let oddArc=(k-j)%2?[...Array(k-j-1)].map((_,i)=>j+i+1):[...Array(n-k+j-1)].map((_,i)=>(k+i+1)%n);let expect=oddArc.every(i=>!nz(A[i][i]));let r=rank(deriv(B,E.concat([[j,k]])));check((r===3)===expect,"local derivative criterion");stats.oddChordChecks++}
    if(ts.every((x,i)=>ts.indexOf(x)===i)&&n>=5){for(let m=1;m<=n;m++){let chords=Array.from({length:m},(_,i)=>[(i+n-1)%n,(i+1)%n]);let r=rank(deriv(B,E.concat(chords)));check(r===Math.min(n,m+3),"ear rank");stats.earChecks++}}
  }
}
for(let n of [4,6,8,10]){let A=M(n,n),E=cEdges(n);for(let i=0;i<n;i++)A[i][(i+1)%n]=A[(i+1)%n][i]=Q(i===0?2:1);let B=inv(A);check(B&&B.every((r,i)=>!nz(r[i])),"even hollow");check(rank(deriv(B,E))===n,"even full");stats.evenFixtures++;
let T=M(n,n);for(let i=0;i<n;i++)T[i][(i+1)%n]=T[(i+1)%n][i]=Q(i===0?(-1)**(n/2+1):1);let U=inv(T);check(U&&U.every((r,i)=>!nz(r[i])),"even degenerate hollow");check(rank(deriv(U,E))===2,"even degenerate rank");stats.evenFixtures++;
}
globalThis.RESULT=stats;
console.log(JSON.stringify(globalThis.RESULT));
