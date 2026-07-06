import 'package:flutter/material.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_dropdown.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/common_widgets.dart';

class AddPartyScreen extends StatefulWidget {
  const AddPartyScreen({super.key});

  @override
  State<AddPartyScreen> createState() => _AddPartyScreenState();
}

class _AddPartyScreenState extends State<AddPartyScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _partyNameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _pincodeCtrl = TextEditingController();
  final _identificationCtrl = TextEditingController();
  final _gstCtrl = TextEditingController();
  final _openingBalanceCtrl = TextEditingController();

  // Dropdown States
  String? _selectedAgent;
  String? _selectedState;
  String? _selectedDistrict;
  String? _selectedCity;
  String _selectedBalanceType = 'Credit'; // Default Credit

  List<String> _districtsList = [];
  List<String> _citiesList = [];

  @override
  void dispose() {
    _partyNameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _addressCtrl.dispose();
    _pincodeCtrl.dispose();
    _identificationCtrl.dispose();
    _gstCtrl.dispose();
    _openingBalanceCtrl.dispose();
    super.dispose();
  }

  void _onStateChanged(String? val) {
    setState(() {
      _selectedState = val;
      _selectedDistrict = null;
      _selectedCity = null;
      _districtsList = val != null ? (MockData.districtsByState[val] ?? []) : [];
      _citiesList = [];
    });
  }

  void _onDistrictChanged(String? val) {
    setState(() {
      _selectedDistrict = val;
      _selectedCity = null;
      _citiesList = val != null ? (MockData.citiesByDistrict[val] ?? []) : [];
    });
  }

  void _onCityChanged(String? val) {
    setState(() {
      _selectedCity = val;
    });
  }

  void _saveDraft() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Draft saved successfully.')),
    );
    Navigator.of(context).pop();
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Party submitted successfully.')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: const Color(0xFF37474F),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Add Party',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16.5),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_outline_rounded, color: Colors.white),
            tooltip: 'Save Draft',
            onPressed: _saveDraft,
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12, left: 4),
                    child: Text(
                      'Basic Information',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  SoftCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // 1. Agent
                        AppDropdown<String>(
                          label: 'Agent',
                          required: true,
                          value: _selectedAgent,
                          items: MockData.agents,
                          icon: Icons.person_outline_rounded,
                          onChanged: (v) => setState(() => _selectedAgent = v),
                          validator: (v) => v == null ? 'Agent is required' : null,
                        ),
                        const SizedBox(height: 16),

                        // 2. Party Name
                        AppTextField(
                          label: 'Party Name',
                          controller: _partyNameCtrl,
                          required: true,
                          icon: Icons.storefront_rounded,
                          helperText: 'Contains Text, Symbols &, (Max Char : 60)',
                          validator: (val) {
                            if (val == null || val.trim().isEmpty) {
                              return 'Party Name is required';
                            }
                            if (val.length > 60) {
                              return 'Party Name cannot exceed 60 characters';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // 3. Phone Number
                        AppTextField(
                          label: 'Phone Number',
                          controller: _phoneCtrl,
                          required: true,
                          keyboardType: TextInputType.phone,
                          icon: Icons.phone_outlined,
                          helperText: 'Numbers Only (only 10 digits)',
                          validator: (val) {
                            if (val == null || val.trim().isEmpty) {
                              return 'Phone Number is required';
                            }
                            if (!RegExp(r'^[0-9]+$').hasMatch(val)) {
                              return 'Numbers only (only 10 digits)';
                            }
                            if (val.length != 10) {
                              return 'Phone Number must be exactly 10 digits';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // 4. Email
                        AppTextField(
                          label: 'Email',
                          controller: _emailCtrl,
                          keyboardType: TextInputType.emailAddress,
                          icon: Icons.mail_outline_rounded,
                          helperText: 'Max Char : 50',
                          validator: (val) {
                            if (val == null || val.isEmpty) return null;
                            if (val.length > 50) {
                              return 'Email cannot exceed 50 characters';
                            }
                            final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                            if (!emailRegex.hasMatch(val)) {
                              return 'Enter a valid email address';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // 5. Address
                        AppTextField(
                          label: 'Address',
                          controller: _addressCtrl,
                          required: true,
                          maxLines: 3,
                          icon: Icons.home_work_outlined,
                          helperText: r'Contains Text,Numbers,Symbols(Except <>{}[|*^%$),Max-character : 150',
                          validator: (val) {
                            if (val == null || val.trim().isEmpty) {
                              return 'Address is required';
                            }
                            if (val.length > 150) {
                              return 'Address cannot exceed 150 characters';
                            }
                            // Banned chars: < > { } [ ] | * ^ % $
                            if (RegExp(r'[<>{}\[\]|*^%$]').hasMatch(val)) {
                              return r'Address contains forbidden characters (<>{}[|*^%$).';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // 6. State
                        AppDropdown<String>(
                          label: 'State',
                          required: true,
                          value: _selectedState,
                          items: MockData.states,
                          icon: Icons.map_outlined,
                          onChanged: _onStateChanged,
                          validator: (v) => v == null ? 'State is required' : null,
                        ),
                        const SizedBox(height: 16),

                        // 7. District
                        AppDropdown<String>(
                          label: 'District',
                          required: true,
                          value: _selectedDistrict,
                          items: _districtsList,
                          icon: Icons.explore_outlined,
                          onChanged: _onDistrictChanged,
                          validator: (v) => v == null ? 'District is required' : null,
                        ),
                        const SizedBox(height: 16),

                        // 8. City
                        AppDropdown<String>(
                          label: 'City',
                          required: true,
                          value: _selectedCity,
                          items: _citiesList,
                          icon: Icons.location_city_rounded,
                          onChanged: _onCityChanged,
                          validator: (v) => v == null ? 'City is required' : null,
                        ),
                        const SizedBox(height: 16),

                        // 9. Pincode
                        AppTextField(
                          label: 'Pincode',
                          controller: _pincodeCtrl,
                          keyboardType: TextInputType.number,
                          icon: Icons.pin_drop_outlined,
                          helperText: 'Numbers only (only 6 digits)',
                          validator: (val) {
                            if (val == null || val.isEmpty) return null;
                            if (!RegExp(r'^[0-9]+$').hasMatch(val)) {
                              return 'Numbers only (only 6 digits)';
                            }
                            if (val.length > 6) {
                              return 'Pincode cannot exceed 6 digits';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // 10. Identification
                        AppTextField(
                          label: 'Identification',
                          controller: _identificationCtrl,
                          icon: Icons.badge_outlined,
                          helperText: r'Contains Text,Numbers,Symbols(Except <>{}[|*^%$),Max-character : 50',
                          validator: (val) {
                            if (val == null || val.isEmpty) return null;
                            if (val.length > 50) {
                              return 'Identification cannot exceed 50 characters';
                            }
                            if (RegExp(r'[<>{}\[\]|*^%$]').hasMatch(val)) {
                              return r'Identification contains forbidden characters (<>{}[|*^%$).';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // 11. GST Number
                        AppTextField(
                          label: 'GST Number',
                          controller: _gstCtrl,
                          icon: Icons.receipt_long_rounded,
                          helperText: 'Format : 29GGGGG1314R9Z6',
                          validator: (val) {
                            if (val == null || val.isEmpty) return null;
                            // GST regex - case insensitive checks
                            final gstRegex = RegExp(
                              r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[A-Z0-9]{1}Z[A-Z0-9]{1}$',
                              caseSensitive: false,
                            );
                            if (!gstRegex.hasMatch(val)) {
                              return 'GST format incorrect (e.g. 29GGGGG1314R9Z6)';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // 12. Opening Balance & Balance Type row
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: const TextSpan(
                                text: 'Opening Balance',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: TextFormField(
                                    controller: _openingBalanceCtrl,
                                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                    style: const TextStyle(fontSize: 14.5, color: AppColors.textPrimary),
                                    decoration: const InputDecoration(
                                      hintText: 'Enter opening balance',
                                      prefixIcon: Icon(
                                        Icons.currency_rupee_rounded,
                                        size: 20,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                    validator: (val) {
                                      if (val == null || val.isEmpty) return null;
                                      final amt = double.tryParse(val);
                                      if (amt == null) {
                                        return 'Enter a valid decimal number';
                                      }
                                      if (amt > 5000000) {
                                        return 'Limit: Rs.50 Lakhs';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  flex: 2,
                                  child: DropdownButtonFormField<String>(
                                    isExpanded: true,
                                    initialValue: _selectedBalanceType,
                                    icon: const Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: AppColors.textSecondary,
                                    ),
                                    style: const TextStyle(
                                      fontSize: 14.5,
                                      color: AppColors.textPrimary,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    decoration: const InputDecoration(
                                      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                                    ),
                                    items: ['Credit', 'Debit']
                                        .map((e) => DropdownMenuItem<String>(
                                              value: e,
                                              child: Text(e),
                                            ))
                                        .toList(),
                                    onChanged: (v) {
                                      if (v != null) {
                                        setState(() {
                                          _selectedBalanceType = v;
                                        });
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Upto Rs.50 Lakhs',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
            StickyBottomBar(
              child: Row(
                children: [
                  BottomBarButton(
                    label: 'Cancel',
                    variant: 'outline',
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 12),
                  BottomBarButton(
                    label: 'Submit',
                    onPressed: _submitForm,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
