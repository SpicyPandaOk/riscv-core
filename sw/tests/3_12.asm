# ID:3_12   title:load byte offset 1
# Generated from testplan edit there not here
    main:
        li x1, -124121
        sw x1, 0(x0)
        lb x2, 1(x0)
        ebreak
