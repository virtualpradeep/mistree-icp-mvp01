import Time "mo:base/Time";

import Types "types";
import Storage "storage";

module {
  public func createServiceRequest(
    input : Types.CreateServiceRequestDto
  ) : Types.Result<Types.ServiceRequest> {
    // TODO: validate customer & vehicle exist
    let id = Storage.nextServiceRequestIdAndInc();
    let now = Time.now();

    let req : Types.ServiceRequest = {
      id = id;
      customerId = input.customerId;
      vehicleId = input.vehicleId;
      problemDescription = input.problemDescription;
      status = #New;
      createdAt = now;
    };

    Storage.putServiceRequest(req);
    #ok(req)
  };

  public func getServiceRequest(
    id : Types.ServiceRequestId
  ) : Types.Result<Types.ServiceRequest> {
    switch (Storage.getServiceRequest(id)) {
      case (?r) { #ok(r) };
      case null { #err(#NotFound) };
    }
  };

  public func listServiceRequests() : [Types.ServiceRequest] {
    Iter.toArray(Storage.valsServiceRequests())
  };
}
