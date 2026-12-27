# Hafta 4: 4 Bitlik Toplayıcı

Dört adet 1 bitlik tam toplayıcının (full adder) elde sinyaliyle birbirine bağlandığı dalgalı elde toplayıcısı (ripple carry adder).

EDA Playground: https://www.edaplayground.com/x/UGi5

## Yapı

- `full_adder`: `Sum = A ^ B ^ Cin`, `Cout = (A & B) | (Cin & (A ^ B))`
- `adder_4bit_rca`: elde yolu `Cin -> fa0 -> c1 -> fa1 -> c2 -> fa2 -> c3 -> fa3 -> Cout`

## Simülasyon çıktısı

```
1) Secilmis ornekler
[OK]   t=10 ns | 0000 + 0000 + 0 = Cout:0 Sum:0000 | 0 + 0 + 0 = 0
[OK]   t=20 ns | 0101 + 0011 + 0 = Cout:0 Sum:1000 | 5 + 3 + 0 = 8
[OK]   t=30 ns | 1001 + 0110 + 0 = Cout:0 Sum:1111 | 9 + 6 + 0 = 15
[OK]   t=40 ns | 1001 + 0110 + 1 = Cout:1 Sum:0000 | 9 + 6 + 1 = 16
[OK]   t=50 ns | 1111 + 0001 + 0 = Cout:1 Sum:0000 | 15 + 1 + 0 = 16
[OK]   t=60 ns | 1100 + 0111 + 0 = Cout:1 Sum:0011 | 12 + 7 + 0 = 19
[OK]   t=70 ns | 1111 + 1111 + 1 = Cout:1 Sum:1111 | 15 + 15 + 1 = 31
2) Olasi butun girisler (16 x 16 x 2 = 512)
512 kombinasyon denendi
TUM TESTLER BASARILI
```

## Dalga formu

![Dalga formu](dalga_formu.png)
