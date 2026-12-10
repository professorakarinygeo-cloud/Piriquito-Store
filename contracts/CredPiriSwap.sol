// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import "@openzeppelin/contracts/utils/math/Math.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

// Fixed-rate, reserve-backed swap; rate uses smallest token units.
contract CredPiriSwap is Ownable, ReentrancyGuard {
    using SafeERC20 for IERC20;
    IERC20 public immutable credPiri;
    IERC20 public immutable payoutToken;
    uint256 public numerator;
    uint256 public denominator;
    uint256 public feeBps;
    event Swapped(address indexed account, uint256 input, uint256 output);
    constructor(address admin, IERC20 input, IERC20 output) Ownable(admin) {
        require(address(input).code.length > 0 && address(output).code.length > 0 && input != output, "Invalid tokens");
        credPiri = input;
        payoutToken = output;
    }
    function configure(uint256 n, uint256 d, uint256 fee) external onlyOwner {
        require(n > 0 && d > 0 && fee <= 1000, "Invalid rate");
        numerator = n; denominator = d; feeBps = fee;
    }
    function quote(uint256 amount) public view returns (uint256) {
        require(denominator > 0, "Not configured");
        return Math.mulDiv(Math.mulDiv(amount, numerator, denominator), 10000-feeBps, 10000);
    }
    function swap(uint256 amount, uint256 minOutput, uint256 deadline) external nonReentrant {
        require(block.timestamp <= deadline && amount > 0, "Invalid request");
        uint256 out = quote(amount);
        require(out > 0 && out >= minOutput && payoutToken.balanceOf(address(this)) >= out, "Insufficient output");
        uint256 beforeBalance = credPiri.balanceOf(address(this));
        credPiri.safeTransferFrom(msg.sender, address(this), amount);
        require(credPiri.balanceOf(address(this)) - beforeBalance == amount, "Unexpected input");
        payoutToken.safeTransfer(msg.sender, out);
        emit Swapped(msg.sender, amount, out);
    }
    function recoverInput(address to, uint256 amount) external onlyOwner nonReentrant {
        credPiri.safeTransfer(to, amount);
    }
}
