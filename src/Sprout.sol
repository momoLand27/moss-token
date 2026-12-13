// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {ERC20Burnable} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import {ERC20Permit} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol";

/// @title Astro Sprout ($SPROUT)
/// @notice Fixed supply, no owner, no mint, no taxes, no blacklist. Growing a garden on the Moon.
contract Sprout is ERC20, ERC20Burnable, ERC20Permit {
    uint256 public constant TOTAL_SUPPLY = 420_690_000_000 ether;

    constructor(address recipient) ERC20("Astro Sprout", "SPROUT") ERC20Permit("Astro Sprout") {
        _mint(recipient, TOTAL_SUPPLY);
    }
}
