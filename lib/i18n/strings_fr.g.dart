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
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.fr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <fr>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsFr _root = this; // ignore: unused_field

	@override 
	TranslationsFr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsFr(meta: meta ?? this.$meta);

	// Translations
	@override String get lang => 'fr';
	@override String get cc => 'FR';
	@override String get welcome => 'Bienvenue';
	@override String get welcome_message => 'Bienvenue dans Mon Application Flutter';
	@override String get keep_track => 'Suivre vos rappels est maintenant beaucoup plus facile';
	@override String get go => 'Aller';
	@override String get go_back => 'Retour';
	@override String get home => 'Accueil';
	@override String get settings => 'Paramètres';
	@override String get language => 'Langue';
	@override String get english => 'Anglais';
	@override String get french => 'Français';
	@override String get loading => 'Chargement...';
	@override String get error => 'Erreur';
	@override String get retry => 'Réessayer';
	@override String get no_posts => 'Il n\'y a rien ici';
	@override String get new_post => 'Nouveau Post';
	@override String get post_details => 'Détails du Post';
	@override String get title => 'Titre';
	@override String get content => 'Contenu';
	@override String get user => 'Utilisateur';
	@override String get save => 'Enregistrer';
	@override String get edit => 'Modifier';
	@override String get delete => 'Supprimer';
	@override String get editing_mode => 'Mode Édition';
	@override String get changes_alert => 'Voulez-vous enregistrer les modifications?';
	@override String get save_changes_question => 'Vous avez des modifications non enregistrées. Voulez-vous les enregistrer?';
	@override String get cancel => 'Annuler';
	@override String get title_required => 'Le titre est requis';
	@override String get content_required => 'Le contenu est requis';
	@override String get delete_post => 'Supprimer le Post';
	@override String get delete_post_confirmation => 'Êtes-vous sûr de vouloir supprimer ce post? Cette action ne peut pas être annulée.';
	@override String get icon_title => 'Icône du Post';
	@override String get icon_description => 'Vous pouvez choisir une des icônes suggérées ou télécharger la vôtre';
	@override String get icons => 'Icônes';
	@override String get upload => 'Télécharger';
	@override String get pay_date => 'Date de Paiement';
	@override String get reminder => 'Rappel';
	@override String get notes => 'Notes';
	@override String get name => 'Nom';
	@override String get login => 'Connexion';
	@override String get register => 'Inscription';
	@override String get email => 'Email';
	@override String get password => 'Mot de passe';
	@override String get display_name => 'Nom d\'affichage';
	@override String get profile => 'Profil';
	@override String get logout => 'Déconnexion';
	@override String get edit_profile => 'Modifier le profil';
	@override String get update_profile => 'Mettre à jour le profil';
	@override String get email_required => 'L\'email est requis';
	@override String get password_required => 'Le mot de passe est requis';
	@override String get display_name_required => 'Le nom d\'affichage est requis';
	@override String get password_too_short => 'Le mot de passe doit contenir au moins 6 caractères';
	@override String get invalid_email => 'Adresse email invalide';
	@override String get already_have_account => 'Vous avez déjà un compte?';
	@override String get dont_have_account => 'Vous n\'avez pas de compte?';
	@override String get sign_in => 'Se connecter';
	@override String get sign_up => 'S\'inscrire';
	@override String get logout_confirmation => 'Êtes-vous sûr de vouloir vous déconnecter?';
}

/// The flat map containing all translations for locale <fr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsFr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'lang' => 'fr',
			'cc' => 'FR',
			'welcome' => 'Bienvenue',
			'welcome_message' => 'Bienvenue dans Mon Application Flutter',
			'keep_track' => 'Suivre vos rappels est maintenant beaucoup plus facile',
			'go' => 'Aller',
			'go_back' => 'Retour',
			'home' => 'Accueil',
			'settings' => 'Paramètres',
			'language' => 'Langue',
			'english' => 'Anglais',
			'french' => 'Français',
			'loading' => 'Chargement...',
			'error' => 'Erreur',
			'retry' => 'Réessayer',
			'no_posts' => 'Il n\'y a rien ici',
			'new_post' => 'Nouveau Post',
			'post_details' => 'Détails du Post',
			'title' => 'Titre',
			'content' => 'Contenu',
			'user' => 'Utilisateur',
			'save' => 'Enregistrer',
			'edit' => 'Modifier',
			'delete' => 'Supprimer',
			'editing_mode' => 'Mode Édition',
			'changes_alert' => 'Voulez-vous enregistrer les modifications?',
			'save_changes_question' => 'Vous avez des modifications non enregistrées. Voulez-vous les enregistrer?',
			'cancel' => 'Annuler',
			'title_required' => 'Le titre est requis',
			'content_required' => 'Le contenu est requis',
			'delete_post' => 'Supprimer le Post',
			'delete_post_confirmation' => 'Êtes-vous sûr de vouloir supprimer ce post? Cette action ne peut pas être annulée.',
			'icon_title' => 'Icône du Post',
			'icon_description' => 'Vous pouvez choisir une des icônes suggérées ou télécharger la vôtre',
			'icons' => 'Icônes',
			'upload' => 'Télécharger',
			'pay_date' => 'Date de Paiement',
			'reminder' => 'Rappel',
			'notes' => 'Notes',
			'name' => 'Nom',
			'login' => 'Connexion',
			'register' => 'Inscription',
			'email' => 'Email',
			'password' => 'Mot de passe',
			'display_name' => 'Nom d\'affichage',
			'profile' => 'Profil',
			'logout' => 'Déconnexion',
			'edit_profile' => 'Modifier le profil',
			'update_profile' => 'Mettre à jour le profil',
			'email_required' => 'L\'email est requis',
			'password_required' => 'Le mot de passe est requis',
			'display_name_required' => 'Le nom d\'affichage est requis',
			'password_too_short' => 'Le mot de passe doit contenir au moins 6 caractères',
			'invalid_email' => 'Adresse email invalide',
			'already_have_account' => 'Vous avez déjà un compte?',
			'dont_have_account' => 'Vous n\'avez pas de compte?',
			'sign_in' => 'Se connecter',
			'sign_up' => 'S\'inscrire',
			'logout_confirmation' => 'Êtes-vous sûr de vouloir vous déconnecter?',
			_ => null,
		};
	}
}
