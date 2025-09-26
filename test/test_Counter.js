const { expect } = require("chai");

describe("Counter", function () {
  it("increments, decrements and resets", async function () {
    const Counter = await ethers.getContractFactory("Counter");
    const c = await Counter.deploy();
    await c.deployed();

    expect(await c.get()).to.equal(0);

    await c.inc();
    expect(await c.get()).to.equal(1);

    await c.dec();
    expect(await c.get()).to.equal(0);

    await c.inc();
    await c.reset();
    expect(await c.get()).to.equal(0);
  });
});
