import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../theme/app_theme.dart';
import '../widgets/content_widgets.dart';

enum _LocationType { venue, rail, air }

class _MapLocation {
  const _MapLocation({
    required this.number,
    required this.name,
    required this.note,
    required this.point,
    required this.type,
    required this.color,
  });

  final int number;
  final String name;
  final String note;
  final LatLng point;
  final _LocationType type;
  final Color color;
}

const _locations = [
  _MapLocation(
    number: 1,
    name: 'Adare Manor',
    note: 'Ryder Cup venue',
    point: LatLng(52.5646, -8.7822),
    type: _LocationType.venue,
    color: AppColors.moss,
  ),
  _MapLocation(
    number: 2,
    name: 'Adare village',
    note: 'Local services',
    point: LatLng(52.5612, -8.7955),
    type: _LocationType.venue,
    color: AppColors.moss,
  ),
  _MapLocation(
    number: 3,
    name: 'Limerick Colbert',
    note: 'Rail and proposed event shuttle',
    point: LatLng(52.6587, -8.6245),
    type: _LocationType.rail,
    color: AppColors.blue,
  ),
  _MapLocation(
    number: 4,
    name: 'Limerick Junction',
    note: 'Intercity rail and proposed event shuttle',
    point: LatLng(52.5006, -8.2001),
    type: _LocationType.rail,
    color: AppColors.blue,
  ),
  _MapLocation(
    number: 5,
    name: 'Shannon Airport',
    note: 'Regional airport',
    point: LatLng(52.702, -8.9248),
    type: _LocationType.air,
    color: AppColors.red,
  ),
];

class MapPage extends StatefulWidget {
  const MapPage({
    super.key,
    required this.showMapDetail,
    required this.onOpenTransport,
  });

  final bool showMapDetail;
  final VoidCallback onOpenTransport;

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final _visibleTypes = _LocationType.values.toSet();
  _MapLocation? _selectedLocation;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final sideBySide = constraints.maxWidth >= 980;
          final copy = _MapCopy(
            visibleTypes: _visibleTypes,
            onFilterChanged: _setTypeVisible,
            onOpenTransport: widget.onOpenTransport,
          );
          final map = _MapPanel(
            locations: _locations
                .where((item) => _visibleTypes.contains(item.type))
                .toList(),
            selectedLocation: _selectedLocation,
            showMapDetail: widget.showMapDetail,
            onLocationSelected: (item) =>
                setState(() => _selectedLocation = item),
          );

          if (sideBySide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(width: 380, child: SingleChildScrollView(child: copy)),
                Expanded(child: map),
              ],
            );
          }

          final phone = constraints.maxWidth < 600;
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: phone
                  ? [SizedBox(height: 540, child: map), copy]
                  : [copy, SizedBox(height: 620, child: map)],
            ),
          );
        },
      ),
    );
  }

  void _setTypeVisible(_LocationType type, bool visible) {
    setState(() {
      if (visible) {
        _visibleTypes.add(type);
      } else {
        _visibleTypes.remove(type);
        if (_selectedLocation?.type == type) _selectedLocation = null;
      }
    });
  }
}

class _MapCopy extends StatelessWidget {
  const _MapCopy({
    required this.visibleTypes,
    required this.onFilterChanged,
    required this.onOpenTransport,
  });

  final Set<_LocationType> visibleTypes;
  final void Function(_LocationType type, bool visible) onFilterChanged;
  final VoidCallback onOpenTransport;

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.sizeOf(context).width < 600;
    return Container(
      padding: EdgeInsets.fromLTRB(
        mobile ? 20 : 38,
        mobile ? 30 : 48,
        mobile ? 20 : 38,
        34,
      ),
      decoration: const BoxDecoration(
        border: Border(right: BorderSide(color: AppColors.stone)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Kicker('01 / Course and region'),
          const SizedBox(height: 12),
          Text(
            'FIND YOUR WAY TO ADARE.',
            style: mobile
                ? Theme.of(context).textTheme.displayMedium
                : Theme.of(
                    context,
                  ).textTheme.displayLarge?.copyWith(fontSize: 58),
          ),
          const SizedBox(height: 16),
          Text(
            'A working map of the venue, village and principal regional transport connections.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 34),
          const Divider(height: 3, thickness: 3, color: AppColors.ink),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 13),
            child: Kicker('Show on map'),
          ),
          _FilterRow(
            label: 'Venue and village',
            color: AppColors.moss,
            value: visibleTypes.contains(_LocationType.venue),
            onChanged: (value) => onFilterChanged(_LocationType.venue, value),
          ),
          _FilterRow(
            label: 'Rail connections',
            color: AppColors.blue,
            value: visibleTypes.contains(_LocationType.rail),
            onChanged: (value) => onFilterChanged(_LocationType.rail, value),
          ),
          _FilterRow(
            label: 'Airport',
            color: AppColors.red,
            value: visibleTypes.contains(_LocationType.air),
            onChanged: (value) => onFilterChanged(_LocationType.air, value),
          ),
          const SizedBox(height: 16),
          if (!mobile) ...[
            for (final location in _locations)
              _LocationIndexRow(location: location),
            const SizedBox(height: 22),
          ],
          TextButton(
            onPressed: onOpenTransport,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              foregroundColor: Theme.of(context).colorScheme.onSurface,
              textStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w900,
                decoration: TextDecoration.underline,
              ),
            ),
            child: const Text('CONTINUE TO TRANSPORT PLANNING →'),
          ),
        ],
      ),
    );
  }
}

