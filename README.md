# Lab Smart Contract: Blockchain & Web3 Fundamental

Kontrak untuk praktik pelatihan. Klik tombol untuk membuka file di Remix, lalu compile dan deploy ke Sepolia lewat MetaMask (Environment: Injected Provider - MetaMask).

| Sesi | Lab | File | Buka |
| --- | --- | --- | --- |
| 3 | Live coding: kontrak pertama | Counter.sol | [![Buka di Remix](https://img.shields.io/badge/Buka_di-Remix-2f6fea)](https://remix.ethereum.org/#url=https://github.com/rizilab/web3-lab-kontrak/blob/main/contracts/Counter.sol) |
| 3 | Hands-on: deploy token ERC-20 | TokenKelas.sol | [![Buka di Remix](https://img.shields.io/badge/Buka_di-Remix-2f6fea)](https://remix.ethereum.org/#url=https://github.com/rizilab/web3-lab-kontrak/blob/main/contracts/TokenKelas.sol) |
| 4 | Latihan code review (sengaja berisi bug) | Vault.sol | [![Buka di Remix](https://img.shields.io/badge/Buka_di-Remix-2f6fea)](https://remix.ethereum.org/#url=https://github.com/rizilab/web3-lab-kontrak/blob/main/contracts/Vault.sol) |
| 4 | Capstone: mini dApp voting | Voting.sol | [![Buka di Remix](https://img.shields.io/badge/Buka_di-Remix-2f6fea)](https://remix.ethereum.org/#url=https://github.com/rizilab/web3-lab-kontrak/blob/main/contracts/Voting.sol) |

Catatan:

- Import OpenZeppelin di TokenKelas.sol diunduh otomatis oleh Remix saat compile.
- Saat deploy Voting.sol, isi constructor dengan format JSON, misalnya `["Alice","Bob","Charlie"]`. Salin alamat kontraknya untuk halaman /voting/ di situs kelas ([web3-lab-kelas](https://github.com/rizilab/web3-lab-kelas)).
- Vault.sol sengaja berisi celah keamanan untuk latihan. Jangan di-deploy ke mainnet.
- Semua kontrak hanya untuk testnet Sepolia.
