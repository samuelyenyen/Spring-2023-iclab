`include "../00_TESTBED/pseudo_DRAM.sv"
`include "Usertype_OS.sv"
`define PAT_NUM 434

program automatic PATTERN(input clk, INF.PATTERN inf);
import usertype::*;

//================================================================
// parameters & integer
//================================================================
int 	patnum    = `PAT_NUM;
int 	CYCLE     = 10.0;
int 	SEED      = 13;
int 	SEED_DRAM = 13;
int     IS_RAN_DRAM = 0;
int 	toal_latency;
int 	max_latency;
int 	max_cycles;
int 	patcount;
int 	cycles;
int 	latency;
int 	total_cycles;
int 	total_latency;
int 	i,j,t,s;
int     ran_delay1,ran_delay2,ran_delay3,ran_delay4;
int 	delivery_fee;
longint k;
int     dram_file;
int  	user_ID;

//================================================================
// wire & registers 
//================================================================
Shop_Info    Shop_Info_array[0:255];
User_Info    User_Info_array[0:255];
logic 		 can_return     [0:255];
logic 		 can_be_return  [0:255];
logic [8:0]  buy_history    [0:255];
logic [8:0]  sell_history   [0:255];
Action	     ran_act;
reg [7:0]    ran_ID,ran_ID_sell,ran_ID_temp;
reg [15:0]   ran_money;
reg [1:0]    ran_item;
reg [5:0]    ran_item_num;
reg  	     check_s_ub;
logic [31:0] out_info_golden;
logic  	     complete_golden;
Err_Msg  err_msg_golden;
logic [7:0]  golden_DRAM[ ((65536+256*8)-1) : (65536+0)];
logic [7:0]  test;
/* class*/
class rand_gap;	
	randc [7:0] gap;
	function new (int seed);
		this.srandom(seed);		
	endfunction
endclass

rand_gap r_gap = new(SEED) ;

// task gap_task ; begin
// 	r_gap.randomize();
// 	for( i=0 ; i<r_gap.gap ; i++ )	@(negedge clk);
// end endtask
/* initial*/
initial begin
	max_latency = 0;
    max_cycles = 0;
    reset_task;
    if (IS_RAN_DRAM) begin
    	dram_init_task;
	end
	read_dram_task;
    total_cycles = 0;
    ran_ID_temp  = 0;
    for (i=0; i<256; i=i+1) begin
    	buy_history[i] = 256;
    	sell_history[i] = 256;
    	can_return[i] = 0;
    	can_be_return[i] = 0;
    end
    for (patcount = 0; patcount < patnum; patcount = patcount + 1) begin
        input_task;
        wait_out_valid_task;
        check_ans_task;
        @(negedge clk);
        // if(inf.out_valid === 1'b1) begin
        //     $display("Wrong Answer");
        //     $finish;
        // end          
        // if(inf.err_msg !=='b0 || inf.complete !=='b0 || inf.out_info!=='b0) begin
        //     $display("Wrong Answer");
        //     $finish;
        // end
    	// if (check_s_ub==0&ran_act==Check)         
        	// $display("\033[0;34mPASS PATTERN NO.%4d,\033[m \033[0;32m Cycles: %5d\033[m Action: %7s User: %5d complete: %5d err_msg: %10s", patcount ,cycles, ran_act.name(), ran_ID, complete_golden, err_msg_golden.name());
    	// else
    		// $display("\033[0;34mPASS PATTERN NO.%4d,\033[m \033[0;32m Cycles: %5d\033[m Action: %7s User: %5d Seller: %5d complete: %5d err_msg: %10s", patcount ,cycles, ran_act.name(), ran_ID, ran_ID_sell, complete_golden, err_msg_golden.name());
    end
    // YOU_PASS_task;
end


/*reset_task*/
task reset_task; begin
    inf.rst_n      = 1; 
    inf.D          = 'bx;
    inf.id_valid   = 0;
    inf.act_valid  = 0;
    inf.item_valid = 0;
    inf.num_valid  = 0;
    inf.amnt_valid = 0;
    toal_latency = 0;
    force clk = 0;
    #CYCLE; inf.rst_n = 0; 
    #CYCLE; inf.rst_n = 1;
    // if(inf.out_valid !== 1'b0 || inf.err_msg !=='b0 || inf.complete !=='b0 || inf.out_info!=='b0) begin
    //     $display ("\n-------------------------"); 
    //     $display("Wrong Answer");
    //     $display ("-------------------------\n"); 
    //     $finish;
    // end
    #CYCLE; release clk;
    s = $random(SEED)%'d5;
    for(i = 0; i < s; i = i + 1)begin
        @(negedge clk);
        // if(inf.out_valid !== 1'b0 || inf.err_msg !=='b0 || inf.complete !=='b0 || inf.out_info!=='b0) begin 
        //     $display ("\n-------------------------"); 
        //     $display("Wrong Answer");
        //     $display ("-------------------------\n"); 
        //     $finish;
        // end     
    end
end endtask

