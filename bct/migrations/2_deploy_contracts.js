const FLModelStorage = artifacts.require("FLModelStorage");
const TestContract = artifacts.require("TestContract");

module.exports = function (deployer) {
  deployer.deploy(TestContract); // Deploy the test contract first
  deployer.deploy(FLModelStorage); // Then deploy FLModelStorage
};
