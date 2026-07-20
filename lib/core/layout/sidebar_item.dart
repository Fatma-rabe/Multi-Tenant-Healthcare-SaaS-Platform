import 'package:flutter/material.dart';

class SidebarItem {
  final String title;
  final IconData icon;
  final String route;
  final bool isComingSoon;

  const SidebarItem({
    required this.title,
    required this.icon,
    required this.route,
    this.isComingSoon = false,
  });
}

const List<SidebarItem> dynamicSidebarConfig = [
  SidebarItem(title: 'Overview', icon: Icons.dashboard, route: '/overview'),
  SidebarItem(title: 'Clinics Management', icon: Icons.local_hospital, route: '/clinics'),
  SidebarItem(title: 'Patients Directory', icon: Icons.people, route: '/patients'),
  SidebarItem(title: 'Bookings Ledger', icon: Icons.book, route: '/bookings'),
  SidebarItem(title: 'Financial Reports', icon: Icons.monetization_on, route: '/financials'),
  SidebarItem(title: 'Laboratories', icon: Icons.science, route: '/labs', isComingSoon: true),
  SidebarItem(title: 'Pharmacies', icon: Icons.local_pharmacy, route: '/pharmacies', isComingSoon: true),
];