/*dram_init_task*/
task dram_init_task; begin
	dram_file = $fopen("../00_TESTBED/DRAM/dram.dat","w");
	user_ID   = 0;
	for (k=65536;k<67584;k=k+8) begin
		if (user_ID<=19) begin
			//Shop
			$fwrite(dram_file, "@%5h\n", k);
			Shop_Info_array[user_ID].large_num  = 0;
			Shop_Info_array[user_ID].medium_num = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].small_num  = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].level      = $random(SEED_DRAM)%'d4;
			Shop_Info_array[user_ID].exp        = 800;
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][31:24]);
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][23:16]);
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][15:8]);
		    $fwrite(dram_file, "%2h\n", Shop_Info_array[user_ID][7:0]);
		    //User
		    $fwrite(dram_file, "@%5h\n", k+4);
		    User_Info_array[user_ID].money = $random(SEED_DRAM)%'d65536;
		    User_Info_array[user_ID].shop_history = 0;
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][31:24]);
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][23:16]);
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][15:8]);
		    $fwrite(dram_file, "%2h\n", User_Info_array[user_ID][7:0]);
		end
		else if (user_ID<=39) begin
			//Shop
			$fwrite(dram_file, "@%5h\n", k);
			Shop_Info_array[user_ID].large_num  = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].medium_num = 30;
			Shop_Info_array[user_ID].small_num  = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].level      = $random(SEED_DRAM)%'d4;
			Shop_Info_array[user_ID].exp        = 800;
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][31:24]);
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][23:16]);
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][15:8]);
		    $fwrite(dram_file, "%2h\n", Shop_Info_array[user_ID][7:0]);
		    //User
		    $fwrite(dram_file, "@%5h\n", k+4);
		    User_Info_array[user_ID].money = 0;
		    User_Info_array[user_ID].shop_history = 0;
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][31:24]);
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][23:16]);
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][15:8]);
		    $fwrite(dram_file, "%2h\n", User_Info_array[user_ID][7:0]);
		end
		else if (user_ID<=59) begin
			//Shop
			$fwrite(dram_file, "@%5h\n", k);
			Shop_Info_array[user_ID].large_num  = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].medium_num = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].small_num  = 63;
			Shop_Info_array[user_ID].level      = $random(SEED_DRAM)%'d4;
			Shop_Info_array[user_ID].exp        = 800;
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][31:24]);
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][23:16]);
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][15:8]);
		    $fwrite(dram_file, "%2h\n", Shop_Info_array[user_ID][7:0]);
		    //User
		    $fwrite(dram_file, "@%5h\n", k+4);
		    User_Info_array[user_ID].money = $random(SEED_DRAM)%'d65536;
		    User_Info_array[user_ID].shop_history = 0;
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][31:24]);
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][23:16]);
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][15:8]);
		    $fwrite(dram_file, "%2h\n", User_Info_array[user_ID][7:0]);
	    end
	    else if (user_ID<=79) begin
			//Shop
			$fwrite(dram_file, "@%5h\n", k);
			Shop_Info_array[user_ID].large_num  = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].medium_num = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].small_num  = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].level      = $random(SEED_DRAM)%'d4;
			Shop_Info_array[user_ID].exp        = 800;
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][31:24]);
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][23:16]);
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][15:8]);
		    $fwrite(dram_file, "%2h\n", Shop_Info_array[user_ID][7:0]);
		    //User
		    $fwrite(dram_file, "@%5h\n", k+4);
		    User_Info_array[user_ID].money = 65535;
		    User_Info_array[user_ID].shop_history = 0;
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][31:24]);
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][23:16]);
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][15:8]);
		    $fwrite(dram_file, "%2h\n", User_Info_array[user_ID][7:0]);
	    end
	    else if (user_ID<=119) begin
			//Shop
			$fwrite(dram_file, "@%5h\n", k);
			Shop_Info_array[user_ID].large_num  = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].medium_num = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].small_num  = 50;
			Shop_Info_array[user_ID].level      = $random(SEED_DRAM)%'d4;
			Shop_Info_array[user_ID].exp        = 800;
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][31:24]);
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][23:16]);
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][15:8]);
		    $fwrite(dram_file, "%2h\n", Shop_Info_array[user_ID][7:0]);
		    //User
		    $fwrite(dram_file, "@%5h\n", k+4);
		    User_Info_array[user_ID].money = $random(SEED_DRAM)%'d65536;
		    User_Info_array[user_ID].shop_history = 0;
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][31:24]);
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][23:16]);
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][15:8]);
		    $fwrite(dram_file, "%2h\n", User_Info_array[user_ID][7:0]);
	    end
	    else if (user_ID<=159) begin
			//Shop
			$fwrite(dram_file, "@%5h\n", k);
			Shop_Info_array[user_ID].large_num  = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].medium_num = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].small_num  = 50;
			Shop_Info_array[user_ID].level      = $random(SEED_DRAM)%'d4;
			Shop_Info_array[user_ID].exp        = 800;
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][31:24]);
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][23:16]);
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][15:8]);
		    $fwrite(dram_file, "%2h\n", Shop_Info_array[user_ID][7:0]);
		    //User
		    $fwrite(dram_file, "@%5h\n", k+4);
		    User_Info_array[user_ID].money = 9000;
		    User_Info_array[user_ID].shop_history = 0;
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][31:24]);
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][23:16]);
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][15:8]);
		    $fwrite(dram_file, "%2h\n", User_Info_array[user_ID][7:0]);
	    end
	    else if (user_ID<=199) begin
			//Shop
			$fwrite(dram_file, "@%5h\n", k);
			Shop_Info_array[user_ID].large_num  = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].medium_num = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].small_num  = 50;
			Shop_Info_array[user_ID].level      = $random(SEED_DRAM)%'d4;
			Shop_Info_array[user_ID].exp        = 800;
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][31:24]);
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][23:16]);
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][15:8]);
		    $fwrite(dram_file, "%2h\n", Shop_Info_array[user_ID][7:0]);
		    //User
		    $fwrite(dram_file, "@%5h\n", k+4);
		    User_Info_array[user_ID].money = $random(SEED_DRAM)%'d65536;
		    User_Info_array[user_ID].shop_history = 0;
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][31:24]);
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][23:16]);
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][15:8]);
		    $fwrite(dram_file, "%2h\n", User_Info_array[user_ID][7:0]);
	    end
	    else if (user_ID<=255) begin
			//Shop
			$fwrite(dram_file, "@%5h\n", k);
			Shop_Info_array[user_ID].large_num  = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].medium_num = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].small_num  = 30;
			Shop_Info_array[user_ID].level      = $random(SEED_DRAM)%'d4;
			Shop_Info_array[user_ID].exp        = 800;
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][31:24]);
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][23:16]);
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][15:8]);
		    $fwrite(dram_file, "%2h\n", Shop_Info_array[user_ID][7:0]);
		    //User
		    $fwrite(dram_file, "@%5h\n", k+4);
		    User_Info_array[user_ID].money = 8000;
		    User_Info_array[user_ID].shop_history = 0;
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][31:24]);
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][23:16]);
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][15:8]);
		    $fwrite(dram_file, "%2h\n", User_Info_array[user_ID][7:0]);
	    end
		else begin
			//Shop
			$fwrite(dram_file, "@%5h\n", k);
			Shop_Info_array[user_ID].large_num  = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].medium_num = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].small_num  = $random(SEED_DRAM)%'d64;
			Shop_Info_array[user_ID].level      = $random(SEED_DRAM)%'d4;
			Shop_Info_array[user_ID].exp        = 800;
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][31:24]);
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][23:16]);
		    $fwrite(dram_file, "%2h ", Shop_Info_array[user_ID][15:8]);
		    $fwrite(dram_file, "%2h\n", Shop_Info_array[user_ID][7:0]);
		    //User
		    $fwrite(dram_file, "@%5h\n", k+4);
		    User_Info_array[user_ID].money = $random(SEED_DRAM)%'d65536;
		    User_Info_array[user_ID].shop_history = 0;
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][31:24]);
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][23:16]);
		    $fwrite(dram_file, "%2h ",  User_Info_array[user_ID][15:8]);
		    $fwrite(dram_file, "%2h\n", User_Info_array[user_ID][7:0]);
	    end
	    user_ID = user_ID+1;
    end
    $fclose(dram_file);
