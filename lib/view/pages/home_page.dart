import 'package:flutter/material.dart';
import 'package:meter_user/view/pages/meter_box_registration_page.dart';
import 'package:provider/provider.dart';
import 'package:meter_user/constants/colors.dart';
import 'package:meter_user/constants/dimens.dart';
import 'package:meter_user/constants/strings.dart';
import 'package:meter_user/blocs/home_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<HomeBloc>(
      create: (_) => HomeBloc(),
      child: const Scaffold(
        backgroundColor: kBackgroundColor,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TopBarView(),
                SizedBox(height: 24),
                GreetingHeaderView(),
                SizedBox(height: 24),
                MeterBoxesCardView(),
                SizedBox(height: 20),
                AppliancePortfolioCardView(),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Top Bar Section (User Avatar + Brand Title + Notifications)
class TopBarView extends StatelessWidget {
  const TopBarView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<HomeBloc>();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: kPrimaryColor.withValues(alpha: 0.1),
                border: Border.all(color: kBorderLightColor, width: 1),
              ),
              child: const ClipOval(
                child: Icon(
                  Icons.person_rounded,
                  color: kPrimaryColor,
                  size: 26,
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              kBrandEnergyFlow,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: kPrimaryColor,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        IconButton(
          onPressed: () => bloc.onTapNotification(),
          icon: const Icon(
            Icons.notifications_none_rounded,
            color: kPrimaryColor,
            size: 26,
          ),
        ),
      ],
    );
  }
}

// Greeting Header Section
class GreetingHeaderView extends StatelessWidget {
  const GreetingHeaderView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          kGoodMorningUser,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: kTextPrimaryColor,
            letterSpacing: -0.5,
          ),
        ),
        SizedBox(height: 6),
        Text(
          kEnergyUsageSummary,
          style: TextStyle(
            fontSize: 14,
            color: kTextSecondaryColor,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

// My Meter Boxes Card View
class MeterBoxesCardView extends StatelessWidget {
  const MeterBoxesCardView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<HomeBloc>();
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(kRadiusLarge),
        border: Border.all(color: kBorderLightColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: kMeterBoxIconBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.electric_meter_outlined,
                      color: kBadgeGreenText,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        kMyMeterBoxes,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: kTextPrimaryColor,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        kMetersRegistered,
                        style: TextStyle(
                          fontSize: 13,
                          color: kTextSecondaryColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              IconButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => MeterBoxRegistrationPage(),
                  ),
                ),
                icon: const Icon(
                  Icons.add_circle_outline_rounded,
                  color: kPrimaryColor,
                  size: 26,
                ),
                tooltip: 'Register New Meter',
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Meter Item 1
          _buildMeterTile(context, title: kMeter1Title, status: kStatusActive),

          const SizedBox(height: 10),

          // Meter Item 2
          _buildMeterTile(context, title: kMeter2Title, status: kStatusActive),

          const SizedBox(height: 14),

          // View All & Register Button
          SizedBox(
            width: double.infinity,
            height: 46,
            child: OutlinedButton(
              onPressed: () => bloc.onTapViewAllMeters(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: kPrimaryColor,
                side: const BorderSide(color: kBorderColor, width: 1.2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(kRadiusMedium),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    kViewAllAndRegister,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: kPrimaryColor,
                    ),
                  ),
                  SizedBox(width: 6),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: kPrimaryColor,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMeterTile(BuildContext context, {required String title, required String status}) {
    final bloc = context.read<HomeBloc>();
    return GestureDetector(
      onTap: () => bloc.onTapMeterItem(context, title),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: kApplianceCardBg,
          borderRadius: BorderRadius.circular(kRadiusMedium),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: kTextPrimaryColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  status,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: kBadgeGreenText,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
            const Icon(
              Icons.check_circle_outline_rounded,
              color: kTextSlate,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }
}

// Household Appliance Portfolio Card View
class AppliancePortfolioCardView extends StatelessWidget {
  const AppliancePortfolioCardView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<HomeBloc>();
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(kRadiusLarge),
        border: Border.all(color: kBorderLightColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    kHouseholdAppliancePortfolio,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: kTextPrimaryColor,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    kAppliancesLogged,
                    style: TextStyle(fontSize: 12, color: kTextSecondaryColor),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () => bloc.onTapManageDevices(),
                child: const Text(
                  kManageDevices,
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: kPrimaryColor,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Appliance Cards Row
          Row(
            children: [
              Expanded(
                child: _buildApplianceCard(
                  icon: Icons.ac_unit_rounded,
                  title: kAirConditioner,
                  location: kLivingRoom,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildApplianceCard(
                  icon: Icons.kitchen_rounded,
                  title: kRefrigerator,
                  location: kKitchen,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildApplianceCard({
    required IconData icon,
    required String title,
    required String location,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kApplianceCardBg,
        borderRadius: BorderRadius.circular(kRadiusMedium),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: kPrimaryColor, size: 24),
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: kStatusDotGreen,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: kTextPrimaryColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            location,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: kTextSecondaryColor,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
