import Time "mo:base/Time";

import Types "types";
import Storage "storage";

module {
  public func createRepairOrderFromQuote(
    requestId : Types.ServiceRequestId,
    quoteId : Types.QuoteId,
    garageId : Types.GarageId
  ) : Types.Result<Types.RepairOrder> {
    // For now, trust inputs; later validate request+quote link.
    let id = Storage.nextRepairOrderIdAndInc();
    let now = Time.now();

    let ro : Types.RepairOrder = {
      id = id;
      requestId = requestId;
      quoteId = quoteId;
      garageId = garageId;
      status = #Scheduled;
      createdAt = now;
    };

    Storage.putRepairOrder(ro);
    #ok(ro)
  };

  public func getRepairOrder(
    id : Types.RepairOrderId
  ) : Types.Result<Types.RepairOrder> {
    switch (Storage.getRepairOrder(id)) {
      case (?ro) { #ok(ro) };
      case null { #err(#NotFound) };
    }
  };

  public func updateRepairStatus(
    id : Types.RepairOrderId,
    status : Types.RepairStatus
  ) : Types.Result<Types.RepairOrder> {
    switch (Storage.getRepairOrder(id)) {
      case (?ro) {
        let updated = { ro with status = status };
        Storage.putRepairOrder(updated);
        #ok(updated)
      };
      case null { #err(#NotFound) };
    }
  };

  public func listRepairOrders() : [Types.RepairOrder] {
    Iter.toArray(Storage.valsRepairOrders())
  };
}