end endtask

/*read_dram_task*/
task read_dram_task; begin
	//read Dram
	$readmemh("../00_TESTBED/DRAM/dram.dat", golden_DRAM);
	user_ID = 0;
	for (i=0;i<256*8;i=i+8) begin
		Shop_Info_array[user_ID][31:24] = golden_DRAM[65536+i][7:0];
		Shop_Info_array[user_ID][23:16] = golden_DRAM[65536+i+1][7:0]; 
		Shop_Info_array[user_ID][15:8]  = golden_DRAM[65536+i+2][7:0];
		Shop_Info_array[user_ID][7:0]   = golden_DRAM[65536+i+3][7:0];
		User_Info_array[user_ID][31:24] = golden_DRAM[65536+i+4][7:0];
		User_Info_array[user_ID][23:16] = golden_DRAM[65536+i+5][7:0];
		User_Info_array[user_ID][15:8]  = golden_DRAM[65536+i+6][7:0];
		User_Info_array[user_ID][7:0]   = golden_DRAM[65536+i+7][7:0];
    	user_ID = user_ID+1;
    end
end endtask

/*input_task*/
task input_task; begin
    //reset check
    if (patcount!=0) begin
	    t = ($random(SEED)%'d9)+1;
	    // t=10;
	    for(i = 0; i < t; i = i + 1)begin
	        @(negedge clk);
	        // if(inf.out_valid !== 1'b0 || inf.err_msg !=='b0 || inf.complete !=='b0 || inf.out_info!=='b0) begin 
	        //     $display ("\n-------------------------"); 
	        //     $display("Wrong Answer");
	        //     $display ("-------------------------\n"); 
	        //     $finish;
	        // end     
	    end
	end
    r_gap.randomize();
	test = r_gap.gap;
	
    //generate act
    if (patcount<=19) begin
    	ran_act = Buy;
    	//generate input
    	ran_ID_temp = ran_ID;
		ran_ID		 = patcount;
		ran_money	 = $random(SEED)%'d65536;
		ran_item 	 = 1;
		ran_item_num = 50;
		ran_ID_sell  = 19-patcount;
    end
    else if (patcount<=39) begin
    	ran_act = Buy;
    	//generate input
    	ran_ID_temp = ran_ID;
		ran_ID		 = patcount;
		ran_money	 = $random(SEED)%'d65536;
		ran_item 	 = 2;
		ran_item_num = 1;
		ran_ID_sell  = 59-patcount;
    end
    else if (patcount<=59) begin
    	ran_act = Buy;
    	//generate input
    	ran_ID_temp = ran_ID;
		ran_ID		 = patcount;
		ran_money	 = $random(SEED)%'d65536;
		ran_item 	 = 3;
		ran_item_num = 50;
		ran_ID_sell  = 99-patcount;
    end
    else if (patcount<=79) begin
    	ran_act = Deposit;
    	//generate input
    	ran_ID_temp = ran_ID;
		ran_ID		 = patcount;
		ran_money	 = 50;
		ran_item 	 = 3;
		ran_item_num = 50;
		ran_ID_sell  = 139-patcount;
    end
    else if (patcount<=119) begin
    	if (patcount%2==0) begin
	    	ran_act = Buy;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = patcount;
			ran_money	 = 50;
			ran_item 	 = 3;
			ran_item_num = 1;
			ran_ID_sell  = patcount+1;
		end
		else begin
			ran_act = Return;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = patcount-1;
			ran_money	 = 50;
			ran_item 	 = 3;
			ran_item_num = 50;
			ran_ID_sell  = 120;
		end
    end
    else if (patcount<=159) begin
    	if (patcount%2==0) begin
	    	ran_act = Buy;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = patcount;
			ran_money	 = 50;
			ran_item 	 = 3;
			ran_item_num = 1;
			ran_ID_sell  = patcount+1;
		end
		else begin
			ran_act = Return;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = patcount-1;
			ran_money	 = 50;
			ran_item 	 = 3;
			ran_item_num = 10;
			ran_ID_sell  = patcount;
		end
    end
    else if (patcount<=199) begin
    	if (patcount%2==0) begin
	    	ran_act = Buy;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = patcount;
			ran_money	 = 50;
			ran_item 	 = 3;
			ran_item_num = 1;
			ran_ID_sell  = patcount+1;
		end
		else begin
			ran_act = Return;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = patcount-1;
			ran_money	 = 50;
			ran_item 	 = 2;
			ran_item_num = 1;
			ran_ID_sell  = patcount;
		end
    end
    else if (patcount<=259) begin
    	if (patcount%3==0) begin
	    	ran_act = Buy;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = 0;
			ran_money	 = 50;
			ran_item 	 = 3;
			ran_item_num = 1;
			ran_ID_sell  = 1;
		end
		else if (patcount%3==1) begin
	    	ran_act = Check;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = 1;
			ran_money	 = 50;
			ran_item 	 = 3;
			ran_item_num = 1;
			ran_ID_sell  = 3;
			check_s_ub   = 0;
		end
		else begin
			ran_act = Return;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = 0;
			ran_money	 = 50;
			ran_item 	 = 2;
			ran_item_num = 1;
			ran_ID_sell  = 1;
		end
    end
    else if (patcount<=319) begin
    	if (patcount%6==2) begin
	    	ran_act = Deposit;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = patcount-200;
			ran_money	 = 60000;
			ran_item 	 = 3;
			ran_item_num = 1;
			ran_ID_sell  = patcount-139;
		end
		else if (patcount%6==3) begin
	    	ran_act = Buy;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = patcount-200;
			ran_money	 = 50;
			ran_item 	 = 3;
			ran_item_num = 5;
			ran_ID_sell  = patcount-139;
		end
		else if (patcount%6==4) begin
	    	ran_act = Deposit;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = patcount-200;
			ran_money	 = 48000;
			ran_item 	 = 3;
			ran_item_num = 1;
			ran_ID_sell  = patcount-139;
		end
		else if (patcount%6==5) begin
	    	ran_act = Check;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = patcount-200;
			ran_money	 = 50;
			ran_item 	 = 3;
			ran_item_num = 1;
			ran_ID_sell  = patcount-139;
			check_s_ub   = 1;
		end
		else if (patcount%6==0) begin
	    	ran_act = Deposit;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = patcount-200;
			ran_money	 = 36000;
			ran_item 	 = 3;
			ran_item_num = 1;
			ran_ID_sell  = patcount-139;
		end
		else begin
			ran_act = Return;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = patcount-200;
			ran_money	 = 50;
			ran_item 	 = 2;
			ran_item_num = 1;
			ran_ID_sell  = patcount-139;
		end
    end
    else if (patcount<=329) begin
    	ran_act = Deposit;
    	//generate input
    	ran_ID_temp = ran_ID;
		ran_ID		 = patcount-120;
		ran_money	 = 24000;
		ran_item 	 = 3;
		ran_item_num = 50;
		ran_ID_sell  = 139-patcount;
    end
    else if (patcount<=380) begin
    	if (patcount%5==0) begin
	    	ran_act = Return;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = patcount-125;
			ran_money	 = 60000;
			ran_item 	 = 3;
			ran_item_num = 1;
			ran_ID_sell  = 585-patcount;
		end
		else if (patcount%5==1) begin
	    	ran_act = Return;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = patcount-125;
			ran_money	 = 50;
			ran_item 	 = 3;
			ran_item_num = 63;
			ran_ID_sell  = 585-patcount;
		end
		else if (patcount%5==2) begin
	    	ran_act = Check;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = patcount-125;
			ran_money	 = 48000;
			ran_item 	 = 3;
			ran_item_num = 1;
			ran_ID_sell  = 585-patcount;
		end
		else if (patcount%5==3) begin
	    	ran_act = Check;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = patcount-125;
			ran_money	 = 50;
			ran_item 	 = 3;
			ran_item_num = 1;
			ran_ID_sell  = 585-patcount;
			check_s_ub   = 1;
		end
		else begin
			ran_act = Buy;
	    	//generate input
	    	ran_ID_temp = ran_ID;
			ran_ID		 = patcount-125;
			ran_money	 = 50;
			ran_item 	 = 2;
			ran_item_num = 5;
			ran_ID_sell  = 585-patcount;
		end
    end
    else if (patcount<=404) begin
    	ran_act = Deposit;
    	//generate input
    	ran_ID_temp = Check;
		ran_ID		 = patcount-199;
		ran_money	 = 50;
		ran_item 	 = 3;
		ran_item_num = 50;
		ran_ID_sell  = 139-patcount;
		check_s_ub   = 0;
    end
    else if (patcount<=434) begin
    	ran_act = Check;
    	//generate input
    	ran_ID_temp = Check;
		ran_ID		 = 5;
		ran_money	 = 50;
		ran_item 	 = 3;
		ran_item_num = 50;
		ran_ID_sell  = 139-patcount;
		check_s_ub   = 0;
    end
    else begin
	    ran_act = $random(SEED)%'d4;
	    case (ran_act)
	    	2'd0: ran_act = Buy;
	    	2'd1: ran_act = Check;
	    	2'd2: ran_act = Deposit;
	    	2'd3: ran_act = Return;
	    endcase
		//generate input
		ran_ID_temp = ran_ID;
		ran_ID		 = ((patcount%4)==0)? $random(SEED)%'d256: ran_ID;
		ran_money	 = $random(SEED)%'d65536;
		ran_item 	 = $random(SEED)%'d4;
		while (ran_item===0) begin
			ran_item 	 = $random(SEED)%'d4;
		end
		ran_item_num = $random(SEED)%'d64;
		ran_ID_sell  = $random(SEED)%'d256;
		while (ran_ID_sell===ran_ID) begin
			ran_ID_sell  = $random(SEED)%'d256;
		end
		check_s_ub   = $random(SEED)%'d2;
	end
	ran_delay1   = ($random(SEED)%'d5)+1;
	ran_delay2   = ($random(SEED)%'d5)+1;
	ran_delay3   = ($random(SEED)%'d5)+1;
	ran_delay4   = ($random(SEED)%'d5)+1;
	

    //id_valid
    if (ran_ID!=ran_ID_temp|patcount==0) begin
		inf.id_valid = 1; inf.D.d_id = ran_ID;
		@(negedge clk); inf.id_valid = 0; inf.D = 'dx;
		repeat(ran_delay1) @(negedge clk);
    end
    //act_valid
	inf.act_valid = 1; inf.D.d_act = ran_act;
	@(negedge clk); inf.act_valid = 0; inf.D = 'dx;
	if (ran_act!==Check) begin
		repeat(ran_delay2) @(negedge clk);
	end
    case (ran_act)
    	Return:
    	begin
    		inf.item_valid= 1; inf.D.d_item = ran_item;
    		@(negedge clk);	inf.item_valid= 0; inf.D = 'dx;
    		repeat(ran_delay3) @(negedge clk);
    		
    		inf.num_valid = 1; inf.D.d_item_num = ran_item_num;
    		@(negedge clk);	inf.num_valid = 0; inf.D ='dx;
    		repeat(ran_delay4) @(negedge clk);
    		
    		inf.id_valid = 1; inf.D.d_id = ran_ID_sell;
			@(negedge clk);	inf.id_valid = 0; inf.D = 'dx;
    	end
    	Check: 
    	begin
    		if (check_s_ub) begin
    			repeat(ran_delay2) @(negedge clk);
	    		inf.id_valid = 1; inf.D.d_id = ran_ID_sell;
				@(negedge clk); inf.id_valid = 0; inf.D = 'dx;
			end
    	end  
    	Deposit:
    	begin
    		inf.amnt_valid = 1; inf.D.d_money = ran_money;
    		@(negedge clk);	inf.amnt_valid = 0; inf.D = 'dx;
    	end
    	Buy:
    	begin
    		inf.item_valid= 1; inf.D.d_item = ran_item;
    		@(negedge clk);	inf.item_valid= 0; inf.D = 'dx;
    		repeat(ran_delay3) @(negedge clk);

    		inf.num_valid = 1; inf.D.d_item_num = ran_item_num;
    		@(negedge clk);	inf.num_valid = 0; inf.D = 'dx;
    		repeat(ran_delay4) @(negedge clk);
    		
    		inf.id_valid = 1; inf.D.d_id = ran_ID_sell;
			@(negedge clk);	inf.id_valid = 0; inf.D = 'dx;
    	end
    endcase
end endtask


/*wait_out_valid_task*/
task wait_out_valid_task; begin
    cycles = 0;
    while(inf.out_valid !== 1'b1) begin
        // if( inf.err_msg!=='b0 || inf.complete!=='b0 || inf.out_info!=='b0) begin 
        //     $display ("\n-------------------------"); 
        //     $display("Wrong Answer");  
        //     $display ("-------------------------\n"); 
        //     $finish;
        // end
        cycles = cycles + 1;
        // if( cycles == 10000) begin
        // 	$display ("\n-------------------------"); 
        //     $display("Wrong Answer");
        //     $display ("-------------------------\n"); 
        //     $finish;
        // end
        @(negedge clk);
    end
    total_cycles = total_cycles +cycles;
end endtask


/*check_ans_task*/
task check_ans_task; begin
	out_info_golden = 32'd0;
	case (ran_act)
    	Return:
    	begin
    		if (buy_history[ran_ID]===256) begin
    			out_info_golden = 32'd0;
	    		complete_golden = 0;
	    		err_msg_golden  = Wrong_act;
    		end
    		else if (buy_history[ran_ID]!==ran_ID_sell) begin
    			out_info_golden = 32'd0;
    			complete_golden = 0;
    			err_msg_golden  = Wrong_ID;
    		end
    		else if (User_Info_array[ran_ID][13:8]!=ran_item_num) begin
    			out_info_golden = 32'd0;
    			complete_golden = 0;
    			err_msg_golden  = Wrong_Num;
    		end    		
    		else if (User_Info_array[ran_ID][15:14]!=ran_item) begin
    			out_info_golden = 32'd0;
    			complete_golden = 0;
    			err_msg_golden  = Wrong_Item;
    		end
    		else begin
    			complete_golden = 1;
	    		err_msg_golden  = No_Err;
    			case (ran_item)
    			Large: 
    			begin
	    			User_Info_array[ran_ID].money = User_Info_array[ran_ID].money+ran_item_num*300;
	    			User_Info_array[ran_ID_sell].money = User_Info_array[ran_ID_sell].money-ran_item_num*300;
	    			Shop_Info_array[ran_ID].large_num      = Shop_Info_array[ran_ID].large_num-ran_item_num;
	    			Shop_Info_array[ran_ID_sell].large_num = Shop_Info_array[ran_ID_sell].large_num+ran_item_num;
    			end
    			Medium:
    			begin
    				User_Info_array[ran_ID].money = User_Info_array[ran_ID].money+ran_item_num*200;
	    			User_Info_array[ran_ID_sell].money = User_Info_array[ran_ID_sell].money-ran_item_num*200;
	    			Shop_Info_array[ran_ID].medium_num      = Shop_Info_array[ran_ID].medium_num-ran_item_num;
	    			Shop_Info_array[ran_ID_sell].medium_num = Shop_Info_array[ran_ID_sell].medium_num+ran_item_num;
    			end
    			Small:
    			begin
    				User_Info_array[ran_ID].money = User_Info_array[ran_ID].money+ran_item_num*100;
	    			User_Info_array[ran_ID_sell].money = User_Info_array[ran_ID_sell].money-ran_item_num*100;
	    			Shop_Info_array[ran_ID].small_num      = Shop_Info_array[ran_ID].small_num-ran_item_num;
	    			Shop_Info_array[ran_ID_sell].small_num = Shop_Info_array[ran_ID_sell].small_num+ran_item_num;
	    		end
	    		endcase
	    		out_info_golden = Shop_Info_array[ran_ID][31:14];
	    		for (i=0;i<256;i=i+1) begin
	    			if (buy_history[i]==ran_ID)
	    				buy_history[i]=256;
	    			if (buy_history[i]==ran_ID_sell)
	    				buy_history[i]=256;
	    		end
	    		buy_history[ran_ID]=256;
	    		buy_history[ran_ID_sell]=256;
    		end
    	end
    	Check: 
    	begin
    		out_info_golden = (check_s_ub)? Shop_Info_array[ran_ID_sell][31:14]: User_Info_array[ran_ID].money;
    		complete_golden = 1;
    		err_msg_golden  = No_Err;
    		for (i=0;i<256;i=i+1) begin
    			if (buy_history[i]==ran_ID)
    				buy_history[i]=256;
    			if ((check_s_ub==1)&(buy_history[i]==ran_ID_sell))
    				buy_history[i]=256;
    		end
    		buy_history[ran_ID]=256;
	    	buy_history[ran_ID_sell]= (check_s_ub)? 256: buy_history[ran_ID_sell];
    	end  
    	Deposit:
    	begin
    		if ((User_Info_array[ran_ID].money+ran_money)>65535) begin
    			complete_golden = 0;
    			err_msg_golden  = Wallet_is_Full;
    			out_info_golden = 32'd0;
    		end
    		else begin
    			complete_golden = 1;
    			err_msg_golden  = No_Err;
    			out_info_golden = User_Info_array[ran_ID].money+ran_money;
    			User_Info_array[ran_ID].money = User_Info_array[ran_ID].money+ran_money;
    			for (i=0;i<256;i=i+1) begin
	    			if (buy_history[i]==ran_ID)
	    				buy_history[i]=256;
	    		end
	    		buy_history[ran_ID]=256;
    		end   		
    	end
    	Buy:
    	begin
    		case (Shop_Info_array[ran_ID].level)
    			Platinum: delivery_fee = 10;
    			Gold    : delivery_fee = 30;
    			Silver  : delivery_fee = 50;
    			Copper  : delivery_fee = 70;
    		endcase
    		case (ran_item)
    			Large: 
    			begin
    			if ((Shop_Info_array[ran_ID].large_num+ran_item_num)>63) begin
    				complete_golden = 0;
	    			err_msg_golden  = INV_Full;
	    			out_info_golden = 32'd0;
	    		end
	    		else if (Shop_Info_array[ran_ID_sell].large_num<ran_item_num) begin
	    			complete_golden = 0;
	    			err_msg_golden  = INV_Not_Enough;
	    			out_info_golden = 32'd0;
	    		end
	    		else if (User_Info_array[ran_ID].money<(ran_item_num*300+delivery_fee)) begin
	    			complete_golden = 0;
	    			err_msg_golden  = Out_of_money;
	    			out_info_golden = 32'd0;
	    		end
	    		else begin
	    			for (i=0;i<256;i=i+1) begin
		    			if (buy_history[i]==ran_ID)
		    				buy_history[i]=256;
		    			if (buy_history[i]==ran_ID_sell)
		    				buy_history[i]=256;
		    		end
	    			buy_history[ran_ID_sell] = 256;
	    			buy_history[ran_ID] = ran_ID_sell;
	    			complete_golden = 1;
	    			err_msg_golden  = No_Err;
	    			User_Info_array[ran_ID].money = User_Info_array[ran_ID].money-ran_item_num*300-delivery_fee;
	    			User_Info_array[ran_ID].shop_history = {ran_item[1:0],ran_item_num[5:0],ran_ID_sell[7:0]};
	    			User_Info_array[ran_ID_sell].money = ((User_Info_array[ran_ID_sell].money+ran_item_num*300)<65535)? User_Info_array[ran_ID_sell].money+ran_item_num*300: 65535;
	    			Shop_Info_array[ran_ID].large_num      = Shop_Info_array[ran_ID].large_num+ran_item_num;
	    			Shop_Info_array[ran_ID_sell].large_num = Shop_Info_array[ran_ID_sell].large_num-ran_item_num;
	    			out_info_golden = User_Info_array[ran_ID];
	    			case (Shop_Info_array[ran_ID].level)
		    			Platinum: 
		    			begin
		    				Shop_Info_array[ran_ID].exp = 0;
		    			end
		    			Gold    : 
		    			begin
		    				if((Shop_Info_array[ran_ID].exp+ran_item_num*60)>=4000) begin
		    					Shop_Info_array[ran_ID].exp = 0;
		    					Shop_Info_array[ran_ID].level=Platinum;
		    				end
		    				else begin
		    					Shop_Info_array[ran_ID].exp=Shop_Info_array[ran_ID].exp+ran_item_num*60;
		    				end
		    			end
		    			Silver  : 
		    			begin
		    				if((Shop_Info_array[ran_ID].exp+ran_item_num*60)>=2500) begin
		    					Shop_Info_array[ran_ID].exp = 0;
		    					Shop_Info_array[ran_ID].level=Gold;
		    				end
		    				else begin
		    					Shop_Info_array[ran_ID].exp=Shop_Info_array[ran_ID].exp+ran_item_num*60;
		    				end
		    			end
		    			Copper  : 
		    			begin
		    				if((Shop_Info_array[ran_ID].exp+ran_item_num*60)>=1000) begin
		    					Shop_Info_array[ran_ID].exp = 0;
		    					Shop_Info_array[ran_ID].level=Silver;
		    				end
		    				else begin
		    					Shop_Info_array[ran_ID].exp=Shop_Info_array[ran_ID].exp+ran_item_num*60;
		    				end
		    			end
		    		endcase
	    		end
    			end
    			Medium:
    			begin
    			if ((Shop_Info_array[ran_ID].medium_num+ran_item_num)>63) begin
    				complete_golden = 0;
	    			err_msg_golden  = INV_Full;
	    			out_info_golden = 32'd0;
	    		end
	    		else if (Shop_Info_array[ran_ID_sell].medium_num<ran_item_num) begin
	    			complete_golden = 0;
	    			err_msg_golden  = INV_Not_Enough;
	    			out_info_golden = 32'd0;
	    		end
	    		else if (User_Info_array[ran_ID].money<(ran_item_num*200+delivery_fee)) begin
	    			complete_golden = 0;
	    			err_msg_golden  = Out_of_money;
	    			out_info_golden = 32'd0;
	    		end
	    		else begin
	    			for (i=0;i<256;i=i+1) begin
		    			if (buy_history[i]==ran_ID)
		    				buy_history[i]=256;
		    			if (buy_history[i]==ran_ID_sell)
		    				buy_history[i]=256;
		    		end
	    			buy_history[ran_ID_sell] = 256;
	    			buy_history[ran_ID] =ran_ID_sell;
	    			complete_golden = 1;
	    			err_msg_golden  = No_Err;
	    			User_Info_array[ran_ID].money = User_Info_array[ran_ID].money-ran_item_num*200-delivery_fee;
	    			User_Info_array[ran_ID].shop_history = {ran_item[1:0],ran_item_num[5:0],ran_ID_sell[7:0]};
	    			User_Info_array[ran_ID_sell].money = ((User_Info_array[ran_ID_sell].money+ran_item_num*200)<65535)? User_Info_array[ran_ID_sell].money+ran_item_num*200: 65535;
	    			Shop_Info_array[ran_ID].medium_num      = Shop_Info_array[ran_ID].medium_num+ran_item_num;
	    			Shop_Info_array[ran_ID_sell].medium_num = Shop_Info_array[ran_ID_sell].medium_num-ran_item_num;
	    			out_info_golden = User_Info_array[ran_ID];
	    			case (Shop_Info_array[ran_ID].level)
		    			Platinum: 
		    			begin
		    				Shop_Info_array[ran_ID].exp = 0;
		    			end
		    			Gold    : 
		    			begin
		    				if((Shop_Info_array[ran_ID].exp+ran_item_num*40)>=4000) begin
		    					Shop_Info_array[ran_ID].exp = 0;
		    					Shop_Info_array[ran_ID].level=Platinum;
		    				end
		    				else begin
		    					Shop_Info_array[ran_ID].exp=Shop_Info_array[ran_ID].exp+ran_item_num*40;
		    				end
		    			end
		    			Silver  : 
		    			begin
		    				if((Shop_Info_array[ran_ID].exp+ran_item_num*40)>=2500) begin
		    					Shop_Info_array[ran_ID].exp = 0;
		    					Shop_Info_array[ran_ID].level=Gold;
		    				end
		    				else begin
		    					Shop_Info_array[ran_ID].exp=Shop_Info_array[ran_ID].exp+ran_item_num*40;
		    				end
		    			end
		    			Copper  : 
		    			begin
		    				if((Shop_Info_array[ran_ID].exp+ran_item_num*40)>=1000) begin
		    					Shop_Info_array[ran_ID].exp = 0;
		    					Shop_Info_array[ran_ID].level=Silver;
		    				end
		    				else begin
		    					Shop_Info_array[ran_ID].exp=Shop_Info_array[ran_ID].exp+ran_item_num*40;
		    				end
		    			end
		    		endcase
	    		end
    			end
    			Small:
    			begin
    			if ((Shop_Info_array[ran_ID].small_num+ran_item_num)>63) begin
    				complete_golden = 0;
	    			err_msg_golden  = INV_Full;
	    			out_info_golden = 32'd0;
	    		end
	    		else if (Shop_Info_array[ran_ID_sell].small_num<ran_item_num) begin
	    			complete_golden = 0;
	    			err_msg_golden  = INV_Not_Enough;
	    			out_info_golden = 32'd0;
	    		end
	    		else if (User_Info_array[ran_ID].money<(ran_item_num*100+delivery_fee)) begin
	    			complete_golden = 0;
	    			err_msg_golden  = Out_of_money;
	    			out_info_golden = 32'd0;
	    		end
	    		else begin
					for (i=0;i<256;i=i+1) begin
		    			if (buy_history[i]==ran_ID)
		    				buy_history[i]=256;
		    			if (buy_history[i]==ran_ID_sell)
		    				buy_history[i]=256;
		    		end
					buy_history[ran_ID_sell] = 256;
					buy_history[ran_ID] =ran_ID_sell;
	    			complete_golden = 1;
	    			err_msg_golden  = No_Err;
	    			User_Info_array[ran_ID].money = User_Info_array[ran_ID].money-ran_item_num*100-delivery_fee;
	    			User_Info_array[ran_ID].shop_history = {ran_item[1:0],ran_item_num[5:0],ran_ID_sell[7:0]};
	    			User_Info_array[ran_ID_sell].money = ((User_Info_array[ran_ID_sell].money+ran_item_num*100)<65535)? User_Info_array[ran_ID_sell].money+ran_item_num*100: 65535;
	    			Shop_Info_array[ran_ID].small_num      = Shop_Info_array[ran_ID].small_num+ran_item_num;
	    			Shop_Info_array[ran_ID_sell].small_num = Shop_Info_array[ran_ID_sell].small_num-ran_item_num;
	    			out_info_golden = User_Info_array[ran_ID];
	    			case (Shop_Info_array[ran_ID].level)
		    			Platinum: 
		    			begin
		    				Shop_Info_array[ran_ID].exp = 0;
		    			end
		    			Gold    : 
		    			begin
		    				if((Shop_Info_array[ran_ID].exp+ran_item_num*20)>=4000) begin
		    					Shop_Info_array[ran_ID].exp = 0;
		    					Shop_Info_array[ran_ID].level=Platinum;
		    				end
		    				else begin
		    					Shop_Info_array[ran_ID].exp=Shop_Info_array[ran_ID].exp+ran_item_num*20;
		    				end
		    			end
		    			Silver  : 
		    			begin
		    				if((Shop_Info_array[ran_ID].exp+ran_item_num*20)>=2500) begin
		    					Shop_Info_array[ran_ID].exp = 0;
		    					Shop_Info_array[ran_ID].level=Gold;
		    				end
		    				else begin
		    					Shop_Info_array[ran_ID].exp=Shop_Info_array[ran_ID].exp+ran_item_num*20;
		    				end
		    			end
		    			Copper  : 
		    			begin
		    				if((Shop_Info_array[ran_ID].exp+ran_item_num*20)>=1000) begin
		    					Shop_Info_array[ran_ID].exp = 0;
		    					Shop_Info_array[ran_ID].level=Silver;
		    				end
		    				else begin
		    					Shop_Info_array[ran_ID].exp=Shop_Info_array[ran_ID].exp+ran_item_num*20;
		    				end
		    			end
		    		endcase
	    		end
    			end
    		endcase
    	end
    endcase
    if (inf.err_msg!==err_msg_golden|inf.complete!==complete_golden|out_info_golden!==inf.out_info) begin
		// $display ("\n-------------------------"); 
  //       $display("Something Wrong! Action: %7s User: %5d Seller: %5d complete: %5d err_msg: %10s out_info: %10h",ran_act.name(), ran_ID, ran_ID_sell, inf.complete, inf.err_msg.name(), inf.out_info);
  //       $display("gold_complete: %5d gold_err_msg: %10d out_info: %10h",complete_golden, err_msg_golden, out_info_golden);
  //       $display ("-------------------------\n"); 
        $display ("Wrong Answer"); 
        $finish;
    end
end endtask


task YOU_PASS_task; begin
    $display("\n");
    $display("\n");
    $display("        ----------------------------               ");
    $display("        --                        --       |\__||  ");
    $display("        --  Congratulations !!    --      / O.O  | ");
    $display("        --                        --    /_____   | ");
    $display("        --  Simulation out!!     --   /^ ^ ^ \\  |");
    $display("        --                        --  |^ ^ ^ ^ |w| ");
    $display("        ----------------------------   \\m___m__|_|");
    $display ("----------------------------------------------------------------------------------------------------------------------");       
    repeat(2)@(negedge clk);
    $finish;
end endtask


endprogram