// Тестовая плата для D-триггера
`timescale 1ns / 1ps

module d_flipflop_tb;
    reg clk;
    reg rst;
    reg d;
    wire q;
    wire q_bar;

    // Инстанс D-триггера (предполагаем, что модуль называется d_flipflop)
    d_flipflop uut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Генерация тактового сигнала (период 10 нс)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Переключение каждые 5 нс, период 10 нс
    end

    // Основной процесс тестирования
    initial begin
        // Инициализация сигналов
        rst = 1;
        d = 0;
        
        // Сброс
        #10;
        rst = 0;
        $display("Время %0t: Сброс завершен, q = %b, q_bar = %b", $time, q, q_bar);
        
        // Тестирование различных значений на входе D
        #10;
        d = 1;
        $display("Время %0t: d = %b, q = %b, q_bar = %b", $time, d, q, q_bar);
        
        #10;
        d = 0;
        $display("Время %0t: d = %b, q = %b, q_bar = %b", $time, d, q, q_bar);
        
        #10;
        d = 1;
        $display("Время %0t: d = %b, q = %b, q_bar = %b", $time, d, q, q_bar);
        
        #10;
        d = 1;  // Повтор для демонстрации удержания значения
        $display("Время %0t: d = %b, q = %b, q_bar = %b", $time, d, q, q_bar);
        
        #20;  // Ждем несколько тактов
        
        // Тест сброса
        rst = 1;
        $display("Время %0t: Сброс активен, q = %b, q_bar = %b", $time, q, q_bar);
        #10;
        rst = 0;
        $display("Время %0t: Сброс отпущен, q = %b, q_bar = %b", $time, q, q_bar);
        
        #20;
        
        $display("Тестирование завершено");
        $finish;
    end

    // Мониторинг изменений
    initial begin
        $monitor("Время %0t: clk = %b, rst = %b, d = %b, q = %b, q_bar = %b", 
                 $time, clk, rst, d, q, q_bar);
    end
endmodule