// 交通灯控制器 - 状态机实现
// 模块输入：时钟(clk)、复位(rst)、时钟使能(clk_en)
// 模块输出：红灯(r_out)、黄灯(y_out)、绿灯(g_out)

module traffic_light_fsm(
    input clk,        // 系统时钟
    input rst,        // 复位信号
    input clk_en,     // 时钟使能信号
    output reg r_out, // 红灯输出
    output reg y_out, // 黄灯输出
    output reg g_out  // 绿灯输出
);

// 定义状态
parameter RED    = 3'b001;   // 红灯状态
parameter GREEN  = 3'b010;   // 绿灯状态
parameter YELLOW = 3'b100;   // 黄灯状态

// 状态寄存器
reg [2:0] current_state;
reg [2:0] next_state;

// 计数器，用于控制状态持续时间
reg [21:0] counter;

// 状态转换逻辑
always @(posedge clk or posedge rst) begin
    if (rst) begin
        current_state <= RED;
        counter <= 0;
    end else if (clk_en) begin
        if (counter < 24'd25000000) begin  // 增加计数器位宽以支持大数值
            counter <= counter + 1;
        end else begin
            counter <= 0;
            current_state <= next_state;
        end
    end
end

// 状态输出逻辑
always @(posedge clk or posedge rst) begin
    if (rst) begin
        {r_out, y_out, g_out} <= 3'b001;  // 初始状态为红灯
    end else begin
        case (current_state)
            RED:    {r_out, y_out, g_out} <= 3'b001;  // 红灯亮
            GREEN:  {r_out, y_out, g_out} <= 3'b010;  // 绿灯亮
            YELLOW: {r_out, y_out, g_out} <= 3'b100;  // 黄灯亮
            default: {r_out, y_out, g_out} <= 3'b001; // 默认为红灯
        endcase
    end
end

// 状态转移逻辑
always @(*) begin
    case (current_state)
        RED:    next_state = GREEN;   // 红灯后是绿灯
        GREEN:  next_state = YELLOW;  // 绿灯后是黄灯
        YELLOW: next_state = RED;     // 黄灯后是红灯
        default: next_state = RED;
    endcase
end

endmodule

// 测试模块
module tb_traffic_light_fsm;
    reg clk;
    reg rst;
    reg clk_en;
    wire r_out;
    wire y_out;
    wire g_out;
    
    // 实例化被测模块
    traffic_light_fsm uut (
        .clk(clk),
        .rst(rst),
        .clk_en(clk_en),
        .r_out(r_out),
        .y_out(y_out),
        .g_out(g_out)
    );
    
    // 时钟生成 - 假设50MHz系统时钟，即20ns周期
    initial begin
        clk = 0;
        forever #10 clk = ~clk;  // 20ns周期，50MHz
    end
    
    // 测试序列
    initial begin
        // 初始化
        rst = 1;
        clk_en = 0;
        #100;
        rst = 0;
        clk_en = 1;
        
        // 运行一段时间以观察状态转换
        #100000000;  // 运行2秒（假设50MHz时钟）
        
        $finish;
    end
    
    // 监控输出
    initial begin
        $monitor("Time=%0t | State: R=%b Y=%b G=%b", $time, r_out, y_out, g_out);
    end
    
    // 写入波形文件
    initial begin
        $dumpfile("traffic_light_fsm.vcd");
        $dumpvars(0, tb_traffic_light_fsm);
    end
endmodule