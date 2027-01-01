interface arb (input logic clk, resetn);

    logic [3:0] req;
    logic [3:0] grant;

    clocking drv_cb @(posedge clk);

        default input #1step output #0;

        input resetn;
        input grant;
        output req;

    endclocking

    clocking mon_cb @(posedge clk);

        default input #1step;

        input resetn;
        input req;
        input grant;

    endclocking

    modport DRIVER (clocking drv_cb);

    modport MONITOR (clocking mon_cb);

endinterface
