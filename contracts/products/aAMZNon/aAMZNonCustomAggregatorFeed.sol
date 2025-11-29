// SPDX-License-Identifier: MIT
pragma solidity ^0.8.9;

import "../../feeds/CustomAggregatorV3CompatibleFeed.sol";
import "./aAMZNonMidasAccessControlRoles.sol";

/**
 * @title MXrpCustomAggregatorFeed
 * @notice AggregatorV3 compatible feed for mXRP,
 * where price is submitted manually by feed admins
 * @author RedDuck Software
 */
contract aAMZNonCustomAggregatorFeed is
    CustomAggregatorV3CompatibleFeed,
    MXrpMidasAccessControlRoles
{
    /**
     * @dev leaving a storage gap for futures updates
     */
    uint256[50] private __gap;

    /**
     * @inheritdoc CustomAggregatorV3CompatibleFeed
     */
    function feedAdminRole() public pure override returns (bytes32) {
        return A_AMZNON_CUSTOM_AGGREGATOR_FEED_ADMIN_ROLE;
    }
}
