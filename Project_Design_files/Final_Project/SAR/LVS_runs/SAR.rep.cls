##############################################################################################################
#####  
#####                                         PVS LVS COMPARISON
#####  
#####  Version                       :   22.22-s005
#####  NVN Run Start                 :   Thu Nov 20 22:02:49 2025
#####  ERC Summary File              :   SAR.sum
#####  Extraction Report File        :   SAR.rep
#####  Comparison Report File        :   SAR.rep.cls
#####  Top Cell                      :   SAR  <vs>  SAR
#####  
#####                                :      @     @
#####                                :       @   @ 
#####                                :        @ @  
#####  Run Result                    :     MISMATCH
#####                                :        @ @  
#####                                :       @   @ 
#####                                :      @     @
#####  
#####  Run Summary                   :   [ERROR] Extraction Errors (refer to Extraction Report File)
#####                                :   [ERROR] Connectivity Mismatches
#####                                :   [INFO]  ERC Results: Empty
#####  
#####  Layout Design                 :   Final_Project SAR layout
#####  Schematic File                :   /home/aabenson/project1/Final_Project/SAR/LVS_runs/SAR.cdl (cdl)
#####  Rules File                    :   /home/aabenson/project1/Final_Project/SAR/LVS_runs/.technology.rul
#####  Pin Swap File                 :   SAR.rep.cps
#####  
#####  Extraction CPU Time           :   0h 0m 0s - (0s)
#####  Extraction Exec Time          :   0h 0m 1s - (1s)
#####  Extraction Peak Memory Usage  :   36.00MB
#####  NVN CPU Time                  :   0h 0m 0s - (0s)                 
#####  NVN Exec Time                 :   0h 0m 1s - (1s)                 
#####  NVN Peak Memory Usage         :   295.75MB
#####  LVS Total CPU Time            :   0h 0m 0s - (0s)                 
#####  LVS Total Exec Time           :   0h 0m 2s - (2s)                 
#####  LVS Total Peak Memory Usage   :   295.75MB
#####  
##############################################################################################################


##############################################################################################################
#
#                                            CELL MATCH STATISTICS                                            
#
##############################################################################################################

Cell Statistic Descriptions                  | Count
---------------------------------------------+----------
Cells matched                                |         0
Cells expanded                               |         0
Cells not run                                |         0
Cells which mismatch                         |         1
---------------------------------------------+----------
Total                                        |         1


Cell Statistic Detail                        | Count
---------------------------------------------+----------
Cells with parameter mismatches              |         0
Cells with mismatched instance subtypes      |         0
Cells that have been blackboxed              |         0


##############################################################################################################
#
#                                             CELL MATCH SUMMARY                                              
#
##############################################################################################################

         |     Initial Pins     |     Compare Pins     |              | 
Cell     |   lay    :    sch    |   lay    :    sch    | Status       | Detail
---------+----------+-----------+----------+-----------+--------------+-----------
SAR      |       13 :        13 |       13 :        13 | mismatch     | 


##############################################################################################################
#
#                                                  LVS RULES                                                  
#
##############################################################################################################

Command Line LVS Rule Values
----------------------------

    layout_primary                          SAR {-top_cell SAR}
    schematic_primary                       SAR {-source_top_cell SAR}

