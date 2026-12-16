import 'dart:async';

import 'package:flutter/material.dart';

import 'auth_service.dart';

class MobileWorkbench extends StatefulWidget {
  const MobileWorkbench({
    super.key,
    required this.profile,
    required this.accessToken,
    required this.onSignOut,
  });

  final AppProfile profile;
  final String accessToken;
  final Future<void> Function() onSignOut;

  @override
  State<MobileWorkbench> createState() => _MobileWorkbenchState();
}

class _MobileWorkbenchState extends State<MobileWorkbench> {
  final _api = TugmaniApi();
  final _quantityController = TextEditingController();
  final _cooperativeNameController = TextEditingController();
  int _index = 0;
  bool _loading = true;
  bool _busy = false;
  String? _error;
  String? _message;
  String? _selectedCropId;
  String? _selectedCooperativeId;
  List<Map<String, dynamic>> _crops = [];
  List<Map<String, dynamic>> _cooperatives = [];
  List<Map<String, dynamic>> _memberships = [];
  List<Map<String, dynamic>> _harvests = [];
  List<Map<String, dynamic>> _users = [];

  static const _pages = [
    ('Home', Icons.home),
    ('Harvests', Icons.grass),
    ('Cooperatives', Icons.groups),
    ('Verification', Icons.verified_user),
    ('Profile', Icons.person),
  ];

  @override
  void initState() {
    super.initState();
    unawaited(_initialLoad());
  }

