# Verilog Sayısal Tasarım Blokları

Verilog ile yazılmış temel sayısal tasarım blokları: ALU, sayaçlar, durum makineleri, RAM ve LFSR. Her blok kendi testbench'iyle birlikte gelir.

| Klasör | İçerik |
| --- | --- |
| `01-alu-ve-sayac` | Kapı seviyesinde tam toplayıcı, 4 bit ALU, 0-9 sayaç, yukarı/aşağı sayan yüklenebilir sayaç |
| `02-dizi-algilayici-ve-ram` | 1011 dizisini bulan Moore ve Mealy FSM, eşleşme sayacı, 8x4 RAM |
| `03-lfsr` | 8 bit LFSR ve LFSR'ı N clock'ta bir ilerleten parametreli sayaç |

## Çalıştırma

Gereken: [Icarus Verilog](https://github.com/steveicarus/iverilog) (Mac: `brew install icarus-verilog`)

```bash
./run_tests.sh
```

## Notlar

**ALU:** Toplama, çıkarma, AND ve OR yapar; C, V, Z bayraklarını üretir. Testbench bütün girişleri dener (4 işlem x 16 x 16 = 1024 durum), hata sayısı 0.

**Moore ve Mealy farkı:** Moore'un çıkışı yalnız duruma bağlı, bu yüzden clock kenarından sonra 1 olur. Mealy girişe de baktığı için daha erken 1 olur ve bir durum eksikle çalışır.

![Moore ve Mealy dalga formu](02-dizi-algilayici-ve-ram/docs/dalga_moore_mealy.png)

**LFSR:** Yeni bit `q7 ^ q5 ^ q4 ^ q3`. Ölçülen periyot 255 adım, yani sıfır dışındaki bütün 8 bitlik değerlerden geçiyor.

![LFSR blok şeması](03-lfsr/docs/blok_semasi.png)

## Not

`tb_full_adder.v` ve `moore_1011.v` hazır örneklerden alınmıştır.
