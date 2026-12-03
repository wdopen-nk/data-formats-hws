.dealerships[]
| {
    dealership: .name.cs,
    employees: ((.employees // []) | length),
    phoneContacts: ([.employees[]?.phoneNumbers[]?] | length)
  }
