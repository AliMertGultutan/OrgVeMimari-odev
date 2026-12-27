# Program Sayacı

8 bitlik yazmaç (register) üzerine kurulu, artma, duraklatma ve atlama yapabilen program sayacı.

EDA Playground: https://www.edaplayground.com/x/rssW

## Yapı

- `register_8bit`: asenkron reset ve yazma izni (`en`) olan 8 bitlik yazmaç
- `program_counter`: `pc_next = jump_en ? jump_addr : pc + 1` değerini yazmaca verir

| rst | en | jump_en | Saat kenarından sonra pc |
|---|---|---|---|
| 1 | x | x | 0 (saat beklenmez) |
| 0 | 0 | x | değişmez |
| 0 | 1 | 0 | pc + 1 |
| 0 | 1 | 1 | jump_addr |

## Simülasyon çıktısı

```
[OK]   t=7 ns | rst=1 en=1 jump_en=0 jump_addr=0 | pc=0 | reset aktif, saat gelse de pc = 0
[OK]   t=16 ns | rst=0 en=1 jump_en=0 jump_addr=0 | pc=1 | ardisil artis
[OK]   t=26 ns | rst=0 en=1 jump_en=0 jump_addr=0 | pc=2 | ardisil artis
[OK]   t=36 ns | rst=0 en=1 jump_en=0 jump_addr=0 | pc=3 | ardisil artis
[OK]   t=46 ns | rst=0 en=0 jump_en=0 jump_addr=0 | pc=3 | duraklatma, en = 0
[OK]   t=56 ns | rst=0 en=0 jump_en=1 jump_addr=50 | pc=3 | en = 0 iken atlama yapilmaz
[OK]   t=66 ns | rst=0 en=1 jump_en=1 jump_addr=20 | pc=20 | atlama, pc = 20
[OK]   t=76 ns | rst=0 en=1 jump_en=0 jump_addr=0 | pc=21 | yeni adresten artis
[OK]   t=86 ns | rst=0 en=1 jump_en=1 jump_addr=255 | pc=255 | en buyuk adrese atlama
[OK]   t=96 ns | rst=0 en=1 jump_en=0 jump_addr=0 | pc=0 | tasma, 255 sonrasi 0
[OK]   t=106 ns | rst=0 en=1 jump_en=0 jump_addr=0 | pc=1 | ardisil artis
[OK]   t=108 ns | rst=1 en=1 jump_en=0 jump_addr=0 | pc=0 | asenkron reset, saat beklenmez
TUM TESTLER BASARILI
```

## Dalga formu

Değerler onaltılık tabandadır (14 = 20, 15 = 21, ff = 255).

![Dalga formu](dalga_formu.png)
