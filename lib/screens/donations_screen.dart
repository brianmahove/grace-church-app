import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DonationsScreen extends StatefulWidget {
  const DonationsScreen({super.key});

  @override
  State<DonationsScreen> createState() => _DonationsScreenState();
}

class _DonationsScreenState extends State<DonationsScreen> {
  int _selectedAmountIndex = 2; // Default: $50
  final List<double> _quickAmounts = [10, 25, 50, 100, 250, 500];
  final List<DonationCampaign> _campaigns = [
    DonationCampaign(
      id: '1',
      title: 'Building Fund',
      description: 'Help us build our new community center',
      goal: 500000,
      raised: 325000,
      imageUrl: 'https://images.unsplash.com/photo-1513584684374-8bab748fbf90?w=500',
    ),
    DonationCampaign(
      id: '2',
      title: 'Mission Trip',
      description: 'Support our youth mission trip to Kenya',
      goal: 25000,
      raised: 18750,
      imageUrl: 'https://images.unsplash.com/photo-1506197603052-3cc9c3a201bd?w=500',
    ),
    DonationCampaign(
      id: '3',
      title: 'Food Pantry',
      description: 'Provide meals for families in need',
      goal: 10000,
      raised: 7500,
      imageUrl: 'https://images.unsplash.com/photo-1554672408-730436b60dde?w=500',
    ),
  ];

  final List<Donation> _recentDonations = [
    Donation(
      id: '1',
      amount: 100.0,
      date: DateTime.now().subtract(const Duration(days: 1)),
      campaign: 'Tithes & Offerings',
      method: 'Credit Card',
      status: 'Completed',
    ),
    Donation(
      id: '2',
      amount: 50.0,
      date: DateTime.now().subtract(const Duration(days: 7)),
      campaign: 'Building Fund',
      method: 'Bank Transfer',
      status: 'Completed',
    ),
    Donation(
      id: '3',
      amount: 25.0,
      date: DateTime.now().subtract(const Duration(days: 14)),
      campaign: 'Food Pantry',
      method: 'PayPal',
      status: 'Completed',
    ),
    Donation(
      id: '4',
      amount: 250.0,
      date: DateTime.now().subtract(const Duration(days: 30)),
      campaign: 'Mission Trip',
      method: 'Credit Card',
      status: 'Completed',
    ),
  ];

  double _customAmount = 0.0;
  String _selectedCampaign = 'Tithes & Offerings';
  String _selectedFrequency = 'One-time';
  String _selectedPaymentMethod = 'Credit Card';

