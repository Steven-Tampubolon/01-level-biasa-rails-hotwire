require "test_helper"
class InvoiceTest < ActiveSupport::TestCase
  test "new invoice starts as draft" do
    invoice = Invoice.create!(number: "INV-100", customer: "Acme", amount_cents: 1200)
    assert_equal "draft", invoice.status
  end
end