class _FilterRow extends StatelessWidget {
  const _FilterRow({
    required this.label,
    required this.color,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final Color color;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Theme.of(context).dividerColor)),
      ),
      child: CheckboxListTile(
        value: value,
        onChanged: (next) => onChanged(next ?? false),
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: EdgeInsets.zero,
        dense: true,
        activeColor: Theme.of(context).colorScheme.primary,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        title: Row(
          children: [
            Container(
              width: 11,
              height: 11,
              decoration: BoxDecoration(
                color: color,
                border: Border.all(color: AppColors.ink, width: 2),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LocationIndexRow extends StatelessWidget {
  const _LocationIndexRow({required this.location});

  final _MapLocation location;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Theme.of(context).dividerColor)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 28,
            child: Text(
              '${location.number}',
              style: const TextStyle(fontWeight: FontWeight.w900),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              location.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 4,
            child: Text(
              location.note,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.end,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(fontSize: 10),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapPanel extends StatelessWidget {
  const _MapPanel({
    required this.locations,
    required this.selectedLocation,
    required this.showMapDetail,
    required this.onLocationSelected,
  });

  final List<_MapLocation> locations;
  final _MapLocation? selectedLocation;
  final bool showMapDetail;
  final ValueChanged<_MapLocation> onLocationSelected;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xFFC8C1B4),
      child: Padding(
        padding: EdgeInsets.all(
          MediaQuery.sizeOf(context).width < 600 ? 0 : 18,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 13),
              decoration: const BoxDecoration(
                color: AppColors.ink,
                border: Border(
                  bottom: BorderSide(color: AppColors.brass, width: 4),
                ),
              ),
              child: const Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'REGIONAL ORIENTATION',
                          style: TextStyle(
                            color: AppColors.paper,
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.3,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'COUNTY LIMERICK',
                          style: TextStyle(
                            color: AppColors.paper,
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '52.565° N   8.782° W',
                    style: TextStyle(
                      color: AppColors.paper,
                      fontSize: 9,
                      letterSpacing: .6,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Stack(
                children: [
                  Semantics(
                    label:
                        'Interactive regional map. Use touch or pointer gestures to pan and zoom.',
                    child: FlutterMap(
                      options: const MapOptions(
                        initialCenter: LatLng(52.59, -8.61),
                        initialZoom: 8.55,
                        interactionOptions: InteractionOptions(
                          flags:
                              InteractiveFlag.drag |
                              InteractiveFlag.pinchZoom |
                              InteractiveFlag.doubleTapZoom |
                              InteractiveFlag.scrollWheelZoom,
                        ),
                      ),
                      children: [
                        if (showMapDetail)
                          TileLayer(
                            urlTemplate:
                                'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            userAgentPackageName: 'ie.adare.fieldguide',
                          ),
                        PolylineLayer(
                          polylines: [
                            Polyline(
                              points: const [
                                LatLng(52.6587, -8.6245),
                                LatLng(52.601, -8.702),
                                LatLng(52.5646, -8.7822),
                              ],
                              color: AppColors.blue,
                              strokeWidth: 3,
                            ),
                          ],
                        ),
                        MarkerLayer(
                          markers: [
                            for (final location in locations)
                              Marker(
                                point: location.point,
                                width: 42,
                                height: 42,
                                child: Semantics(
                                  button: true,
                                  label:
                                      '${location.number}. ${location.name}. ${location.note}',
                                  child: GestureDetector(
                                    onTap: () => onLocationSelected(location),
                                    child: Center(
                                      child: _NumberMarker(location: location),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (selectedLocation != null)
                    Positioned(
                      top: 12,
                      left: 12,
                      right: 12,
                      child: Semantics(
                        liveRegion: true,
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Theme.of(context).scaffoldBackgroundColor,
                            border: Border.all(color: AppColors.ink, width: 2),
                          ),
                          child: Row(
                            children: [
                              _NumberMarker(location: selectedLocation!),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      selectedLocation!.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                    Text(
                                      selectedLocation!.note,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Container(
              color: AppColors.ink,
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
              child: const Row(
                children: [
                  Expanded(
                    child: Text(
                      'MAP DATA © OPENSTREETMAP CONTRIBUTORS',
                      style: TextStyle(
                        color: AppColors.paper,
                        fontSize: 8,
                        letterSpacing: .6,
                      ),
                    ),
                  ),
                  Text(
                    'LOCATIONS INDICATIVE',
                    style: TextStyle(
                      color: AppColors.paper,
                      fontSize: 8,
                      letterSpacing: .6,
                    ),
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

class _NumberMarker extends StatelessWidget {
  const _NumberMarker({required this.location});

  final _MapLocation location;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      color: location.color,
      foregroundDecoration: BoxDecoration(
        border: Border.all(color: AppColors.ink, width: 3),
      ),
      child: Text(
        '${location.number}',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}
