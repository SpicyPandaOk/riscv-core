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
        addi x1, x0, -1366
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
        sll x3, x1, x2
        ebreak
```

### 2.8 srl functionality
**CONCEPT**
srl by r2
**PROGRAM**
```assembly
    main:
        addi x1, x0, 124
        addi x2, x0, -1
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

### 3.9 store half with offset 2
**CONCEPT**
store half with offset 2
**PROGRAM**
```assembly
    main:
        li x1, 2891124
        sh x1, 2(x0)
        ebreak
```

### 3.10 store word 
**CONCEPT**
store word no offset
**PROGRAM**
```assembly
    main:
        li x1, 1241
        sw x1, 0(x0)
        ebreak
```
### 3.11 load byte offset 0
**CONCEPT**
loads byte with no offset
**PROGRAM**
```assembly
    main:
        li x1, -1241
        sw x1, 0(x0)
        lb x2, 0(x0)
        ebreak
```

### 3.12 load byte offset 1
**CONCEPT**
loads byte offset 1
**PROGRAM**
```assembly 
    main:
        li x1, -124121
        sw x1, 0(x0)
        lb x2, 1(x0)
        ebreak
```

### 3.13 load byte offset 2
**CONCEPT**
load byte offset 2
**PROGRAM**
```assembly
    main:
        li x1, -12391
        sw x1, 0(x0)
        lb x2, 2(x0)
        ebreak
```

### 3.14 load byte with register offset
**CONCEPT**
load byte with register offset
**PROGRAM**
```assembly
    main:
        li x1, 12391
        li x2, 16
        sw x1, 0(x2)
        lb x2, 0(x2)
        ebreak
```

### 3.15 load half with no offset
**CONCEPT**
load half with a 0 offset
**PROGRAM**
```assembly
    main:
        li x1, 12391
        sw x1, 0(x0)
        lh x2, 0(x0)
        ebreak
```

### 3.17 load word 
**CONCEPT**
load a word from memory
**PROGRAM**
```assembly
    main:
        li x1, 12391
        sw x1, 0(x0)
        lw x2, 0(x0)
        ebreak
```

### 3.18 load byte unsigned
**CONCEPT**
load unsigned byte from memory
**PROGRAM**
```assembly
    main:
        li x1, -12391
        sw x1, 0(x0)
        lbu x2, 0(x0)
        ebreak
```

### 3.19 load half unsigned
**CONCEPT**
load unsigned half from memory
**PROGRAM**
```assembly
    main:
        li x1, -12391
        sw x1, 0(x0)
        lhu x2, 0(x0)
        ebreak
```

## branch tests

### 4.1 branch equal taken
**CONCEPT**
branch should be taken
**PROGRAM**
```assembly
    main:
        li x1, 5
        li x2, 5
        beq x1, x2, 8
        li x3, 10
        li x4, 10
        ebreak
```
### 4.2 branch equal not taken
**CONCEPT**
branch should not take
**PROGRAM**
```assembly
    main:
        li x1, 5
        li x2, 10
        beq x1, x2, 8
        li x3, 15
        li x4, 20
        ebreak
```

### 4.3 branch not equal taken
**CONCEPT**
branch should take on not equal reg
**PROGRAM**
```assembly
    main:
        li x1, 5
        li x2, 10
        bne x1, x2, 8
        li x3, 15
        li x4, 20
        ebreak
```

### 4.4 branch not equal not taken
**CONCEPT**
branch should not take on not equal
**PROGRAM**
```assembly
    main:
        li x1, 5
        li x2, 5
        bne x1, x2, 8
        li x3, 10
        li x4, 15
        ebreak
```

### 4.5 branch less than taken
**CONCEPT**
branch should take on less than
**PROGRAM**
```assembly
    main:
        li x1, -5
        li x2, 5
        blt x1, x2, 8
        li x3, 10
        li x4, 15
        ebreak
```

### 4.6 branch less than not taken
**CONCEPT**
branch shouldnt take on not less than
**PROGRAM**
```assembly
    main:
        li x1, -5
        li x2, -10
        blt x1, x2, 8
        li x3, 10
        li x4, 15
        ebreak
```

