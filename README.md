# PasswordZK — Password Verification with Pedersen Hash (StarkNet / Cairo)
## 📌 Deskripsi Singkat

PasswordZK adalah smart contract sederhana di StarkNet (Cairo) yang mendemonstrasikan verifikasi password berbasis hash menggunakan Pedersen hash.

Kontrak ini tidak menyimpan password dan hanya melakukan pencocokan hash, sehingga password asli tidak pernah dipublikasikan ke blockchain.

## ⚠️ Catatan penting:
Implementasi ini belum merupakan Zero-Knowledge Proof (ZKP) penuh, melainkan fondasi kriptografis yang dapat dikembangkan menuju sistem ZK (misalnya zk-STARK / Cairo prover).

## 🎯 Tujuan Proyek

Memahami mekanisme hash-based password verification di StarkNet

Memisahkan pure logic dan entrypoint blockchain

Menyediakan kode yang mudah diuji (testable) dan mudah dikembangkan

Menjadi baseline untuk riset Zero-Knowledge Password Verification

## 🚀 Pengembangan Lanjutan (Roadmap)

Beberapa arah pengembangan ke depan:

 Tambah salt

 Ganti hash ke Poseidon

 Commit–reveal scheme

 Integrasi Cairo prover (zk-STARK)

 Password verification tanpa membuka password ke chain

 On-chain verifier + off-chain prover
