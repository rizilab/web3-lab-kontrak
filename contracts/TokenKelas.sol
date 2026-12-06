// SPDX-License-Identifier: MIT
// Sesi 3 – Hands-on token ERC-20. Juga dipakai trainer sebagai token demo Workshop 1 (Bagian B).
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract TokenKelas is ERC20 {
    constructor() ERC20("Token Kelas", "TKL") {
        _mint(msg.sender, 1_000_000 * 10 ** decimals());
    }
}
