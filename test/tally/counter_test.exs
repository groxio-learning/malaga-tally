defmodule Tally.CounterTest do
  use ExUnit.Case, async: true

  alias Tally.Counter

  describe "new/1" do
    test "defaults to 0" do
      assert Counter.new() == 0
    end

    test "parses a valid integer string" do
      assert Counter.new("5") == 5
    end

    test "parses a negative integer string" do
      assert Counter.new("-3") == -3
    end

    test "returns 0 for non-binary input" do
      assert Counter.new(nil) == 0
      assert Counter.new(42) == 0
    end
  end

  describe "inc/2" do
    test "increments by 1 by default" do
      assert Counter.inc(0) == 1
      assert Counter.inc(4) == 5
    end

    test "increments by a given value" do
      assert Counter.inc(0, 5) == 5
    end

    test "decrements with a negative value" do
      assert Counter.inc(3, -1) == 2
    end
  end

  describe "show/1" do
    test "formats the count into the message" do
      assert Counter.show(0) == "The ants-ARRR is 0"
      assert Counter.show(42) == "The ants-ARRR is 42"
      assert Counter.show(-1) == "The ants-ARRR is -1"
    end
  end
end
