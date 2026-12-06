// SPDX-License-Identifier: MIT
// Sesi 3 – Live coding: kontrak pertama di Remix.
pragma solidity ^0.8.20;

contract Counter {
    uint256 public count;       // disimpan on-chain
    address public owner;
    event Incremented(address by, uint256 newCount);

    constructor() { owner = msg.sender; }

    modifier onlyOwner() {
        require(msg.sender == owner, "Bukan owner");
        _;
    }

    function increment() external {
        count += 1;
        emit Incremented(msg.sender, count);
    }

    function reset() external onlyOwner { count = 0; }
}
