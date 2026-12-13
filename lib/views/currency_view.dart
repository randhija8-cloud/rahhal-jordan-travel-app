import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/currency_controller.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/section_header.dart';
import 'package:rahhal/widgets/sort_chip.dart';
import 'package:rahhal/widgets/surface_card.dart';

class CurrencyView extends StatefulWidget {
  const CurrencyView({super.key});

  @override
  State<CurrencyView> createState() => _CurrencyViewState();
}

class _CurrencyViewState extends State<CurrencyView> {
  late final TextEditingController _amount;

  @override
  void initState() {
    super.initState();
    _amount = TextEditingController(
      text: context.read<CurrencyController>().amount.round().toString(),
    );
  }

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  Widget _chips(
    BuildContext context,
    CurrencyController c,
    String selected,
    ValueChanged<String> onPick,
  ) {
    return SizedBox(
      height: 10.8.w,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: c.currencies.length,
        separatorBuilder: (_, __) => SizedBox(width: 2.1.w),
        itemBuilder: (_, i) {
          final cur = c.currencies[i];
          return SortChip(
            label: cur.code,
            selected: cur.code == selected,
            onTap: () => onPick(cur.code),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.watch<CurrencyController>();
    return AppPageScaffold(
      title: 'Currency',
      children: [
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Amount', style: context.caption),
              SizedBox(height: 1.5.w),
              TextField(
                controller: _amount,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                style: TextStyle(
                  fontSize: 23.1.sp,
                  fontWeight: FontWeight.w800,
                  color: context.textPrimary,
                ),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: '0',
                ),
                onChanged: (v) => context
                    .read<CurrencyController>()
                    .setAmount(double.tryParse(v) ?? 0),
              ),
              SizedBox(height: 2.1.w),
              Text('From', style: context.caption),
              SizedBox(height: 2.1.w),
              _chips(context, c, c.from, c.setFrom),
            ],
          ),
        ),
        SizedBox(height: 3.w),
        Center(
          child: IconButton.filledTonal(
            tooltip: 'Swap currencies',
            onPressed: c.swap,
            icon: const Icon(Icons.swap_vert_rounded),
          ),
        ),
        SizedBox(height: 3.w),
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Converted', style: context.caption),
              SizedBox(height: 1.5.w),
              Text(
                '${c.toCurrency.symbol} ${Formatters.money(c.result)}',
                style: TextStyle(
                  fontSize: 26.2.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.terracotta,
                ),
              ),
              SizedBox(height: 1.w),
              Text(c.toCurrency.name, style: context.caption),
              SizedBox(height: 0.5.w),
              Text(
                '1 ${c.from} = ${c.rate.toStringAsFixed(3)} ${c.to}',
                style: context.body,
              ),
              SizedBox(height: 3.7.w),
              Text('To', style: context.caption),
              SizedBox(height: 2.1.w),
              _chips(context, c, c.to, c.setTo),
            ],
          ),
        ),
        SectionHeader(
          title: 'Typical prices',
          padding: EdgeInsetsDirectional.fromSTEB(0, 7.1.w, 0, 2.1.w),
        ),
        SurfaceCard(
          padding: EdgeInsets.symmetric(horizontal: 4.6.w, vertical: 1.5.w),
          child: Column(
            children: [
              for (final jd in const [5, 10, 25, 50, 100]) ...[
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 3.w),
                  child: Row(
                    children: [
                      Text(Formatters.jd(jd), style: context.title),
                      const Spacer(),
                      Text(
                        '${c.toCurrency.symbol} ${Formatters.money(c.fromJod(jd.toDouble()))}',
                        style: context.body,
                      ),
                    ],
                  ),
                ),
                if (jd != 100) Divider(height: 0.3.w, color: context.hairline),
              ],
            ],
          ),
        ),
        SizedBox(height: 4.1.w),
        Text(
          'Sample rates for planning only. Check a live rate before you exchange money.',
          style: context.caption,
        ),
      ],
    );
  }
}
