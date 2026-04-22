// ==========================================================
// SIMPLIFIED ECDSA VERIFICATION CIRCUIT (EDUCATIONAL MODEL)
// ==========================================================
//
// Goal:
// Prove that a signature (r, s) is valid for a message hash z
// under a public key Q.
//
// NOTE:
// This is NOT real elliptic curve verification.
// We are replacing EC operations with simple field arithmetic
// to understand the structure of ECDSA.
//
// ==========================================================

fn main(
    pub_key: pub Field,  // Q -> public key (in real ECDSA: Q = dG)
    r: pub Field,        // r -> signature component
    s: pub Field,        // s -> signature component
    z: pub Field,        // z -> message hash
    expected: pub Field  // expected result (simulates R.x)
) {

    // ------------------------------------------------------
    // STEP 1: Compute inverse of s
    // ------------------------------------------------------
    //
    // Real ECDSA formula:
    //
    //      w = s^(-1) mod n
    //
    // Meaning:
    //
    //      w * s == 1 (mod n)
    //
    // In Noir Field arithmetic:
    //
    //      w = 1 / s
    //
    let w = 1 / s;


    // ------------------------------------------------------
    // STEP 2: Compute u1 and u2
    // ------------------------------------------------------
    //
    // Real ECDSA:
    //
    //      u1 = z * s^(-1) mod n
    //      u2 = r * s^(-1) mod n
    //
    // Substitute w:
    //
    //      u1 = z * w
    //      u2 = r * w
    //
    let u1 = z * w;
    let u2 = r * w;


    // ------------------------------------------------------
    // STEP 3: Reconstruct point R
    // ------------------------------------------------------
    //
    // Real elliptic curve equation:
    //
    //      R = u1 * G + u2 * Q
    //
    // where:
    //      G = generator point
    //      Q = public key = dG
    //
    // ------------------------------------------------------
    // SIMPLIFICATION:
    //
    // Replace:
    //      G -> 1
    //      EC addition -> normal addition
    //      EC scalar multiplication -> normal multiplication
    //
    // So:
    //
    //      R ~ u1 + (u2 * pub_key)
    //
    let computed = u1 + (u2 * pub_key);


    // ------------------------------------------------------
    // STEP 4: Verification condition
    // ------------------------------------------------------
    //
    // Real ECDSA condition:
    //
    //      r == R.x mod n
    //
    // Meaning:
    //
    //      The x-coordinate of R must match r
    //
    // ------------------------------------------------------
    // SIMPLIFICATION:
    //
    // We replace:
    //      R.x -> computed
    //
    // So the condition becomes:
    //
    //      computed == expected
    //
    // In a real system:
    //      expected would be r
    //
    assert(computed == expected);
}