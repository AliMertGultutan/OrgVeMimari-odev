# Hafta 5: 4 Bitlik ALU

İki adet 4 bitlik sayı üzerinde `select` ile seçilen işlemi yapan aritmetik mantık birimi.

EDA Playground: https://www.edaplayground.com/x/kU5e

| select | İşlem | cikis |
|---|---|---|
| 00 | Toplama | a + b |
| 01 | Çıkarma | a - b |
| 10 | AND | a & b |
| 11 | OR | a \| b |

Çıkış 4 bit olduğu için sonuçlar 16'ya göre mod alınmış olarak görünür: 12 + 7 = 19 yerine 3, 3 - 5 = -2 yerine 14 (ikiye tümleyen gösterimde -2).

## Simülasyon çıktısı

```
1) Dort islem, ayni girisler
[OK]   t=10 ns | select=00 TOPLAMA | a=1001 (9) b=0100 (4) | cikis=1101 (13)
[OK]   t=20 ns | select=01 CIKARMA | a=1001 (9) b=0100 (4) | cikis=0101 (5)
[OK]   t=30 ns | select=10 AND     | a=1001 (9) b=0100 (4) | cikis=0000 (0)
[OK]   t=40 ns | select=11 OR      | a=1001 (9) b=0100 (4) | cikis=1101 (13)
2) Sinir durumlari
[OK]   t=50 ns | select=00 TOPLAMA | a=1100 (12) b=0111 (7) | cikis=0011 (3)
[OK]   t=60 ns | select=01 CIKARMA | a=0011 (3) b=0101 (5) | cikis=1110 (14)
[OK]   t=70 ns | select=01 CIKARMA | a=1010 (10) b=1010 (10) | cikis=0000 (0)
[OK]   t=80 ns | select=10 AND     | a=1110 (14) b=1011 (11) | cikis=1010 (10)
[OK]   t=90 ns | select=11 OR      | a=1010 (10) b=0101 (5) | cikis=1111 (15)
3) Olasi butun girisler (4 x 16 x 16 = 1024)
1024 kombinasyon denendi
TUM TESTLER BASARILI
```

## Dalga formu

![Dalga formu](dalga_formu.png)
