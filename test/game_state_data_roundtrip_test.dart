import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/data/bill.dart';
import 'package:sustainaville/data/campaign.dart';
import 'package:sustainaville/data/character.dart';
import 'package:sustainaville/data/constituency.dart';
import 'package:sustainaville/data/lobbying_group.dart';
import 'package:sustainaville/data/party.dart';
import 'package:sustainaville/data/representative.dart';
import 'package:sustainaville/state/game_state_data.dart';

void main() {
  test('GameSatateData survives a JSON round trip (save/load)', () {
    const design = ChararcterDesign(
      body: 'body_01',
      hair: 'bob',
      hairColor: 'brown',
      eyes: 'eyes_blue',
      clothes: 'suit',
      hat: 'beanie_blue',
    );
    const leader = Character(id: 'c1', name: 'Ada', design: design);

    const state = GameSatateData(
      status: GameStatus.ready,
      creationPhase: GameCreationPhase.parties,
      view: GameView(type: GameViewType.bills, typeId: 'r1'),
      representatives: [
        Representative(
          id: 'r1',
          name: 'Robin',
          design: design,
          partyId: 'p1',
          constituencyId: 'k1',
          lobbyingGroupIds: ['l1'],
          supportBase: ['farmers'],
          ideals: ['clean air'],
          goals: 'Pass the solar bill',
          previousOccupation: 'Teacher',
          education: 'MSc',
          personalBackground: 'Grew up by the river',
          personalityTraits: ['stubborn'],
          strengths: ['speeches'],
          weaknesses: ['patience'],
        ),
      ],
      constituencies: [
        Constituency(
          id: 'k1',
          name: 'Greenwood',
          geographicalArea: 'rural',
          economy: 'farming',
          demography: 'older',
          keyIssues: ['water'],
        ),
      ],
      lobbyingGroups: [
        LobbyingGroup(
          id: 'l1',
          name: 'Sun Co-op',
          agenda: 'solar',
          areasOfInfluence: 'energy',
          leader: leader,
          officeStyle: 'eco',
          supportBase: ['installers'],
          influenceLevel: 'high',
          financialStrength: 'medium',
        ),
      ],
      parties: [
        Party(
          id: 'p1',
          name: 'Greens',
          ideologicalStance: 'left',
          leader: leader,
          officeStyle: 'eco',
          keyPolicies: ['solar'],
          supportBase: ['youth'],
        ),
      ],
      bills: [
        Bill(
          id: 'b1',
          name: 'Solar Roofs Act',
          description: 'Panels on schools',
          sponsorId: 'r1',
          suggestedAmendments: ['add batteries'],
          amendments: ['add batteries'],
          votedFor: ['r1'],
          votedAgainst: [],
        ),
      ],
      constituency: 50,
      publicOpinion: 42.5,
      funds: 10,
      sustainabiliyScore: 3,
      greenScore: 7,
      history: ['hello'],
      campaigns: [Campaign(id: 'cp1', name: 'Rally', description: 'Town hall', result: 'ok', amount: 5)],
    );

    final restored = GameSatateData.fromJson(jsonDecode(jsonEncode(state.toJson())) as Map<String, dynamic>);
    expect(restored, state);
  });
}
