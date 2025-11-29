// SPDX-License-Identifier: MIT
pragma solidity ^0.8.9;

import "../../RedemptionVaultWithSwapper.sol";
import "./aAMZNonMidasAccessControlRoles.sol";

/**
 * @title MXrpRedemptionVaultWithSwapper
 * @notice Smart contract that handles mXRP redemptions
 * @author RedDuck Software
 */
contract MXrpRedemptionVaultWithSwapper is
    RedemptionVaultWithSwapper,
    MXrpMidasAccessControlRoles
{
    /**
     * @dev leaving a storage gap for futures updates
     */
    uint256[50] private __gap;

    /**
     * @inheritdoc ManageableVault
     */
    function vaultRole() public pure override returns (bytes32) {
        return A_AMZNON_REDEMPTION_VAULT_ADMIN_ROLE;
    }
}
