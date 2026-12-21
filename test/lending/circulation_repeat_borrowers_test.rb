require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationRepeatBorrowersTest < Minitest::Test
  def test_includes_exactly_two_loans_once_in_ascending_order
    log = [9, 3, 9, 5, 3, 9, 7, 7].freeze
    assert_equal [3, 7, 9], Circulation.repeat_borrowers(log)
    assert_equal [9, 3, 9, 5, 3, 9, 7, 7], log
  end

  def test_excludes_single_loans_and_handles_empty_log
    assert_equal [], Circulation.repeat_borrowers([3, 1, 2])
    assert_equal [], Circulation.repeat_borrowers([])
  end
end
