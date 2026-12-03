# ID:8_05   title:load store hazard
# Generated from testplan edit there not here
    main:
        li x1, 10
        sw x1, 0(x0)
        lw x2, 0(x0)
        sw x2, 4(x0)
        ebreak
