# Automat de Cafea Mealy și Moore (SystemVerilog / FPGA)

Proiect digital proiectat și verificat în SystemVerilog care implementează logica de control a unui automat de cafea (gestionarea monedelor introduse, eliberarea produsului și a restului) folosind două arhitecturi clasice de automate cu stări finite: Mealy și Moore.

## Ierarhia Modulelor

- automatcafea_mealy.sv — Implementarea automatului cu stări finite de tip Mealy, în care ieșirile depind atât de starea curentă, cât și de intrările curente.
- automatcafea_moore.sv — Implementarea automatului cu stări finite de tip Moore, în care ieșirile depind exclusiv de starea curentă.
- testbench.sv — Modul de simulare care testează simultan cele două automate pe aceleași secvențe de introducere a monedelor.

## Tehnologii Utilizate

- Limbaj HDL: SystemVerilog (Design RTL și Verificare)
- Mediu de dezvoltare și simulare: Xilinx Vivado (XSim)
