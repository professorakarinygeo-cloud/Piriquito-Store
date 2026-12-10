// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
contract CredPiri is ERC20, Ownable {
    constructor(address administrator) ERC20("CredPiri", "CPIRI") Ownable(administrator) {}
    function mint(address recipient, uint256 amount) external onlyOwner { _mint(recipient, amount); }
}
