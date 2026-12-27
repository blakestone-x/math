// Exhaustive finite exceptional-circumference and all template verification.
const M={
  "m4pair": [
    [
      "120",
      "120",
      "012",
      "012"
    ],
    [
      "1201200",
      "1201212",
      "0101012",
      "0122012"
    ]
  ],
  "m4extra": [
    [
      "01122",
      "02001",
      "02001",
      "01122"
    ],
    [
      "01122011022",
      "02001022011",
      "02001022011",
      "01122011022"
    ]
  ],
  "m5pair56": [
    [
      "12001",
      "02122",
      "02101",
      "02001",
      "01122"
    ],
    [
      "120021",
      "021120",
      "021021",
      "022011",
      "011022"
    ]
  ],
  "m5pair67": [
    [
      "022011",
      "011022",
      "011022",
      "022011",
      "011022"
    ],
    [
      "0220011",
      "0111222",
      "0100002",
      "0222111",
      "0110022"
    ]
  ],
  "m6blocks": [
    [
      "2210",
      "1010",
      "1022",
      "1201",
      "0202",
      "0112"
    ],
    [
      "22110",
      "10020",
      "10122",
      "12101",
      "02001",
      "01122"
    ],
    [
      "221100",
      "100221",
      "100102",
      "122102",
      "022011",
      "011022"
    ],
    [
      "2210210",
      "1010210",
      "1022202",
      "1201102",
      "0202012",
      "0112012"
    ]
  ],
  "m7pair56": [
    [
      "01120",
      "22021",
      "11021",
      "00120",
      "22101",
      "21101",
      "00221"
    ],
    [
      "011220",
      "220011",
      "111220",
      "000220",
      "220111",
      "211002",
      "002211"
    ]
  ],
  "m7pair67": [
    [
      "221100",
      "100221",
      "220112",
      "010200",
      "210211",
      "200112",
      "112200"
    ],
    [
      "2211200",
      "1000211",
      "2221122",
      "0100000",
      "2112211",
      "2000122",
      "1122100"
    ]
  ]
};
for(const [name,G] of Object.entries(M)){
  for(const A of G){
    const m=A.length,n=A[0].length;
    if(!A.every(r=>r.length===n&&/^[012]+$/.test(r)))throw Error("matrix shape");
    for(let i=0;i<m;i++)for(let j=0;j<n;j++){
      const C=[A[i][(j+n-1)%n],A[i][(j+1)%n]];
      if(i>0)C.push(A[i-1][j]);if(i<m-1)C.push(A[i+1][j]);
      if(new Set(C).size!==3)throw Error("bad template "+name);
    }
  }
  if(name!=="m4extra"&&!G.every(A=>A.every((r,i)=>r.slice(0,2)===G[0][i].slice(0,2))))throw Error("bad seam");
}
const cols=Array.from({length:81},(_,x)=>Array.from({length:4},(_,i)=>Math.floor(x/3**i)%3));
const E=Array.from({length:6561},()=>[]);let edges=0;
for(let a=0;a<81;a++)for(let b=0;b<81;b++)for(let c=0;c<81;c++){
  if([0,1,2,3].every(i=>{let mask=(1<<cols[a][i])|(1<<cols[c][i]);if(i)mask|=1<<cols[b][i-1];if(i<3)mask|=1<<cols[b][i+1];return mask===7})){
    E[81*a+b].push(81*b+c);edges++;
  }
}
if(edges!==5184)throw Error("edge count");
for(const n of [4,8]){
  let yes=0;
  for(let s=0;s<E.length;s++){
    let cur=new Set([s]);
    for(let k=0;k<n&&cur.size;k++){
      let next=new Set;for(const t of cur)for(const z of E[t])next.add(z);cur=next;
    }
    if(cur.has(s))yes++;
  }
  if(yes!==0)throw Error("unexpected feasible n="+n);
  console.log({n,closedWalkStarts:yes,edges});
}
console.log("All finite templates and both exclusions verified.");
