import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  final String emailId;

  const ProfilePage({super.key, required this.emailId});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with AutomaticKeepAliveClientMixin {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  Color _setColor = Colors.redAccent;

  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  bool get wantKeepAlive => true; // keeps state alive

  Future<void> _loadProfile() async {
    if (_loaded) return;

    final prefs = await SharedPreferences.getInstance();

    _nameController.text =
        prefs.getString('name_${widget.emailId}') ?? '';
    _phoneController.text =
        prefs.getString('phone_${widget.emailId}') ?? '';

    _loaded = true;
  }

  Future<void> _saveProfile() async {
    final prefs = await SharedPreferences.getInstance();

    final phone = _phoneController.text.trim();

    await prefs.setString(
        'name_${widget.emailId}', _nameController.text);
    await prefs.setString(
        'phone_${widget.emailId}', _phoneController.text);

    if (!mounted) return;

    if (!RegExp(r'^[89][0-9]{7}$').hasMatch(phone)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Phone must be 8 digits and start with 8 or 9",
          ),
        ),
      );
      return; // stop saving
    }

    await prefs.setString(
      'phone_${widget.emailId}',
      _phoneController.text,
    );

    await prefs.setString(
      'name_${widget.emailId}',
      _nameController.text,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile Updated')),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile Image
            SizedBox(
              height: 200,
              width: 200,
              child: widget.emailId == 'Evan'
                  ? Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: _setColor,
                          width: 10.0,
                        ),
                        shape: BoxShape.circle,
                        image: const DecorationImage(
                          image: AssetImage('images/profile_picture.jpg'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    )
                  : Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: _setColor,
                          width: 10.0,
                        ),
                        borderRadius: BorderRadius.circular(100),
                        image: const DecorationImage(
                          image: AssetImage('images/guest.jpg'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
            ),

            const SizedBox(height: 20),

            // Email (Read-only)
            TextFormField(
              initialValue: widget.emailId,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // Editable Name
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // Editable Phone Number
            TextFormField(
              controller: _phoneController,
              decoration: const InputDecoration(
                labelText: 'Phone Number',
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 24),

            // Save Button
            ElevatedButton.icon(
              style:
                  ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              onPressed: _saveProfile,
              icon: const Icon(Icons.save),
              label: const Text('Save Profile'),
            ),

            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}