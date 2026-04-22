# zk_ecdsa_core

A simplified educational implementation of ECDSA (Elliptic Curve Digital Signature Algorithm) signature verification as a zero-knowledge proof circuit using Noir.

## Overview

This project demonstrates how ECDSA signature verification can be implemented in a zero-knowledge proof context. While it uses simplified arithmetic instead of actual elliptic curve operations, it faithfully reproduces the mathematical structure and logic of real ECDSA verification.

### What is ECDSA?

ECDSA (Elliptic Curve Digital Signature Algorithm) is a widely used cryptographic method for creating and verifying digital signatures. It's the foundation of:
- Bitcoin and Ethereum transactions
- TLS/SSL certificates
- Various blockchain systems

### What is a Zero-Knowledge Proof?

A zero-knowledge proof allows you to prove that a statement is true without revealing the inputs or intermediate steps. In this case, we prove that a signature is valid without exposing the computation details.

## The Circuit

The main circuit is defined in [src/main.nr](src/main.nr) and verifies that a signature components (r, s) are valid for a given:
- Message hash (z)
- Public key (pub_key)

### How It Works

The circuit implements the ECDSA verification equation in 4 steps:

1. **Compute Modular Inverse**: Calculate w = s^(-1) mod n
2. **Compute Coefficients**: Calculate u1 = z × w and u2 = r × w
3. **Reconstruct Point R**: Simulate R = u1 × G + u2 × Q (where G is the generator and Q is the public key)
4. **Verify**: Assert that the reconstructed point's x-coordinate matches the expected value

### Public Inputs

All inputs are public (visible to both prover and verifier):
- `pub_key`: The public key (Q)
- `r`: First component of the signature
- `s`: Second component of the signature
- `z`: The message hash
- `expected`: The expected verification result (simulates R.x)

### Example

Using the provided `Prover.toml`:
- pub_key = 3
- r = 6
- s = 2
- z = 10
- expected = computed value

## Important Notes

### Educational Purpose
This implementation uses simplified field arithmetic instead of actual elliptic curve point operations:
- Generator point G is treated as 1
- EC addition is replaced with normal addition
- EC scalar multiplication is replaced with normal multiplication

This makes the circuit easier to understand and verify mathematically, but a real-world implementation would use Noir's built-in elliptic curve operations for security and correctness.

### ECDSA Formula Reference

The circuit follows the standard ECDSA verification algorithm:

```
w = s^(-1) mod n
u1 = z × w mod n
u2 = r × w mod n
R = u1 × G + u2 × Q
Verify: R.x ≡ r (mod n)
```

## Building and Running

### Prerequisites
- Install Noir: [Noir Installation Guide](https://noir-lang.org/getting_started/installation/)

### Commands

**Check the circuit compiles:**
```bash
nargo check
```

**Generate a proof:**
```bash
nargo prove
```

**Verify a proof:**
```bash
nargo verify
```

**Compile the project:**
```bash
nargo compile
```

## Project Structure

```
zk_ecdsa_core/
├── src/
│   └── main.nr                 # Main ECDSA verification circuit
├── Nargo.toml                  # Project configuration
├── Prover.toml                 # Witness/input values for proof generation
├── target/                     # Compiled artifacts and generated proofs
└── README.md                   # This file
```

## Learning Resources

- **ECDSA Standard**: SEC1 or FIPS 186-4
- **Noir Documentation**: https://docs.noir-lang.org/
- **Zero-Knowledge Proofs**: https://blog.cryptographyengineering.com/2014/11/27/zero-knowledge-proofs-illustrated-primer/

## Next Steps

To extend this project:
1. Use real elliptic curve operations instead of field arithmetic
2. Add support for private inputs (preimages, intermediate values)
3. Implement batch verification for multiple signatures
4. Create a full key recovery mechanism (finding Q from R and signature)

## License

[License to be determined]

## Author

Educational implementation for learning zero-knowledge cryptography