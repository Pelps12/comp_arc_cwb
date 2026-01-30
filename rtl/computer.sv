module computer (
    input logic CLOCK,
    input logic RESET,
    output logic [7:0] computer_ret_digits_a00,
    output logic [7:0] computer_ret_digits_a01,
    output logic [7:0] computer_ret_digits_a02,
    output logic [7:0] computer_ret_digits_a03,
    output logic computer_ret_running
);

    // Memory Signals
    logic imem_re;
    logic [15:0] imem_addr;
    logic [15:0] imem_rdata;
    
    logic dmem_re;
    logic [15:0] dmem_addr;
    logic [15:0] dmem_rdata;
    logic [15:0] dmem_wdata;
    logic dmem_we;
    logic [15:0] dmem_wa;

    // Instantiate computer_E Logic
    computer_E u_core (
        .imem_arg_MEMB16W65536_auto_re1(imem_re),
        .imem_arg_MEMB16W65536_RA1(imem_addr),
        .imem_arg_MEMB16W65536_RD1(imem_rdata),
        
        .dmem_arg_MEMB16W65536_auto_re1(dmem_re),
        .dmem_arg_MEMB16W65536_RA1(dmem_addr),
        .dmem_arg_MEMB16W65536_RD1(dmem_rdata),
        .dmem_arg_MEMB16W65536_WA2(dmem_wa),
        .dmem_arg_MEMB16W65536_WD2(dmem_wdata),
        .dmem_arg_MEMB16W65536_WE2(dmem_we),
        
        .computer_ret_digits_a00(computer_ret_digits_a00),
        .computer_ret_digits_a01(computer_ret_digits_a01),
        .computer_ret_digits_a02(computer_ret_digits_a02),
        .computer_ret_digits_a03(computer_ret_digits_a03),
        .computer_ret_halt(computer_ret_running),
        
        .CLOCK(CLOCK),
        .RESET(RESET)
    );

    // Instruction Memory (ROM behavior for synthesis, initialized)
    // Using 65536 depth as per original spec
    (* ram_init_file = "test_4digit.bin" *)
    logic [15:0] imem [0:65535];
    
    initial begin
        // $readmemh("test_4digit.bin", imem); // Initial load disabled, TB loads memory
    end

    always_ff @(posedge CLOCK) begin
        if (imem_re) begin // Or just always enable if FPGA BRAM
            imem_rdata <= imem[imem_addr];
        end
    end

    // Data Memory (RAM)
    (* ram_init_file = "test_4digit_data.bin" *)
    logic [15:0] dmem [0:65535];
    
    initial begin
        $readmemb("test_4digit_data.bin", dmem); 
    end

    always_ff @(posedge CLOCK) begin
        // Read
        if (dmem_re) begin
            dmem_rdata <= dmem[dmem_addr];
        end
        // Write
        if (dmem_we) begin
            dmem[dmem_wa] <= dmem_wdata;
        end
    end

endmodule
