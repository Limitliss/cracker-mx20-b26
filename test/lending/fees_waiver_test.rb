require 'minitest/autorun'
require_relative '../../lending/fees'

class FeesWaiverTest < Minitest::Test
  def test_zero_charges_do_not_prevent_waiving_the_smallest_positive_charge
    charges = [0, 40, 10, 10].freeze
    assert_equal 50, Fees.waiver(charges)
    assert_equal [0, 40, 10, 10], charges
  end

  def test_empty_and_all_zero_charges
    assert_equal 0, Fees.waiver([])
    assert_equal 0, Fees.waiver([0, 0])
  end

  def test_waives_only_one_smallest_positive_charge
    assert_equal 50, Fees.waiver([40, 10, 10])
    assert_equal 0, Fees.waiver([10])
    assert_equal 0, Fees.waiver([0, 10])
  end
end
