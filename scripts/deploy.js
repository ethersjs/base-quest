const hre = require("hardhat");

async function main() {
  const [deployer] = await hre.ethers.getSigners();
  console.log("Deployer:", deployer.address);

  const BaseGenesisNFT = await hre.ethers.getContractFactory("BaseGenesisNFT");
  const nft = await BaseGenesisNFT.deploy(deployer.address);
  await nft.waitForDeployment();

  console.log("BaseGenesisNFT deployed to:", await nft.getAddress());
}

main().catch((err) => {
  console.error(err);
  process.exitCode = 1;
});
