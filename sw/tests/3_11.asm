# ID:3_11   title:load byte offset 0
# Generated from testplan edit there not here
    main:
        li x1, -1241
        sw x1, 0(x0)
        lb x2, 0(x0)
        ebreak
