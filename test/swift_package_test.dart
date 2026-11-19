import 'dart:io';

import 'package:test/test.dart';
import 'package:xcodeproj/xcodeproj.dart';

void main() {
  late Directory tempDir;
  late XCodeProj project;

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('xcodeproj_spm_');
    final projDir = Directory('${tempDir.path}/Runner.xcodeproj')
      ..createSync();
    File('${projDir.path}/project.pbxproj').writeAsStringSync(_pbxprojWithSpm);
    project = XCodeProj(projDir.path);
  });

  tearDown(() {
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  });

  test('iterates objects that include Swift package references', () {
    final objects = project.objects.toList();
    expect(
      objects.whereType<XCLocalSwiftPackageReference>(),
      hasLength(1),
    );
    expect(
      objects.whereType<XCSwiftPackageProductDependency>(),
      hasLength(1),
    );
    expect(
      objects.whereType<XCLocalSwiftPackageReference>().single.relativePath,
      'Flutter/ephemeral/Packages/FlutterGeneratedPluginSwiftPackage',
    );
    expect(
      objects.whereType<XCSwiftPackageProductDependency>().single.productName,
      'FlutterGeneratedPluginSwiftPackage',
    );
  });

  test('buildConfigurations ignores package reference objects', () {
    expect(project.buildConfigurations, hasLength(1));
    expect(
      project.buildConfigurations.single.buildSettings['MACOSX_DEPLOYMENT_TARGET'],
      12.0,
    );
  });

  test('unknown isa values become PBXObject instead of throwing', () {
    final unknown = project.objects.whereType<PBXObject>().toList();
    expect(unknown, isNotEmpty);
    expect(unknown.any((o) => o.isa == 'XCFutureThing'), isTrue);
  });
}

const _pbxprojWithSpm = r'''
// !$*UTF8*$!
{
	archiveVersion = 1;
	classes = {
	};
	objectVersion = 54;
	objects = {

/* Begin PBXProject section */
		33CC10EC2044A3C60003C045 /* Project object */ = {
			isa = PBXProject;
			attributes = {
				LastSwiftUpdateCheck = 0920;
				LastUpgradeCheck = 1510;
			};
			buildConfigurationList = 33CC10EF2044A3C60003C045 /* Build configuration list */;
			compatibilityVersion = "Xcode 9.3";
			developmentRegion = en;
			hasScannedForEncodings = 0;
			knownRegions = (
				en,
				Base,
			);
			mainGroup = 33CC10EB2044A3C60003C045;
			productRefGroup = 33CC10EB2044A3C60003C045;
			projectDirPath = "";
			projectRoot = "";
			targets = (
			);
		};
/* End PBXProject section */

/* Begin PBXGroup section */
		33CC10EB2044A3C60003C045 = {
			isa = PBXGroup;
			children = (
			);
			sourceTree = "<group>";
		};
/* End PBXGroup section */

/* Begin XCBuildConfiguration section */
		33CC10F02044A3C60003C045 /* Debug */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				MACOSX_DEPLOYMENT_TARGET = 12.0;
			};
			name = Debug;
		};
/* End XCBuildConfiguration section */

/* Begin XCConfigurationList section */
		33CC10EF2044A3C60003C045 /* Build configuration list */ = {
			isa = XCConfigurationList;
			buildConfigurations = (
				33CC10F02044A3C60003C045 /* Debug */,
			);
			defaultConfigurationIsVisible = 0;
			defaultConfigurationName = Debug;
		};
/* End XCConfigurationList section */

/* Begin XCLocalSwiftPackageReference section */
		781AD8BC2B33823900A9FFBB /* XCLocalSwiftPackageReference */ = {
			isa = XCLocalSwiftPackageReference;
			relativePath = Flutter/ephemeral/Packages/FlutterGeneratedPluginSwiftPackage;
		};
/* End XCLocalSwiftPackageReference section */

/* Begin XCSwiftPackageProductDependency section */
		78A3181F2AECB46A00862997 /* FlutterGeneratedPluginSwiftPackage */ = {
			isa = XCSwiftPackageProductDependency;
			productName = FlutterGeneratedPluginSwiftPackage;
		};
/* End XCSwiftPackageProductDependency section */

/* Begin unknown future type */
		AABBCCDD1122334455667788 /* XCFutureThing */ = {
			isa = XCFutureThing;
		};
/* End unknown future type */

	};
	rootObject = 33CC10EC2044A3C60003C045 /* Project object */;
}
''';
