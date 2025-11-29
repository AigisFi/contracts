// SPDX-License-Identifier: MIT
pragma solidity ^0.8.9;

import "../../DepositVault.sol";
import "./aAMZNonMidasAccessControlRoles.sol";

/**
 * @title MXrpDepositVault
 * @notice Smart contract that handles mXRP minting
 * @author RedDuck Software
 */
contract MXrpDepositVault is DepositVault, MXrpMidasAccessControlRoles {
    /**
     * @dev leaving a storage gap for futures updates
     */
    uint256[50] private __gap;

    /**
     * @inheritdoc ManageableVault
     */
    function vaultRole() public pure override returns (bytes32) {
        return A_AMZNON_DEPOSIT_VAULT_ADMIN_ROLE;
    }
}
