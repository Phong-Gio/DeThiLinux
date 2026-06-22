#!/bin/bash

echo "=== DE 4 ==="
cd De4

cat > marks.csv << EOF
Nguyen Van A,SV001,Toan,8.5,HK1
Tran Thi B,SV002,Ly,7.0,HK1
Le Van C,SV003,Hoa,9.0,HK2
Pham Thi D,SV004,Tin,8.0,HK2
EOF

cat > marks2.csv << EOF
Hoang Van E,SV005,Anh,8.7,HK1
Nguyen Thi F,SV006,Sinh,6.5,HK2
EOF

cut -d',' -f4,5 marks.csv > mark_extract.csv
cat marks.csv marks2.csv > all_marks.csv
awk -F',' '$4 >= 8' all_marks.csv > high_scores.csv

cat > factorial.py << EOF
n = int(input())
f = 1
for i in range(1,n+1):
    f *= i
print(f)
EOF

cat > network_info.sh << EOF
#!/bin/bash
hostname -I
hostname
EOF
chmod +x network_info.sh

cat > number_check.sh << EOF
#!/bin/bash
read n
if [ \$((n%2)) -eq 0 ]; then echo "chan"; else echo "le"; fi
if [ \$n -gt 0 ]; then echo "duong"; elif [ \$n -lt 0 ]; then echo "am"; else echo "0"; fi
EOF
chmod +x number_check.sh

echo "=== DE 5 ==="
cd ../De5

cat > books.csv << EOF
Lap trinh Python,Nguyen Van A,2020,NXB Tre,350
Cau truc du lieu,Tran Van B,2018,NXB GD,420
He dieu hanh,Le Van C,2021,NXB KHKT,500
Mang may tinh,Pham Van D,2019,NXB GD,380
Co so du lieu,Hoang Van E,2022,NXB Tre,450
EOF

cat > books2.csv << EOF
Tri tue nhan tao,Nguyen Van F,2023,NXB KHKT,600
Lap trinh C++,Tran Thi G,2017,NXB GD,400
EOF

cut -d',' -f1,5 books.csv > pages.csv
cat books.csv books2.csv > library.csv
sort -t',' -k3,3n library.csv > library_sorted.csv

cat > sum_digits.py << EOF
n = int(input())
s = 0
while n>0:
    s += n%10
    n//=10
print(s)
EOF

cat > user_check.sh << EOF
#!/bin/bash
read user
if id "$user" > /dev/null 2>&1
then echo "OK"
else echo "NO"
fi
EOF
chmod +x user_check.sh

cat > for_loop_example.sh << EOF
#!/bin/bash
for ((i=0;i<=10;i++))
do
echo "2^$i = $((2**i))"
done
EOF
chmod +x for_loop_example.sh

echo "DONE"
