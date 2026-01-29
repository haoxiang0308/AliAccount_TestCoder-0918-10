`timescale 1ns/1ps

module tb_dff;

    // Входные и выходные сигналы
    reg d;
    reg clk;
    reg rst;
    wire q;
    wire q_bar;

    // Модуль под тестом
    dff uut (
        .d(d),
        .clk(clk),
        .rst(rst),
        .q(q),
        .q_bar(q_bar)
    );

    // Генерация тактового сигнала
    always #5 clk = ~clk;

    // Процедура тестирования
    initial begin
        // Инициализация
        d = 0;
        clk = 0;
        rst = 1;
        
        // Выход из сброса
        #10 rst = 0;
        
        // Тест 1: Запись логического 0
        d = 0;
        #10;
        if (q === 1'bx) $display("TEST 1 PASS: Q after reset is X");
        
        // Тест 2: Запись логической 1
        d = 1;
        #10;
        if (q === 1) $display("TEST 2 PASS: Q = 1 when D = 1");
        else $display("TEST 2 FAIL: Q = %b when D = 1", q);
        
        // Тест 3: Запись логического 0
        d = 0;
        #10;
        if (q === 0) $display("TEST 3 PASS: Q = 0 when D = 0");
        else $display("TEST 3 FAIL: Q = %b when D = 0", q);
        
        // Тест 4: Проверка инверсного выхода
        if (q_bar === ~q) $display("TEST 4 PASS: Q_bar = ~Q");
        else $display("TEST 4 FAIL: Q_bar = %b, ~Q = %b", q_bar, ~q);
        
        // Тест 5: Возврат в сброс
        rst = 1;
        #5;
        if (q === 0) $display("TEST 5 PASS: Q = 0 after reset");
        else $display("TEST 5 FAIL: Q = %b after reset", q);
        
        // Завершение моделирования
        #10 $finish;
    end

endmodule

// Модель D-триггера с возможностью сброса
module dff (
    input d,
    input clk,
    input rst,
    output reg q,
    output reg q_bar
);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            q <= 1'b0;
            q_bar <= 1'b1;
        end else begin
            q <= d;
            q_bar <= ~d;
        end
    end

endmodule
