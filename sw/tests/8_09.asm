# ID:8_09   title:mispredict: predicted taken, actually not taken (loop exit)
# Generated from testplan edit there not here
    main:
        li   x1, 5              # loop counter
        li   x2, 0              # iteration count
    loop:
        addi x2, x2, 1
        addi x1, x1, -1
        bne  x1, x0, loop       # taken 4 times, then not taken
        addi x3, x0, 1          # runs once after the loop
        ebreak
