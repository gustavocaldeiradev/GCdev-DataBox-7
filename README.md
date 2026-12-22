# GCdev DataBox 7 — V1

Enclosure for seven 3.5-inch HDDs or 2.5-inch HDDs/SSDs, designed for modular 3D printing.

Caixa modular para sete discos HDD de 3,5" ou HDD/SSD de 2,5", concebida para impressão 3D.

![Concept render / Imagem de conceito](docs/concept.jpg)

*Concept illustration only. The V1 CAD uses flat panels and bar grilles. / Imagem de conceito. O CAD V1 utiliza painéis planos e grelhas de barras.*

## Download / Descarregar

[GCdev DataBox 7 V1 — ZIP (15 STL + OpenSCAD + instructions)](downloads/GCdev_DataBox7_V1.zip)

## Specifications / Características

| Feature / Característica | V1 |
| --- | --- |
| Drive bays / Baias | 7 × 3.5" or 2.5" |
| Dimensions / Dimensões (W × H × D) | 200 × 253 × 264 mm |
| Fans / Ventoinhas | 2 × 140 × 140 × 25 mm |
| Airflow / Ventilação | Front intake, rear exhaust / Entrada frontal, extração traseira |
| Controller / Controladora | Separate compartment for PCIe riser and SATA card / Compartimento separado |
| PSU / Fonte | External / Externa |
| Largest printed piece / Peça maior | 200 × 200 mm |
| Recommended material / Material recomendado | PETG, 1.75 mm |

## Printing and assembly / Impressão e montagem

- Print two rail test samples and one tray before printing the full enclosure.
- Print the base/top and fan grille twice each, and seven trays in total.
- Start with PETG, 0.2 mm layers, four perimeters and 30% infill. Adjust after testing.
- Use the detailed [Portuguese assembly guide](LEIA-ME.txt) to check alignment, hardware, controller clearance and cooling.
- The [OpenSCAD source](DataBox.scad) is editable. Individual printable files are in [STL](STL/).

- Imprimir duas amostras das calhas e uma gaveta antes de imprimir a caixa completa.
- Imprimir duas bases/tetos, duas grelhas e sete gavetas no total.
- Começar com PETG, camadas de 0,2 mm, quatro perímetros e 30% de enchimento. Ajustar após os testes.
- Consultar o [guia de montagem em português](LEIA-ME.txt) para alinhar as peças e verificar ferragens, espaço da eletrónica e ventilação.
- O [modelo OpenSCAD](DataBox.scad) é editável. As peças individuais encontram-se na pasta [STL](STL/).

## Status / Estado

V1 is a bench prototype. All 15 STL meshes passed the digital checks in [verificacao.txt](verificacao.txt). Physical fit, panel reinforcement, load capacity, electrical compatibility and thermal performance have yet to be verified. Fasteners and external power supply are not included. No hot-swap backplane is provided.

A V1 é um protótipo de bancada. Os 15 STL passaram nas verificações digitais descritas em [verificacao.txt](verificacao.txt). A montagem física, os reforços, a resistência à carga, a compatibilidade elétrica e o comportamento térmico ainda precisam de ser validados. As ferragens e a fonte externa não estão incluídas. Não existe backplane para troca de discos a quente.

## Credits / Créditos

GCdev — Gustavo Caldeira.
