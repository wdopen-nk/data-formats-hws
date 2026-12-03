[ .customers[]
  | .label.en as $customer
  | .regularCustomerOf[]?
  | { dealership: ., customer: $customer } ]
| group_by(.dealership)
| map({ dealership: .[0].dealership, customers: map(.customer) })
