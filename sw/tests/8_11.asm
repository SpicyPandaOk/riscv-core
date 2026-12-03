# ID:8_11   title:load-use into a branch
# Generated from testplan edit there not here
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
