# ID:8_04   title:load use hazard
# Generated from testplan edit there not here
    main:
        li x1, 10
        sw x1, 0(x0)
        lw x2, 0(x0)
        add x3, x2, x2
        ebreak
