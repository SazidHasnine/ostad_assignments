import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initializing ScreenUtil with a standard mobile design canvas size
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Student Profile App',
          theme: ThemeData(
            primaryColor: const Color(0xFF3F51B5),
            scaffoldBackgroundColor: const Color(0xFFF9F9FB),
          ),
          home: const StudentProfileScreen(),
        );
      },
    );
  }
}

class StudentProfileScreen extends StatefulWidget {
  const StudentProfileScreen({super.key});

  @override
  State<StudentProfileScreen> createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends State<StudentProfileScreen> {
  bool _isLoading = true;

  // Student mock data
  final String _studentName = 'Mike Rack';
  final String _studentId = 'STU-2025-0042';
  final String _department = 'Computer Science & Engineering';

  @override
  void initState() {
    super.initState();
    _simulateLoading();
  }

  // Simulates fetching data/loading screen asset state for 2.5 seconds
  void _simulateLoading() async {
    await Future.delayed(const Duration(milliseconds: 2500));
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  // Helper method to display the custom Details Dialog
  void _showDetailsDialog() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.school, color: const Color(0xFF3F51B5), size: 24.sp),
                    SizedBox(width: 10.w),
                    Text(
                      'Student Details',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                _buildDialogRow(Icons.person, 'Name', _studentName),
                SizedBox(height: 12.h),
                _buildDialogRow(Icons.badge, 'ID', _studentId),
                SizedBox(height: 12.h),
                _buildDialogRow(Icons.apartment, 'Dept', _department),
                SizedBox(height: 20.h),
                Align(
                  alignment: Alignment.bottomRight,
                  key: const Key('dialog_close_alignment'),
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      'Close',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: const Color(0xFF3F51B5),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Reusable row for the student metadata layout in the dialog
  Widget _buildDialogRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16.sp, color: const Color(0xFF3F51B5)),
        SizedBox(width: 8.w),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: TextStyle(fontSize: 13.sp, color: Colors.black87),
              children: [
                TextSpan(
                  text: '$label: ',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: value),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Custom persistent SnackBar confirmation styling
  void _showSuccessSnackbar() {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF2C2D35),
        behavior: SnackBarBehavior.fixed,
        content: Row(
          children: [
            Text(
              '$_studentName marked as Present ',
              style: TextStyle(color: Colors.white, fontSize: 13.sp),
            ),
            Icon(Icons.check_box, color: Colors.green, size: 16.sp),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Student Profile',
          style: TextStyle(color: Colors.white, fontSize: 18.sp, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF3F51B5),
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
        child: Align(
          alignment: Alignment.topCenter,
          child: _isLoading ? _buildShimmerLoading() : _buildProfileCard(),
        ),
      ),
    );
  }

  // UI Component: Shimmer Loading Skeleton
  Widget _buildShimmerLoading() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: double.infinity,
        height: 280.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
    );
  }

  // UI Component: Profile Card Base Layout
  Widget _buildProfileCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // CircleAvatar containing a Badge status
          Badge(
            label: const Text('New'),
            backgroundColor: Colors.redAccent,
            alignment: const Alignment(0.7, -0.9),
            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
            child: CircleAvatar(
              radius: 40.r,
              backgroundColor: const Color(0xFFC5CAE9),
              child: Icon(
                Icons.person,
                size: 45.sp,
                color: const Color(0xFF3F51B5),
              ),
            ),
          ),
          SizedBox(height: 16.h),

          // Identity Text Details
          Text(
            _studentName,
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: const Color(0xFF1A237E)),
          ),
          SizedBox(height: 4.h),
          Text(
            'ID: $_studentId',
            style: TextStyle(fontSize: 13.sp, color: Colors.grey[600]),
          ),
          SizedBox(height: 4.h),
          Text(
            _department,
            style: TextStyle(fontSize: 12.sp, color: Colors.grey[500]),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 24.h),

          // Interactivity CTA Action Buttons
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF3F51B5),
              foregroundColor: Colors.white,
              minimumSize: Size(double.infinity, 44.h),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
              elevation: 0,
            ),
            onPressed: _showDetailsDialog,
            icon: Icon(Icons.info_outline, size: 16.sp),
            label: Text('View Details', style: TextStyle(fontSize: 14.sp)),
          ),
          SizedBox(height: 10.h),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.green[700],
              side: BorderSide(color: Colors.green[600]!, width: 1),
              minimumSize: Size(double.infinity, 44.h),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
            ),
            onPressed: _showSuccessSnackbar,
            icon: Icon(Icons.check_circle_outline, size: 16.sp),
            label: Text('Mark Present', style: TextStyle(fontSize: 14.sp)),
          ),
        ],
      ),
    );
  }
}