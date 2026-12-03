# ID:3_18   title:load byte unsigned
# Generated from testplan edit there not here
    main:
        li x1, -12391
        sw x1, 0(x0)
        lbu x2, 0(x0)
        ebreak
