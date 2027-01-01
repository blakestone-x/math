function base(n,clauses) {
 let A=[];const v=()=>{for(const a of A)a.push(false);A.push(Array(A.length+1).fill(false));return A.length-1};
 const e=(a,b)=>{if(a===b)throw Error("loop");A[a][b]=A[b][a]=true};
 let s=v(), sides=Array.from({length:n},()=>[[v(),v()],[v(),v()]]);
 for(const row of sides)for(const a of row[0])for(const b of row[1])e(a,b);
 let guards=[],ends=[];
 for(const clause of clauses){let c=v(),d=v();ends.push(c,d);e(c,d);
   for(const [i,t] of clause){e(sides[i][t][0],c);e(sides[i][t][0],d);e(sides[i][1-t][0],c);e(sides[i][1-t][1],d)}
   for(const w of [c,d]){let a=v(),b=v();e(s,a);e(a,b);e(b,w);guards.push(b)}
 }return {A,s,sides,guards,clauses}
}
function rootset(B,bits){return [B.s,...B.guards,...B.sides.flatMap((r,i)=>r[(bits>>i)&1])]}
function good(A,S){let a=Array(A.length).fill(false);for(const x of S)a[x]=true;for(let i=0;i<A.length;i++)for(let j=i+1;j<A.length;j++)if(a[i]&&a[j]&&A[i][j])return false;
 for(let i=0;i<A.length;i++)if(!a[i]&&!S.some(x=>A[i][x]))return false;
 for(let i=0;i<A.length;i++)if(!a[i])for(let j=i+1;j<A.length;j++)if(!a[j]&&A[i][j]&&!S.some(x=>A[i][x]&&A[j][x]))return false;return true}
let all=Array.from({length:8},(_,b)=>Array.from({length:3},(_,i)=>[i,(b>>i)&1]));let tested=0,yes=0;for(let m=1;m<256;m++){let C=all.filter((c,j)=>m>>j&1),B=base(3,C);let sat=false;for(let b=0;b<8;b++){let truth=C.every(c=>c.some(([i,t])=>((b>>i)&1)===t));if(good(B.A,rootset(B,b))!==truth)throw Error("base witness");tested++;sat||=truth}yes+=+sat} 
function blow(B){let n=B.A.length*3,edges=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>B.A[Math.floor(i/3)][Math.floor(j/3)]));let helpers=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(!edges[i][j]&&!(i===3*B.s&&j===3*B.s+1))helpers.push([i,j]);let N=n+helpers.length;function adj(i,j){if(i===j)return false;if(i<n&&j<n)return edges[i][j];if(i>=n&&j>=n)return true;if(i>=n)[i,j]=[j,i];let e=helpers[j-n];return i!==e[0]&&i!==e[1]}
 let root=rootset(B,0).flatMap(x=>[3*x,3*x+1,3*x+2]);let rs=new Set(root);for(let i=0;i<N;i++)if(!rs.has(i)){if(!root.some(s=>adj(i,s)))throw Error("max");for(let j=i+1;j<N;j++)if(!rs.has(j)&&adj(i,j)&&!root.some(s=>adj(i,s)&&adj(j,s)))throw Error("root good");}
 let cover=new Set;for(let h=0;h<helpers.length;h++){let [u,v]=helpers[h],z=n+h;for(let x=0;x<N;x++)if(x!==u&&x!==v&&x!==z&&!adj(x,z))throw Error("helper");cover.add(u+":"+v);cover.add(u+":"+z);cover.add(v+":"+z)}let critical=0;for(let i=0;i<N;i++)for(let j=i+1;j<N;j++)if(!adj(i,j)&&!cover.has(i+":"+j)){if(i!==3*B.s||j!==3*B.s+1)throw Error("coverage");critical++}if(critical!==1)throw Error("critical");return {n,N,helpers:helpers.length,nonedges:cover.size+1}}
let diag=blow(base(3,[all[0]]));console.log(JSON.stringify({testedBaseRootAssignments:tested,satisfiableMasks:yes,diag}));
