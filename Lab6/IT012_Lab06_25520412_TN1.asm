# Ho ten: Dang Hoang Anh Duy - MSSV: 25520412 - Muc dich: Phan loai chi so AQI (0..500), kiem tra du lieu nhap va in ten muc tu bang dia chi names
# Ke hoach dung thanh ghi trong main:
# $s0: chi so AQI nhap tu ban phim
# $s1: muc chat luong khong khi (1..6) tra ve tu aqi_level
# $t0, $t1: thanh ghi tam kiem tra hop le va tinh dia chi phan tu trong bang names

.data
prompt: .asciiz "Nhap chi so AQI (0-500): "
err:    .asciiz "Chi so khong hop le\n"
msg:    .asciiz "Muc "
dash:   .asciiz " - "
nl:     .asciiz "\n"
n1:     .asciiz "Tot"
n2:     .asciiz "Trung binh"
n3:     .asciiz "Kem"
n4:     .asciiz "Xau"
n5:     .asciiz "Rat xau"
n6:     .asciiz "Nguy hai"
        .align 2
names:  .word n1, n2, n3, n4, n5, n6   # bang dia chi ten muc

.text
.globl main
main:
input:
  li   $v0, 4
  la   $a0, prompt
  syscall
  li   $v0, 5              # doc chi so AQI
  syscall
  add  $s0, $v0, $zero     # $s0 = chi so AQI

  # Kiem tra hop le: neu $s0 < 0 hoac $s0 > 500 thi in err, quay lai input
  slti $t0, $s0, 0         # $t0 = 1 neu $s0 < 0
  bne  $t0, $zero, bad_input
  slti $t0, $s0, 501       # $t0 = 1 neu $s0 <= 500
  beq  $t0, $zero, bad_input

  add  $a0, $s0, $zero
  jal  aqi_level
  add  $s1, $v0, $zero     # $s1 = muc (1..6)

  li   $v0, 4
  la   $a0, msg
  syscall
  li   $v0, 1
  add  $a0, $s1, $zero
  syscall
  li   $v0, 4
  la   $a0, dash
  syscall

  # Lay dia chi ten muc tu bang names roi in
  la   $t0, names          # dia chi nen bang names
  addi $t1, $s1, -1        # chi so k = muc - 1
  sll  $t1, $t1, 2         # do doi = 4 * (muc - 1)
  add  $t0, $t0, $t1       # dia chi names[muc - 1]
  lw   $a0, 0($t0)         # lay dia chi chuoi ten muc
  li   $v0, 4
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 10
  syscall

bad_input:
  li   $v0, 4
  la   $a0, err
  syscall
  j    input

# Thu tuc aqi_level (thu tuc la):
# - Tham so: $a0 = chi so AQI (0..500)
# - Gia tri tra ve: $v0 = muc chat luong khong khi (1..6) theo Bang 1
# - Thanh ghi su dung: $t0 (ket qua so sanh slti), $v0 (tra ve)
aqi_level:
  addi $v0, $zero, 1       # Muc 1: 0..50
  slti $t0, $a0, 51
  bne  $t0, $zero, aqi_done

  addi $v0, $zero, 2       # Muc 2: 51..100
  slti $t0, $a0, 101
  bne  $t0, $zero, aqi_done

  addi $v0, $zero, 3       # Muc 3: 101..150
  slti $t0, $a0, 151
  bne  $t0, $zero, aqi_done

  addi $v0, $zero, 4       # Muc 4: 151..200
  slti $t0, $a0, 201
  bne  $t0, $zero, aqi_done

  addi $v0, $zero, 5       # Muc 5: 201..300
  slti $t0, $a0, 301
  bne  $t0, $zero, aqi_done

  addi $v0, $zero, 6       # Muc 6: 301..500

aqi_done:
  jr   $ra
