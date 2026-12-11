# SPI Communication Protocol Interfaced with APB

A Verilog implementation of an SPI controller with an APB slave interface. The design is divided into modules for APB access, baud-rate generation, serial data shifting, and slave selection, with a top-level module connecting them.

## Project Structure

```text
.
├── rtl/
│   ├── apb_interface.v
│   ├── baud_generator.v
│   ├── shift_register.v
│   ├── slave_select.v
│   └── top_module.v
└── tb/
    ├── apb_interface_tb.v
    ├── baud_generator_tb.v
    ├── shift_register_tb.v
    ├── slave_select_tb.v
    └── top_module_tb.v