LVS Rules Given in the Rules File
---------------------------------

    lvs_abort                               -softchk                               no  
    lvs_abort                               -supply_error                          no  
    lvs_abort                               -check_device_for_property_rule        no  
    layout_path                             /home/aabenson/project1/Final_Project/SAR/LVS_runs/SAR.gds
    layout_format                           gdsii
    schematic_path                          /home/aabenson/project1/Final_Project/SAR/LVS_runs/SAR.cdl
    schematic_format                        cdl
    lvs_netlist                             yes -allow_inconsistent_model
                                             
    lvs_ignore_ports                        no  
    lvs_find_shorts                         no  
    lvs_break_ambig_max                     32
    lvs_filter_option                       AG RC RE RG -source_layout
    lvs_reduce_device                       C ( g45cmim ) -parallel yes ...
    lvs_expand_cell_on_error                no  
    lvs_check_property                      MN ( g45n1svt ) l l -tolerance 0
    lvs_check_property                      MN ( g45n1svt ) w w -tolerance 0
    lvs_check_property                      MN ( g45n1hvt ) l l -tolerance 0
    lvs_check_property                      MN ( g45n1hvt ) w w -tolerance 0
    lvs_check_property                      MN ( g45n1lvt ) l l -tolerance 0
    lvs_check_property                      MN ( g45n1lvt ) w w -tolerance 0
    lvs_check_property                      MN ( g45n1nvt ) l l -tolerance 0
    lvs_check_property                      MN ( g45n1nvt ) w w -tolerance 0
    lvs_check_property                      MN ( g45n2svt ) l l -tolerance 0
    lvs_check_property                      MN ( g45n2svt ) w w -tolerance 0
    lvs_check_property                      MN ( g45n2nvt ) l l -tolerance 0
    lvs_check_property                      MN ( g45n2nvt ) w w -tolerance 0
    lvs_check_property                      MN ( g45ncap1 ) l l -tolerance 0
    lvs_check_property                      MN ( g45ncap1 ) w w -tolerance 0
    lvs_check_property                      MN ( g45ncap2 ) l l -tolerance 0
    lvs_check_property                      MN ( g45ncap2 ) w w -tolerance 0
    lvs_check_property                      MP ( g45p1svt ) l l -tolerance 0
    lvs_check_property                      MP ( g45p1svt ) w w -tolerance 0
    lvs_check_property                      MP ( g45p1hvt ) l l -tolerance 0
    lvs_check_property                      MP ( g45p1hvt ) w w -tolerance 0
    lvs_check_property                      MP ( g45p1lvt ) l l -tolerance 0
    lvs_check_property                      MP ( g45p1lvt ) w w -tolerance 0
    lvs_check_property                      MP ( g45p2svt ) l l -tolerance 0
    lvs_check_property                      MP ( g45p2svt ) w w -tolerance 0
    lvs_check_property                      MP ( g45pcap1 ) l l -tolerance 0
    lvs_check_property                      MP ( g45pcap1 ) w w -tolerance 0
    lvs_check_property                      MP ( g45pcap2 ) l l -tolerance 0
    lvs_check_property                      MP ( g45pcap2 ) w w -tolerance 0
    lvs_check_property                      R ( g45rm1 ) w w -tolerance 0
    lvs_check_property                      R ( g45rm1 ) l l -tolerance 0
    lvs_check_property                      R ( g45rm2 ) w w -tolerance 0
    lvs_check_property                      R ( g45rm2 ) l l -tolerance 0
    lvs_check_property                      R ( g45rm3 ) w w -tolerance 0
    lvs_check_property                      R ( g45rm3 ) l l -tolerance 0
    lvs_check_property                      R ( g45rm4 ) w w -tolerance 0
    lvs_check_property                      R ( g45rm4 ) l l -tolerance 0
    lvs_check_property                      R ( g45rm5 ) w w -tolerance 0
    lvs_check_property                      R ( g45rm5 ) l l -tolerance 0
    lvs_check_property                      R ( g45rm6 ) w w -tolerance 0
    lvs_check_property                      R ( g45rm6 ) l l -tolerance 0
    lvs_check_property                      R ( g45rm7 ) w w -tolerance 0
    lvs_check_property                      R ( g45rm7 ) l l -tolerance 0
    lvs_check_property                      R ( g45rm8 ) w w -tolerance 0
    lvs_check_property                      R ( g45rm8 ) l l -tolerance 0
    lvs_check_property                      R ( g45rm9 ) w w -tolerance 0
    lvs_check_property                      R ( g45rm9 ) l l -tolerance 0
    lvs_check_property                      R ( g45rm10 ) w w -tolerance 0
    lvs_check_property                      R ( g45rm10 ) l l -tolerance 0
    lvs_check_property                      R ( g45rm11 ) w w -tolerance 0
    lvs_check_property                      R ( g45rm11 ) l l -tolerance 0
    lvs_check_property                      R ( g45rsnd ) w w -tolerance 0
    lvs_check_property                      R ( g45rsnd ) l l -tolerance 0
    lvs_check_property                      R ( g45rnsnd ) w w -tolerance 0
    lvs_check_property                      R ( g45rnsnd ) l l -tolerance 0
    lvs_check_property                      R ( g45rsnp ) w w -tolerance 0
    lvs_check_property                      R ( g45rsnp ) l l -tolerance 0
    lvs_check_property                      R ( g45rnsnp ) w w -tolerance 0
    lvs_check_property                      R ( g45rnsnp ) l l -tolerance 0
    lvs_check_property                      R ( g45rspd ) w w -tolerance 0
    lvs_check_property                      R ( g45rspd ) l l -tolerance 0
    lvs_check_property                      R ( g45rnspd ) w w -tolerance 0
    lvs_check_property                      R ( g45rnspd ) l l -tolerance 0
    lvs_check_property                      R ( g45rspp ) w w -tolerance 0
    lvs_check_property                      R ( g45rspp ) l l -tolerance 0
    lvs_check_property                      R ( g45rnspp ) w w -tolerance 0
    lvs_check_property                      R ( g45rnspp ) l l -tolerance 0
    lvs_check_property                      R ( g45rnws ) w w -tolerance 0
    lvs_check_property                      R ( g45rnws ) l l -tolerance 0
    lvs_check_property                      R ( g45rnwo ) w w -tolerance 0
    lvs_check_property                      R ( g45rnwo ) l l -tolerance 0
    lvs_check_property                      D ( g45nd1svt ) A A -tolerance 0
    lvs_check_property                      D ( g45nd1svt ) P P -tolerance 0
    lvs_check_property                      D ( g45nd1lvt ) A A -tolerance 0
    lvs_check_property                      D ( g45nd1lvt ) P P -tolerance 0
    lvs_check_property                      D ( g45nd1hvt ) A A -tolerance 0
    lvs_check_property                      D ( g45nd1hvt ) P P -tolerance 0
    lvs_check_property                      D ( g45nd1nvt ) A A -tolerance 0
    lvs_check_property                      D ( g45nd1nvt ) P P -tolerance 0
    lvs_check_property                      D ( g45nd2svt ) A A -tolerance 0
    lvs_check_property                      D ( g45nd2svt ) P P -tolerance 0
    lvs_check_property                      D ( g45nd2nvt ) A A -tolerance 0
    lvs_check_property                      D ( g45nd2nvt ) P P -tolerance 0
    lvs_check_property                      D ( g45pd1svt ) A A -tolerance 0
    lvs_check_property                      D ( g45pd1svt ) P P -tolerance 0
    lvs_check_property                      D ( g45pd1lvt ) A A -tolerance 0
    lvs_check_property                      D ( g45pd1lvt ) P P -tolerance 0
    lvs_check_property                      D ( g45pd1hvt ) A A -tolerance 0
    lvs_check_property                      D ( g45pd1hvt ) P P -tolerance 0
    lvs_check_property                      D ( g45pd2svt ) A A -tolerance 0
    lvs_check_property                      D ( g45pd2svt ) P P -tolerance 0
    lvs_check_property                      Q ( g45vpnp2 ) A A -tolerance 0
    lvs_check_property                      Q ( g45vpnp5 ) A A -tolerance 0
    lvs_check_property                      Q ( g45vpnp10 ) A A -tolerance 0
    lvs_check_property                      Q ( g45vnpn2 ) A A -tolerance 0
    lvs_check_property                      Q ( g45vnpn5 ) A A -tolerance 0
    lvs_check_property                      Q ( g45vnpn10 ) A A -tolerance 0
    lvs_check_property                      C ( g45cmim ) l l -tolerance 0
    lvs_check_property                      C ( g45cmim ) w w -tolerance 0
    lvs_check_property                      L ( g45inda ) width width -tolerance 0
    lvs_check_property                      L ( g45inda ) space space -tolerance 0
    lvs_check_property                      L ( g45inda ) nr nr -tolerance 0
    lvs_check_property                      L ( g45inda ) rad rad -tolerance 0
    lvs_check_property                      L ( g45inds ) width width -tolerance 0
    lvs_check_property                      L ( g45inds ) space space -tolerance 0
    lvs_check_property                      L ( g45inds ) nr nr -tolerance 0
    lvs_check_property                      L ( g45inds ) rad rad -tolerance 0
    lvs_report_file                         SAR.rep
    lvs_report_max                          50 -mismatched_net_limit 100 
    lvs_map_device                          M ( g45n1svt ) MN ( g45n1svt ) -source_layout
    lvs_map_device                          M ( g45n1hvt ) MN ( g45n1hvt ) -source_layout
    lvs_map_device                          M ( g45n1lvt ) MN ( g45n1lvt ) -source_layout
    lvs_map_device                          M ( g45n1nvt ) MN ( g45n1nvt ) -source_layout
    lvs_map_device                          M ( g45n2svt ) MN ( g45n2svt ) -source_layout
    lvs_map_device                          M ( g45n2nvt ) MN ( g45n2nvt ) -source_layout
    lvs_map_device                          M ( g45p1svt ) MP ( g45p1svt ) -source_layout
    lvs_map_device                          M ( g45p1hvt ) MP ( g45p1hvt ) -source_layout
    lvs_map_device                          M ( g45p1lvt ) MP ( g45p1lvt ) -source_layout
    lvs_map_device                          M ( g45p2svt ) MP ( g45p2svt ) -source_layout
    unit                                    -length u
    input_scale                             2000
    virtual_connect                         no  -colon
    virtual_connect                         yes -semicolon_as_colon
    virtual_connect                         no  -report
    virtual_connect                         -depth primary
    text_depth                              -primary

