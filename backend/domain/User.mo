import Time "mo:base/Time";

import Types "types";
import Storage "storage";

module {
  public func createUser(input : Types.CreateUserDto) : Types.Result<Types.User> {
    // Simple uniqueness check by mobile (optional)
    for (u in Storage.valsUsers()) {
      if (u.mobile == input.mobile) {
        return #err(#AlreadyExists);
      };
    };

    let id = Storage.nextUserIdAndInc();
    let user : Types.User = {
      id = id;
      name = input.name;
      mobile = input.mobile;
      email = input.email;
      roles = input.roles;
      kycStatus = false;
      city = input.city;
      status = true;
    };

    Storage.putUser(user);
    #ok(user)
  };

  public func getUser(id : Types.UserId) : Types.Result<Types.User> {
    switch (Storage.getUser(id)) {
      case (?u) { #ok(u) };
      case null { #err(#NotFound) };
    }
  };

  public func listUsers() : [Types.User] {
    Iter.toArray(Storage.valsUsers())
  };
}
