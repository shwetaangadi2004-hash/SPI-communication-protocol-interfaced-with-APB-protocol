module baud_rate_generator_tb;
	reg pclk,preset_n,ss,spiswai,cpol,cpha;
	reg [1:0]spi_mode;
	reg [2:0]sppr,spr;
	wire sclk,miso_rcv_pos,miso_rcv_neg,mosi_snd_pos,mosi_snd_neg;
	wire [11:0]baud_rate_divisor;
	// module instantiation
	baud_rate_generator dut (pclk,preset_n,spi_mode,spiswai,sppr,spr,cpol,cpha,ss,sclk,miso_rcv_pos,miso_rcv_neg,mosi_snd_pos,mosi_snd_neg,baud_rate_divisor);
	// clock generation 
	initial 
		begin 
			pclk=1'b1;
			forever #5 pclk=~pclk;
		end
	// task reset
	task reset;
		begin
			@(negedge pclk) preset_n=1'b0;
			@(negedge pclk) preset_n=1'b1;
		end
	endtask
	// task initialization 
	task initialise;
		begin
			pclk=1'b0;
			preset_n=1'b1;
			cpol=1'b0;
			cpha=1'b1;
			ss=1'b1;
			spi_mode=2'b00;
			spiswai=1'b0;
			sppr=3'b0;
			spr=3'b0;
		end
	endtask
	// driving stimulus 
	task stimulus(input [2:0]i,j);
		begin 
			sppr=i;
			spr=j;
			ss=1'b0;
			spiswai=1'b0;
			cpha=1'b1;
			cpol=1'b1;
		end
	endtask 
	// stimuls generation 
	initial 
		begin 
			initialise;
			reset;
			stimulus(3'b001,3'b001);
			#300;
			stimulus(3'b010,3'b001);
		end
	initial #1000 $stop;
endmodule 
