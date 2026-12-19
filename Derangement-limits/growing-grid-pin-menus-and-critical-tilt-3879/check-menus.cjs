function* words(m,k,a=[]){if(!m){yield a.slice();return}for(let i=0;i<k;i++){a.push(i);yield*words(m-1,k,a);a.pop()}}
function* tuples(m,r,a=[]){if(!r){yield a.slice();return}for(let i=a.at(-1)??0;i<=m;i++){a.push(i);yield*tuples(m,r-1,a);a.pop()}}
const fixtures=[
 [3,[[[0],[[1,1],[1,2]]],[[2],[[0,0],[0,1]]]]],
 [3,[[[0],[[1,2,1]]],[[],[[2,1]]],[[1],[[2,0,2]]]]],
 [2,[[[0],[[1,1,1,1]]],[[1],[[0,0]]]]],
 [4,[[[0,2],[[1,3],[3,3]]],[[1],[[2,0],[2,3]]],[[0],[[2,2]]]]],
 [2,[[[],[[0,0,1,0]]]]],
 [3,[[[0,2],[[1]]],[[0],[[2]]],[[1,2],[[0]]]]]
];
let grids=0,records=0,inverted=0,gaps=0,menus=0;
for(const [k,T] of fixtures) {
 const E=T.map(([S],i)=>S.length?i:-1).filter(i=>i>=0);
 for(let m=1;m<=(k<=2?10:k===3?7:6);m++)for(const w of words(m,k)){
   const map=new Map();
   for(const a of tuples(m,T.length)){
     grids++;
     const good=T.every(([S,M],i)=>!M.length||M.some(C=>C.length<=a[i]-(a[i-1]??0)&&C.every((x,j)=>w[a[i]-C.length+j]===x)));
     if(!good)continue;
     const c=E.map(i=>{let z=a[i];while(z&&!T[i][0].includes(w[z-1]))z--;return z});
     map.set(c.join(","),{c,a});
   }
   // Independent witness-search membership: retain feasibility of all rows, including
   // unexposed levels, by dynamic programming on the earliest possible true cut.
   for(const {c,a} of map.values()){
     records++;let prior=0,h=0,ee=0;
     for(let i=0;i<T.length;i++){
       const [S,M]=T[i];const A=S.length?c[h++]:0;
       if(S.length&&A&&(!S.includes(w[A-1])))throw Error("anchor");
       let z=Math.max(A,prior);let okay=false;
       for(;z<=m;z++){
         if(S.length&&w.slice(A,z).some(v=>S.includes(v)))break;
         if(!M.length||M.some(C=>C.length<=z-prior&&C.every((v,j)=>w[z-C.length+j]===v))){okay=true;break;}
       }
       if(!okay)throw Error("earliest cut should work");
       if(S.length&&M.length){
         const len=M[0].length;
         const d=z-len-Math.max(A,ee);
         if(d<0||w.slice(Math.max(A,ee),z-len).some(v=>S.includes(v)))throw Error("free gap");
         gaps++;ee=z;
       }
       prior=z;
     }
     for(let j=1;j<c.length;j++)for(let i=0;i<j;i++)if(c[i]>c[j]){
       inverted++;
       if(w.slice(c[j],c[i]).some(v=>T[E[j]][0].includes(v)))throw Error("inversion");
     }
   }
 }
}
console.log({grids,records,inverted,gaps});
