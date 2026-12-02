///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsFr with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsFr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.fr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <fr>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsFr _root = this; // ignore: unused_field

	@override 
	TranslationsFr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsFr(meta: meta ?? this.$meta);

	// Translations
	@override String get welcome => 'Bienvenue';
	@override String get tagline => 'Ta fiche et tes dés, partout.';
	@override String get create_account => 'Créer un compte';
	@override String get login => 'Se connecter';
	@override late final _Translations$password$fr password = _Translations$password$fr._(_root);
	@override String get email => 'Email';
}

// Path: password
class _Translations$password$fr implements Translations$password$en {
	_Translations$password$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get password => 'Mot de passe';
	@override String get show => 'Afficher';
	@override String get hide => 'Cacher';
	@override String get forgotten => 'Mot de passe oublié ?';
}

/// The flat map containing all translations for locale <fr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsFr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'welcome' => 'Bienvenue',
			'tagline' => 'Ta fiche et tes dés, partout.',
			'create_account' => 'Créer un compte',
			'login' => 'Se connecter',
			'password.password' => 'Mot de passe',
			'password.show' => 'Afficher',
			'password.hide' => 'Cacher',
			'password.forgotten' => 'Mot de passe oublié ?',
			'email' => 'Email',
			_ => null,
		};
	}
}
