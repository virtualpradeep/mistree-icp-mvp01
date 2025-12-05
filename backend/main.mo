import Types "types";
import Storage "storage";

import UserDomain "domain/User";
import GarageDomain "domain/Garage";
import DemandDomain "domain/Demand";
import ExecutionDomain "domain/Execution";

actor {
  // Users

  public func create_user(
    input : Types.CreateUserDto
  ) : async Types.Result<Types.User> {
    UserDomain.createUser(input)
  };

  public query func get_user(
    id : Types.UserId
  ) : async Types.Result<Types.User> {
    UserDomain.getUser(id)
  };

  public query func list_users() : async [Types.User] {
    UserDomain.listUsers()
  };

  // Garages

  public func create_garage(
    input : Types.CreateGarageDto
  ) : async Types.Result<Types.Garage> {
    GarageDomain.createGarage(input)
  };

  public query func get_garage(
    id : Types.GarageId
  ) : async Types.Result<Types.Garage> {
    GarageDomain.getGarage(id)
  };

  public query func list_garages() : async [Types.Garage] {
    GarageDomain.listGarages()
  };

  // Service requests

  public func create_service_request(
    input : Types.CreateServiceRequestDto
  ) : async Types.Result<Types.ServiceRequest> {
    DemandDomain.createServiceRequest(input)
  };

  public query func get_service_request(
    id : Types.ServiceRequestId
  ) : async Types.Result<Types.ServiceRequest> {
    DemandDomain.getServiceRequest(id)
  };

  public query func list_service_requests() : async [Types.ServiceRequest] {
    DemandDomain.listServiceRequests()
  };

  // Repair orders

  public func create_repair_order_from_quote(
    requestId : Types.ServiceRequestId,
    quoteId : Types.QuoteId,
    garageId : Types.GarageId
  ) : async Types.Result<Types.RepairOrder> {
    ExecutionDomain.createRepairOrderFromQuote(requestId, quoteId, garageId)
  };

  public query func get_repair_order(
    id : Types.RepairOrderId
  ) : async Types.Result<Types.RepairOrder> {
    ExecutionDomain.getRepairOrder(id)
  };

  public func update_repair_status(
    id : Types.RepairOrderId,
    status : Types.RepairStatus
  ) : async Types.Result<Types.RepairOrder> {
    ExecutionDomain.updateRepairStatus(id, status)
  };

  public query func list_repair_orders() : async [Types.RepairOrder] {
    ExecutionDomain.listRepairOrders()
  };

  // Upgrade hooks – snapshot heap maps into stable arrays

  system func preupgrade() {
    Storage.snapshotUsers();
    Storage.snapshotGarages();
    Storage.snapshotRequests();
    Storage.snapshotRepairOrders();
  };

  system func postupgrade() {
    // Nothing for now; maps are rebuilt from stable in storage.mo init.
  };
}
