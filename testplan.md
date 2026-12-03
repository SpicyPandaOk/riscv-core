# List of all test plans after running the regress

## basic imm functionality

### 1.1 halt behavior
**CONCEPT**
checks that the cpu succesfully halts and retires on an ebreak
**PROGRAM**
```assembly
    main:
        ebreak
```
### 1.2 addi positive 
**CONCEPT**
adds a positive immediate to x0 saves to non 0 register 
**PROGRAM**
```assembly
    main:
        addi x1, x0, 5
        ebreak
```
### 1.3 addi negative
**CONCEPT**
adds a negative immediate to x0 saves to non 0
**PROGRAM**
```assembly
    main:
        addi x1, x0, -9
        ebreak
```
### 1.4 addi alternating bits
**CONCEPT**
adds an immediate with alternating bits to x0 -> non 0
**PROGRAM**
```assembly
    main:
        addi x1, x0, 0xAAA
        ebreak
```
### 1.5 addi non x0
**CONCEPT**
adds to non x0 register -> non 0
**PROGRAM**
```assembly
    main:
        addi x1, x0, 10
        addi x2, x1, 20
        ebreak
```
### 1.6 addi to x0
**CONCEPT**
addi to the 0 register
**PROGRAM**
```assembly 
    main:
        addi x0, x0, 15
        ebreak
```

### 1.7 xori functionality
**CONCEPT**
xori to non0 register
**PROGRAM**
```assembly
    main:
        addi x1, x0, 1231
        xori x2, x1, 1241
        ebreak
```
### 1.8 ori functionality
**CONCEPT**
ori to non0 register
**PROGRAM**
```assembly
    main:
        addi x1, x0, 102
        ori x2, x1, 1291
        ebreak
```
### 1.9 andi functionality
**CONCEPT**
andi to non0 register
**PROGRAM**
```assembly
    main:
        addi x1, x0, 1241
        andi x2, x1, 456
        ebreak
```
### 1.10 slli functionality
**CONCEPT**
slli to non0 register
**PROGRAM**
```assembly
    main:
        addi x1, x0, 457
        slli x2, x1, 12
        ebreak
```

### 1.11 srli functionality
**CONCEPT**
srli to non0 register
**PROGRAM**
```assembly
    main:
        addi x1, x0, 655
        srli x2, x1, 3
        ebreak
```
### 1.12 srai pos functionality
**CONCEPT**
srai positive to non0 register
**PROGRAM**
```assembly
    main:
        addi x1, x0, 192
        srai x2, x1, 5
        ebreak
```
### 1.13 srai neg functionality

**CONCEPT**
srai negative to non0 register
**PROGRAM**
```assembly
    main:
        addi x1, x0, -13
        srai x2, x1, 3
        ebreak
```

### 1.14 slti functionality
**CONCEPT**
 slti on non  zero to non zero
**PROGRAM**
```assembly
    main:
        addi x1, x0, 124
        slti x2, x1, 939
        ebreak
```

### 1.15 sltiu functionality
**CONCEPT**
sltiu on non zero to non zero
**PROGRAM**
```assembly
    main:
        addi x1, x0, 1231
        sltiu x2, x1, 124
        ebreak
```

## Base R type tests

### 2.1 add functionality
**CONCEPT**
add two non zero values to non x0
**PROGRAM**
```assembly
    main:
        addi x1, x0, 5
        addi x2, x0, 14
        add x3, x1, x2
        ebreak
```

### 2.2 add to self
**CONCEPT**
add values and then write back to itself
**PROGRAM**
```assembly
    main:
        addi x1, x0, 4
        addi x2, x0, 20
        add x1, x2, x1
        ebreak
```
### 2.3 sub functionality
**CONCEPT**
subtract non zero values and write to non x0
**PROGRAM**
```assembly
    main:
        addi x1, x0, 30
        addi x2, x0, 13
        sub x3, x1, x2
        ebreak
```
### 2.4 xor functionality
**CONCEPT**
xor two values
**PROGRAM**
```assembly
    main:
        addi x1, x0, 12
        addi x2, x0, 1294
        xor x3, x2, x1
        ebreak
```

