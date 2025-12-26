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
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	dynamic operator[](String key) => $meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations

	/// en: 'en'
	String get lang => 'en';

	/// en: 'US'
	String get cc => 'US';

	/// en: 'Welcome'
	String get welcome => 'Welcome';

	/// en: 'Welcome to My Note App Reminder'
	String get welcome_message => 'Welcome to My Note App Reminder';

	/// en: 'Keeping track of your reminders is now much easier'
	String get keep_track => 'Keeping track of your reminders is now much easier';

	/// en: 'Go'
	String get go => 'Go';

	/// en: 'Go Back'
	String get go_back => 'Go Back';

	/// en: 'Home'
	String get home => 'Home';

	/// en: 'Settings'
	String get settings => 'Settings';

	/// en: 'Language'
	String get language => 'Language';

	/// en: 'English'
	String get english => 'English';

	/// en: 'French'
	String get french => 'French';

	/// en: 'Loading...'
	String get loading => 'Loading...';

	/// en: 'Error'
	String get error => 'Error';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'There's nothing here'
	String get no_posts => 'There\'s nothing here';

	/// en: 'New Post'
	String get new_post => 'New Post';

	/// en: 'Post Details'
	String get post_details => 'Post Details';

	/// en: 'Title'
	String get title => 'Title';

	/// en: 'Content'
	String get content => 'Content';

	/// en: 'User'
	String get user => 'User';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Editing Mode'
	String get editing_mode => 'Editing Mode';

	/// en: 'Do you want to save changes?'
	String get changes_alert => 'Do you want to save changes?';

	/// en: 'You have unsaved changes. Do you want to save them?'
	String get save_changes_question => 'You have unsaved changes. Do you want to save them?';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Title is required'
	String get title_required => 'Title is required';

	/// en: 'Content is required'
	String get content_required => 'Content is required';

	/// en: 'Delete Post'
	String get delete_post => 'Delete Post';

	/// en: 'Are you sure you want to delete this post? This action cannot be undone.'
	String get delete_post_confirmation => 'Are you sure you want to delete this post? This action cannot be undone.';

	/// en: 'Post Icon'
	String get icon_title => 'Post Icon';

	/// en: 'You can choose one of the suggested icons or upload your own'
	String get icon_description => 'You can choose one of the suggested icons or upload your own';

	/// en: 'Icons'
	String get icons => 'Icons';

	/// en: 'Upload'
	String get upload => 'Upload';

	/// en: 'Payment Date'
	String get pay_date => 'Payment Date';

	/// en: 'Reminder'
	String get reminder => 'Reminder';

	/// en: 'Notes'
	String get notes => 'Notes';

	/// en: 'Name'
	String get name => 'Name';

	/// en: 'Login'
	String get login => 'Login';

	/// en: 'Register'
	String get register => 'Register';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'Password'
	String get password => 'Password';

	/// en: 'Display Name'
	String get display_name => 'Display Name';

	/// en: 'Profile'
	String get profile => 'Profile';

	/// en: 'Logout'
	String get logout => 'Logout';

	/// en: 'Edit Profile'
	String get edit_profile => 'Edit Profile';

	/// en: 'Update Profile'
	String get update_profile => 'Update Profile';

	/// en: 'Email is required'
	String get email_required => 'Email is required';

	/// en: 'Password is required'
	String get password_required => 'Password is required';

	/// en: 'Display name is required'
	String get display_name_required => 'Display name is required';

	/// en: 'Password must be at least 6 characters'
	String get password_too_short => 'Password must be at least 6 characters';

	/// en: 'Invalid email address'
	String get invalid_email => 'Invalid email address';

	/// en: 'Already have an account?'
	String get already_have_account => 'Already have an account?';

	/// en: 'Don't have an account?'
	String get dont_have_account => 'Don\'t have an account?';

	/// en: 'Sign In'
	String get sign_in => 'Sign In';

	/// en: 'Sign Up'
	String get sign_up => 'Sign Up';

	/// en: 'Are you sure you want to logout?'
	String get logout_confirmation => 'Are you sure you want to logout?';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'lang' => 'en',
			'cc' => 'US',
			'welcome' => 'Welcome',
			'welcome_message' => 'Welcome to My Note App Reminder',
			'keep_track' => 'Keeping track of your reminders is now much easier',
			'go' => 'Go',
			'go_back' => 'Go Back',
			'home' => 'Home',
			'settings' => 'Settings',
			'language' => 'Language',
			'english' => 'English',
			'french' => 'French',
			'loading' => 'Loading...',
			'error' => 'Error',
			'retry' => 'Retry',
			'no_posts' => 'There\'s nothing here',
			'new_post' => 'New Post',
			'post_details' => 'Post Details',
			'title' => 'Title',
			'content' => 'Content',
			'user' => 'User',
			'save' => 'Save',
			'edit' => 'Edit',
			'delete' => 'Delete',
			'editing_mode' => 'Editing Mode',
			'changes_alert' => 'Do you want to save changes?',
			'save_changes_question' => 'You have unsaved changes. Do you want to save them?',
			'cancel' => 'Cancel',
			'title_required' => 'Title is required',
			'content_required' => 'Content is required',
			'delete_post' => 'Delete Post',
			'delete_post_confirmation' => 'Are you sure you want to delete this post? This action cannot be undone.',
			'icon_title' => 'Post Icon',
			'icon_description' => 'You can choose one of the suggested icons or upload your own',
			'icons' => 'Icons',
			'upload' => 'Upload',
			'pay_date' => 'Payment Date',
			'reminder' => 'Reminder',
			'notes' => 'Notes',
			'name' => 'Name',
			'login' => 'Login',
			'register' => 'Register',
			'email' => 'Email',
			'password' => 'Password',
			'display_name' => 'Display Name',
			'profile' => 'Profile',
			'logout' => 'Logout',
			'edit_profile' => 'Edit Profile',
			'update_profile' => 'Update Profile',
			'email_required' => 'Email is required',
			'password_required' => 'Password is required',
			'display_name_required' => 'Display name is required',
			'password_too_short' => 'Password must be at least 6 characters',
			'invalid_email' => 'Invalid email address',
			'already_have_account' => 'Already have an account?',
			'dont_have_account' => 'Don\'t have an account?',
			'sign_in' => 'Sign In',
			'sign_up' => 'Sign Up',
			'logout_confirmation' => 'Are you sure you want to logout?',
			_ => null,
		};
	}
}