  Future<void> _initialLoad() async {
    try {
      await _refresh();
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error.toString());
    }
  }

  Future<void> _refresh() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      if (widget.profile.role == 'FARMER') {
        final crops = await _api.getCrops(widget.accessToken);
        final cooperatives = await _api.getCooperatives(widget.accessToken);
        final memberships = await _api.getMemberships(widget.accessToken);
        final harvests = await _api.getHarvests(widget.accessToken);
        if (mounted) {
          setState(() {
            _crops = crops.where((crop) => crop['isActive'] == true).toList();
            _cooperatives = cooperatives;
            _memberships = memberships;
            _harvests = harvests;
            _selectedCropId ??= _crops.isEmpty
                ? null
                : _crops.first['id'] as String;
          });
        }
      } else if (widget.profile.role == 'COOP_MANAGER') {
        final cooperatives = await _api.getCooperatives(widget.accessToken);
        final memberships = await _api.getMemberships(widget.accessToken);
        final harvests = await _api.getHarvests(widget.accessToken);
        if (mounted) {
          setState(() {
            _cooperatives = cooperatives;
            _memberships = memberships;
            _harvests = harvests;
          });
        }
      } else if (widget.profile.role == 'ADMIN') {
        final users = await _api.getAdminUsers(widget.accessToken);
        final cooperatives = await _api.getCooperatives(widget.accessToken);
        if (mounted) {
          setState(() {
            _users = users;
            _cooperatives = cooperatives;
          });
        }
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _runAction(
    Future<void> Function() action,
    String successMessage,
  ) async {
    setState(() {
      _busy = true;
      _error = null;
      _message = null;
    });
    try {
      await action();
      await _refresh();
      if (mounted) setState(() => _message = successMessage);
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _createHarvest() async {
    final cropId = _selectedCropId;
    final quantity = double.tryParse(_quantityController.text);
    if (cropId == null || quantity == null || quantity <= 0) {
      setState(
        () => _error = 'Choose a crop and enter a quantity greater than zero.',
      );
      return;
    }
    await _runAction(() async {
      await _api.createHarvest(widget.accessToken, {
        'cropId': cropId,
        if (_selectedCooperativeId != null)
          'cooperativeId': _selectedCooperativeId,
        'quantityKg': quantity,
        'harvestedAt': DateTime.now().toUtc().toIso8601String(),
        'condition': 'GOOD',
      });
      _quantityController.clear();
    }, 'Harvest recorded.');
  }

  Future<void> _editHarvest(Map<String, dynamic> record) async {
    final controller = TextEditingController(
      text: record['quantityKg'].toString(),
    );
    final value = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update harvest quantity'),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(labelText: 'Quantity (kg)'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (value == null) return;
    final quantity = double.tryParse(value);
    if (quantity == null || quantity <= 0) {
      if (mounted) {
        setState(() => _error = 'Quantity must be greater than zero.');
      }
      return;
    }
    await _runAction(() async {
      await _api.updateHarvest(widget.accessToken, record['id'] as String, {
        'rowVersion': record['rowVersion'] as int,
        'quantityKg': quantity,
      });
    }, 'Harvest updated.');
  }

  Future<void> _deleteHarvest(String id) async {
    await _runAction(
      () => _api.deleteHarvest(widget.accessToken, id),
      'Harvest deleted.',
    );
  }

  Future<void> _requestMembership(String cooperativeId) async {
    await _runAction(() async {
      await _api.requestMembership(widget.accessToken, cooperativeId);
    }, 'Membership request sent.');
  }

  Future<void> _createCooperative() async {
    final name = _cooperativeNameController.text.trim();
    if (name.length < 2) {
      setState(
        () => _error = 'Enter a cooperative name with at least two characters.',
      );
      return;
    }
    await _runAction(() async {
      await _api.createCooperative(widget.accessToken, name);
      _cooperativeNameController.clear();
    }, 'Cooperative created; it is pending verification.');
  }

  Future<void> _updateMembership(String id, String action) async {
    await _runAction(() async {
      await _api.updateMembership(widget.accessToken, id, action);
    }, action == 'APPROVE' ? 'Membership approved.' : 'Membership removed.');
  }

  Future<void> _verifyUser(String id, String status) async {
    await _runAction(() async {
      await _api.verifyUser(widget.accessToken, id, status);
    }, status == 'VERIFIED' ? 'Account verified.' : 'Account rejected.');
  }

  Future<void> _verifyCooperative(String id, String status) async {
    await _runAction(
      () async {
        await _api.verifyCooperative(widget.accessToken, id, status);
      },
      status == 'VERIFIED' ? 'Cooperative verified.' : 'Cooperative rejected.',
    );
  }

  Widget _homePage() => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      Text(
        'Welcome, ${widget.profile.fullName}',
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      const SizedBox(height: 8),
      Text(widget.profile.role.replaceAll('_', ' ')),
      const SizedBox(height: 20),
      if (widget.profile.role == 'FARMER') ...[
        Text('Harvests recorded: ${_harvests.length}'),
        Text(
          'Cooperative memberships: ${_memberships.where((item) => item['status'] == 'ACTIVE').length} active',
        ),
      ] else if (widget.profile.role == 'COOP_MANAGER') ...[
        Text('Cooperatives managed: ${_cooperatives.length}'),
        Text(
          'Pending member requests: ${_memberships.where((item) => item['status'] == 'PENDING' && item['membershipRole'] == 'MEMBER').length}',
        ),
      ] else if (widget.profile.role == 'ADMIN') ...[
        Text(
          'Pending accounts: ${_users.where((item) => item['verificationStatus'] == 'PENDING').length}',
        ),
        Text(
          'Pending cooperatives: ${_cooperatives.where((item) => item['verificationStatus'] == 'PENDING').length}',
        ),
      ] else
        const Text(
          'Marketplace and buyer inquiry workflows are not included in this phase.',
        ),
    ],
  );

  Widget _harvestPage() {
    if (widget.profile.role != 'FARMER' &&
        widget.profile.role != 'COOP_MANAGER' &&
        widget.profile.role != 'ADMIN') {
      return const Center(
        child: Text('Harvest access is not available for this role.'),
      );
    }
    final isFarmer = widget.profile.role == 'FARMER';
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (isFarmer) ...[
          Text('Record harvest', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          if (_crops.isEmpty)
            const Text('No active crops are available.')
          else
            DropdownButtonFormField<String>(
              initialValue: _selectedCropId,
              decoration: const InputDecoration(labelText: 'Crop'),
              items: _crops
                  .map(
                    (crop) => DropdownMenuItem<String>(
                      value: crop['id'] as String,
                      child: Text(crop['nameEn'] as String),
                    ),
                  )
                  .toList(),
              onChanged: _busy
                  ? null
                  : (value) => setState(() => _selectedCropId = value),
            ),
          const SizedBox(height: 12),
          TextField(
            controller: _quantityController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'Quantity (kg)'),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _selectedCooperativeId,
            decoration: const InputDecoration(
              labelText: 'Cooperative (optional)',
            ),
            items: [
              const DropdownMenuItem<String>(value: null, child: Text('None')),
              ..._memberships.where((item) => item['status'] == 'ACTIVE').map((
                item,
              ) {
                final cooperative = item['cooperative'] as Map<String, dynamic>;
                return DropdownMenuItem<String>(
                  value: item['cooperativeId'] as String,
                  child: Text(cooperative['name'] as String),
                );
              }),
            ],
            onChanged: _busy
                ? null
                : (value) => setState(() => _selectedCooperativeId = value),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _busy ? null : _createHarvest,
            child: const Text('Save harvest'),
          ),
          const Divider(height: 32),
        ],
        Text('Harvest records', style: Theme.of(context).textTheme.titleLarge),
        if (_harvests.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 12),
            child: Text('No harvest records yet.'),
          ),
        ..._harvests.map((record) {
          final crop = record['crop'] as Map<String, dynamic>?;
          final title = crop?['nameEn'] as String? ?? 'Harvest';
          return Card(
            child: ListTile(
              title: Text('$title · ${record['quantityKg']} kg'),
              subtitle: Text(
                '${record['condition']} · ${record['harvestedAt']}',
              ),
              trailing: isFarmer
                  ? PopupMenuButton<String>(
                      enabled: !_busy,
                      onSelected: (action) {
                        if (action == 'edit') {
                          unawaited(_editHarvest(record));
                        } else {
                          unawaited(_deleteHarvest(record['id'] as String));
                        }
                      },
                      itemBuilder: (context) => const [
                        PopupMenuItem(value: 'edit', child: Text('Edit')),
                        PopupMenuItem(value: 'delete', child: Text('Delete')),
                      ],
                    )
                  : null,
            ),
          );
        }),
      ],
    );
  }

  Widget _cooperativePage() {
    if (widget.profile.role == 'FARMER') {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Verified cooperatives',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          ..._cooperatives.map((cooperative) {
            final id = cooperative['id'] as String;
            final existing = _memberships
                .cast<Map<String, dynamic>?>()
                .firstWhere(
                  (membership) => membership?['cooperativeId'] == id,
                  orElse: () => null,
                );
            final status = existing?['status'] as String?;
            return Card(
              child: ListTile(
                title: Text(cooperative['name'] as String),
                subtitle: Text(status ?? 'Verified cooperative'),
                trailing: status == null || status == 'REMOVED'
                    ? TextButton(
                        onPressed: _busy
                            ? null
                            : () => unawaited(_requestMembership(id)),
                        child: Text(
                          status == 'REMOVED' ? 'Request again' : 'Request',
                        ),
                      )
                    : null,
              ),
            );
          }),
          if (_cooperatives.isEmpty)
            const Text('No verified cooperatives are available.'),
        ],
      );
    }

    if (widget.profile.role == 'COOP_MANAGER') {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Create cooperative',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _cooperativeNameController,
            decoration: const InputDecoration(labelText: 'Cooperative name'),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _busy ? null : _createCooperative,
            child: const Text('Create'),
          ),
          const Divider(height: 32),
          Text(
            'Membership requests',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          ..._memberships
              .where((item) => item['membershipRole'] == 'MEMBER')
              .map((membership) {
                final user = membership['user'] as Map<String, dynamic>?;
                final cooperative =
                    membership['cooperative'] as Map<String, dynamic>;
                final status = membership['status'] as String;
                return Card(
                  child: ListTile(
                    title: Text(user?['fullName'] as String? ?? 'Farmer'),
                    subtitle: Text('${cooperative['name']} · $status'),
                    trailing: status == 'PENDING'
                        ? TextButton(
                            onPressed: _busy
                                ? null
                                : () => unawaited(
                                    _updateMembership(
                                      membership['id'] as String,
                                      'APPROVE',
                                    ),
                                  ),
                            child: const Text('Approve'),
                          )
                        : status == 'ACTIVE'
                        ? TextButton(
                            onPressed: _busy
                                ? null
                                : () => unawaited(
                                    _updateMembership(
                                      membership['id'] as String,
                                      'REMOVE',
                                    ),
                                  ),
                            child: const Text('Remove'),
                          )
                        : null,
                  ),
                );
              }),
        ],
      );
    }

    return const Center(
      child: Text('Cooperative management is not available for this role.'),
    );
  }

  Widget _verificationPage() {
    if (widget.profile.role != 'ADMIN') {
      return const Center(
        child: Text('Administrator verification tools only.'),
      );
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Pending accounts', style: Theme.of(context).textTheme.titleLarge),
        ..._users
            .where((user) => user['verificationStatus'] == 'PENDING')
            .map(
              (user) => Card(
                child: ListTile(
                  title: Text(user['fullName'] as String),
                  subtitle: Text('${user['email']} · ${user['role']}'),
                  trailing: PopupMenuButton<String>(
                    enabled: !_busy,
                    onSelected: (status) =>
                        unawaited(_verifyUser(user['id'] as String, status)),
                    itemBuilder: (context) => const [
                      PopupMenuItem(value: 'VERIFIED', child: Text('Verify')),
                      PopupMenuItem(value: 'REJECTED', child: Text('Reject')),
                    ],
                  ),
                ),
              ),
            ),
        if (_users.every((user) => user['verificationStatus'] != 'PENDING'))
          const Text('No pending accounts.'),
        const Divider(height: 32),
        Text(
          'Pending cooperatives',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        ..._cooperatives
            .where(
              (cooperative) => cooperative['verificationStatus'] == 'PENDING',
            )
            .map(
              (cooperative) => Card(
                child: ListTile(
                  title: Text(cooperative['name'] as String),
                  trailing: PopupMenuButton<String>(
                    enabled: !_busy,
                    onSelected: (status) => unawaited(
                      _verifyCooperative(cooperative['id'] as String, status),
                    ),
                    itemBuilder: (context) => const [
                      PopupMenuItem(value: 'VERIFIED', child: Text('Verify')),
                      PopupMenuItem(value: 'REJECTED', child: Text('Reject')),
                    ],
                  ),
                ),
              ),
            ),
      ],
    );
  }

  Widget _body() {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_error!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => unawaited(_initialLoad()),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }
    switch (_index) {
      case 0:
        return _homePage();
      case 1:
        return _harvestPage();
      case 2:
        return _cooperativePage();
      case 3:
        return _verificationPage();
      default:
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.person, size: 48),
              const SizedBox(height: 16),
              Text(widget.profile.fullName),
              Text(widget.profile.email),
              Text(widget.profile.role.replaceAll('_', ' ')),
            ],
          ),
        );
    }
  }

  @override
  void dispose() {
    _api.close();
    _quantityController.dispose();
    _cooperativeNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(_pages[_index].$1),
      actions: [
        IconButton(
          tooltip: 'Log out',
          onPressed: () => unawaited(widget.onSignOut()),
          icon: const Icon(Icons.logout),
        ),
        IconButton(
          tooltip: 'Refresh',
          onPressed: _busy ? null : () => unawaited(_initialLoad()),
          icon: const Icon(Icons.refresh),
        ),
      ],
    ),
    body: Column(
      children: [
        if (_busy) const LinearProgressIndicator(),
        if (_message != null)
          MaterialBanner(
            content: Text(_message!),
            actions: [
              TextButton(
                onPressed: () => setState(() => _message = null),
                child: const Text('Dismiss'),
              ),
            ],
          ),
        Expanded(child: _body()),
      ],
    ),
    bottomNavigationBar: NavigationBar(
      selectedIndex: _index,
      onDestinationSelected: (value) => setState(() => _index = value),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.grass), label: 'Harvests'),
        NavigationDestination(icon: Icon(Icons.groups), label: 'Cooperatives'),
        NavigationDestination(icon: Icon(Icons.verified_user), label: 'Review'),
        NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
      ],
    ),
  );
}
