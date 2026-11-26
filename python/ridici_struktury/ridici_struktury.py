n = int(input("Zadej celé číslo větší než 0: "))

sude = 0
liche = 0
prvocisla = 0

for i in range(1, n + 1):
    print(f"Číslo {i}:")


    if i % 2 == 0:
        print("- sudé")
        sude += 1
    else:
        print("- liché")
        liche += 1

    
    if i % 3 == 0:
        print("- dělitelné 3")
    else:
        print("- nedělitelné 3")

    
    if i > 1:
        je_prvocislo = True
        for j in range(2, i):
            if i % j == 0:
                je_prvocislo = False
                break
        if je_prvocislo:
            print("- prvočíslo")
            prvocisla += 1
        else:
            print("- není prvočíslo")
    else:
        print("- není prvočíslo")

    print()  


print("Souhrn:")
print(f"Sudá čísla: {sude}")
print(f"Lichá čísla: {liche}")
print(f"Prvočísla: {prvocisla}")
