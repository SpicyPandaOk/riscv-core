# ID:8_13   title:ebreak on the wrong path must not halt
# Generated from testplan edit there not here
    main:
        beq  x0, x0, go         # taken
        ebreak                  # wrong path: must NOT halt the CPU
    go:
        addi x15, x0, 15
        ebreak
