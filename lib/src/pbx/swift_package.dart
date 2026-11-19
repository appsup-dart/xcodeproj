part of '../pbx.dart';

/// An Xcode project object whose [isa] is not modeled by a dedicated class.
///
/// Returned for unknown [isa] values so that iterating [XCodeProj.objects]
/// does not fail on newer project formats.
class PBXObject = PBXElement with PBXObjectMixin;

mixin PBXObjectMixin on PBXElement {
  /// The Xcode object type identifier.
  String get isa => get('isa');
}

/// A reference to a Swift package checked into the project (local path).
class XCLocalSwiftPackageReference = PBXElement
    with XCLocalSwiftPackageReferenceMixin;

mixin XCLocalSwiftPackageReferenceMixin on PBXElement {
  /// Relative path from the project to the local package.
  String get relativePath => get('relativePath');
}

/// A reference to a Swift package hosted in a remote repository.
class XCRemoteSwiftPackageReference = PBXElement
    with XCRemoteSwiftPackageReferenceMixin;

mixin XCRemoteSwiftPackageReferenceMixin on PBXElement {
  /// The package repository URL.
  String get repositoryURL => get('repositoryURL');
}

/// A dependency on a product from a Swift package reference.
class XCSwiftPackageProductDependency = PBXElement
    with XCSwiftPackageProductDependencyMixin;

mixin XCSwiftPackageProductDependencyMixin on PBXElement {
  /// The product name provided by the package.
  String get productName => get('productName');
}