Default LVS Rule Values
-----------------------

    lvs_abort                               -missing_hcell no
    lvs_abort                               -erc_error yes
    lvs_abort                               -inconsistent_reduction yes
    layout_case_sensitive                   no
    // layout_cpf_file                       
    // schematic_cpf_file                    
    schematic_case_sensitive                no
    // hcell_file                            
    // hcell                                 
    // lvs_exclude_hcell                     
    // lvs_delete_cell                       
    lvs_push_devices                        yes
    lvs_push_devices_properties             no
    lvs_netlist                             yes -substrate_comment
    lvs_netlist                             yes -box_contents
    lvs_netlist                             yes -unnamed_box_pins
    lvs_netlist                             yes -properties_comment
    // lvs_write_netlist                     
    // lvs_write_netlist_reduced             
    // lvs_delete_cell_pin                   
    // lvs_black_box                         
    // lvs_interposer                        
    lvs_spice                               yes -allow_floating_pins
    lvs_spice                               yes -allow_duplicate_subcircuit_names
    lvs_spice                               no  -conditional_ldd
    lvs_spice                               no  -prefer_pins
    lvs_spice                               no  -override_globals
    lvs_spice                               no  -redefine_param
    lvs_spice                               no  -replicate_devices
    lvs_spice                               no  -replicate_devices_enhanced
    lvs_spice                               yes -slash_is_space
    lvs_spice                               yes -keep_back_slash
    lvs_spice                               no  -allow_unquoted_strings
    lvs_spice                               no  -allow_inline_parameters
    lvs_spice                               no  -calculate_mos_area
    lvs_spice                               no  -strict_wl
    lvs_spice                               no  -cull_primitive_subcircuits
    lvs_spice                               no  -ignore_option_scale
    lvs_spice                               no  -show_neg_param_warning
    lvs_spice                               no  -scale_x_parameters
    lvs_spice                               yes -strict_subckts_order
    // lvs_spice_option                      
    lvs_reverse_wl                          no
    // lvs_spice_multiplier_name             
                                             
    lvs_compare_case                        no
    lvs_cname                               no  -cell
    lvs_cname                               yes -pin
    lvs_cname                               yes -net
    lvs_cname                               no  -instance
    lvs_non_user_name                       -port "^[0-9]+$"
    lvs_non_user_name                       -net  "^[0-9]+$"
    // lvs_non_user_name                    -instance 
    lvs_out_of_range_exclude_zero           no
    // lvs_group_models                      
    lvs_strict_subtypes                     no
    lvs_exact_subtypes                      no
    lvs_preserve_box_ports                  no
    // lvs_cpoint                            
    // lvs_power_name                        
    // lvs_ground_name                       
    // lvs_cell_list                         
    // lvs_device_type                       
    lvs_auto_pin_swap                       yes -swap_threshold 4000000
    lvs_swap_non_cpoint_pins                yes
    // lvs_swap_pins                         
    lvs_all_cap_pins_swappable              no
    lvs_builtin_device_pin_swap             yes
    // lvs_join_nets                         
    lvs_compare_port_names                  no
    lvs_global_sigs_are_ports               yes
    lvs_discard_pins                        no
    lvs_filter                              no  -bipolar
    lvs_filter                              no  -capacitors
    lvs_filter                              no  -diodes
    lvs_filter                              no  -mos
    lvs_filter                              no  -resistors
    // lvs_filter_device                     
    // lvs_filter_device_keep_net            
    lvs_reduction_priority                  -parallel
    lvs_reduce_split_gates                  yes
    lvs_derive_logic                        yes -sram
    lvs_derive_logic                        no  -dram
    lvs_derive_logic                        no  -rom
    lvs_recognize_gates                     -all  
    // lvs_recognize_gates_tolerance         
    lvs_reduce                              yes -parallel_bipolar
    lvs_reduce                              yes -parallel_caps
    lvs_reduce                              yes -series_caps
    lvs_reduce                              yes -parallel_diodes
    lvs_reduce                              no  -series_diodes
    lvs_reduce                              yes -parallel_mos
    lvs_reduce                              no  -series_mos
    lvs_reduce                              yes -parallel_resistors
    lvs_reduce                              yes -series_resistors
    // lvs_reduce_do_not_merge               
    lvs_expand_on_device_climbing           no
    lvs_expand_unbalanced_cells             yes
    // lvs_check_all_properties_by_name      
    // lvs_property_map                      
    // lvs_transfer_property                 
    lvs_warn_max                            50
    lvs_inconsistent_reduction_threshold    1000000
    // lvs_report_opt                        
    lvs_report_units                        yes
    lvs_keep_data                           no
    lvs_keep_source_cells                   no
    lvs_create_match_db                     no
    unit                                    -resistance ohm
    unit                                    -capacitance pf
    lvs_verilog_bus_map_by_position         no
    lvs_verilog_keep_backslash              no
    lvs_verilog_detect_buses                no
    lvs_do_not_normalize                    no
    // lvs_generic_device                    
    virtual_connect                         no  -colon
    virtual_connect                         yes -semicolon_as_colon
    // virtual_connect                      -name 
    virtual_connect                         no -report
    virtual_connect                         no -incremental
    lvs_preserve_parameterized_cells        no
    lvs_check_color                         no
    // lvs_schematic_color_path              
    // lvs_assign_conflict_layer             
    // lvs_conflict_layer_check             
    lvs_check_color_label                   no
    // lvs_preserve_cells                    
    port                                    -depth -primary

