import 'package:material_ui/material_ui.dart';
import 'room_list_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  final _formKey = GlobalKey<FormState>();

  final guestController = TextEditingController();
  final emailController = TextEditingController();

  DateTime? checkIn;
  DateTime? checkOut;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Emuciyo Hotel"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            children: [
              Text (
                "Welcome to Emuciyo Hotel",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text( "Comfortable Rest is a Necessity, Not a Luxury",
                ),

              const SizedBox(height: 20),

              Container( 
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                    image: NetworkImage('https://images.unsplash.com/photo-1566073771259-6a8506099945'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Card( 
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text( "Emuciyo Hotel",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text("Luxury Hotel in the Heart of the Emuciyo City"),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextFormField(
                key: const Key('guestName'),
                controller: guestController,

                decoration: const InputDecoration(
                  labelText: "Guest Name",
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Guest name is required";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: emailController,

                decoration: const InputDecoration(
                  labelText: "Email",
                ),

                validator: (value) {
                  if (value == null ||
                      !value.contains('@')) {
                    return "Enter a valid email";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              ListTile(
                title: Text(
                  checkIn == null
                      ? "Select Check In Date"
                      : "${checkIn!.day}/${checkIn!.month}/${checkIn!.year}",
                ),

                trailing: const Icon(Icons.calendar_today),

                onTap: () async {

                  DateTime? picked =
                      await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2025),
                    lastDate: DateTime(2030),
                  );

                  if (picked != null) {
                    setState(() {
                      checkIn = picked;
                    });
                  }
                },
              ),

              ListTile(
                title: Text(
                  checkOut == null
                      ? "Select Check Out Date"
                      : "${checkOut!.day}/${checkOut!.month}/${checkOut!.year}",
                ),

                trailing: const Icon(Icons.calendar_today),

                onTap: () async {

                  DateTime? picked =
                      await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2025),
                    lastDate: DateTime(2030),
                  );

                  if (picked != null) {
                    setState(() {
                      checkOut = picked;
                    });
                  }
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RoomListPage(),
                    ),
                  );
                },
                child: const Text("View Available Rooms"),
              ),

              const SizedBox(height: 15),

              ElevatedButton(
                child: const Text("Book Now"),

                onPressed: () {
                  if (_formKey.currentState!.validate()) {

                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content:
                            Text("Booking Successful"),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}