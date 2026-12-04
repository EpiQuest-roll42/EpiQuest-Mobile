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
	@override String get logout => 'Se déconnecter';
	@override late final _Translations$password$fr password = _Translations$password$fr._(_root);
	@override late final _Translations$email$fr email = _Translations$email$fr._(_root);
	@override late final _Translations$pseudo$fr pseudo = _Translations$pseudo$fr._(_root);
	@override String get accept_tos => 'J\'accepte les conditions d\'utilisation';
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
	@override late final _Translations$password$errors$fr errors = _Translations$password$errors$fr._(_root);
}

// Path: email
class _Translations$email$fr implements Translations$email$en {
	_Translations$email$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get email => 'Adresse e-mail';
	@override late final _Translations$email$errors$fr errors = _Translations$email$errors$fr._(_root);
}

// Path: pseudo
class _Translations$pseudo$fr implements Translations$pseudo$en {
	_Translations$pseudo$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get pseudo => 'Pseudo';
	@override late final _Translations$pseudo$errors$fr errors = _Translations$pseudo$errors$fr._(_root);
}

// Path: password.errors
class _Translations$password$errors$fr implements Translations$password$errors$en {
	_Translations$password$errors$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get no_password => 'Pas de mot de passe';
}

// Path: email.errors
class _Translations$email$errors$fr implements Translations$email$errors$en {
	_Translations$email$errors$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get no_email => 'Pas d\'adresse e-mail';
	@override String get invalid_email => 'L\'adresse e-mail n\'est pas valide';
}

// Path: pseudo.errors
class _Translations$pseudo$errors$fr implements Translations$pseudo$errors$en {
	_Translations$pseudo$errors$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get no_pseudo => 'Vous devez choisir un pseudo.';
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
			'logout' => 'Se déconnecter',
			'password.password' => 'Mot de passe',
			'password.show' => 'Afficher',
			'password.hide' => 'Cacher',
			'password.forgotten' => 'Mot de passe oublié ?',
			'password.errors.no_password' => 'Pas de mot de passe',
			'email.email' => 'Adresse e-mail',
			'email.errors.no_email' => 'Pas d\'adresse e-mail',
			'email.errors.invalid_email' => 'L\'adresse e-mail n\'est pas valide',
			'pseudo.pseudo' => 'Pseudo',
			'pseudo.errors.no_pseudo' => 'Vous devez choisir un pseudo.',
			'accept_tos' => 'J\'accepte les conditions d\'utilisation',
			_ => null,
		};
	}
}