### 4.7 branch greater taken
**CONCEPT**
branch should take on greater register
**PROGRAM**
```assembly
    main:
        li x1, 5
        li x2, -10
        bge x1, x2, 8
        li x3, 15
        li x4, 20
        ebreak
```

### 4.8 branch greater not taken
**CONCEPT** 
branch should not take on smaller register
**PROGRAM**
```assembly
    main:
        li x1, -5
        li x2, -10
        bge x2, x1, 8
        li x3, 15
        li x4, 20
        ebreak
```

### 4.9 bltu taken
**CONCEPT**
branch should take on unsigned less value
**PROGRAM**
```assembly
    main:
        li x1, -5
        li x2, 10
        bltu x2, x1, 8
        li x3, 15
        li x4, 20
        ebreak
```

### 4.10 bltu not taken
**CONCEPT**
branch should not take on unsigned greater value
**PROGRAM**
```assembly
    main:
        li x1, -5
        li x2, 10
        bltu x1, x2, 8
        li x3, 15
        li x4, 20
        ebreak
```

### 4.11 bgeu taken
**CONCEPT**
branch should taken on unsigned greater value
**PROGRAM**
```assembly
    main:   
        li x1, 5
        li x2, -20
        bgeu x2, x1, 8
        li x3, 10
        li x4, 15
        ebreak
```

### 4.12 bgeu not taken
**CONCEPT**
branch should not take on unsigned less value
**PROGRAM**
```assembly
    main:
        li x1, 5
        li x2, -20
        bgeu x1, x2, 8
        li x3, 10
        li x4, 15
        ebreak
```

### 4.13 branch backwards
**CONCEPT**
branch taken with negative immediate
**PROGRAM**
```assembly
    main:
        li x1, 5
        addi x1, x1, -1
        beq x1, x0, 8
        bne x1, x0, -8
        ebreak
```


## jump tests
### 5.1 jal
**CONCEPT**
jump and link 
**PROGRAM**
```assembly
    main:
        li x1, 10
        jal x2, 8
        li x3, 5
        li x4, 15
        add x5, x2, x3
        ebreak
```
### 5.2 jalr
**CONCEPT**
jump and link register
```assembly
    main:
        li x1, 7
        jalr x2, x1, 9
        li x3, 5
        li x4, 10
        li x5, 15
        add x6, x5, x2
        ebreak
```
## lui and auipc
### 6.1 lui
**CONCEPT**
load upper immediate to reg
**PROGRAM&**
```assembly
    main:
        lui x2, 125
        ebreak
```
### 6.2 auipc
**CONCEPT**
loads immediate to pc
**PROGRAM**
```assembly
    main:
        nop
        nop
        nop
        nop
        auipc x1, 290
        ebreak
```

## MUL extension

### 7.1 mul
**CONCEPT**
mul two numbers and write back
**PROGRAM**
```assembly
    main:
        li x1, 12
        li x2, 141
        mul x3, x1, x2
        ebreak
```

### 7.2 mulh
**CONCEPT**
mul two numbers and write back upper bits
**PROGRAM**
```assembly
    main:
        li x1, 129201
        li x2, -192
        mulh x3, x1, x2
        ebreak
```
### 7.3 mulhsu
**CONCEPT**
mul signed and unsigned and write back upper bits
**PROGRAM**
```assembly
    main:
        li x1, -15
        li x2, -1290
        mulhsu x3, x1, x2
        ebreak
```

### 7.4 mulhu
**CONCEPT**
mul both unsigned values write back up  
**PROGRAM**
```assembly
    main:
        li x1, -15
        li x2, -12912
        mulhu x3, x1, x2
        ebreak
```

### 7.5 div non zero
**CONCEPT**
division by non zero
**PROGRAM**
```assembly
    main:
        li x1, 12921
        li x2, 123
        div x3, x1, x2
        ebreak
```

### 7.6 div zero
**CONCEPT**
division by zero
**PROGRAM**
```assembly
    main:
        li x1, 12910
        li x2, 0
        div x3, x1, x2
        ebreak
```

### 7.7 div max negative by -1
**CONCEPT**
div edge case
**PROGRAM**
```assembly
    main:
        li x1, -2147483648
        li x2, -1
        div x3, x1, x2
        ebreak
```