Effective LVS Rule Values
-------------------------

    lvs_swap_non_cpoint_pins                yes -unbound_pin_threshold 10000
    lvs_filter_option                       AG RC RE RG -source
    lvs_filter_option                       AG RC RE RG -layout
    virtual_connect                         no  -report


##############################################################################################################
#
#                                               CELL COMPARISON                                               
#
##############################################################################################################

                              ##################################################
                              #                                                #
                              #       ------->>> $ MISMATCH $ <<<-------       #
                              #                                                #
                              #                 SAR  <vs>  SAR                 #
                              #                                                #
                              #            CONNECTIVITY MISMATCHES             #
                              #                                                #
                              ##################################################

+===[SAR]=====================================================================================================
|                                                 STATISTICS                                                  
+=============================================================================================================


                  |       Original        |       Filtered        |      Reduced       |     Unmatched     
Cell              |    lay    :    sch    |    lay    :    sch    |   lay    :   sch   |   lay   :   sch
------------------+-----------+-----------+-----------+-----------+----------+---------+---------+---------
MP [4 pins]       |           :           |           :           |          :         |         :         
 MP(G45P1SVT)     |       540 :       540 |       540 :       540 |      540 :     540 |       9 :        9
MN [4 pins]       |           :           |           :           |          :         |         :         
 MN(G45N1SVT)     |       540 :       540 |       540 :       540 |      216 :     216 |       0 :        0
 MN:SerMos3#1     |         - :         - |         - :         - |      108 :     108 |       1 :        1
