# Ho ten: Dang Hoang Anh Duy - MSSV: 25520412 - Muc dich: Tim gio co chi so AQI cao nhat trong ca ngay, 8 gio dau va 12 gio cuoi
# Ke hoach dung thanh ghi trong main:
# $a0, $a1: truyen dia chi bat dau mang con va so gio cho max_hour, sau do truyen gia tri va gio cho print_max
# $v0, $v1: nhan gia tri AQI cao nhat va chi so gio tuong ung tu max_hour

.data
aqi:  .word  62,  58,  55,  52,  50,  57,  78, 112, 135, 128, 104,  92
      .word  85,  80,  83,  95, 118, 152, 168, 155, 131, 108,  88,  70
m1:   .asciiz "Cao nhat: "
m2:   .asciiz " luc "
m3:   .asciiz " gio\n"

.text
.globl main
main:
  # Lan goi 1: ca ngay (24 gio tu aqi[0])
  la   $a0, aqi
  li   $a1, 24
  jal  max_hour
  add  $a0, $v0, $zero
  add  $a1, $v1, $zero
  jal  print_max

  # Lan goi 2: 8 gio dau ngay (gio 0 den gio 7)
  la   $a0, aqi
  li   $a1, 8
  jal  max_hour
  add  $a0, $v0, $zero
  add  $a1, $v1, $zero
  jal  print_max

  # Lan goi 3: 12 gio cuoi ngay (bat dau tu aqi[12], do doi 12 * 4 = 48 byte)
  la   $a0, aqi
  addi $a0, $a0, 48
  li   $a1, 12
  jal  max_hour
  add  $a0, $v0, $zero
  add  $a1, $v1, $zero
  jal  print_max

  li   $v0, 10
  syscall

# Thu tuc max_hour (thu tuc la):
# - Tham so: $a0 = dia chi nen mang, $a1 = so phan tu (>= 1)
# - Gia tri tra ve: $v0 = gia tri lon nhat, $v1 = chi so cua no (nho nhat neu bang nhau)
# - Thanh ghi su dung: $t0 (chi so i), $t1 (dia chi a[i]), $t2 (gia tri a[i]), $t3 (ket qua slt), $v0, $v1
max_hour:
  lw   $v0, 0($a0)        # gia tri lon nhat ban dau = a[0]
  addi $v1, $zero, 0      # chi so ban dau = 0
  addi $t0, $zero, 1      # i = 1
mh_loop:
  beq  $t0, $a1, mh_done  # thoat neu i == n
  sll  $t1, $t0, 2        # $t1 = 4 * i
  add  $t1, $a0, $t1      # $t1 = dia chi a[i]
  lw   $t2, 0($t1)        # $t2 = a[i]
  slt  $t3, $v0, $t2      # $t3 = 1 neu max < a[i]
  beq  $t3, $zero, mh_next
  add  $v0, $t2, $zero    # cap nhat gia tri lon nhat
  add  $v1, $t0, $zero    # cap nhat chi so
mh_next:
  addi $t0, $t0, 1        # i = i + 1
  j    mh_loop
mh_done:
  jr   $ra

# print_max (cho san): $a0 = chi so AQI, $a1 = gio
print_max:
  add  $t0, $a0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $a1, $zero
  syscall
  li   $v0, 4
  la   $a0, m3
  syscall
  jr   $ra
