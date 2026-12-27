# Hafta 3: 8 Bitlik 4:1 MUX

`sel` sinyaline göre dört adet 8 bitlik girişten birini çıkışa aktaran seçici devre.

EDA Playground: https://www.edaplayground.com/x/rH_g

| sel | y |
|---|---|
| 00 | d0 |
| 01 | d1 |
| 10 | d2 |
| 11 | d3 |

## Simülasyon çıktısı

```
1) Her sel degeri dogru girisi seciyor mu?
[OK]   t=10 ns | sel=00 | d0=a1 d1=b2 d2=c3 d3=d4 | y=a1
[OK]   t=20 ns | sel=01 | d0=a1 d1=b2 d2=c3 d3=d4 | y=b2
[OK]   t=30 ns | sel=10 | d0=a1 d1=b2 d2=c3 d3=d4 | y=c3
[OK]   t=40 ns | sel=11 | d0=a1 d1=b2 d2=c3 d3=d4 | y=d4
2) Girisler degisince secim yine dogru mu?
[OK]   t=50 ns | sel=11 | d0=00 d1=ff d2=0f d3=f0 | y=f0
[OK]   t=60 ns | sel=10 | d0=00 d1=ff d2=0f d3=f0 | y=0f
[OK]   t=70 ns | sel=01 | d0=00 d1=ff d2=0f d3=f0 | y=ff
[OK]   t=80 ns | sel=00 | d0=00 d1=ff d2=0f d3=f0 | y=00
3) Secili giris degisince cikis da degisiyor mu?
[OK]   t=90 ns | sel=00 | d0=5a d1=ff d2=0f d3=f0 | y=5a
4) Secili olmayan girisler cikisi etkiliyor mu?
[OK]   t=100 ns | sel=00 | d0=5a d1=11 d2=22 d3=33 | y=5a
TUM TESTLER BASARILI
```

## Dalga formu

![Dalga formu](dalga_formu.png)
