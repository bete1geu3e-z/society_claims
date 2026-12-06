module ApplicationHelper
  # 250 -> "HK$250"
  def money(amount)
    number_to_currency(amount, unit: "HK$", precision: 0)
  end
end
