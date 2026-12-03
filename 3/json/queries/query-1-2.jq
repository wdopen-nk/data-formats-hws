[ .dealerships[] | { decade: (.foundedDate[0:3] + "0s"), name: .name.cs } ]
| group_by(.decade)
| map({ decade: .[0].decade, dealerships: map(.name) })
