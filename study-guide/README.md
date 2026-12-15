# Communication Systems Study Guide

[Full guide](Communication-Systems-Study-Guide.pdf) · [Quick reference](Communication-Systems-Quick-Reference.pdf) · [Editable source](main.typ)

The full course guide pairs Vietnamese derivations with English terms and a 30-question practice test. The quick reference reproduces pages 2–11 for printing. Its page numbers refer to the full guide.

| Full guide pages | Start here for |
| --- | --- |
| 2–11 | Keyword index, formula tables, calculator procedures |
| 12–23 | Sampling, quantization, pulse-code modulation, multiplexing |
| 24–39 | Baseband waveforms, probability of error, pulse shaping |
| 40–48 | Carrier modulation, symbol rates, occupied bandwidth |
| 49–56 | Entropy, source statistics, variable-length codes |
| 57–64 | Linear block codes, syndrome decoding, cyclic redundancy checks |
| 65–74 | Convolutional codes, trellises, Viterbi decoding, coded QPSK |
| 75–79 | English practice test followed by the answer key and explanations |
| 80–86 | Glossary, figure and table indexes, references, and image credits |

## Example from page 74

An 8-bit converter samples a 1 V input at 1 kHz with a 0–5 V range. Each sample passes through a (6, 3) block encoder and a QPSK modulator.

1. Divide the range into 256 bins. The sample falls in bin 51, giving `00110011`.
2. Append one zero to form three input blocks. The encoder maps `001 100 110` to `101001 110100 101110`.
3. Group the result into pairs. Each input sample produces nine QPSK symbols. At 1,000 samples per second, the symbol rate is 9 kBd.
4. For the stated raised-cosine roll-off factor of 0.3, the passband width is 1.3 times the symbol rate, or 11.7 kHz.

Run `python study-guide/check_signal_chain.py` from the repository root with Python 3.10 or newer. It checks the codeword order, each QPSK phase, the symbol rate, and bandwidth. The calculation assumes per-sample padding and the phase map specified in this exercise. A continuous bitstream can have different framing overhead.

## Rebuild and attribution

Install Typst, Times New Roman, and Cambria Math, then run `typst compile study-guide/main.typ Communication-Systems-Study-Guide.pdf`. Keep the assets directory beside the source. Print pages 2–11 for the compact reference.

The photographs retain their individual licenses. Page 86 credits each creator and links to the corresponding Wikimedia Commons file and license.
