import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/leaderboard_entry.dart';
import '../../domain/usecases/search_users.dart';
import '../../domain/usecases/send_friend_request.dart';

class SocialsSearchModal extends StatefulWidget {
  const SocialsSearchModal({super.key});
  @override
  State<SocialsSearchModal> createState() => _SocialsSearchModalState();
}

class _SocialsSearchModalState extends State<SocialsSearchModal> {
  final TextEditingController _searchController = TextEditingController();
  List<LeaderboardEntry> _results = [];
  bool _isLoading = false;
  final Set<String> _sendingRequestIds = <String>{};
  final Set<String> _sentRequestIds = <String>{};
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _search(String value) async {
    final query = value.trim();
    if (query.isEmpty) {
      setState(() {
        _results = [];
        _isLoading = false;
      });
      return;
    }
    setState(() {
      _isLoading = true;
    });
    try {
      final searchUsers = context.read<SearchUsers>();
      final results = await searchUsers(query);
      if (!mounted) return;
      setState(() {
        _results = results;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _results = [];
        _isLoading = false;
      });
    }
  }

  Future<void> _sendFriendRequest(LeaderboardEntry user) async {
    if (_sendingRequestIds.contains(user.id) ||
        _sentRequestIds.contains(user.id)) {
      return;
    }
    setState(() {
      _sendingRequestIds.add(user.id);
    });
    try {
      final sendFriendRequest = context.read<SendFriendRequest>();
      await sendFriendRequest(user.id);
      if (!mounted) return;
      setState(() {
        _sendingRequestIds.remove(user.id);
        _sentRequestIds.add(user.id);
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _sendingRequestIds.remove(user.id);
      });
    }
  }

  Widget _buildAvatar(String avatarUrl) {
    if (avatarUrl.isNotEmpty) {
      return ClipOval(
        child: Image.network(
          avatarUrl,
          width: 44,
          height: 44,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => _defaultAvatar(),
        ),
      );
    }
    return _defaultAvatar();
  }

  Widget _defaultAvatar() {
    return Container(
      width: 44,
      height: 44,
      decoration: const BoxDecoration(
        color: Color(0xFF86A9CE),
        shape: BoxShape.circle,
      ),
      child: const Icon(Icons.person_outline, color: Colors.white, size: 22),
    );
  }

  Widget _buildResultsContent() {
    final hasQuery = _searchController.text.trim().isNotEmpty;
    if (!hasQuery) {
      return Center(
        child: Text(
          'Start typing to search users',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white.withOpacity(0.55),
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_results.isEmpty) {
      return Center(
        child: Text(
          'No users found',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white.withOpacity(0.55),
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }
    return ListView.separated(
      itemCount: _results.length,
      separatorBuilder: (_, _) =>
          Divider(color: Colors.white.withOpacity(0.08), height: 18),
      itemBuilder: (context, index) {
        final user = _results[index];
        final isSending = _sendingRequestIds.contains(user.id);
        final isSent = _sentRequestIds.contains(user.id);
        return Row(
          children: [
            _buildAvatar(user.avatarUrl),
            const Gap(12),
            Expanded(
              child: Text(
                user.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: isSending || isSent
                  ? null
                  : () => _sendFriendRequest(user),
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: isSending
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : isSent
                    ? const Icon(
                        Icons.check_circle_outline,
                        color: Colors.white,
                        size: 22,
                      )
                    : SvgPicture.asset(
                        'assets/icons/add_icon.svg',
                        width: 22,
                        height: 22,
                        fit: BoxFit.contain,
                      ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final modalColor = const Color(0xFF020B18).withOpacity(0.78);
    return Material(
      type: MaterialType.transparency,
      child: Align(
        alignment: const Alignment(0, -0.02),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 58,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: modalColor,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        autofocus: true,
                        onChanged: _search,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                        cursorColor: Colors.white,
                        decoration: InputDecoration(
                          hintText: 'Search Friends',
                          hintStyle: TextStyle(
                            color: Colors.white.withOpacity(0.55),
                            fontSize: 16,
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    SvgPicture.asset(
                      'assets/icons/search_icon.svg',
                      width: 24,
                      height: 24,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
              ),
              const Gap(16),
              Container(
                width: double.infinity,
                height: 260,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 18,
                ),
                decoration: BoxDecoration(
                  color: modalColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: _buildResultsContent(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
