
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {Counter} from "../src/Counter.sol";

contract CounterTest is Test {
    Counter public counter;

    function setUp() public {
        counter = new Counter();
        counter.setNumber(0);
    }

    function test_SuccessfulCall() public {
        counter.increment();
        assertEq(counter.number(), 1);
    }

    function test_SetNumber() public {
        counter.setNumber(100);
        assertEq(counter.number(), 100);
    }

    function test_DecrementRevertsAtZero() public {
        vm.expectRevert(
            abi.encodeWithSignature(
                "Error(string)",
                "Counter: zero"
            )
        );

        counter.decrement();
    }

    function test_DecrementSuccessfully() public {
        counter.setNumber(10);
        counter.decrement();

        assertEq(counter.number(), 9);
    }
}
