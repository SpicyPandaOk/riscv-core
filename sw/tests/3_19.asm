# ID:3_19   title:load half unsigned
# Generated from testplan edit there not here
    main:
        li x1, -12391
        sw x1, 0(x0)
        lhu x2, 0(x0)
        ebreak