------------------+-----------+-----------+-----------+-----------+----------+---------+---------+---------
Total             |     1,080 :     1,080 |     1,080 :     1,080 |      864 :     864 |      10 :       10
==================+===========+===========+===========+===========+==========+=========+=========+=========
Pins              |           :           |           :           |       13 :      13 |       0 :        0
Nets              |           :           |           :           |     *336 :     317 |     *19 :        0
==================+===========+===========+===========+===========+==========+=========+=========+=========

+===[SAR]=====================================================================================================
|                                           INITIAL CORRESPONDENCES                                           
+=============================================================================================================

Type     | Name
---------+--------------------------------------------------------
Pin      | B0 B1 B2 B3 B4 B5 B6 B7 clock comp_in Reset VDD VSS


+===[SAR]=====================================================================================================
|                                              SHORTS AND OPENS                                               
+=============================================================================================================
                                                    
                                                    
Layout Pin: comp_in     | Schematic Pin: comp_in
========================+====================(sao 1)
Layout Net: 47          |           OPEN
========================+===========================
Layout Net: 34          |           OPEN
========================+===========================
                                                    
                                                    
Layout Pin: clock       | Schematic Pin: clock
========================+====================(sao 2)
Layout Net: 5           |           OPEN
========================+===========================
Layout Net: 28          |           OPEN
========================+===========================
                                                    
                                                    
Layout Pin: VSS         | Schematic Pin: VSS
========================+====================(sao 3)
Layout Net: 43          |           OPEN
========================+===========================
Layout Net: 39          |           OPEN
========================+===========================
                                                    
                                                    
Layout Pin: VDD         | Schematic Pin: VDD
========================+====================(sao 4)
Layout Net: 44          |           OPEN
========================+===========================
Layout Net: 40          |           OPEN
========================+===========================
Layout Net: 59          |           OPEN
========================+===========================
Layout Net: 52          |           OPEN
========================+===========================
Layout Net: 48          |           OPEN
========================+===========================
Layout Net: 56          |           OPEN
========================+===========================
                                                    
                                                    
Layout Pin: Reset       | Schematic Pin: Reset
========================+====================(sao 5)
Layout Net: 36          |           OPEN
========================+===========================
Layout Net: 57          |           OPEN
========================+===========================
Layout Net: 51          |           OPEN
========================+===========================
Layout Net: 54          |           OPEN
========================+===========================
                                                    
                                                    
Layout Pin: B5          | Schematic Pin: B5
========================+====================(sao 6)
Layout Net: 14          |           OPEN
========================+===========================
                                                    
                                                    
Layout Pin: B4          | Schematic Pin: B4
========================+====================(sao 7)
Layout Net: 20          |           OPEN
========================+===========================
                                                    
                                                    
Layout Net: 33          | Schematic Net: net20
========================+====================(sao 8)
Layout Net: 10          |           OPEN
========================+===========================


