module rv32i_subset(input wire clk, reset);
reg [31:0] pc, regs[0:31], imem[0:255], dmem[0:255];
wire [31:0] ins=imem[pc[9:2]];
wire [6:0] op=ins[6:0], f7=ins[31:25];
wire [4:0] rd=ins[11:7], rs1=ins[19:15], rs2=ins[24:20];
wire [2:0] f3=ins[14:12];
reg [31:0] npc, result, imm, addr;
reg wr, mw;
integer i;
always @* begin
 npc=pc+4; result=0; imm={{20{ins[31]}},ins[31:20]}; addr=0; wr=0; mw=0;
 case(op)
  7'b0110011: begin wr=1; case({f7,f3})
   {7'b0000000,3'b000}:result=regs[rs1]+regs[rs2];
   {7'b0100000,3'b000}:result=regs[rs1]-regs[rs2];
   {7'b0000000,3'b111}:result=regs[rs1]&regs[rs2];
   {7'b0000000,3'b110}:result=regs[rs1]|regs[rs2];
   default:result=0; endcase end
  7'b0010011:begin wr=1; result=regs[rs1]+imm; end
  7'b0000011:begin addr=regs[rs1]+imm; result=dmem[addr[9:2]]; wr=1; end
  7'b0100011:begin imm={{20{ins[31]}},ins[31:25],ins[11:7]}; addr=regs[rs1]+imm; mw=1; end
  7'b1100011:begin imm={{19{ins[31]}},ins[31],ins[7],ins[30:25],ins[11:8],1'b0}; if(regs[rs1]==regs[rs2]) npc=pc+imm; end
 endcase
end
always @(posedge clk or posedge reset) begin
 if(reset)begin pc<=0; for(i=0;i<32;i=i+1)regs[i]<=0; end
 else begin if(mw)dmem[addr[9:2]]<=regs[rs2]; if(wr&&rd!=0)regs[rd]<=result; regs[0]<=0; pc<=npc; end
end
endmodule
