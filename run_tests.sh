#!/bin/bash
# Butun simulasyonlari calistirir. Gereken: Icarus Verilog (iverilog, vvp)
cd "$(dirname "$0")" || exit 1
mkdir -p build
basarisiz=0

# kullanim: calistir <klasor> <testbench> <tasarim dosyalari...>
calistir() {
    klasor=$1; tb=$2; shift 2
    dosyalar=()
    for f in "$@"; do dosyalar+=("$klasor/$f.v"); done
    echo "== $tb"
    if ! iverilog -s "$tb" -o "build/$tb.out" "$klasor/$tb.v" "${dosyalar[@]}"; then
        basarisiz=1
        return
    fi
    (cd build && vvp -n "$tb.out") | grep -v "VCD info" > "build/$tb.txt"
    cat "build/$tb.txt"
    if [ ! -s "build/$tb.txt" ] || grep -qE "HATA|hayir|Toplam hata: [1-9]" "build/$tb.txt"; then
        basarisiz=1
    fi
    echo
}

calistir 01-alu-ve-sayac tb_full_adder full_adder
calistir 01-alu-ve-sayac tb_alu4 alu4 full_adder
calistir 01-alu-ve-sayac tb_sayac09 sayac09
calistir 01-alu-ve-sayac tb_sayac09_ud sayac09_ud
calistir 02-dizi-algilayici-ve-ram tb_1011 moore_1011 mealy_1011 eslesme_sayaci
calistir 02-dizi-algilayici-ve-ram tb_ram8x4 ram8x4
calistir 03-lfsr tb_top top counterN lfsr8

if [ $basarisiz -eq 0 ]; then echo "BUTUN SIMULASYONLAR HATASIZ BITTI"; else echo "HATA VAR"; fi
exit $basarisiz
