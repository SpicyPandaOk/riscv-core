# ID:3_13   title:load byte offset 2
# Generated from testplan edit there not here
    main:
        li x1, -12391
        sw x1, 0(x0)
        lb x2, 2(x0)
        ebreak
