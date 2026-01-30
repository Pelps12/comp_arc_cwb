module tb;

    // Signals
    logic CLOCK;
    logic RESET;

    // Memory Interfaces
    logic imem_re;
    logic [15:0] imem_addr;
    logic [15:0] imem_data;
    
    logic dmem_re;
    logic [15:0] dmem_raddr;
    logic [15:0] dmem_rdata;
    logic [15:0] dmem_waddr;
    logic [15:0] dmem_wdata;
    logic dmem_we;
    
    // Outputs
    logic [7:0] digits_a00;
    logic [7:0] digits_a01;
    logic [7:0] digits_a02;
    logic [7:0] digits_a03;
    logic halt;
    
    logic [15:0] imem [0:65535];
    logic [15:0] dmem [0:65535];

    // Instantiate Top-Level Wrapper
    computer dut (
        .CLOCK(CLOCK),
        .RESET(RESET),
        
        .computer_ret_digits_a00(digits_a00),
        .computer_ret_digits_a01(digits_a01),
        .computer_ret_digits_a02(digits_a02),
        .computer_ret_digits_a03(digits_a03),
        .computer_ret_running(halt)
    );
    
    // Clock Generation
    initial begin
        CLOCK = 0;
        forever #5 CLOCK = ~CLOCK;
    end

    // Test Procedure
    initial begin
        $dumpfile("trace.vcd");
        $dumpvars(0, tb);
        
        $display("Starting RTL Verification (Wrapper)...");
        
        // Load Memory into DUT
        $readmemh("bin/avg8_hw.hex", dut.imem);
        $readmemh("bin/avg8_hw_data.hex", dut.dmem);
        
        // Reset Phase
        RESET = 1;
        #100;
        RESET = 0;
        #100;
        $display("Reset de-asserted. Running...");
        
        // Wait for completion or timeout
        fork
            // Thread 1: Wait for running to go low
            begin
                wait(halt == 1);
                $display("Simulation executed successfully.");
                $display("Final Output Digits (Seven Seg): %h %h %h %h", digits_a03, digits_a02, digits_a01, digits_a00);
            end
            
            // Thread 2: Timeout
            begin
                #100000;
                $display("Error: Simulation timed out!");
                $finish;
            end
        join_any

        #100;
        
        $finish;
    end

endmodule
