"""Reproduce the ADC, block-code and QPSK example on page 74 of the study guide."""
from math import floor, isclose


def encode(block):
    # Generator rows for the (6,3) linear block code, in the guide's bit order.
    word = 0
    for bit, row in zip(block, (0b110100, 0b011010, 0b101001), strict=True):
        if bit == "1":
            word ^= row
    return f"{word:06b}"


def main():
    voltage, reference, resolution = 1, 5, 8
    index = floor(voltage / (reference / 2**resolution))
    sample = f"{index:08b}"
    assert sample == "00110011"
    padded = sample + "0"
    blocks = [padded[i:i+3] for i in range(0, 9, 3)]
    words = [encode(block) for block in blocks]
    assert words == ["101001", "110100", "101110"]
    sequence = "".join(words)
    phases = {"11": 45, "01": 135, "00": -135, "10": -45}
    degrees = [phases[sequence[i:i+2]] for i in range(0, len(sequence), 2)]
    assert degrees == [-45, -45, 135, 45, 135, -135, -45, 45, -45]
    sample_rate = 1000
    symbol_rate = sample_rate * len(degrees)
    bandwidth = 1.3 * symbol_rate
    assert symbol_rate == 9000 and isclose(bandwidth, 11700)
    print("ADC bits:", sample)
    print("Coded blocks:", *words)
    print("QPSK phases (degrees):", *degrees)
    print(f"{symbol_rate} symbols/s, {bandwidth:g} Hz passband bandwidth")


if __name__ == "__main__":
    main()
