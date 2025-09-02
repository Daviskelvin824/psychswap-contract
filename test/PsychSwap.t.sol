// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "forge-std/Test.sol";
import "../src/PsychSwap.sol";

contract PsychSwapTest is Test {
    PsychSwapContract registry;
    address user1 = address(0x123);
    address user2 = address(0x456);

    function setUp() public {
        registry = new PsychSwapContract();
    }

    function testSavePersonalityMintsNFT() public {
        vm.startPrank(user1);

        registry.savePersonality("INTJ", "ipfs://tokenURI1.json");

        uint256 tokenId = registry.getTokenId(user1);
        string memory mbti = registry.getPersonality(user1);

        assertEq(tokenId, 1, "Should mint tokenId 1");
        assertEq(mbti, "INTJ");
        assertEq(registry.ownerOf(tokenId), user1);

        vm.stopPrank();
    }

    function testUpdatePersonalityKeepsSameTokenId() public {
        vm.startPrank(user1);

        registry.savePersonality("INTP", "ipfs://tokenURI1.json");
        uint256 tokenIdBefore = registry.getTokenId(user1);

        registry.savePersonality("ENTP", "ipfs://tokenURI2.json");
        uint256 tokenIdAfter = registry.getTokenId(user1);

        string memory mbti = registry.getPersonality(user1);

        assertEq(tokenIdBefore, tokenIdAfter, "TokenId must remain the same");
        assertEq(mbti, "ENTP", "Should update personality");
        assertEq(registry.tokenURI(tokenIdAfter), "ipfs://tokenURI2.json");

        vm.stopPrank();
    }

    function testMultipleUsers() public {
        vm.startPrank(user1);
        registry.savePersonality("INFJ", "ipfs://tokenURI1.json");
        vm.stopPrank();

        vm.startPrank(user2);
        registry.savePersonality("ENFP", "ipfs://tokenURI2.json");
        vm.stopPrank();

        assertEq(registry.getTokenId(user1), 1);
        assertEq(registry.getPersonality(user1), "INFJ");

        assertEq(registry.getTokenId(user2), 2);
        assertEq(registry.getPersonality(user2), "ENFP");
    }
}
