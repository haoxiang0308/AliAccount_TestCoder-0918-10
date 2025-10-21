// 4-bit Adder Verilog Module
module adder4bit (
    input [3:0] a,      // 4-bit input A
    input [3:0] b,      // 4-bit input B
    input cin,          // Carry input
    output [3:0] sum,   // 4-bit sum output
    output cout         // Carry output
);

    // Internal wire for carry propagation
    wire c1, c2, c3;
    
    // Full adder for bit 0
    assign {c1, sum[0]} = a[0] + b[0] + cin;
    
    // Full adder for bit 1
    assign {c2, sum[1]} = a[1] + b[1] + c1;
    
    // Full adder for bit 2
    assign {c3, sum[2]} = a[2] + b[2] + c2;
    
    // Full adder for bit 3
    assign {cout, sum[3]} = a[3] + b[3] + c3;

endmodule

// Testbench for the 4-bit adder
module tb_adder4bit;
    reg [3:0] a, b;
    reg cin;
    wire [3:0] sum;
    wire cout;
    
    // Instantiate the 4-bit adder
    adder4bit uut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );
    
    // Test the adder with various inputs
    initial begin
        $display("Testing 4-bit adder");
        $monitor("a=%d, b=%d, cin=%d, sum=%d, cout=%d", a, b, cin, sum, cout);
        
        // Test case 1: 0 + 0 + 0
        a = 4'b0000; b = 4'b0000; cin = 1'b0; #10;
        
        // Test case 2: 1 + 1 + 0
        a = 4'b0001; b = 4'b0001; cin = 1'b0; #10;
        
        // Test case 3: 5 + 3 + 0
        a = 4'b0101; b = 4'b0011; cin = 1'b0; #10;
        
        // Test case 4: 15 + 7 + 1 (with carry)
        a = 4'b1111; b = 4'b0111; cin = 1'b1; #10;
        
        // Test case 5: 8 + 8 + 0 (overflow case)
        a = 4'b1000; b = 4'b1000; cin = 1'b0; #10;
        
        $finish;
    end
endmodule