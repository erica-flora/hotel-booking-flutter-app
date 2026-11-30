import 'package:material_ui/material_ui.dart';

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  double maxPrice = 300;
  bool wifi = false;
  bool breakfast = false;
  bool parking = false;

  String roomType = "Single";

  List<bool> isExpanded = [
    false,
    false,
    false,
    false,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Room List'),
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text("Maximum Price: RM${maxPrice.toInt()}"),

                Slider(
                  min: 100,
                  max: 500,
                  divisions: 8,
                  value: maxPrice,
                  onChanged: (value) {
                    setState(() {
                      maxPrice = value;
                    });
                  },
                ),

                CheckboxListTile(
                  title: const Text("Wi-Fi"),
                  value: wifi,
                  onChanged: (value) {
                    setState(() {
                      wifi = value!;
                    });
                  },
                ),

                CheckboxListTile(
                  title: const Text("Breakfast"),
                  value: breakfast,
                  onChanged: (value) {
                    setState(() {
                      breakfast = value!;
                    });
                  },
                ),

                CheckboxListTile(
                  title: const Text("Parking"),
                  value: parking,
                  onChanged: (value) {
                    setState(() {
                      parking = value!;
                    });
                  },
                ),

                RadioListTile<String>(
                  title: const Text("Single Room"),
                  value: "Single",
                  groupValue: roomType,
                  onChanged: (value) {
                    setState(() {
                      roomType = value!;
                    });
                  },
                ),

                RadioListTile<String>(
                  title: const Text("Double Room"),
                  value: "Double",
                  groupValue: roomType,
                  onChanged: (value) {
                    setState(() {
                      roomType = value!;
                    });
                  },
                ),

                RadioListTile<String>(
                  title: const Text("Suite Room"),
                  value: "Suite",
                  groupValue: roomType,
                  onChanged: (value) {
                    setState(() {
                      roomType = value!;
                    });
                  },
                ),

                RadioListTile<String>(
                  title: const Text("Family Room"),
                  value: "Family",
                  groupValue: roomType,
                  onChanged: (value) {
                    setState(() {
                      roomType = value!;
                    });
                  },
                ),

                ExpansionPanelList(
                  expansionCallback: (index, expanded) {
                    setState(() {
                      isExpanded[index] = !isExpanded[index];
                    });
                  },
                  children: [
                    ExpansionPanel(
                      headerBuilder: (context, isExpanded) {
                        return const ListTile(
                          title: Text("Single Room"),
                        );
                      },
                      body: const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Text("1 Bed, 1 Bath, Free WiFi, Air Conditioning, MAX 2 Guests"),
                      ),
                      isExpanded: isExpanded[0],
                    ),

                    ExpansionPanel(
                      headerBuilder: (context, isExpanded) {
                        return const ListTile(
                          title: Text("Double Room"),
                        );
                      },
                      body: const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Text("2 Single Beds/1 Queen Bed, 1 Bath, Free WiFi, Air Conditioning, TV, MAX 2 Guests"),
                      ),
                      isExpanded: isExpanded[1],
                    ),

                    ExpansionPanel(
                      headerBuilder: (context, isExpanded) {
                        return const ListTile(
                          title: Text("Suite Room"),
                        );
                      },
                      body: const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Text("LUXURY SUITE, 1 King Bed, 1 Bath, Free WiFi, Air Conditioning, TV, Kitchenette, MAX 2 Guests"),
                      ),
                      isExpanded: isExpanded[2],
                    ),

                    ExpansionPanel(
                      headerBuilder: (context, isExpanded) {
                        return const ListTile(
                          title: Text("Family Room"),
                        );
                      },
                      body: const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Text("1 Queen Beds, 1 Single Bed, 1 Bath, Free WiFi, Air Conditioning, TV, Kitchenette, MAX 4 Guests"),
                      ),
                      isExpanded: isExpanded[3],
                    ),
                  ],
                ),
              ],
            ),
          ),

          Card(
            child: ListTile(
              leading: Image.network('https://images.unsplash.com/photo-1631049307264-da0ec9d70304'),
              title: Text("Single Room"),
              subtitle: Text("Perfect for solo travellers\nRM120/night"),
            ),
          ),

          Card(
            child: ListTile(
              leading:Image.network('https://images.unsplash.com/photo-1590490360182-c33d57733427'),
              title: Text("Double Room"),
              subtitle: Text("Couple's preferred choice!\nRM220/night"),
            ),
          ),

          Card(
            child: ListTile(
              leading: Image.network('https://images.unsplash.com/photo-1578683010236-d716f9a3f461'),
              title: Text("Suite Room"),
              subtitle: Text("Max luxury experience!\nRM400/night"),
            ),
          ),
          Card(
            child: ListTile(
              leading: Image.network('https://images.unsplash.com/photo-1566665797739-1674de7a421a'),
              title: Text("Family Room"),
              subtitle: Text("Suit for big family!\nRM300/night"),
            ),
          ),
        ],
      ),
    );
  }
}