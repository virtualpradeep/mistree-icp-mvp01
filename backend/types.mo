import Time "mo:base/Time";

module {
  // IDs
  public type UserId = Nat;
  public type CustomerId = Nat;
  public type MechanicId = Nat;
  public type GarageId = Nat;
  public type VehicleId = Nat;
  public type ServiceRequestId = Nat;
  public type QuoteId = Nat;
  public type RepairOrderId = Nat;

  // Common enums
  public type UserRole = {
    #Customer;
    #Mechanic;
    #GarageOwner;
    #GarageManager;
    #PlatformAdmin;
    #QualityAssurance;
  };

  public type RequestStatus = {
    #New;
    #Matched;
    #Quoted;
    #Accepted;
    #Cancelled;
    #Expired;
  };

  public type RepairStatus = {
    #Scheduled;
    #InProgress;
    #WaitingApproval;
    #Completed;
    #Delivered;
    #Disputed;
  };

  public type CrudError = {
    #NotFound;
    #AlreadyExists;
    #Forbidden;
    #ValidationError : Text;
    #Internal : Text;
  };

  public type Result<T> = { #ok : T; #err : CrudError };

  // Core records (simplified for MVP)

  public type User = {
    id : UserId;
    name : Text;
    mobile : Text;
    email : Text;
    roles : [UserRole];
    kycStatus : Bool;
    city : Text;
    status : Bool;
  };

  public type Customer = {
    id : CustomerId;
    userId : UserId;
    primaryAddress : Text;
  };

  public type Garage = {
    id : GarageId;
    ownerUserId : UserId;
    name : Text;
    address : Text;
    city : Text;
    maxConcurrentJobs : Nat;
  };

  public type Vehicle = {
    id : VehicleId;
    customerId : CustomerId;
    registrationNumber : Text;
    make : Text;
    model : Text;
    yearOfManufacture : Nat;
  };

  public type ServiceRequest = {
    id : ServiceRequestId;
    customerId : CustomerId;
    vehicleId : VehicleId;
    problemDescription : Text;
    status : RequestStatus;
    createdAt : Time.Time;
  };

  public type Quote = {
    id : QuoteId;
    requestId : ServiceRequestId;
    garageId : GarageId;
    totalEstimatedAmount : Nat;
    validUntil : Time.Time;
  };

  public type RepairOrder = {
    id : RepairOrderId;
    requestId : ServiceRequestId;
    quoteId : QuoteId;
    garageId : GarageId;
    status : RepairStatus;
    createdAt : Time.Time;
  };

  // DTOs exposed to frontend (can be same as records for now)
  public type CreateUserDto = {
    name : Text;
    mobile : Text;
    email : Text;
    roles : [UserRole];
    city : Text;
  };

  public type CreateGarageDto = {
    ownerUserId : UserId;
    name : Text;
    address : Text;
    city : Text;
    maxConcurrentJobs : Nat;
  };

  public type CreateServiceRequestDto = {
    customerId : CustomerId;
    vehicleId : VehicleId;
    problemDescription : Text;
  };
}
