// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract AskarToken is ERC20, Ownable {
    uint256 public constant MAX_SUPPLY = 1_000_000 * 10**8; // максимум 1 000 000 токенов
    uint8 private constant DECIMALS = 8;

    constructor() ERC20("AskarToken", "ASKR") Ownable(msg.sender) {
        // при деплое токены не создаются
    }

    function decimals() public pure override returns (uint8) {
        return DECIMALS;
    }

    // только владелец может выпускать токены
    function mint(address to, uint256 amount) public onlyOwner {
        require(totalSupply() + amount <= MAX_SUPPLY, "Max supply reached");
        _mint(to, amount);
    }
}
