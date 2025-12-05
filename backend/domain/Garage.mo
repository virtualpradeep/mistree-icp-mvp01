import Types "types";
import Storage "storage";

module {
  public func createGarage(input : Types.CreateGarageDto) : Types.Result<Types.Garage> {
    // Optional: ensure owner user exists
    switch (Storage.getUser(input.ownerUserId)) {
      case null { return #err(#ValidationError("Owner user not found")); };
      case (?_) {};
    };

    let id = Storage.nextGarageIdAndInc();
    let g : Types.Garage = {
      id = id;
      ownerUserId = input.ownerUserId;
      name = input.name;
      address = input.address;
      city = input.city;
      maxConcurrentJobs = input.maxConcurrentJobs;
    };

    Storage.putGarage(g);
    #ok(g)
  };

  public func getGarage(id : Types.GarageId) : Types.Result<Types.Garage> {
    switch (Storage.getGarage(id)) {
      case (?g) { #ok(g) };
      case null { #err(#NotFound) };
    }
  };

  public func listGarages() : [Types.Garage] {
    Iter.toArray(Storage.valsGarages())
  };
}
