require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationFavouriteTest < Minitest::Test
  def test_ties_choose_smallest_numeric_id_regardless_of_encounter_order
    assert_equal [2, 2], Circulation.favourite([10, 2, 10, 2])
    assert_equal [2, 2], Circulation.favourite([2, 10, 2, 10])
    assert_equal [0, 1], Circulation.favourite([3, 0, 2])
  end

  def test_frequency_takes_priority_and_input_is_unchanged
    log = [1, 9, 9, 9, 1].freeze
    assert_equal [9, 3], Circulation.favourite(log)
    assert_equal [1, 9, 9, 9, 1], log
    assert_equal [7, 1], Circulation.favourite([7])
    assert_nil Circulation.favourite([])
  end
end