### 2.5 or functionality
**CONCEPT**
or two values non zero
**PROGRAM**
```assembly
    main:
        addi x1, x0, 15
        addi x2, x0, 912
        or x3, x1, x2
        ebreak
```

### 2.6 and functionality
**CONCEPT**
and two values non zero
**PROGRAM**
```assembly
    main:
        addi x1, x0, 10
        addi x2, x0, 123
        and x3, x2, x1
        ebreak
```

### 2.7 sll functionality
**CONCEPT** 
sll by r2
**PROGRAM**
```assembly
    main:
        addi x1, x0, 10
        addi x2, x0, 155
        ebreak
```

### 2.8 srl functionality
**CONCEPT**
srl by r2
**PROGRAM**
```assembly
    main:
        addi x1, x0, 124
        addi x2, x0, 13
        srl x3, x2, x1
        ebreak
```

### 2.9 sra functionality
**CONCEPT**
sra by r2
**PROGRAM**
```assembly
    main:
        addi x1, x0, -124
        addi x2, x0, 3
        sra x3, x1, x2
        ebreak
```

### 2.10 slt functionality
**CONCEPT**
slt with two non zero
**PROGRAM**
```assembly
    main:
        addi x1, x0, -1241
        addi x2, x0, 124
        slt x3, x1, x2
        ebreak
```

### 2.11 sltu functionality
**CONCEPT**
sltu with two non zero one negative
**PROGRAM**
```assembly
    main:
        addi x1, x0, -1241
        addi x2, x0, 124
        sltu x3, x1, x2
        ebreak
```

## load and store tests

### 3.1 load immediate small (convenience)
**CONCEPT**
load immediate using li on a small value
**PROGRAM**
```assembly
    main:
        li x1, 12
        ebreak
```

### 3.2 load immediate large (convenience)
**CONCEPT**
load immediate using li on large value
**PROGRAM**
```assembly
    main:
        li x1, 0x0fff0000
        ebreak
```

### 3.3 store byte no offset
**CONCEPT**
store a byte from register with offset 0
**PROGRAM**
```assembly
    main:
        li x1, 305
        sb x1, 0(x0)
        ebreak
```

### 3.4 store byte 1 offset
**CONCEPT** 
store a byte from register offset 1
**PROGRAM**
```assembly
    main:
        li x1, 301
        sb x1, 1(x0)
        ebreak
```

### 3.5 store byte 2 offset
**CONCEPT**
store a byte from register offste 2
**PROGRAM**
```assembly
    main:
        li x1, 3
        sb x1, 2(x0)
        ebreak
```

### 3.6 store byte 3 offset 
**CONCEPT**
store byte from register offset 3
**PROGRAM**
```assembly
    main:
        li x1, 300
        sb x1, 3(x0)
        ebreak
```

### 3.7 store byte not first word
**CONCEPT**
store byte to not first word
**PROGRAM**
```assembly
    main:
        li x1, 20920
        li x2, 20
        sb x1, 0(x2)
        ebreak
```

### 3.8 store half no offset
**CONCEPT**
store half with offset 0
**PROGRAM**
```assembly
    main:
        li x1, 2920
        sh x1, 0(x0)
        ebreak
```

### 3.9 store half offset 1
**CONCEPT**
store half with misaligned offset 1
**PROGRAM**
```assembly
    main:
        li x1, 1294
        sh x1, 1(x0)
        ebreak
```

### 3.10 store half with offset 2
**CONCEPT**
store half with offset 2
**PROGRAM**
```assembly
    main:
        li x1, 2891124
        sh x1, 2(x0)
        ebreak
```

### 3.11 store word 
**CONCEPT**
store word no offset
**PROGRAM**
```assembly
    main:
        li x1, 1241
        sw x1, 0(x0)
        ebreak
```
### 3.12 