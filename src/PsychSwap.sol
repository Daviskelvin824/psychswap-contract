// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract PsychSwapContract is ERC721URIStorage, Ownable {
    mapping(address => uint256) private userToTokenId;
    mapping(uint256 => string) private tokenToMBTI;

    uint256 private _tokenIds;

    event PersonalitySaved(address indexed user, string mbti, uint256 tokenId);

    constructor() ERC721("PersonalityBadge", "PSYCH") Ownable(msg.sender) {}

    /// Save or update personality + NFT
    function savePersonality(string calldata mbti, string calldata tokenURI) external {
        require(bytes(mbti).length > 0, "Invalid MBTI");
        require(bytes(tokenURI).length > 0, "Invalid URI");

        uint256 tokenId = userToTokenId[msg.sender];

        if (tokenId == 0) {
            // First time: mint new NFT
            _tokenIds++;
            tokenId = _tokenIds;
            _safeMint(msg.sender, tokenId);

            userToTokenId[msg.sender] = tokenId;
        }

        // Save / update MBTI
        tokenToMBTI[tokenId] = mbti;
        _setTokenURI(tokenId, tokenURI);

        emit PersonalitySaved(msg.sender, mbti, tokenId);
    }

    /// Get personality by wallet
    function getPersonality(address user) external view returns (string memory) {
        uint256 tokenId = userToTokenId[user];
        if (tokenId == 0) return "";
        return tokenToMBTI[tokenId];
    }

    /// Get NFT id by wallet
    function getTokenId(address user) external view returns (uint256) {
        return userToTokenId[user];
    }
}