  @override
  Widget build(BuildContext context) {
    final totalDonated = _recentDonations.fold(
        0.0, (sum, donation) => sum + donation.amount);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Give'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              _showDonationHistory(context);
            },
            tooltip: 'Donation History',
          ),
          IconButton(
            icon: const Icon(Icons.receipt),
            onPressed: () {
              _showTaxReceipts(context);
            },
            tooltip: 'Tax Receipts',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Giving Summary
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      'Your Giving This Year',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '\$${totalDonated.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Thank you for your generous support!',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                '${_recentDonations.length}',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              Text(
                                'Donations',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 40,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                '\$${(_recentDonations.reduce((a, b) => a.amount > b.amount ? a : b).amount).toStringAsFixed(0)}',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              Text(
                                'Largest Gift',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Make a Donation Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Make a Donation',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),

                    // Quick Amounts
                    Text(
                      'Quick Amounts',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: List.generate(
                        _quickAmounts.length,
                        (index) => ChoiceChip(
                          label: Text('\$${_quickAmounts[index].toInt()}'),
                          selected: _selectedAmountIndex == index,
                          onSelected: (selected) {
                            setState(() {
                              _selectedAmountIndex = index;
                              _customAmount = _quickAmounts[index];
                            });
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Custom Amount
                    TextFormField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Custom Amount',
                        prefixText: '\$',
                        border: const OutlineInputBorder(),
                        suffixText: 'USD',
                      ),
                      onChanged: (value) {
                        setState(() {
                          _customAmount = double.tryParse(value) ?? 0.0;
                          _selectedAmountIndex = -1; // Clear quick amount selection
                        });
                      },
                    ),
                    const SizedBox(height: 16),

                    // Campaign Selection
                    DropdownButtonFormField<String>(
                      value: _selectedCampaign,
                      items: const [
                        DropdownMenuItem(
                          value: 'Tithes & Offerings',
                          child: Text('Tithes & Offerings'),
                        ),
                        DropdownMenuItem(
                          value: 'Building Fund',
                          child: Text('Building Fund'),
                        ),
                        DropdownMenuItem(
                          value: 'Mission Trip',
                          child: Text('Mission Trip'),
                        ),
                        DropdownMenuItem(
                          value: 'Food Pantry',
                          child: Text('Food Pantry'),
                        ),
                        DropdownMenuItem(
                          value: 'General Fund',
                          child: Text('General Fund'),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedCampaign = value!;
                        });
                      },
                      decoration: const InputDecoration(
                        labelText: 'Campaign',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Frequency
                    DropdownButtonFormField<String>(
                      value: _selectedFrequency,
                      items: const [
                        DropdownMenuItem(
                          value: 'One-time',
                          child: Text('One-time'),
                        ),
                        DropdownMenuItem(
                          value: 'Weekly',
                          child: Text('Weekly'),
                        ),
                        DropdownMenuItem(
                          value: 'Monthly',
                          child: Text('Monthly'),
                        ),
                        DropdownMenuItem(
                          value: 'Quarterly',
                          child: Text('Quarterly'),
                        ),
                        DropdownMenuItem(
                          value: 'Yearly',
                          child: Text('Yearly'),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedFrequency = value!;
                        });
                      },
                      decoration: const InputDecoration(
                        labelText: 'Frequency',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Payment Method
                    DropdownButtonFormField<String>(
                      value: _selectedPaymentMethod,
                      items: const [
                        DropdownMenuItem(
                          value: 'Credit Card',
                          child: Text('Credit Card'),
                        ),
                        DropdownMenuItem(
                          value: 'Debit Card',
                          child: Text('Debit Card'),
                        ),
                        DropdownMenuItem(
                          value: 'Bank Transfer',
                          child: Text('Bank Transfer'),
                        ),
                        DropdownMenuItem(
                          value: 'PayPal',
                          child: Text('PayPal'),
                        ),
                        DropdownMenuItem(
                          value: 'Apple Pay',
                          child: Text('Apple Pay'),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedPaymentMethod = value!;
                        });
                      },
                      decoration: const InputDecoration(
                        labelText: 'Payment Method',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Donate Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _customAmount > 0
                            ? () {
                                _processDonation(context);
                              }
                            : null,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: Theme.of(context).colorScheme.primary,
                          foregroundColor: Theme.of(context).colorScheme.onPrimary,
                        ),
                        child: const Text(
                          'Donate Now',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'All donations are tax-deductible. You will receive a receipt via email.',
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Active Campaigns
            Row(
              children: [
                Text(
                  'Active Campaigns',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    _showAllCampaigns(context);
                  },
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _campaigns.length,
                itemBuilder: (context, index) {
                  final campaign = _campaigns[index];
                  return Container(
                    width: 280,
                    margin: EdgeInsets.only(
                      right: index == _campaigns.length - 1 ? 0 : 12,
                    ),
                    child: _buildCampaignCard(context, campaign),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),

            // Recent Donations
            Row(
              children: [
                Text(
                  'Recent Donations',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    _showDonationHistory(context);
                  },
                  child: const Text('See All'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ..._recentDonations.take(3).map((donation) {
              return _buildDonationItem(context, donation);
            }).toList(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildCampaignCard(BuildContext context, DonationCampaign campaign) {
    final progress = campaign.raised / campaign.goal;
    
    return Card(
      child: InkWell(
        onTap: () {
          _showCampaignDetails(context, campaign);
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Campaign Image
              Container(
                height: 100,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: NetworkImage(campaign.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Campaign Title
              Text(
                campaign.title,
                style: Theme.of(context).textTheme.titleMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),

              // Campaign Description
              Text(
                campaign.description,
                style: Theme.of(context).textTheme.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),

              // Progress Bar
              LinearProgressIndicator(
                value: progress,
                backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 8),

              // Progress Stats
              Row(
                children: [
                  Text(
                    '\$${campaign.raised.toStringAsFixed(0)} raised',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const Spacer(),
                  Text(
                    '${(progress * 100).toStringAsFixed(0)}% of \$${campaign.goal.toStringAsFixed(0)} goal',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Donate Button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _selectedCampaign = campaign.title;
                      _showDonationDialog(context, campaign);
                    });
                  },
                  child: const Text('Donate to this Campaign'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDonationItem(BuildContext context, Donation donation) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.volunteer_activism,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        title: Text(donation.campaign),
        subtitle: Text(
          '${DateFormat('MMM d, yyyy').format(donation.date)} • ${donation.method}',
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '\$${donation.amount.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
            Text(
              donation.status,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: donation.status == 'Completed'
                        ? Colors.green
                        : Colors.orange,
                  ),
            ),
          ],
        ),
        onTap: () {
          _showDonationDetails(context, donation);
        },
      ),
    );
  }

  void _processDonation(BuildContext context) {
    final amount = _customAmount > 0 ? _customAmount : _quickAmounts[_selectedAmountIndex];
    
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Confirm Donation'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Amount: \$${amount.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text('Campaign: $_selectedCampaign'),
              const SizedBox(height: 8),
              Text('Frequency: $_selectedFrequency'),
              const SizedBox(height: 8),
              Text('Payment Method: $_selectedPaymentMethod'),
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 16),
              const Text(
                'Your donation will be processed securely.',
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _showPaymentProcessing(context, amount);
              },
              child: const Text('Confirm & Pay'),
            ),
          ],
        );
      },
    );
  }

  void _showPaymentProcessing(BuildContext context, double amount) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 24),
                Text(
                  'Processing Payment',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                Text(
                  'Please wait while we process your donation of \$${amount.toStringAsFixed(2)}',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );

    // Simulate payment processing
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context); // Close processing dialog
      
      // Show success dialog
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Thank You!'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 64,
                ),
                const SizedBox(height: 16),
                Text(
                  'Your donation has been processed successfully!',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'A receipt has been sent to your email.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  _showDonationHistory(context);
                },
                child: const Text('View Receipt'),
              ),
            ],
          );
        },
      );
    });
  }

  void _showDonationDialog(BuildContext context, DonationCampaign campaign) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Donate to ${campaign.title}',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Text(
                campaign.description,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    setState(() {
                      _selectedCampaign = campaign.title;
                      _customAmount = 50.0;
                      _selectedAmountIndex = 2;
                    });
                  },
                  child: const Text('Donate Now'),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showCampaignDetails(BuildContext context, DonationCampaign campaign) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.8,
          maxChildSize: 0.9,
          minChildSize: 0.5,
          builder: (context, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.background,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),
              child: SingleChildScrollView(
                controller: scrollController,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 60,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.outline,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Campaign Image
                      Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: NetworkImage(campaign.imageUrl),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      Text(
                        campaign.title,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 16),

                      // Progress
                      LinearProgressIndicator(
                        value: campaign.raised / campaign.goal,
                        backgroundColor:
                            Theme.of(context).colorScheme.secondaryContainer,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Text(
                            'Raised: \$${campaign.raised.toStringAsFixed(0)}',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const Spacer(),
                          Text(
                            'Goal: \$${campaign.goal.toStringAsFixed(0)}',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Description
                      Text(
                        'About this Campaign',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        campaign.description,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 24),

                      // Impact
                      Text(
                        'Impact',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Your donation will help:\n• Provide resources for our community\n• Support ongoing ministry work\n• Make a difference in people\'s lives',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 32),

                      // Donate Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            setState(() {
                              _selectedCampaign = campaign.title;
                              _showDonationDialog(context, campaign);
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text('Donate to this Campaign'),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showDonationDetails(BuildContext context, Donation donation) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Donation Details',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 24),
              _buildDetailRow(context, 'Amount',
                  '\$${donation.amount.toStringAsFixed(2)}'),
              _buildDetailRow(context, 'Date',
                  DateFormat('MMMM d, yyyy').format(donation.date)),
              _buildDetailRow(context, 'Time',
                  DateFormat('h:mm a').format(donation.date)),
              _buildDetailRow(context, 'Campaign', donation.campaign),
              _buildDetailRow(context, 'Payment Method', donation.method),
              _buildDetailRow(context, 'Status', donation.status,
                  color: donation.status == 'Completed'
                      ? Colors.green
                      : Colors.orange),
              _buildDetailRow(context, 'Transaction ID', 'TX-${donation.id}'),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        // Download receipt
                      },
                      child: const Text('Download Receipt'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Close'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(
      BuildContext context, String label, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: color ?? Theme.of(context).colorScheme.onBackground,
                    fontWeight: FontWeight.w500,
                  ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  void _showDonationHistory(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.9,
          maxChildSize: 0.95,
          minChildSize: 0.5,
          builder: (context, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.background,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        const SizedBox(width: 40),
                        Expanded(
                          child: Text(
                            'Donation History',
                            style: Theme.of(context).textTheme.titleLarge,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                  ),
                  const Divider(),

                  // Filters
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: '2024',
                            items: const [
                              DropdownMenuItem(
                                value: '2024',
                                child: Text('2024'),
                              ),
                              DropdownMenuItem(
                                value: '2023',
                                child: Text('2023'),
                              ),
                              DropdownMenuItem(
                                value: '2022',
                                child: Text('2022'),
                              ),
                            ],
                            onChanged: (value) {},
                            decoration: const InputDecoration(
                              labelText: 'Year',
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: 'All Campaigns',
                            items: const [
                              DropdownMenuItem(
                                value: 'All Campaigns',
                                child: Text('All Campaigns'),
                              ),
                              DropdownMenuItem(
                                value: 'Tithes & Offerings',
                                child: Text('Tithes & Offerings'),
                              ),
                              DropdownMenuItem(
                                value: 'Building Fund',
                                child: Text('Building Fund'),
                              ),
                              DropdownMenuItem(
                                value: 'Mission Trip',
                                child: Text('Mission Trip'),
                              ),
                            ],
                            onChanged: (value) {},
                            decoration: const InputDecoration(
                              labelText: 'Campaign',
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Donations List
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      padding: const EdgeInsets.all(16),
                      itemCount: _recentDonations.length,
                      itemBuilder: (context, index) {
                        final donation = _recentDonations[index];
                        return _buildDonationItem(context, donation);
                      },
                    ),
                  ),

                  // Total
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(
                          'Total:',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const Spacer(),
                        Text(
                          '\$${_recentDonations.fold(0.0, (sum, donation) => sum + donation.amount).toStringAsFixed(2)}',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: Theme.of(context).colorScheme.primary,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showTaxReceipts(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Tax Receipts'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.receipt_long, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                'Tax receipts are available for download from our giving portal.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
            ElevatedButton(
              onPressed: () {
                // Open giving portal
                Navigator.pop(context);
              },
              child: const Text('Open Portal'),
            ),
          ],
        );
      },
    );
  }

  void _showAllCampaigns(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.9,
          maxChildSize: 0.95,
          minChildSize: 0.5,
          builder: (context, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.background,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        const SizedBox(width: 40),
                        Expanded(
                          child: Text(
                            'All Campaigns',
                            style: Theme.of(context).textTheme.titleLarge,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                  ),
                  const Divider(),

                  // Campaigns Grid
                  Expanded(
                    child: GridView.builder(
                      controller: scrollController,
                      padding: const EdgeInsets.all(16),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.8,
                      ),
                      itemCount: _campaigns.length,
                      itemBuilder: (context, index) {
                        return _buildCampaignCard(context, _campaigns[index]);
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class DonationCampaign {
  final String id;
  final String title;
  final String description;
  final double goal;
  final double raised;
  final String imageUrl;

  DonationCampaign({
    required this.id,
    required this.title,
    required this.description,
    required this.goal,
    required this.raised,
    required this.imageUrl,
  });
}

class Donation {
  final String id;
  final double amount;
  final DateTime date;
  final String campaign;
  final String method;
  final String status;

  Donation({
    required this.id,
    required this.amount,
    required this.date,
    required this.campaign,
    required this.method,
    required this.status,
  });
}