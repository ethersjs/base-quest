// SPDX-License-Identifier: OS
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract BaseGenesisNFT is ERC721, Ownable {
    uint256 public nextTokenId;

    constructor(address initialOwner)
        ERC721("Base Genesis NFT", "BGEN")
        Ownable(initialOwner)
    {}

    function mint(address to) external onlyOwner returns (uint256 tokenId) {
        tokenId = ++nextTokenId;
        _safeMint(to, tokenId);
    }
}
