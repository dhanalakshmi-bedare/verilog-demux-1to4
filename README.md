# Verilog 1-to-4 Demultiplexer

Routes `din` to one of four outputs based on `sel`. Other outputs stay 0.

```powershell
iverilog -o sim demux1to4.v tb_demux1to4.v
vvp sim
```
