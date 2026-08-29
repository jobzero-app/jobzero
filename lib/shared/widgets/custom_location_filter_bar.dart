import 'package:flutter/material.dart';

/// The primary brand color used throughout the application.
const Color _appThemeGreen = Color(0xFF009877);

/// A custom location filter bar widget typically displayed on the home screen.
/// It displays the currently selected location and opens a bottom sheet to update it.
class CustomLocationFilterBar extends StatefulWidget {
  const CustomLocationFilterBar({super.key});

  @override
  State<CustomLocationFilterBar> createState() => _CustomLocationFilterBarState();
}

class _CustomLocationFilterBarState extends State<CustomLocationFilterBar> {
  // Stores the currently selected location state.
  String _selectedLocation = 'All of Sri Lanka'; 

  /// Opens a modal bottom sheet providing a full-screen interface
  /// for the user to select a new district or city.
  void _openLocationSelection() async {
    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true, 
      backgroundColor: const Color(0xFF121212),
      builder: (context) => const LocationSelectionSheet(),
    );

    // Update the location state if the user made a selection.
    if (result != null) {
      setState(() {
        _selectedLocation = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: _openLocationSelection,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Row(
            children: [
              const Icon(Icons.location_on_outlined, color: Colors.white70, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _selectedLocation,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Icon(Icons.keyboard_arrow_down, color: Colors.white70, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

/// A stateful bottom sheet widget that provides a categorized, searchable
/// list of districts and cities for location selection.
class LocationSelectionSheet extends StatefulWidget {
  const LocationSelectionSheet({super.key});

  @override
  State<LocationSelectionSheet> createState() => _LocationSelectionSheetState();
}

class _LocationSelectionSheetState extends State<LocationSelectionSheet> {
  
  // Hierarchical data structure mapping districts to their respective cities.
  final Map<String, List<String>> _locationsData = {
    'Colombo': ['Nugegoda', 'Maharagama', 'Colombo 3', 'Piliyandala', 'Dehiwala', 'Kottawa', 'Homagama', 'Battaramulla', 'Moratuwa', 'Colombo 6', 'Malabe', 'Athurugiriya', 'Pannipitiya', 'Rajagiriya', 'Talawatugoda', 'Boralesgamuwa', 'Colombo 4', 'Kaduwela', 'Colombo 5', 'Wellampitiya', 'Ratmalana', 'Mount Lavinia', 'Kotte', 'Colombo 8', 'Kohuwala', 'Colombo 2', 'Colombo 10', 'Colombo 12', 'Angoda', 'Meegoda', 'Colombo 11', 'Godagama', 'Avissawella', 'Colombo 13', 'Colombo 7', 'Kolonnawa', 'Nawala', 'Colombo 9', 'Kesbewa', 'Colombo 15', 'Colombo 14', 'Hanwella', 'Padukka', 'Colombo 1', 'Kalubowila', 'Polgasowita', 'Kotikawatta', 'Nawagamuwa', 'Embulgama', 'Ranala', 'Olaboduwa'],
    'Gampaha': ['Gampaha', 'Negombo', 'Kelaniya', 'Kadawatha', 'Wattala', 'Minuwangoda', 'Ja-Ela', 'Nittambuwa', 'Kiribathgoda', 'Peliyagoda', 'Veyangoda', 'Biyagama', 'Divulapitiya', 'Dompe', 'Katunayake', 'Mahara', 'Mirigama', 'Ragama', 'Seeduwa', 'Yakkala', 'Ganemulla', 'Kandana', 'Delgoda', 'Udugampola', 'Bemmulla', 'Pasyala'],
    'Kalutara': ['Kalutara', 'Panadura', 'Horana', 'Bandaragama', 'Matugama', 'Beruwala', 'Aluthgama', 'Wadduwa', 'Agalawatta', 'Bulathsinhala', 'Dodangoda', 'Ingiriya', 'Millaniya', 'Palindanuwara', 'Walallavita', 'Payagala', 'Maggona', 'Dharga Town'],
    'Kandy': ['Kandy', 'Peradeniya', 'Katugastota', 'Gampola', 'Nawalapitiya', 'Kadugannawa', 'Akurana', 'Gelioya', 'Pilimathalawa', 'Kundasale', 'Wattegama', 'Digana', 'Galagedara', 'Galaha', 'Handessa', 'Hasalaka', 'Madawala', 'Menikhinna', 'Pussellawa', 'Talatuoya', 'Udunuwara', 'Yatinuwara', 'Pujapitiya', 'Pathadumbara'],
    'Matale': ['Matale', 'Dambulla', 'Galewela', 'Ukuwela', 'Sigiriya', 'Rattota', 'Naula', 'Yatawatta', 'Pallepola', 'Wilgamuwa', 'Laggala-Pallegama', 'Abanganga Korale', 'Inamaluwa', 'Kibissa'],
    'Nuwara Eliya': ['Nuwara Eliya', 'Hatton', 'Thalawakele', 'Nanu Oya', 'Welimada', 'Ginigathena', 'Hanguranketha', 'Kotagala', 'Maskeliya', 'Norton Bridge', 'Norwood', 'Pundaluoya', 'Ragala', 'Rozella', 'Walapane', 'Rikillagaskada', 'Agarapathana', 'Bogawantalawa', 'Dayagama'],
    'Galle': ['Galle', 'Ambalangoda', 'Elpitiya', 'Hikkaduwa', 'Baddegama', 'Karapitiya', 'Ahangama', 'Ahungalla', 'Batapola', 'Bentota', 'Boossa', 'Habaraduwa', 'Hiniduma', 'Imaduwa', 'Karandeniya', 'Koggala', 'Neluwa', 'Niyagama', 'Pitigala', 'Rathgama', 'Udugama', 'Unawatuna', 'Wanduramba', 'Yakkalamulla'],
    'Matara': ['Matara', 'Weligama', 'Akuressa', 'Kamburupitiya', 'Dikwella', 'Deniyaya', 'Hakmana', 'Kamburugamuwa', 'Kekanadurra', 'Makandura', 'Malimbada', 'Morawaka', 'Pitabeddara', 'Thawalama', 'Urubokka', 'Welipitiya', 'Devinuwara', 'Gandara', 'Mirissa', 'SK Town'],
    'Hambantota': ['Hambantota', 'Tangalle', 'Tissamaharama', 'Ambalantota', 'Beliatta', 'Angunakolapelessa', 'Katuwana', 'Lunugamvehera', 'Middeniya', 'Okewela', 'Sooriyawewa', 'Walasmulla', 'Weeraketiya', 'Ranna', 'Hungama', 'Kirinda'],
    'Kurunegala': ['Kurunegala', 'Kuliyapitiya', 'Narammala', 'Wariyapola', 'Pannala', 'Polgahawela', 'Alawwa', 'Bingiriya', 'Dodangaslanda', 'Galgamuwa', 'Giriulla', 'Hettipola', 'Hiripitiya', 'Ibbagamuwa', 'Kobeigane', 'Maho', 'Mawathagama', 'Nikaweratiya', 'Panduwasnuwara', 'Polpithigama', 'Ridigama', 'Udubaddawa', 'Wellawa'],
    'Puttalam': ['Puttalam', 'Chilaw', 'Wennappuwa', 'Nattandiya', 'Marawila', 'Anamaduwa', 'Dankotuwa', 'Kalpitiya', 'Madampe', 'Mahawewa', 'Mundel', 'Norochcholai', 'Pallama', 'Arachchikattuwa', 'Karuwalagaswewa', 'Nawagattegama', 'Vanathavilluwa', 'Waikkal', 'Lunuwila'],
    'Anuradhapura': ['Anuradhapura', 'Kekirawa', 'Tambuttegama', 'Medawachchiya', 'Eppawala', 'Awukana', 'Bogaswewa', 'Bulnewa', 'Galenbindunuwewa', 'Galnewa', 'Habarana', 'Horowpothana', 'Ipalogama', 'Kahatagasdigiliya', 'Kebithigollewa', 'Mahawilachchiya', 'Mihintale', 'Nochchiyagama', 'Padaviya', 'Palagala', 'Rajanganaya', 'Rambewa', 'Thalawa', 'Thirappane'],
    'Polonnaruwa': ['Polonnaruwa', 'Kaduruwela', 'Hingurakgoda', 'Medirigiriya', 'Aralaganwila', 'Bakamuna', 'Dimbulagala', 'Elahera', 'Giritale', 'Lankapura', 'Manampitiya', 'Minneriya', 'Palugasdamana', 'Siripura', 'Somawathiya', 'Welikanda'],
    'Kegalle': ['Kegalle', 'Mawanella', 'Warakapola', 'Ruwanwella', 'Rambukkana', 'Aranayaka', 'Bulathkohupitiya', 'Dehiowita', 'Deraniyagala', 'Galigamuwa', 'Hemmathagama', 'Karawanella', 'Kitulgala', 'Kotiyakumbura', 'Pinnawala', 'Thalgaspitiya', 'Yatiyantota', 'Undugoda'],
    'Ratnapura': ['Ratnapura', 'Pelmadulla', 'Balangoda', 'Embilipitiya', 'Eheliyagoda', 'Ayagama', 'Colombage Ara', 'Dodampe', 'Godakawela', 'Imbulpe', 'Kahawatta', 'Kalawana', 'Kiriella', 'Kuruwita', 'Nivithigala', 'Opanayaka', 'Panamura', 'Rakwana', 'Weligepola'],
    'Badulla': ['Badulla', 'Bandarawela', 'Haputale', 'Mahiyanganaya', 'Passara', 'Diyatalawa', 'Ella', 'Haldummulla', 'Hali Ela', 'Kandaketiya', 'Lunugala', 'Meegahakivula', 'Ridimaliyadda', 'Soranathota', 'Uva Paranagama', 'Welimada', 'Demodara'],
    'Monaragala': ['Monaragala', 'Bibile', 'Wellawaya', 'Buttala', 'Kataragama', 'Badalkumbura', 'Madulla', 'Medagama', 'Siyambalanduwa', 'Thanamalwila', 'Sevanagala', 'Okkampitiya'],
    'Ampara': ['Ampara', 'Kalmunai', 'Samanthurai', 'Akkaraipattu', 'Pottuvil', 'Addalaichenai', 'Alayadivembu', 'Damana', 'Dehiattakandiya', 'Irakkamam', 'Karativu', 'Maha Oya', 'Navithanveli', 'Nintavur', 'Padiyathalawa', 'Sainthamaruthu', 'Thirukkoyil', 'Uhana', 'Lahugala'],
    'Batticaloa': ['Batticaloa', 'Kattankudy', 'Eravur', 'Valachchenai', 'Araiyampathy', 'Chenkalady', 'Kaluwanchikudy', 'Kiran', 'Kokkadichcholai', 'Oddamavadi', 'Paddiruppu', 'Vakarai', 'Vellavely', 'Mankadul'],
    'Trincomalee': ['Trincomalee', 'Kinniya', 'Mutur', 'Kantalai', 'Gomarankadawala', 'Kuchchaveli', 'Morawewa', 'Padavi Sri Pura', 'Seruvila', 'Thampalakamam', 'Nilaveli', 'Uppuveli'],
    'Jaffna': ['Jaffna', 'Nallur', 'Chavakachcheri', 'Point Pedro', 'Chunnakam', 'Achchuveli', 'Chankanai', 'Delft', 'Karainagar', 'Karaveddy', 'Kayts', 'Kankesanthurai', 'Kopay', 'Maruthankerney', 'Naranthanai', 'Sandilipay', 'Tellippalai', 'Uduvil', 'Velanai', 'Manipay', 'Valvettithurai'],
    'Kilinochchi': ['Kilinochchi', 'Pallai', 'Paranthan', 'Akkarayankulam', 'Elephant Pass', 'Iranamadu', 'Kandavalai', 'Karachchi', 'Pachchilaipalli', 'Poonakary', 'Sivanagar'],
    'Mannar': ['Mannar', 'Murunkan', 'Pesalai', 'Adampan', 'Chilawathurai', 'Erukkalampiddy', 'Illuppaikkadavai', 'Madhu', 'Nanaddan', 'Talaimannar', 'Thalvupadu', 'Vankalai'],
    'Mullaitivu': ['Mullaitivu', 'Puthukkudiyiruppu', 'Oddusuddan', 'Alampil', 'Kokkilai', 'Kokkuthoduvai', 'Mankulam', 'Manthai East', 'Maritimepattu', 'Mulliyawalai', 'Thunukkai', 'Welioya'],
    'Vavuniya': ['Vavuniya', 'Cheddikulam', 'Nedunkeni', 'Bogaswewa', 'Kanagarayankulam', 'Omanthai', 'Pampaimadu', 'Puliyankulam', 'Settikulam', 'Vavuniya North', 'Vavuniya South']
  };

  // State variables for navigation and filtering
  String? _selectedDistrict; 
  String _searchQuery = '';
  bool _isLoadingLocation = false;

  /// Simulates fetching the device's current location.
  /// Currently operates as a mock function returning 'Colombo'.
  void _getCurrentLocation() async {
    setState(() {
      _isLoadingLocation = true;
    });
    
    // Simulating a network or GPS processing delay
    await Future.delayed(const Duration(seconds: 2));
    
    setState(() {
      _isLoadingLocation = false;
    });

    if (mounted) {
      // Mock implementation: Returns 'Colombo'. 
      // In production, this should integrate with packages like 'geolocator'.
      Navigator.pop(context, 'Colombo');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.95, 
        child: Column(
          children: [
            // Header Section: Search input and close button
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: TextField(
                        style: const TextStyle(color: Colors.white),
                        onChanged: (value) {
                          setState(() {
                            // Update search query and trigger list re-render
                            _searchQuery = value.toLowerCase(); 
                          });
                        },
                        decoration: const InputDecoration(
                          icon: Icon(Icons.search, color: Colors.white54),
                          hintText: 'Search for a location',
                          hintStyle: TextStyle(color: Colors.white54),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  )
                ],
              ),
            ),
            
            const Divider(color: Colors.white24, height: 1),

            // Main Content Area: Renders either the districts list or cities list
            Expanded(
              child: ListView(
                children: _selectedDistrict == null
                    ? _buildDistrictList() 
                    : _buildCityList(),    
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Constructs the list of districts, optionally filtered by the search query.
  List<Widget> _buildDistrictList() {
    List<Widget> items = [];
    
    // Display global utility options only when there is no active search query
    if (_searchQuery.isEmpty) {
      items.add(ListTile(
        leading: _isLoadingLocation 
            ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(color: Color(0xFF25D366), strokeWidth: 2))
            : const Icon(Icons.my_location, color: Color(0xFF25D366), size: 22),
        title: const Text('Use current location', style: TextStyle(color: Color(0xFF25D366), fontSize: 15)),
        onTap: _isLoadingLocation ? null : _getCurrentLocation,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
      ));
      items.add(const Divider(color: Colors.white12, height: 1));

      items.add(_buildListTile(
        title: 'All of Sri Lanka',
        textColor: Color(0xFF25D366),
        onTap: () => Navigator.pop(context, 'All of Sri Lanka'),
      ));
    }

    // Filter districts based on the user's input
    final filteredDistricts = _locationsData.keys
        .where((district) => district.toLowerCase().contains(_searchQuery))
        .toList();

    // Populate the list with the filtered districts
    for (String district in filteredDistricts) {
      items.add(_buildListTile(
        title: district,
        onTap: () {
          setState(() {
            _selectedDistrict = district; 
            // Reset the search query when navigating to the city view
            _searchQuery = ''; 
          });
        },
      ));
    }
    return items;
  }

  /// Constructs the list of cities for the selected district, optionally filtered by the search query.
  List<Widget> _buildCityList() {
    List<Widget> items = [];

    // Display contextual utility options when there is no active search query
    if (_searchQuery.isEmpty) {
      items.add(_buildListTile(
        title: 'Back to all locations',
        icon: Icons.arrow_back,
        onTap: () {
          setState(() {
            _selectedDistrict = null; 
          });
        },
      ));

      items.add(_buildListTile(
        title: 'All of $_selectedDistrict',
        textColor: _appThemeGreen,
        onTap: () => Navigator.pop(context, 'All of $_selectedDistrict'),
      ));
    }

    // Filter cities based on the user's input
    final filteredCities = _locationsData[_selectedDistrict]!
        .where((city) => city.toLowerCase().contains(_searchQuery))
        .toList();

    // Populate the list with the filtered cities
    for (String city in filteredCities) {
      items.add(_buildListTile(
        title: city,
        onTap: () => Navigator.pop(context, city), 
      ));
    }
    return items;
  }

  /// A utility method for building standardized list tile entries.
  Widget _buildListTile({
    required String title,
    required VoidCallback onTap,
    IconData? icon,
    Color textColor = Colors.white,
    Color iconColor = Colors.white70,
  }) {
    return Column(
      children: [
        ListTile(
          leading: icon != null ? Icon(icon, color: iconColor, size: 22) : null,
          title: Text(title, style: TextStyle(color: textColor, fontSize: 15)),
          onTap: onTap,
          contentPadding: EdgeInsets.symmetric(horizontal: icon != null ? 16 : 20, vertical: 0),
        ),
        const Divider(color: Colors.white12, height: 1),
      ],
    );
  }
}