### 7.8 divu 
**CONCEPT**
unsigned division
**PROGRAM**
```assembly
    main:
        li x1, -1231
        li x2, 12
        divu x3, x1, x2
        ebreak
```

### 7.9 rem
**CONCEPT**
remainder by non zero
**PROGRAM**
```assembly
    main:
        li x1, -281231
        li x2, 12
        rem x3, x1, x2
        ebreak
```
### 7.10 rem by 0
**CONCEPT**
remainder by 0 
**PROGRAM**
```assembly
    main:
        li x1, 129310
        li x2, 0
        rem x3, x1, x2
        ebreak
```

### 7.11 remu
**CONCEPT**
raminder by unsigned
**PROGRAM**
```assembly
    main:
        li x1, -9212431
        li x2, -124124
        remu x3, x1, x2
        ebreak
```
## pipeline hazards
### 8.1 1 stage use hazard
**CONCEPT**
use register 1 cycle after its found
**PROGRAM**
```assembly
    main:
        li x1, 10
        add x2, x1, x1
        add x3, x2, x1
        ebreak
```
### 8.2 2 stage use hazard
**CONCEPT**
use register 2 cycle after found
**PROGRAM**
```assembly
    main:
        li x1, 10
        add x2, x1, x1
        nop
        add x3, x2, x1
        ebreak
```

### 8.3 3 stage use hazard
**CONCEPT**
use register 3 cycle after found
**PROGRAM**
```assembly
    main:
        li x1, 10
        add x2, x1, x1
        nop
        nop
        add x3, x2, x1
        ebreak
```

### 8.4 load use hazard
**CONCEPT**
use register after load
**PROGRAM**
```assembly
    main:
        li x1, 10
        sw x1, 0(x0)
        lw x2, 0(x0)
        add x3, x2, x2
        ebreak
```

### 8.5 load store hazard
**CONCEPT**
store register after load
**PROGRAM**
```assembly
    main:
        li x1, 10
        sw x1, 0(x0)
        lw x2, 0(x0)
        sw x2, 4(x0)
        ebreak
```

### 8.6 branch forwarding
**CONCEPT**
use forward register in branch
**PROGRAM**
```assembly
    main:
        li x1, 10
        li x3, 20
        add x2, x1, x1
        beq x2, x3, 8
        li x4, 25
        li x5, 30
        ebreak
```
### 8.7 x0 forwarding
**CONCEPT**
adds to x0 must not be forwarded
**PROGRAM**
```assembly
    main:
        addi x0, x0, 10
        add x5, x0, x0
        ebreak
```
### 8.8 mispredict: predicted not taken, actually taken
**CONCEPT**
the first time a branch is seen the predictor has no entry, so it predicts not taken and fetches the fall-through path. the branch resolves taken in EX and both wrong-path instructions must be flushed. expected: x5 = 0, x6 = 0, x7 = 7
**PROGRAM**
```assembly
    main:
        li   x1, 3
        li   x2, 3
        beq  x1, x2, target     # taken, predicted not taken
        addi x5, x0, 99         # wrong path: must not execute
        addi x6, x0, 99         # wrong path: must not execute
    target:
        addi x7, x0, 7
        ebreak
```

### 8.9 mispredict: predicted taken, actually not taken (loop exit)
**CONCEPT**
a countdown loop trains the predictor to predict the back edge taken. on the last iteration the branch falls through, a mispredict in the other direction, and the instructions fetched from the top of the loop must be flushed. the bne also needs x1 forwarded from the instruction right before it. expected: x1 = 0, x2 = 5 (the body ran exactly 5 times), x3 = 1
**PROGRAM**
```assembly
    main:
        li   x1, 5              # loop counter
        li   x2, 0              # iteration count
    loop:
        addi x2, x2, 1
        addi x1, x1, -1
        bne  x1, x0, loop       # taken 4 times, then not taken
        addi x3, x0, 1          # runs once after the loop
        ebreak
```


