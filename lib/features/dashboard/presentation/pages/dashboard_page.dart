import 'package:flutter/material.dart';
import 'package:flutter_task_app/common/constants/app_color.dart';
import 'package:flutter_task_app/features/auth/presentation/pages/logout__loading_page.dart';
import 'package:flutter_task_app/features/task/presentation/pages/create_task_page.dart';
import '../../../auth/data/repositories/auth_repository.dart';
import '../../../task/data/repositories/task_repository.dart';
import '../../../task/data/models/task_models.dart';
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
  List<TaskModel> _allTasks = [];
  bool _isLoading = true;
  String? _error;
  int _bottomIndex = 0;
  String _selectedStatus = 'Semua';

  final Set<String> _expanded = {'current'};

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
      final stats = await _taskRepository.getTaskStats();
      final allTasks = await _taskRepository.getAllTasks();
      setState(() {
        _stats = stats;
        _allTasks = allTasks;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  Future<void> _logout() async {
    final confirm = await CustomDialog.showLogoutConfirm(context);
    if (confirm == true) {
      await TokenStorage.clearToken();
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LogoutLoadingPage()),
        (route) => false,
      );
    }
  }

  List<TaskModel> get _filteredTasks {
    if (_selectedStatus == 'Semua') return _allTasks;
    return _allTasks.where((t) => t.status == _selectedStatus).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _error != null
            ? _buildError()
            : RefreshIndicator(
                onRefresh: _loadDashboard,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
                  children: [
                    _buildHeader(),
                    const SizedBox(height: 16),
                    _buildSearchFilter(),
                    const SizedBox(height: 20),
                    _buildTabs(),
                    const SizedBox(height: 16),
                    _buildStatusSection('Task Aktif', 'current', [
                      _StatusRow(
                        'Queue',
                        _stats!.queue,
                        Icons.inbox_outlined,
                        Colors.grey,
                        _percent(_stats!.queue),
                      ),
                      _StatusRow(
                        'In Progress',
                        _stats!.inProgress,
                        Icons.autorenew,
                        Colors.blue,
                        _percent(_stats!.inProgress),
                      ),
                      _StatusRow(
                        'Submitted',
                        _stats!.submitted,
                        Icons.send_outlined,
                        Colors.orange,
                        _percent(_stats!.submitted),
                      ),
                    ]),
                    const SizedBox(height: 16),
                    _buildStatusSection('Menunggu Keputusan', 'pending', [
                      _StatusRow(
                        'Review',
                        _stats!.review,
                        Icons.rate_review_outlined,
                        Colors.purple,
                        _percent(_stats!.review),
                      ),
                    ]),
                    const SizedBox(height: 16),
                    _buildStatusSection('Selesai', 'done', [
                      _StatusRow(
                        'Approved',
                        _stats!.approved,
                        Icons.check_circle_outline,
                        Colors.green,
                        _percent(_stats!.approved),
                      ),
                      _StatusRow(
                        'Rejected',
                        _stats!.rejected,
                        Icons.cancel_outlined,
                        Colors.red,
                        _percent(_stats!.rejected),
                      ),
                    ]),
                    const SizedBox(height: 16),

                    Text(
                      _selectedStatus == 'Semua'
                          ? 'Semua Task'
                          : 'Task: $_selectedStatus',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildTaskList(),

                    const SizedBox(height: 80),
                  ],
                ),
              ),
      ),
      floatingActionButton: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.primary,
          border: Border.all(color: const Color(0xFFF3F4F6), width: 4),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.4),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () async {
            final created = await Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CreateTaskPage()),
            );
            if (created == true) {
              _loadDashboard();
            }
          },
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: const Icon(Icons.add, color: Colors.white, size: 26),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  double _percent(int value) {
    if (_stats!.total == 0) return 0;
    return value / _stats!.total;
  }

  Widget _buildError() {
    return ListView(
      children: [
        const SizedBox(height: 120),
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

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.black87,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.task_alt, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Text(
            'Task Management Willy',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        _iconBadge(Icons.notifications_outlined, _stats?.submitted ?? 0),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: _logout,
          child: const CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFFE5E7EB),
            child: Icon(Icons.logout, size: 18, color: Colors.black54),
          ),
        ),
      ],
    );
  }

  Widget _iconBadge(IconData icon, int count) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(icon, size: 20, color: Colors.black54),
          if (count > 0)
            Positioned(
              top: 6,
              right: 6,
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                  color: Colors.orange,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$count',
                  style: const TextStyle(fontSize: 8, color: Colors.white),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSearchFilter() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Row(
              children: [
                Icon(Icons.search, size: 20, color: Colors.black38),
                SizedBox(width: 8),
                Text('Cari task...', style: TextStyle(color: Colors.black38)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Row(
            children: [
              Icon(Icons.tune, size: 18),
              SizedBox(width: 6),
              Text('Filter'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTabs() {
    final statuses = [
      ('Semua', _stats!.total, Colors.black87),
      ('Queue', _stats!.queue, Colors.grey),
      ('In Progress', _stats!.inProgress, Colors.blue),
      ('Submitted', _stats!.submitted, Colors.orange),
      ('Review', _stats!.review, Colors.purple),
      ('Approved', _stats!.approved, Colors.green),
      ('Rejected', _stats!.rejected, Colors.red),
    ];

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: statuses.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final (label, count, color) = statuses[index];
          final isSelected = _selectedStatus == label;

          return GestureDetector(
            onTap: () {
              setState(() => _selectedStatus = label);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? color : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: isSelected ? color : Colors.black12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : Colors.black87,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.white.withValues(alpha: 0.25)
                          : color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '$count',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.white : color,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _tabItem(String text, bool active) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style: TextStyle(
            fontWeight: active ? FontWeight.bold : FontWeight.normal,
            color: active ? Colors.black : Colors.black45,
          ),
        ),
        const SizedBox(height: 6),
        if (active) Container(width: 60, height: 2, color: Colors.deepPurple),
      ],
    );
  }

  Widget _buildStatusSection(String title, String key, List<_StatusRow> rows) {
    final isExpanded = _expanded.contains(key);
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              setState(() {
                if (isExpanded) {
                  _expanded.remove(key);
                } else {
                  _expanded.add(key);
                }
              });
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(
                    isExpanded ? Icons.expand_more : Icons.chevron_right,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(children: rows.map(_buildRow).toList()),
            ),
        ],
      ),
    );
  }

  Widget _buildRow(_StatusRow row) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 46,
            child: Text(
              '${(row.percent * 100).toStringAsFixed(0)}%',
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ),
          Icon(row.icon, size: 18, color: row.color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(row.label, style: const TextStyle(fontSize: 13)),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: row.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${row.value}',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: row.color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskList() {
    final tasks = _filteredTasks;

    if (tasks.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Center(
          child: Text(
            _selectedStatus == 'Semua'
                ? 'Belum ada task'
                : 'Tidak ada task berstatus $_selectedStatus',
            style: const TextStyle(color: Colors.black45),
          ),
        ),
      );
    }

    return Column(
      children: tasks.map((task) {
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      task.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black45,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: _statusColor(task.status).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  task.status,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: _statusColor(task.status),
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Queue':
        return Colors.grey;
      case 'In Progress':
        return Colors.blue;
      case 'Submitted':
        return Colors.orange;
      case 'Review':
        return Colors.purple;
      case 'Approved':
        return Colors.green;
      case 'Rejected':
        return Colors.red;
      default:
        return Colors.black;
    }
  }

  Widget _buildBottomNav() {
    final items = [
      (Icons.search, 0),
      (Icons.description_outlined, 1),
      (Icons.calendar_today_outlined, 3),
      (Icons.person_outline, 4),
    ];

    return BottomAppBar(
      color: const Color(0xD5FFFFFF),
      shape: const CircularNotchedRectangle(),
      notchMargin: 16,
      height: 64,
      padding: EdgeInsets.zero,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navIcon(items[0].$1, items[0].$2),
          _navIcon(items[1].$1, items[1].$2),
          const SizedBox(width: 40),
          _navIcon(items[2].$1, items[2].$2),
          _navIcon(items[3].$1, items[3].$2),
        ],
      ),
    );
  }

  Widget _navIcon(IconData icon, int index) {
    final active = _bottomIndex == index;
    return InkWell(
      onTap: () => setState(() => _bottomIndex = index),
      child: Icon(
        icon,
        size: 24,
        color: active ? Colors.black : Colors.black38,
      ),
    );
  }
}

class _StatusRow {
  final String label;
  final int value;
  final IconData icon;
  final Color color;
  final double percent;
  _StatusRow(this.label, this.value, this.icon, this.color, this.percent);
}
