// Exact rational matrix identities supporting the Markov branch examples.
"use strict";
const abs=x=>x<0n?-x:x;
function gcd(a,b){a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a}
function r(a,b=1n){if(!b)throw Error("denominator");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]}
const add=(a,b)=>r(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const mul=(a,b)=>r(a[0]*b[0],a[1]*b[1]);
const neg=a=>[-a[0],a[1]];
const R=a=>r(BigInt(a));
function mat(rows){return rows.map(row=>row.map(x=>Array.isArray(x)?r(BigInt(x[0]),BigInt(x[1])):R(x)))}
function mm(A,B){let n=A.length;return A.map(row=>B[0].map((_,j)=>row.reduce((s,x,k)=>add(s,mul(x,B[k][j])),R(0))))}
function plus(A,B){return A.map((row,i)=>row.map((v,j)=>add(v,B[i][j])))}
function scale(A,c){return A.map(row=>row.map(v=>mul(v,c)))}
function tr(A){return A[0].map((_,j)=>A.map(row=>row[j]))}
function eye(n){return Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>R(i===j?1:0)))}
function equal(A,B){return A.every((row,i)=>row.every((v,j)=>v[0]===B[i][j][0]&&v[1]===B[i][j][1]))}
let checks=0;function ck(x){checks++;if(!x)throw Error("identity "+checks)}
let I=eye(3),Z=scale(I,R(0)),C=mat([[0,1,0],[0,0,1],[1,0,0]]),E=mat(Array(3).fill([[1,3],[1,3],[1,3]]));
let S=plus(C,scale(tr(C),R(-1)));let S2=mm(S,S),S3=mm(S2,S);
ck(equal(mm(E,E),E));ck(equal(mm(E,S),Z));ck(equal(mm(S,E),Z));
ck(equal(plus(S3,scale(S,R(3))),Z));
ck(equal(S2,scale(plus(I,scale(E,R(-1))),R(-3))));
let rho=r(1n,2n**20n),P=plus(E,scale(plus(I,scale(E,R(-1))),rho));
ck(equal(mm(P,S),mm(S,P)));ck(equal(mm(P,E),E));ck(equal(mm(P,plus(I,scale(E,R(-1)))),scale(plus(I,scale(E,R(-1))),rho)));
let QP=mat([[[1,2],[1,4],[1,4]],[0,[1,2],[1,2]],[0,0,1]]);
let Ps=mat([[[1,2],0,[1,2]],[0,[1,2],[1,2]],[0,0,1]]);
let N=mat([[0,[1,2],[-1,2]],[0,0,0],[0,0,0]]),Pu=plus(I,N);
ck(equal(mm(N,N),Z));ck(equal(mm(Ps,Pu),QP));ck(equal(mm(Pu,Ps),QP));ck(equal(mm(N,Ps),mm(Ps,N)));
let E1=mat([[0,0,1],[0,0,1],[0,0,1]]);
ck(equal(mm(E1,E1),E1));ck(equal(Ps,plus(E1,scale(plus(I,scale(E1,R(-1))),r(1n,2n)))));
ck(equal(mm(E1,N),Z));ck(equal(mm(N,E1),Z));
console.log(JSON.stringify({checks,status:"PASS",examples:["rank-one repeated spectrum nonprimary branch","nonsemisimple unipotent factor"]},null,2));
