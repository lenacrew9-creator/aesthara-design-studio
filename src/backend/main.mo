import Map "mo:core/Map";
import Time "mo:core/Time";
import Principal "mo:core/Principal";
import List "mo:core/List";

actor {
  public type ContactFormSubmission = {
    firstName : Text;
    lastName : Text;
    email : Text;
    subject : Text;
    message : Text;
    timestamp : Time.Time;
  };

  let submissions = Map.empty<Principal, List.List<ContactFormSubmission>>();

  public shared ({ caller }) func submitContactForm(
    firstName : Text,
    lastName : Text,
    email : Text,
    subject : Text,
    message : Text,
  ) : async () {
    let submission = {
      firstName;
      lastName;
      email;
      subject;
      message;
      timestamp = Time.now();
    };

    let existingSubmissions = switch (submissions.get(caller)) {
      case (null) {
        let newList = List.empty<ContactFormSubmission>();
        submissions.add(caller, newList);
        newList;
      };
      case (?list) { list };
    };

    existingSubmissions.add(submission);
  };

  public query ({ caller }) func getAllSubmissions() : async [(Principal, [ContactFormSubmission])] {
    let iter = submissions.entries().map(
      func((principal, list)) { (principal, list.toArray()) }
    );
    iter.toArray();
  };
};
