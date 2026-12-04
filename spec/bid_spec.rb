require_relative "../app/entities/bid"

RSpec.describe "Bid" do
  describe "#max_bids_price" do
    it "returns the highest bid price" do
      bids = [
        { current_price: 100 },
        { current_price: 150 },
        { current_price: 120 }
      ]

      lot = { start_price: 50 }

      result = max_bids_price(bids, lot)

      expect(result).to eq(150)
    end

    it "returns the starting price when there are no bids" do
      bids = []
      lot = { start_price: 50 }

      result = max_bids_price(bids, lot)

      expect(result).to eq(50)
    end
  end
end

describe "#find_bids_by_lot_id" do
  it "returns only bids for the selected lot" do
    bids = [
      { lot_id: 1, current_price: 100 },
      { lot_id: 2, current_price: 200 },
      { lot_id: 1, current_price: 150 }
    ]

    allow(self).to receive(:load_bids).and_return(bids)

    result = find_bids_by_lot_id(1)

    expect(result.length).to eq(2)
  end

  it "returns an empty array when there are no bids for the lot" do
    bids = [
      { lot_id: 2, current_price: 200 },
      { lot_id: 3, current_price: 300 }
    ]

    allow(self).to receive(:load_bids).and_return(bids)

    result = find_bids_by_lot_id(1)

    expect(result).to eq([])
  end
end