+===[SAR]=====================================================================================================
|                                            MISMATCHED INSTANCES                                             
+=============================================================================================================
                                                                                                  
                                                                                                  
Layout Inst : ** missing inst **                     | Schematic Inst : XI10/XI1/MPM14
Layout Model:                                        | Schematic Model: MP(G45P1SVT)
=====================================================+======================================(mi 1)
                                                                                                  
                                                                                                  
Layout Inst : ** missing inst **                     | Schematic Inst : XI11/XI1/MPM14
Layout Model:                                        | Schematic Model: MP(G45P1SVT)
=====================================================+======================================(mi 2)
                                                                                                  
                                                                                                  
Layout Inst : ** missing inst **                     | Schematic Inst : XI15/XI5/MPM14
Layout Model:                                        | Schematic Model: MP(G45P1SVT)
=====================================================+======================================(mi 3)
                                                                                                  
                                                                                                  
Layout Inst : ** missing inst **                     | Schematic Inst : XI17/XI5/MPM14
Layout Model:                                        | Schematic Model: MP(G45P1SVT)
=====================================================+======================================(mi 4)
                                                                                                  
                                                                                                  
Layout Inst : ** missing inst **                     | Schematic Inst : XI4/XI1/MPM14
Layout Model:                                        | Schematic Model: MP(G45P1SVT)
=====================================================+======================================(mi 5)
                                                                                                  
                                                                                                  
Layout Inst : ** missing inst **                     | Schematic Inst : XI4/XI5/MPM14
Layout Model:                                        | Schematic Model: MP(G45P1SVT)
=====================================================+======================================(mi 6)
                                                                                                  
                                                                                                  
Layout Inst : ** missing inst **                     | Schematic Inst : XI5/XI1/MPM14
Layout Model:                                        | Schematic Model: MP(G45P1SVT)
=====================================================+======================================(mi 7)
                                                                                                  
                                                                                                  
Layout Inst : ** missing inst **                     | Schematic Inst : XI6/XI1/MPM14
Layout Model:                                        | Schematic Model: MP(G45P1SVT)
=====================================================+======================================(mi 8)
                                                                                                  
                                                                                                  
Layout Inst : ** missing inst **                     | Schematic Inst : XI7/XI1/MPM14
Layout Model:                                        | Schematic Model: MP(G45P1SVT)
=====================================================+======================================(mi 9)
                                                                                                  
                                                                                                  
Layout Insts: ** missing inst **                     | Schematic Insts: XI4/XI5/MNM8
            : ** missing inst **                     |                : XI4/XI5/MNM7
            : ** missing inst **                     |                : XI4/XI5/MNM0
