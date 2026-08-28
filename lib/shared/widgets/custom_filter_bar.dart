import 'package:flutter/material.dart';

class CustomFilterBar extends StatefulWidget {
  const CustomFilterBar({super.key});

  @override
  State<CustomFilterBar> createState() => _CustomFilterBarState();
}

class _CustomFilterBarState extends State<CustomFilterBar> {
  // දිස්ත්‍රික්ක සහ අදාළ නගර අඩංගු දත්ත ව්‍යූහය (Map)
  final Map<String, List<String>> _locationsData = {
    'All of Sri Lanka': ['All Cities'],
    'Colombo': ['Colombo 01', 'Dehiwala', 'Moratuwa', 'Nugegoda', 'Maharagama'],
    'Gampaha': ['Gampaha', 'Negombo', 'Kelaniya', 'Kadawatha', 'Wattala'],
    'Kandy': ['Kandy', 'Peradeniya', 'Katugastota', 'Gampola'],
    // අනාගතයේදී දිස්ත්‍රික්ක 25ම මෙතැනට ඇතුළත් කළ හැක
  };

  final List<String> _categories = ['Online Job', 'Part Time Job', 'Full Time Job', 'Item'];

  String _selectedDistrict = 'All of Sri Lanka';
  String _selectedCity = 'All Cities';
  String _selectedCategory = 'Online Job';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // පේළිය 1: දිස්ත්‍රික්කය සහ කාණ්ඩය
        Row(
          children: [
            Expanded(child: _buildDropdown(_locationsData.keys.toList(), _selectedDistrict, (val) {
              setState(() {
                _selectedDistrict = val!;
                _selectedCity = _locationsData[val]!.first; // දිස්ත්‍රික්කය වෙනස් කරද්දී නගරයත් reset වීම
              });
            }, Icons.map_outlined)),
            
            const SizedBox(width: 10),
            
            Expanded(child: _buildDropdown(_categories, _selectedCategory, (val) {
              setState(() => _selectedCategory = val!);
            }, Icons.category_outlined)),
          ],
        ),
        
        const SizedBox(height: 10),
        
        // පේළිය 2: තෝරාගත් දිස්ත්‍රික්කයට අදාළ නගරය (All of Sri Lanka නොවේ නම් පමණක් පෙන්වීමට)
        if (_selectedDistrict != 'All of Sri Lanka')
          _buildDropdown(_locationsData[_selectedDistrict]!, _selectedCity, (val) {
            setState(() => _selectedCity = val!);
          }, Icons.location_city),
      ],
    );
  }

  // Dropdown UI එක පහසුවෙන් නැවත භාවිතා කිරීමට (Reusable Function)
  Widget _buildDropdown(List<String> items, String value, Function(String?) onChanged, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          dropdownColor: const Color(0xFF1E1E1E),
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white70, size: 20),
          isExpanded: true,
          style: const TextStyle(color: Colors.white, fontSize: 13),
          items: items.map((String val) => DropdownMenuItem(value: val, child: Row(
            children: [
              Icon(icon, size: 16, color: Colors.white54),
              const SizedBox(width: 8),
              Expanded(child: Text(val, overflow: TextOverflow.ellipsis)),
            ],
          ))).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}