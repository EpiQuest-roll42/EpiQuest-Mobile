///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations

	/// en: 'Welcome'
	String get welcome => 'Welcome';

	/// en: 'Ta fiche et tes dés, partout.'
	String get tagline => 'Ta fiche et tes dés, partout.';

	/// en: 'Create account'
	String get create_account => 'Create account';

	/// en: 'Login'
	String get login => 'Login';

	/// en: 'Logout'
	String get logout => 'Logout';

	late final Translations$password$en password = Translations$password$en._(_root);
	late final Translations$email$en email = Translations$email$en._(_root);
	late final Translations$pseudo$en pseudo = Translations$pseudo$en._(_root);

	/// en: 'Accept Terms of Use'
	String get accept_tos => 'Accept Terms of Use';
}

// Path: password
class Translations$password$en {
	Translations$password$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Password'
	String get password => 'Password';

	/// en: 'Show'
	String get show => 'Show';

	/// en: 'Hide'
	String get hide => 'Hide';

	/// en: 'Forgot password?'
	String get forgotten => 'Forgot password?';

	late final Translations$password$errors$en errors = Translations$password$errors$en._(_root);
}

// Path: email
class Translations$email$en {
	Translations$email$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Email'
	String get email => 'Email';

	late final Translations$email$errors$en errors = Translations$email$errors$en._(_root);
}

// Path: pseudo
class Translations$pseudo$en {
	Translations$pseudo$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Pseudo'
	String get pseudo => 'Pseudo';

	late final Translations$pseudo$errors$en errors = Translations$pseudo$errors$en._(_root);
}

// Path: password.errors
class Translations$password$errors$en {
	Translations$password$errors$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No password'
	String get no_password => 'No password';
}

// Path: email.errors
class Translations$email$errors$en {
	Translations$email$errors$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No email'
	String get no_email => 'No email';

	/// en: 'Not a valid email address'
	String get invalid_email => 'Not a valid email address';
}

// Path: pseudo.errors
class Translations$pseudo$errors$en {
	Translations$pseudo$errors$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'You need to choose a pseudonyme.'
	String get no_pseudo => 'You need to choose a pseudonyme.';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'welcome' => 'Welcome',
			'tagline' => 'Ta fiche et tes dés, partout.',
			'create_account' => 'Create account',
			'login' => 'Login',
			'logout' => 'Logout',
			'password.password' => 'Password',
			'password.show' => 'Show',
			'password.hide' => 'Hide',
			'password.forgotten' => 'Forgot password?',
			'password.errors.no_password' => 'No password',
			'email.email' => 'Email',
			'email.errors.no_email' => 'No email',
			'email.errors.invalid_email' => 'Not a valid email address',
			'pseudo.pseudo' => 'Pseudo',
			'pseudo.errors.no_pseudo' => 'You need to choose a pseudonyme.',
			'accept_tos' => 'Accept Terms of Use',
			_ => null,
		};
	}
}
