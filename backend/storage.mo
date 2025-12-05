import TrieMap "mo:base/TrieMap";
import Nat "mo:base/Nat";

import Types "types";

module {
  // Stable ID counters
  stable var nextUserId : Types.UserId = 0;
  stable var nextGarageId : Types.GarageId = 0;
  stable var nextVehicleId : Types.VehicleId = 0;
  stable var nextServiceRequestId : Types.ServiceRequestId = 0;
  stable var nextQuoteId : Types.QuoteId = 0;
  stable var nextRepairOrderId : Types.RepairOrderId = 0;

  // Stable data snapshots
  stable var usersEntries : [(Types.UserId, Types.User)] = [];
  stable var garagesEntries : [(Types.GarageId, Types.Garage)] = [];
  stable var vehiclesEntries : [(Types.VehicleId, Types.Vehicle)] = [];
  stable var requestsEntries : [(Types.ServiceRequestId, Types.ServiceRequest)] = [];
  stable var quotesEntries : [(Types.QuoteId, Types.Quote)] = [];
  stable var repairOrdersEntries : [(Types.RepairOrderId, Types.RepairOrder)] = [];

  // Heap maps reconstructed from stable snapshots
  var users = TrieMap.fromIter<Types.UserId, Types.User>(
    usersEntries.vals(),
    Nat.equal,
    Nat.hash,
  );

  var garages = TrieMap.fromIter<Types.GarageId, Types.Garage>(
    garagesEntries.vals(),
    Nat.equal,
    Nat.hash,
  );

  var vehicles = TrieMap.fromIter<Types.VehicleId, Types.Vehicle>(
    vehiclesEntries.vals(),
    Nat.equal,
    Nat.hash,
  );

  var requests = TrieMap.fromIter<Types.ServiceRequestId, Types.ServiceRequest>(
    requestsEntries.vals(),
    Nat.equal,
    Nat.hash,
  );

  var quotes = TrieMap.fromIter<Types.QuoteId, Types.Quote>(
    quotesEntries.vals(),
    Nat.equal,
    Nat.hash,
  );

  var repairOrders = TrieMap.fromIter<Types.RepairOrderId, Types.RepairOrder>(
    repairOrdersEntries.vals(),
    Nat.equal,
    Nat.hash,
  );

  // Accessors for domain modules

  public func nextUserIdAndInc() : Types.UserId {
    let id = nextUserId;
    nextUserId += 1;
    id
  };

  public func putUser(user : Types.User) {
    users.put(user.id, user);
  };

  public func getUser(id : Types.UserId) : ?Types.User {
    users.get(id)
  };

  public func valsUsers() : Iter.Iter<Types.User> {
    users.vals()
  };

  public func nextGarageIdAndInc() : Types.GarageId {
    let id = nextGarageId;
    nextGarageId += 1;
    id
  };

  public func putGarage(garage : Types.Garage) {
    garages.put(garage.id, garage);
  };

  public func getGarage(id : Types.GarageId) : ?Types.Garage {
    garages.get(id)
  };

  public func valsGarages() : Iter.Iter<Types.Garage> {
    garages.vals()
  };

  public func nextServiceRequestIdAndInc() : Types.ServiceRequestId {
    let id = nextServiceRequestId;
    nextServiceRequestId += 1;
    id
  };

  public func putServiceRequest(req : Types.ServiceRequest) {
    requests.put(req.id, req);
  };

  public func getServiceRequest(id : Types.ServiceRequestId) : ?Types.ServiceRequest {
    requests.get(id)
  };

  public func valsServiceRequests() : Iter.Iter<Types.ServiceRequest> {
    requests.vals()
  };

  public func nextRepairOrderIdAndInc() : Types.RepairOrderId {
    let id = nextRepairOrderId;
    nextRepairOrderId += 1;
    id
  };

  public func putRepairOrder(ro : Types.RepairOrder) {
    repairOrders.put(ro.id, ro);
  };

  public func getRepairOrder(id : Types.RepairOrderId) : ?Types.RepairOrder {
    repairOrders.get(id)
  };

  public func valsRepairOrders() : Iter.Iter<Types.RepairOrder> {
    repairOrders.vals()
  };

  // Exported hooks for pre/post-upgrade

  public func snapshotUsers() {
    usersEntries := Iter.toArray(users.entries());
  };

  public func snapshotGarages() {
    garagesEntries := Iter.toArray(garages.entries());
  };

  public func snapshotRequests() {
    requestsEntries := Iter.toArray(requests.entries());
  };

  public func snapshotRepairOrders() {
    repairOrdersEntries := Iter.toArray(repairOrders.entries());
  };
}
