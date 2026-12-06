// SPDX-License-Identifier: MIT
// Sesi 4 – Latihan code review. SENGAJA BERISI BUG. Jangan dipakai di mainnet.
// Kunci jawaban ada di catatan pembicara slide "Latihan Code Review" dan di VaultFixed.sol.
pragma solidity ^0.8.20;

contract Vault {
    mapping(address => uint256) public balances;
    address public owner;

    constructor() { owner = msg.sender; }

    function deposit() external payable {
        balances[msg.sender] += msg.value;
    }

    function withdraw() external {
        uint256 amount = balances[msg.sender];
        (bool ok, ) = msg.sender.call{value: amount}("");
        require(ok);
        balances[msg.sender] = 0;
    }

    function emergencyWithdraw(address to) external {
        payable(to).transfer(address(this).balance);
    }
}