Layout Model:                                        | Schematic Model: MN:SerMos3#1(G45N1SVT)
=====================================================+=====================================(mi 10)
                                                                                                  
                                                                                                  
Layout Inst : X176/X47/X17/M0 @(91.200,247.510)      | Schematic Inst : ** missing inst **
Layout Model: MP(g45p1svt)                           | Schematic Model: 
=====================================================+=====================================(mi 11)
                                                                                                  
                                                                                                  
Layout Inst : X176/X49/X17/M0 @(105.510,247.510)     | Schematic Inst : ** missing inst **
Layout Model: MP(g45p1svt)                           | Schematic Model: 
=====================================================+=====================================(mi 12)
                                                                                                  
                                                                                                  
Layout Inst : X178/X47/X17/M0 @(172.475,247.510)     | Schematic Inst : ** missing inst **
Layout Model: MP(g45p1svt)                           | Schematic Model: 
=====================================================+=====================================(mi 13)
                                                                                                  
                                                                                                  
Layout Inst : X181/X47/X17/M0 @(172.725,201.895)     | Schematic Inst : ** missing inst **
Layout Model: MP(g45p1svt)                           | Schematic Model: 
=====================================================+=====================================(mi 14)
                                                                                                  
                                                                                                  
Layout Inst : X182/X49/X17/M0 @(265.975,156.010)     | Schematic Inst : ** missing inst **
Layout Model: MP(g45p1svt)                           | Schematic Model: 
=====================================================+=====================================(mi 15)
                                                                                                  
                                                                                                  
Layout Inst : X183/X47/X17/M0 @(251.665,201.895)     | Schematic Inst : ** missing inst **
Layout Model: MP(g45p1svt)                           | Schematic Model: 
=====================================================+=====================================(mi 16)
                                                                                                  
                                                                                                  
Layout Inst : X184/X47/X17/M0 @(251.915,247.510)     | Schematic Inst : ** missing inst **
Layout Model: MP(g45p1svt)                           | Schematic Model: 
=====================================================+=====================================(mi 17)
                                                                                                  
                                                                                                  
Layout Inst : X188/X47/X24/M0 @(330.285,247.510)     | Schematic Inst : ** missing inst **
Layout Model: MP(g45p1svt)                           | Schematic Model: 
=====================================================+=====================================(mi 18)
                                                                                                  
                                                                                                  
Layout Inst : X190/X49/X24/M0 @(417.050,156.010)     | Schematic Inst : ** missing inst **
Layout Model: MP(g45p1svt)                           | Schematic Model: 
=====================================================+=====================================(mi 19)
                                                                                                  
                                                                                                  
Layout Insts: X176/X49/M2 @(105.465,246.710)         | Schematic Insts: ** missing inst **
            : X176/X49/M1 @(104.430,246.710)         |                : ** missing inst **
            : X176/X49/X22/M0 @(103.020,246.710)     |                : ** missing inst **
Layout Model: MN:SerMos3#1(g45n1svt)                 | Schematic Model: 
=====================================================+=====================================(mi 20)


##############################################################################################################
#
#                                                END OF REPORT                                                
#
##############################################################################################################

