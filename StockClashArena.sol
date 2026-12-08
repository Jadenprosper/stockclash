// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

/// @title StockClashArena
/// @notice Onchain registry for StockClash calls. Points only: no funds, no trading.
contract StockClashArena {
    struct Clash {
        address player;
        string redCorner;
        string blueCorner;
        string winner;
        uint8 redScore;
        uint8 blueScore;
        uint256 timestamp;
    }

    Clash[] public clashes;
    mapping(address => uint256) public points;
    mapping(address => uint256) public clashesPlayed;

    event ClashRecorded(
        uint256 indexed clashId,
        address indexed player,
        string redCorner,
        string blueCorner,
        string winner,
        uint8 redScore,
        uint8 blueScore
    );

    function recordClash(
        string calldata redCorner,
        string calldata blueCorner,
        string calldata winner,
        uint8 redScore,
        uint8 blueScore
    ) external returns (uint256 clashId) {
        require(redScore + blueScore == 5, "five rounds");
        clashId = clashes.length;
        clashes.push(Clash(msg.sender, redCorner, blueCorner, winner, redScore, blueScore, block.timestamp));
        clashesPlayed[msg.sender] += 1;
        points[msg.sender] += 100;
        emit ClashRecorded(clashId, msg.sender, redCorner, blueCorner, winner, redScore, blueScore);
    }

    function totalClashes() external view returns (uint256) {
        return clashes.length;
    }
}
