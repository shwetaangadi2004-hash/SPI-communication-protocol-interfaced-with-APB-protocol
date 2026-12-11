module slave_control_select(input pclk,preset_n,mstr,spiswai,
			input [1:0]spi_mode,
			input send_data,
			input [11:0]baud_rate_divisor,
			output reg receive_data,ss,
			output tip);
wire [15:0]target;
reg [15:0]count;
reg rcv;
parameter RUN=2'b00,
	WAIT=2'b01;
assign target = 8 * baud_rate_divisor;
assign tip = ~ss;
always@(posedge pclk or negedge preset_n)
begin
	if(!preset_n)
	begin
		count<=16'hffff;
		ss<=1'b1;
		rcv<=1'b0;
	end
	else if(mstr && !spiswai &&  (spi_mode==RUN || spi_mode==WAIT))
	begin
		if(send_data)
		begin
			ss<=0;
			count<=16'h0000;
                        rcv<=0;
		end
		else if(count<target-1)
		begin
			ss<=0;
			count<=count+1;
		end
		else if(count==target-1)
		begin
			rcv<=1;
			ss<=1;
			count<=16'hffff;
		end
		else if(count>target)
		begin
			rcv<=0;
		end
		else
		begin
			ss<=1'b1;
			rcv<=0;
			count<=16'hffff;
		end
	end
	else
	begin
		ss<=1;
		rcv<=0;
		count<=16'hffff;
	end
end
always@(posedge pclk or negedge preset_n)
begin
	if(!preset_n)
	begin
		receive_data<=0;
	end
	else
	begin
		receive_data<=rcv;
	end
end
endmodule

module slave_select(
		input PCLK,PRESET_n,mstr,spiswai,send_data,
		input [1:0] spi_mode,
		input [11:0]Baudratedivisor,
		output tip,
		output reg receive_data,ss);
		
	reg [15:0]count;
	wire[15:0]target;
	reg rcv;
		
	assign target=Baudratedivisor*4'b1000;
	assign tip=(~ss);
	
	always@(negedge PRESET_n or posedge PCLK)
		begin
			if(!PRESET_n)
				begin
					count<=16'hffff;
					ss<=1'b1;
					rcv<=1'b0;
				end
			else
				if(mstr && (spi_mode==2'b00 ||(spi_mode==2'b01 &&(~spiswai))))
					begin
						if(send_data)
							begin
								ss<=1'b0;
								count<=16'h0;
							end
						else if(count <=(target-1'b1))
							begin
								ss<=1'b0;
								count<=count+1'b1;
								if(count==(target-1'd1))
									rcv<=1'b1;
							end
								else
									begin
										ss<=1'b1;
										rcv<=1'b0;
										count<=16'hffff;
									end
					end
				else
					begin
						ss<=1'b1;
						rcv<=1'b0;
						count<=16'hffff;
					end
		end

	always@(posedge PCLK or negedge PRESET_n)
		begin
			if(!PRESET_n)
				receive_data<=1'b0;
			else
				receive_data<=rcv;
		end
endmodule