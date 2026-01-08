// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract FLModelStorage {
    struct ModelUpdate {
        address sender;
        string cid;  // IPFS CID
        string modelHash;  // SHA-256 Hash of model weights
        uint256 timestamp;
    }

    ModelUpdate[] private modelUpdates;

    event ModelSubmitted(address indexed sender, string cid, string modelHash, uint256 timestamp);

    function submitModelUpdate(string memory _cid, string memory _modelHash) public {
        modelUpdates.push(ModelUpdate(msg.sender, _cid, _modelHash, block.timestamp));
        emit ModelSubmitted(msg.sender, _cid, _modelHash, block.timestamp);
    }

    function getModelCount() public view returns (uint256) {
        return modelUpdates.length;
    }

    function getModelUpdate(uint256 index) public view returns (address, string memory, string memory, uint256) {
        require(index < modelUpdates.length, "Invalid index");
        ModelUpdate memory update = modelUpdates[index];
        return (update.sender, update.cid, update.modelHash, update.timestamp);
    }
}
