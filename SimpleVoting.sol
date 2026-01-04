// SPDX-License-Identifier: GPL-3.0

pragma solidity 0.8.24;

contract SimpleVoting {

    // Admin (contract owner)
    address public admin;

    // Voting status
    bool public votingOpen;

    constructor() {
        admin = msg.sender;
        votingOpen = true;
    }

    // Vote counts for two candidates
    uint public candidate1Votes;
    uint public candidate2Votes;

    // Track who has voted
    mapping(address => bool) public hasVoted;

    // Admin can turn voting ON or OFF
    function toggleVoting(bool _status) public  {
        require(msg.sender == admin, "Only admin can perform this action");
        votingOpen = _status;
    }

    // Vote for Candidate 1 or 2
    function vote(uint _candidateId) public {
        require(votingOpen, "Voting is currently closed");
        require(!hasVoted[msg.sender], "You have already voted");
        require(_candidateId == 1 || _candidateId == 2, "Invalid candidate");

        hasVoted[msg.sender] = true;

        if (_candidateId == 1) {
            candidate1Votes++;
        } else {
            candidate2Votes++;
        }
    }

    // Get total votes of both candidates
    function getVotes() public view returns (uint, uint) {
        return (candidate1Votes, candidate2Votes);
    }
}