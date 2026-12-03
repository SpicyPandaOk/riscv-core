# ID:8_10   title:wrong-path store squashed
# Generated from testplan edit there not here
    main:
        li   x8, 1234
        beq  x0, x0, skip       # always taken
        sw   x8, 0(x0)          # wrong path: must not reach memory
        sw   x8, 4(x0)          # wrong path: must not reach memory
    skip:
        addi x9, x0, 9
        ebreak
