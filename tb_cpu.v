`timescale 1ns/1ps

module cpu_tb;

    // Clock & reset
    reg CLK;
    reg RESET;

    // CPU interface
    wire [31:0] PC;
    reg  [31:0] INSTRUCTION;

    // -------------------------------------------------
    // Instruction Memory (byte-addressable)
    // 1024 bytes = 256 instructions (32-bit each)
    // -------------------------------------------------
    reg [7:0] instr_mem [0:1023];

    // -------------------------------------------------
    // Instruction Fetch (Little Endian)
    // -------------------------------------------------
    always @(PC) begin
        #2
        INSTRUCTION = {
            instr_mem[PC + 3],
            instr_mem[PC + 2],
            instr_mem[PC + 1],
            instr_mem[PC]
        };
    end

    // -------------------------------------------------
    // Initialize Instruction Memory (PROGRAM)
    // -------------------------------------------------
    initial begin

        // Instruction @ PC = 0
        {instr_mem[10'd3], instr_mem[10'd2], instr_mem[10'd1], instr_mem[10'd0]} =
            32'b00000000000000000000000000000011;

        // Instruction @ PC = 4
        {instr_mem[10'd7], instr_mem[10'd6], instr_mem[10'd5], instr_mem[10'd4]} =
            32'b00000001000000000000000000000101;

        // Instruction @ PC = 8
        {instr_mem[10'd11], instr_mem[10'd10], instr_mem[10'd9], instr_mem[10'd8]} =
            32'b00000010000000000000000000000110;

        // Instruction @ PC = 12
        {instr_mem[10'd15], instr_mem[10'd14], instr_mem[10'd13], instr_mem[10'd12]} =
            32'b00000100000000000000000000000001;

        // Instruction @ PC = 16
        {instr_mem[10'd19], instr_mem[10'd18], instr_mem[10'd17], instr_mem[10'd16]} =
            32'b00000101000000000000000000000010;
    end

    // -------------------------------------------------
    // CPU Instantiation (DUT)
    // -------------------------------------------------
    cpu mycpu (PC, INSTRUCTION, CLK, RESET);

    // -------------------------------------------------
    // GTKWave Dump + Reset Sequence
    // -------------------------------------------------
    initial begin
        $dumpfile("cpu_wavedata.vcd");
        $dumpvars(0, cpu_tb);

        CLK   = 0;
        RESET = 1;

        #10 RESET = 0;   // release reset

        #500 $finish;
    end

    // -------------------------------------------------
    // Clock Generation (10ns period)
    // -------------------------------------------------
    always #5 CLK = ~CLK;

endmodule