### 8.10 wrong-path store squashed
**CONCEPT**
a store in the shadow of a taken branch must never write memory. stores issue from EX, so the flush has to clear them before they get there. checked by the end-of-test memory comparison. expected: mem[0] = 0, mem[1] = 0, x9 = 9
**PROGRAM**
```assembly
    main:
        li   x8, 1234
        beq  x0, x0, skip       # always taken
        sw   x8, 0(x0)          # wrong path: must not reach memory
        sw   x8, 4(x0)          # wrong path: must not reach memory
    skip:
        addi x9, x0, 9
        ebreak
```

### 8.11 load-use into a branch
**CONCEPT**
the branch compares a register that was just loaded, so the pipeline must stall for the load and then forward the loaded value into the comparison. the branch is taken, so the instruction after it must also be flushed. expected: x13 = 0, x14 = 14
**PROGRAM**
```assembly
    main:
        li   x10, 42
        sw   x10, 0(x0)
        li   x11, 42
        lw   x12, 0(x0)
        beq  x12, x11, match    # needs the loaded value: stall, then taken
        addi x13, x0, 99        # wrong path
    match:
        addi x14, x0, 14
        ebreak
```

### 8.12 back-to-back branches
**CONCEPT**
a not-taken branch directly followed by a taken one, then a taken branch whose wrong path is another branch. the wrong-path branch must not redirect the PC even though it gets fetched and decoded. expected: x20 = 0, x21 = 0, x22 = 22
**PROGRAM**
```assembly
    main:
        li   x1, 1
        li   x2, 2
        beq  x1, x2, bad        # not taken
        bne  x1, x2, second     # taken, right behind another branch
        addi x20, x0, 99        # wrong path
    second:
        beq  x0, x0, third      # taken
        beq  x0, x0, bad        # wrong-path branch: must not redirect the PC
    third:
        addi x22, x0, 22
        ebreak
    bad:
        addi x21, x0, 99        # never reached
        ebreak
```

### 8.13 ebreak on the wrong path must not halt
**CONCEPT**
an ebreak in the shadow of a taken branch gets fetched and decoded, but it must be flushed and must not halt the CPU. this is why sticky_halt is set when ebreak reaches EX and not when it is decoded. if the CPU halts here, the scoreboard reports a halt mismatch. expected: x15 = 15, and the halt happens at the final ebreak
**PROGRAM**
```assembly
    main:
        beq  x0, x0, go         # taken
        ebreak                  # wrong path: must NOT halt the CPU
    go:
        addi x15, x0, 15
        ebreak
```

### 8.14 jump squashing (jal and jalr)
**CONCEPT**
jal and jalr always redirect the PC, so the instruction after each one must be flushed. the jalr target comes from the link register jal just wrote: x1 = 4, target = 4 + 12 = 16. expected: x1 = 4, x16 = 0, x17 = 0, x18 = 18
**PROGRAM**
```assembly
    main:
        jal  x1, over           # addr 0: x1 = 4
        addi x16, x0, 99        # addr 4: wrong path after jal
    over:
        jalr x0, x1, 12         # addr 8: jump to 4 + 12 = 16
        addi x17, x0, 99        # addr 12: wrong path after jalr
        addi x18, x0, 18        # addr 16
        ebreak
```
## random
### 9.1
**CONCEPT**
checks every register
**PROGRAM**
```assembly
    main:
        li x1, 5
        li x2, 10
        li x3, 15
        li x4, 20
        li x5, 25
        li x6, 30
        li x7, 35
        li x8, 40
        li x9, 45
        li x10, 50
        li x11, 55
        li x12, 60
        li x13, 65
        li x14, 70
        li x15, 75
        li x16, 85
        li x17, 90
        li x18, 95
        li x19, 100
        li x20, 105
        li x21, 110
        li x22, 115
        li x23, 120
        li x24, 125
        li x25, 130
        li x26, 135
        li x27, 140
        li x28, 145
        li x29, 150
        li x30, 155
        li x31, 160
        ebreak
```

### 9.2
**CONCEPT**
checks for shift Arithmetic vs logical error
**PROGRAM**
```assembly
    main:
        addi x4, x0, -1
        addi x9, x0, 11
        srli x7, x4, 11
        srai x8, x4, 11
        srl  x10, x4, x9
        sra  x11, x4, x9
        ebreak
```