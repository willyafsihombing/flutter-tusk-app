import 'package:flutter/material.dart';
import '../../../auth/data/repositories/auth_repository.dart';
import '../../../task/data/repositories/task_repository.dart';
import '../../../task/data/models/task_models.dart';
import '../../../../common/constants/app_color.dart';
import '../../../../common/widgets/custom_dialog.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../../common/utils/token_storage.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final _taskRepository = TaskRepository();
  final _authRepository = AuthRepository();

  TaskStatsModel? _stats;
  int _employeeCount = 0;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadDashboard();
  }

  Future<void> _loadDashboard() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final stats = await _taskRepository
          .getTaskStats(); // 1️⃣ ambil statistik TASK

      int employeeCount = 0;
      try {
        final employees = await _authRepository
            .getEmployees(); // 2️⃣ ambil daftar USER
        employeeCount = employees.length; // hitung jumlahnya
      } catch (_) {
        // kalau gagal (403 karena bukan Admin/Staff), diamkan saja, employeeCount tetap 0
      }

      setState(() {
        _stats = stats; // simpan data task
        _employeeCount = employeeCount; // simpan jumlah user
        _isLoading = false;
      });
    } catch (e) {
      // ini cuma nangkep error dari getTaskStats() (baris 1), BUKAN dari getEmployees()
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  Future<void> _logout() async {
    final confirm = await CustomDialog.showConfirm(
      context,
      'Yakin ingin logout?',
    );
    if (confirm == true) {
      await TokenStorage.clearToken();
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: _logout),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadDashboard,
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _error != null
            ? _buildError()
            : _buildContent(),
      ),
    );
  }

  Widget _buildError() {
    return ListView(
      children: [
        const SizedBox(height: 100),
        Center(
          child: Column(
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 12),
              Text(_error ?? 'Terjadi kesalahan'),
              const SizedBox(height: 12),
              TextButton(
                onPressed: _loadDashboard,
                child: const Text('Coba lagi'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildContent() {
    final stats = _stats!;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: _StatCard(
                label: 'Total Task',
                value: stats.total,
                icon: Icons.task_alt,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                label: 'Karyawan',
                value: _employeeCount,
                icon: Icons.people_outline,
                color: AppColors.secondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          'Status Task',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.3,
          children: [
            _StatCard(
              label: 'Queue',
              value: stats.queue,
              icon: Icons.inbox_outlined,
              color: Colors.grey,
            ),
            _StatCard(
              label: 'In Progress',
              value: stats.inProgress,
              icon: Icons.autorenew,
              color: Colors.blue,
            ),
            _StatCard(
              label: 'Submitted',
              value: stats.submitted,
              icon: Icons.send_outlined,
              color: Colors.orange,
            ),
            _StatCard(
              label: 'Review',
              value: stats.review,
              icon: Icons.rate_review_outlined,
              color: Colors.purple,
            ),
            _StatCard(
              label: 'Approved',
              value: stats.approved,
              icon: Icons.check_circle_outline,
              color: Colors.green,
            ),
            _StatCard(
              label: 'Rejected',
              value: stats.rejected,
              icon: Icons.cancel_outlined,
              color: Colors.red,
            ),
          ],
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final int value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 6),
          Text(
            '$value',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
