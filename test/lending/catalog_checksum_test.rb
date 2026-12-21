require 'minitest/autorun'
require_relative '../../lending/catalog'

class CatalogChecksumTest < Minitest::Test
  def test_accepts_valid_isbn13_with_leftmost_weight_one
    assert Catalog.checksum?('9780306406157'.freeze)
    assert Catalog.checksum?('9780131103627'.freeze)
    assert Catalog.checksum?('0000000000000'.freeze)
  end

  def test_rejects_wrong_check_digits_including_reversed_weight_checksum
    refute Catalog.checksum?('9780306406159'.freeze)
    refute Catalog.checksum?('9780306406158'.freeze)
  end
end
