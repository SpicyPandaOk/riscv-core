
module cpu (
    input  logic                    clk, rst,

    // the input instruction from imem
    input  logic [31:0] imem_rdata,
    output logic [13:0] imem_addr,

    input  logic [31:0] dmem_rdata,
    output logic [13:0] dmem_addr,
    output logic [31:0] dmem_wdata,
    output logic        dmem_we,
    output logic        dmem_re,
    output logic [3:0]  dmem_be,
    output logic        halted
);

    localparam R_type = 3'd0, I_type = 3'd1, S_type = 3'd2, B_type = 3'd3, U_type = 3'd4, J_type = 3'd5;

    logic        reg_write, mem_to_reg;
    logic        data_read, data_write;
    logic        branch, jump, jalr;
    logic        ALU_src, zero, overflow;
    logic        negative;
    logic        flush;
    logic        halt;
    logic [2:0]  funct3, inst_type;
    logic [4:0]  rs1, rs2, rd, sel;
    logic [6:0]  funct7, opcode;
    logic [31:0] pc, r1, r2, imm, result;

   
   
   

    logic        IF_ID_valid;
    logic        IF_ID_branch_taken;
    logic [31:0] IF_ID_pc;
    logic [31:0] IF_ID_instr;
    

    logic        ID_EX_branch_taken;
    logic        ID_EX_high;
    logic        ID_EX_halt;
    logic        ID_EX_reg_write, ID_EX_mem_to_reg;
    logic        ID_EX_data_read, ID_EX_data_write;
    logic        ID_EX_branch, ID_EX_jump, ID_EX_jalr;
    logic        ID_EX_ALU_src;
    logic        ID_EX_valid;
    logic [2:0]  ID_EX_funct3;
    logic [4:0]  ID_EX_rs1, ID_EX_rs2, ID_EX_rd; 
    logic [4:0]  ID_EX_ALU_sel;
    logic [6:0]  ID_EX_funct7, ID_EX_opcode;
    logic [31:0] ID_EX_pc;
    logic [31:0] ID_EX_r1, ID_EX_r2;
    logic [31:0] ID_EX_imm;
    logic [31:0] ID_EX_instr;
   

    
   


    logic        EX_MEM_st_we;
    logic        EX_MEM_valid;
    logic        EX_MEM_high;
    logic        EX_MEM_halt;
    logic        EX_MEM_reg_write;
    logic        EX_MEM_mem_to_reg;
    logic        EX_MEM_data_read;
    logic        EX_MEM_data_write;
    logic        EX_MEM_branch;
    logic        EX_MEM_jump, EX_MEM_jalr;
    logic        EX_MEM_zero, EX_MEM_overflow;
    logic        EX_MEM_negative;
    logic        EX_MEM_branch_taken;
    logic        EX_MEM_real_branch_taken;
    logic [2:0]  EX_MEM_funct3;
    logic [3:0]  EX_MEM_st_be;
    logic [4:0]  EX_MEM_rd;
    logic [31:0] EX_MEM_ALU_result, EX_MEM_r2;
    logic [31:0] EX_MEM_addr, EX_MEM_pc;
    logic [31:0] EX_MEM_real_branch_target;
    logic [31:0] EX_MEM_branch_target;
    logic [31:0] EX_MEM_instr;
    logic [31:0] EX_MEM_st_addr;
    logic [31:0] EX_MEM_st_data;


    logic        MEM_WB_st_we;
    logic        MEM_WB_reg_write;
    logic        MEM_WB_mem_to_reg;
    logic        MEM_WB_jump;
    logic        MEM_WB_high;
    logic        MEM_WB_halt;
    logic        MEM_WB_valid;
    logic [3:0]  MEM_WB_st_be;
    logic [4:0]  MEM_WB_rd;
    logic [31:0] MEM_WB_ALU_result;
    logic [31:0] MEM_WB_read_data, MEM_WB_pc;
    logic [31:0] MEM_WB_instr;
    logic [31:0] MEM_WB_st_addr;
    logic [31:0] MEM_WB_st_data;



    

    logic        stall;
    logic [1:0]  fwd_a, fwd_b;
    logic [31:0] alu_a, alu_a_reg, alu_b, alu_b_reg;
    logic [31:0] wb_data;
    

    logic        branch_taken;
    logic        real_branch_taken;
    logic        branch_flush_ind;
    logic [31:0] branch_target;
    logic [31:0] real_branch_target;
    logic [31:0] pc_branch_target;


    logic high;
    logic r1_unsigned;
    logic r2_unsigned;


    logic [31:0] dmem_rdata_processed;
    logic [1:0] ex_off;
    logic [1:0] mem_off;
    logic [31:0] next_pc;

    logic        sticky_halt;

    
    assign ex_off = result[1:0];
    assign mem_off = EX_MEM_addr[1:0];
    assign branch_flush_ind = (ID_EX_branch) & (real_branch_taken ^ ID_EX_branch_taken);
    assign flush = branch_flush_ind || ID_EX_jump || ID_EX_jalr || ID_EX_halt;


    always@(*) begin
        imem_addr = next_pc[13:0];
        dmem_addr = result[13:0];
        dmem_wdata = alu_b_reg;
        dmem_we = ID_EX_data_write;
        dmem_re = ID_EX_data_read;
        dmem_be = 4'b0000;
        if (ID_EX_data_write) begin

            case(ID_EX_funct3)

                3'h2: dmem_be = 4'b1111;
                3'h1: begin
                    dmem_be = 4'b0011 << ex_off;
                    dmem_wdata = {2{alu_b_reg[15:0]}};
                end
                3'h0:begin
                    dmem_be = 4'b0001 << ex_off;
                    dmem_wdata = {4{alu_b_reg[7:0]}};
                end
                default: dmem_be = 4'b0000;

            endcase
        end
    end

        

    always@(*) begin
        
        if(ID_EX_jump || ID_EX_jalr) begin
            pc_branch_target = real_branch_target;
        end
        else if (ID_EX_branch_taken && ~real_branch_taken) begin
            pc_branch_target = ID_EX_pc + 4;
        end
        else if(~ID_EX_branch_taken && real_branch_taken) begin
            pc_branch_target = real_branch_target;
        end
        else if (branch_taken) begin
            pc_branch_target = branch_target;
        end
        else begin
            pc_branch_target = ID_EX_pc + 4;
        end
    end

    always @(*) begin
        real_branch_taken = 1'b0;
        if(ID_EX_branch) begin
            case (ID_EX_funct3)
                3'h0: real_branch_taken = alu_a_reg == alu_b_reg;
                3'h1: real_branch_taken = alu_a_reg != alu_b_reg;
                3'h4: real_branch_taken = ($signed(alu_a_reg) < $signed(alu_b_reg));
                3'h5: real_branch_taken = ($signed(alu_a_reg) >= $signed(alu_b_reg));
                3'h6: real_branch_taken = alu_a_reg < alu_b_reg;
                3'h7: real_branch_taken = alu_a_reg >= alu_b_reg;
                default: real_branch_taken = 1'b0;
            endcase
        end
        

    end
    always@(*) begin
        case ({MEM_WB_jump, MEM_WB_mem_to_reg})
            2'b00: wb_data  = MEM_WB_ALU_result;
            2'b01: wb_data  = MEM_WB_read_data;
            2'b10: wb_data  = MEM_WB_pc + 32'd4; 
            default: wb_data = MEM_WB_ALU_result;
        endcase
    end

    always @(*) begin
        case({real_branch_taken, ID_EX_jump, ID_EX_jalr})
            3'b100, 3'b010: real_branch_target = (ID_EX_imm) + ID_EX_pc;
            3'b011: real_branch_target = (result & ~32'h1);
            3'b001: real_branch_target = (alu_a_reg + ID_EX_imm) & ~32'h1;
            default: real_branch_target = pc + 32'd4;
        endcase
    end
    
    always @(*) begin
        case (fwd_a)
            2'b00: alu_a_reg = ID_EX_r1;
            2'b01: alu_a_reg = wb_data;
            2'b10: alu_a_reg = EX_MEM_ALU_result; 
            default: alu_a_reg = ID_EX_r1;
        endcase
        case (fwd_b)
            2'b00: alu_b_reg = ID_EX_r2;
            2'b01: alu_b_reg = wb_data;
            2'b10: alu_b_reg = EX_MEM_ALU_result; 
            default: alu_b_reg = ID_EX_r2;
        endcase

        alu_b = ID_EX_ALU_src ? ID_EX_imm : alu_b_reg;
        alu_a = ID_EX_opcode == 7'b0010111 ? ID_EX_pc  : alu_a_reg;
    end

    always @(*) begin
        dmem_rdata_processed = 32'd0;
        case (EX_MEM_funct3)
            3'h0: begin 
                case (mem_off)
                    2'b00: dmem_rdata_processed = {{24{dmem_rdata[7]}}, dmem_rdata[7:0]};
                    2'b01: dmem_rdata_processed = {{24{dmem_rdata[15]}}, dmem_rdata[15:8]};
                    2'b10: dmem_rdata_processed = {{24{dmem_rdata[23]}}, dmem_rdata[23:16]};
                    2'b11: dmem_rdata_processed = {{24{dmem_rdata[31]}}, dmem_rdata[31:24]};
                    default: dmem_rdata_processed = 32'b0;
                endcase
            end

            3'h1: begin
                case (mem_off[1])
                    1'b0: dmem_rdata_processed = {{16{dmem_rdata[15]}}, dmem_rdata[15:0]};
                    1'b1: dmem_rdata_processed = {{16{dmem_rdata[31]}}, dmem_rdata[31:16]}; 
                    default: dmem_rdata_processed = 32'b0;
                endcase
            end

            3'h2: dmem_rdata_processed = dmem_rdata;

            3'h4: begin
                case (mem_off)
                    2'b00: dmem_rdata_processed = {{24{1'b0}}, dmem_rdata[7:0]};
                    2'b01: dmem_rdata_processed = {{24{1'b0}}, dmem_rdata[15:8]};
                    2'b10: dmem_rdata_processed = {{24{1'b0}}, dmem_rdata[23:16]};
                    2'b11: dmem_rdata_processed = {{24{1'b0}}, dmem_rdata[31:24]}; 
                    default: dmem_rdata_processed = 32'b0;
                endcase
            end

            3'h5: begin
                case (mem_off[1])
                    1'b0: dmem_rdata_processed = {{16{1'b0}}, dmem_rdata[15:0]};
                    1'b1: dmem_rdata_processed = {{16{1'b0}}, dmem_rdata[31:16]}; 
                    default: dmem_rdata_processed = 32'b0;
                endcase
            end

            default: dmem_rdata_processed = 32'b0;
        endcase
    end


    always @(posedge clk) begin
        if(rst) begin
            sticky_halt <= 1'b0;
            halted <= 1'b0;
        end
        else begin
            sticky_halt <= sticky_halt || ID_EX_halt;
            halted <= MEM_WB_halt && MEM_WB_valid;
        end
    end


    always@(posedge clk) begin
        if(rst) begin

            
            IF_ID_pc <= 32'hFFFF_FFFF;
            IF_ID_instr <= 32'b0;
            IF_ID_branch_taken <= 1'b0;
            IF_ID_valid <= 1'b0;

            ID_EX_pc <= 32'hFFFF_FFFF;
            ID_EX_reg_write <= 1'b0;
            ID_EX_data_write <= 1'b0;
            ID_EX_mem_to_reg <= 1'b0;
            ID_EX_data_read <= 1'b0;
            ID_EX_branch <= 1'b0;
            ID_EX_jump <= 1'b0;
            ID_EX_jalr <= 1'b0;
            ID_EX_ALU_src <= 1'b0;
            ID_EX_ALU_sel <= 5'b0;
            ID_EX_branch_taken <= 1'b0;
            ID_EX_high <= 1'b0;
            ID_EX_halt <= 1'b0;
            ID_EX_valid <= 1'b0;
            ID_EX_instr <= 32'b0;



            EX_MEM_ALU_result    <= 32'b0;
            EX_MEM_r2            <= 32'b0;
            EX_MEM_addr          <= 32'b0;
            EX_MEM_funct3        <= 3'b0;
            EX_MEM_rd            <= 5'b0;
            EX_MEM_mem_to_reg    <= 1'b0;
            EX_MEM_branch        <= 1'b0;
            EX_MEM_jump          <= 1'b0;
            EX_MEM_jalr          <= 1'b0;
            EX_MEM_branch_taken  <= 1'b0;
            EX_MEM_zero          <= 1'b0;
            EX_MEM_overflow      <= 1'b0;
            EX_MEM_negative      <= 1'b0;
            EX_MEM_real_branch_target <= 1'b0;
            EX_MEM_branch_target <= 1'b0;
            EX_MEM_pc            <= 32'hFFFF_FFFF;
            EX_MEM_high <= 1'b0;
            EX_MEM_halt <= 1'b0;
            EX_MEM_data_write <= 1'b0;
            EX_MEM_data_read <= 1'b0;
            EX_MEM_reg_write <= 1'b0;
            EX_MEM_valid <= 1'b0;
            EX_MEM_instr <= 32'b0;
            EX_MEM_st_we <= 1'b0;
            EX_MEM_st_be <= 4'b0;
            EX_MEM_st_addr <= 32'b0;
            EX_MEM_st_data <= 32'b0;


            MEM_WB_pc           <= 32'hFFFF_FFFF;
            MEM_WB_reg_write <= 1'b0;
            MEM_WB_mem_to_reg <= 1'b0;
            MEM_WB_jump <= 1'b0;
            MEM_WB_high <= 1'b0;
            MEM_WB_halt <= 1'b0;
            MEM_WB_valid <= 1'b0;
            MEM_WB_instr <= 32'b0;
            MEM_WB_st_we <= 1'b0;
            MEM_WB_st_be <= 4'b0;
            MEM_WB_st_addr <= 32'b0;
            MEM_WB_st_data <= 32'b0;
        end
        else begin
          
          
          	EX_MEM_ALU_result    <= result;
            EX_MEM_r2            <= alu_b_reg;
            EX_MEM_addr          <= result;
            EX_MEM_funct3        <= ID_EX_funct3;
            EX_MEM_rd            <= ID_EX_rd;
            EX_MEM_mem_to_reg    <= ID_EX_mem_to_reg;
            EX_MEM_branch        <= ID_EX_branch;
            EX_MEM_jump          <= ID_EX_jump;
            EX_MEM_jalr          <= ID_EX_jalr;
            EX_MEM_branch_taken  <= ID_EX_branch_taken;
            EX_MEM_real_branch_taken <= real_branch_taken;
            EX_MEM_zero          <= zero;
            EX_MEM_overflow      <= overflow;
            EX_MEM_negative      <= negative;
            EX_MEM_branch_target <= branch_target;
            EX_MEM_real_branch_target <= real_branch_target;
            EX_MEM_pc            <= ID_EX_pc;
            EX_MEM_high <= ID_EX_high;
            EX_MEM_halt <= ID_EX_halt;
			EX_MEM_reg_write    <= ID_EX_reg_write;
            EX_MEM_data_read    <= ID_EX_data_read;
            EX_MEM_data_write   <= ID_EX_data_write;
            EX_MEM_valid <= ID_EX_valid;
            EX_MEM_instr <= ID_EX_instr;
            EX_MEM_st_we <= dmem_we;
            EX_MEM_st_be <= dmem_be;
            EX_MEM_st_addr <= dmem_addr;
            EX_MEM_st_data <= dmem_wdata;
            
              
            MEM_WB_ALU_result    <= EX_MEM_ALU_result;
            MEM_WB_read_data     <= dmem_rdata_processed;
            MEM_WB_rd            <= EX_MEM_rd;
            MEM_WB_reg_write     <= EX_MEM_reg_write;
            MEM_WB_mem_to_reg    <= EX_MEM_mem_to_reg;
            MEM_WB_pc            <= EX_MEM_pc;
            MEM_WB_jump          <= EX_MEM_jump;
            MEM_WB_high <= EX_MEM_high;
            MEM_WB_halt <= EX_MEM_halt;
            MEM_WB_valid <= EX_MEM_valid;
            MEM_WB_instr <= EX_MEM_instr;
            MEM_WB_st_we <= EX_MEM_st_we;
            MEM_WB_st_be <= EX_MEM_st_be;
            MEM_WB_st_data <= EX_MEM_st_data;
            MEM_WB_st_addr <= EX_MEM_st_addr;
          
            if(flush) begin
              
                IF_ID_instr <= 32'b0;
                IF_ID_pc <= 32'hFFFF_FFFF;
                IF_ID_branch_taken <= 1'b0;
                IF_ID_valid <= 1'b0;

                ID_EX_reg_write <= 1'b0;
                ID_EX_data_write <= 1'b0;
                ID_EX_mem_to_reg <= 1'b0;
                ID_EX_data_read <= 1'b0;
                ID_EX_branch <= 1'b0;
                ID_EX_jump <= 1'b0;
                ID_EX_jalr <= 1'b0;
                ID_EX_ALU_src <= 1'b0;
                ID_EX_ALU_sel <= 5'b0;
              	ID_EX_pc <= 32'hFFFF_FFFF;
                ID_EX_r1 <= 32'b0;
                ID_EX_r2 <= 32'b0;
                ID_EX_rs1 <= 5'b0;
                ID_EX_rs2 <= 5'b0;
                ID_EX_rd <= 5'b0;
                ID_EX_imm <= 32'b0;
                ID_EX_funct3 <= 3'b0;
                ID_EX_funct7 <= 7'b0;
                ID_EX_opcode <= 7'b0;
                ID_EX_branch_taken <= 1'b0;
                ID_EX_high <= 1'b0;
                ID_EX_halt <= 1'b0;
                ID_EX_valid <= 1'b0;
              	ID_EX_instr <= 32'b0;
            end

            else if(stall) begin
                IF_ID_pc         <= IF_ID_pc;
                IF_ID_instr      <= IF_ID_instr;

                ID_EX_reg_write  <= 1'b0;
                ID_EX_data_write <= 1'b0;
                ID_EX_data_read  <= 1'b0;
                ID_EX_branch     <= 1'b0;
                ID_EX_jump       <= 1'b0;
                ID_EX_jalr       <= 1'b0;
                ID_EX_high <= 1'b0;
                ID_EX_halt <= 1'b0;
                ID_EX_valid <= 1'b0;
                ID_EX_instr <= 32'b0;

                EX_MEM_reg_write <= ID_EX_reg_write;
                EX_MEM_data_read <= ID_EX_data_read;
                EX_MEM_data_write <= ID_EX_data_write;
                EX_MEM_high <= ID_EX_high;
                EX_MEM_halt <= ID_EX_halt;
                EX_MEM_valid <= ID_EX_valid;
                EX_MEM_instr <= ID_EX_instr;
                EX_MEM_st_we <= dmem_we;
                EX_MEM_st_be <= dmem_be;
                EX_MEM_st_addr <= dmem_addr;
                EX_MEM_st_data <= dmem_wdata;
            end
           else begin
            	IF_ID_pc         <= pc;
                IF_ID_instr      <= imem_rdata;
                IF_ID_branch_taken <= branch_taken;
                IF_ID_valid <= (sticky_halt) ? 1'b0: 1'b1;

                // ID_EX Stage Update
                ID_EX_pc         <= IF_ID_pc;
                ID_EX_r1         <= r1;
                ID_EX_r2         <= r2;
                ID_EX_rs1        <= rs1;
                ID_EX_rs2        <= rs2;
                ID_EX_rd         <= rd;
                ID_EX_imm        <= imm;
                ID_EX_funct3     <= funct3;
                ID_EX_funct7     <= funct7;
                ID_EX_opcode     <= opcode;
                ID_EX_reg_write  <= reg_write && IF_ID_valid;
                ID_EX_mem_to_reg <= mem_to_reg && IF_ID_valid;
                ID_EX_data_read  <= data_read && IF_ID_valid;
                ID_EX_data_write <= data_write && IF_ID_valid;
                ID_EX_branch     <= branch && IF_ID_valid;
                ID_EX_jump       <= jump && IF_ID_valid;
                ID_EX_jalr       <= jalr && IF_ID_valid;
                ID_EX_ALU_src    <= ALU_src && IF_ID_valid;
                ID_EX_ALU_sel    <= sel;
                ID_EX_branch_taken <= IF_ID_branch_taken;
                ID_EX_high <= high && IF_ID_valid;
                ID_EX_halt <= halt && IF_ID_valid;
                ID_EX_valid <= IF_ID_valid;
                ID_EX_instr <= IF_ID_instr;


                //EX_MEM control signals
                

              
           end
         	
          
        end
        
        

    end


    branch_predict bpredictor (
        .rst(rst),
        .clk(clk),
        .pc(pc),
        .ID_EX_branch(ID_EX_branch),
        .ID_EX_pc(ID_EX_pc),
        .ID_EX_real_branch_target(real_branch_target),
        .ID_EX_real_branch_taken(real_branch_taken),
        .branch_taken(branch_taken),
        .branch_target(branch_target)
    );

    prog_counter my_pc (
        .clk(clk),
        .rst(rst),
        .b_ena(branch_taken || branch_flush_ind || ID_EX_jump || ID_EX_jalr),
        .addr(pc),
        .target(pc_branch_target),
        .stall(stall),
        .halt(sticky_halt),
        .next_pc(next_pc)
    );



    

    instdecoder my_idec (
        .instr(IF_ID_instr),
        .funct7(funct7),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .funct3(funct3),
        .opcode(opcode),
        .imm(imm),
        .inst_type(inst_type)
    );

    reg_file my_regs (
        .rst(rst),
        .data(wb_data),
        .reg_write(MEM_WB_reg_write),
        .rs1(rs1),
        .rs2(rs2),
        .rd(MEM_WB_rd),
        .r1(r1),
      .r2(r2),
      .clk(clk)
    );

    control my_control(
        .opcode(opcode),
        .reg_write(reg_write),
        .data_write(data_write),
        .data_read(data_read),
        .mem_to_reg(mem_to_reg),
        .ALU_src(ALU_src),
        .branch(branch),
        .jump(jump),
        .jalr(jalr),
        .halt(halt)
    );

    alu_control my_alu_control (
        .opcode(ID_EX_opcode),
        .funct3(ID_EX_funct3),
        .funct7(ID_EX_funct7),
        .imm(ID_EX_imm),
        .sel(sel),
        .high(high),
        .r2_unsigned(r2_unsigned),
        .r1_unsigned(r1_unsigned)
    );

    alu my_alu (
        .sel(sel),
        .r1(alu_a),
        .r2(alu_b),
        .high(high),
        .result(result),
        .overflow(overflow),
        .negative(negative),
        .zero(zero),
        .r1_unsigned(r1_unsigned),
        .r2_unsigned(r2_unsigned)
    );

    


    forwarding_unit my_fwd(
        .ID_EX_rs1(ID_EX_rs1),
        .ID_EX_rs2(ID_EX_rs2),
        .EX_MEM_rd(EX_MEM_rd),
        .MEM_WB_rd(MEM_WB_rd),
        .EX_MEM_reg_write(EX_MEM_reg_write),
        .MEM_WB_reg_write(MEM_WB_reg_write),
        .fwd_a(fwd_a),
        .fwd_b(fwd_b)
    );

    hazard_unit my_hazard(
        .ID_EX_data_read(ID_EX_data_read),
        .ID_EX_rd(ID_EX_rd),
        .IF_ID_rs1(IF_ID_instr[19:15]),
        .IF_ID_rs2(IF_ID_instr[24:20]),
        .stall(stall)
    );






endmodule