import 'package:kisansetu_project/widgets/sign_up_text_field.dart';
import 'package:material_ui/material_ui.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  // Controllers read the text typed by the user
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _gender;
  String _occupation = 'Farmer';

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Create Your Account'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: SafeArea(
        // Allows scrolling when the keyboard is open
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Fill the following details',
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 24),

              SignupTextField(label: 'Name', controller: _nameController),

              // Age and Gender side by side
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: SignupTextField(
                      label: 'Age',
                      controller: _ageController,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _gender,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Gender',
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(value: 'Male', child: Text('Male')),
                        DropdownMenuItem(
                          value: 'Female',
                          child: Text('Female'),
                        ),
                        DropdownMenuItem(value: 'Other', child: Text('Other')),
                      ],
                      onChanged: (value) {
                        setState(() => _gender = value);
                      },
                    ),
                  ),
                ],
              ),

              SignupTextField(
                label: 'Phone No',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
              ),

              // Occupation choice
              Row(
                children: [
                  const Text('Occupation:', style: TextStyle(fontSize: 16)),
                  const SizedBox(width: 12),
                  ChoiceChip(
                    label: const Text('Farmer'),
                    selected: _occupation == 'Farmer',
                    onSelected: (_) {
                      setState(() => _occupation = 'Farmer');
                    },
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: const Text('Buyer'),
                    selected: _occupation == 'Buyer',
                    onSelected: (_) {
                      setState(() => _occupation = 'Buyer');
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),

              SignupTextField(label: 'Address', controller: _addressController),
              SignupTextField(
                label: 'Create Email',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              SignupTextField(
                label: 'Create Password',
                controller: _passwordController,
                obscureText: true,
              ),

              const SizedBox(height: 24),

              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: validate and send the data to the backend
                  },
                  child: const Text('Save'),
                ),
              ),

              const SizedBox(height: 40),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    // TODO: add Google sign-up
                  },
                  child: const Text('SIGN UP WITH GOOGLE'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
