// SPDX-License-Identifier: MIT
// Sesi 4 – Capstone. Saat deploy di Remix, isi constructor: ["Alice","Bob","Charlie"]
pragma solidity ^0.8.20;

contract Voting {
    string[] public candidates;
    mapping(uint256 => uint256) public votes;
    mapping(address => bool) public hasVoted;
    event Voted(address voter, uint256 candidate);

    constructor(string[] memory names) { candidates = names; }

    function vote(uint256 id) external {
        require(!hasVoted[msg.sender], "Sudah memilih");
        require(id < candidates.length, "Kandidat tidak ada");
        hasVoted[msg.sender] = true;
        votes[id] += 1;
        emit Voted(msg.sender, id);
    }

    function getVotes(uint256 id) external view returns (uint256) {
        return votes[id];
    }

    function candidateCount() external view returns (uint256) {
        return candidates.length;
    }
}
