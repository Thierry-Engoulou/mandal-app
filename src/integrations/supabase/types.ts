export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export type Database = {
  // Allows to automatically instantiate createClient with right options
  // instead of createClient<Database, { PostgrestVersion: 'XX' }>(URL, KEY)
  __InternalSupabase: {
    PostgrestVersion: "14.5"
  }
  public: {
    Tables: {
      badges: {
        Row: {
          created_at: string
          critere: string | null
          description: string | null
          icon_url: string | null
          id: string
          nom: string
        }
        Insert: {
          created_at?: string
          critere?: string | null
          description?: string | null
          icon_url?: string | null
          id?: string
          nom: string
        }
        Update: {
          created_at?: string
          critere?: string | null
          description?: string | null
          icon_url?: string | null
          id?: string
          nom?: string
        }
        Relationships: []
      }
      banque_epreuves: {
        Row: {
          annee: number | null
          classe: string
          corrige_path: string | null
          created_at: string
          depose_par: string | null
          description: string | null
          fichier_path: string
          id: string
          matiere: string
          motif_rejet: string | null
          recherche: unknown
          serie: string | null
          session: string | null
          source: string | null
          statut: string
          telechargements: number
          titre: string
          type_examen: string
          updated_at: string
          valide_at: string | null
          valide_par: string | null
        }
        Insert: {
          annee?: number | null
          classe: string
          corrige_path?: string | null
          created_at?: string
          depose_par?: string | null
          description?: string | null
          fichier_path: string
          id?: string
          matiere: string
          motif_rejet?: string | null
          serie?: string | null
          session?: string | null
          source?: string | null
          statut?: string
          telechargements?: number
          titre: string
          type_examen: string
          updated_at?: string
          valide_at?: string | null
          valide_par?: string | null
        }
        Update: {
          annee?: number | null
          classe?: string
          corrige_path?: string | null
          created_at?: string
          depose_par?: string | null
          description?: string | null
          fichier_path?: string
          id?: string
          matiere?: string
          motif_rejet?: string | null
          serie?: string | null
          session?: string | null
          source?: string | null
          statut?: string
          telechargements?: number
          titre?: string
          type_examen?: string
          updated_at?: string
          valide_at?: string | null
          valide_par?: string | null
        }
        Relationships: []
      }
      chapitres: {
        Row: {
          created_at: string
          id: string
          niveau: string | null
          ordre: number
          programme_id: string
          titre: string
        }
        Insert: {
          created_at?: string
          id?: string
          niveau?: string | null
          ordre?: number
          programme_id: string
          titre: string
        }
        Update: {
          created_at?: string
          id?: string
          niveau?: string | null
          ordre?: number
          programme_id?: string
          titre?: string
        }
        Relationships: [
          {
            foreignKeyName: "chapitres_programme_id_fkey"
            columns: ["programme_id"]
            isOneToOne: false
            referencedRelation: "programmes"
            referencedColumns: ["id"]
          },
        ]
      }
      class_membres: {
        Row: {
          class_id: string
          created_at: string
          eleve_id: string
          id: string
        }
        Insert: {
          class_id: string
          created_at?: string
          eleve_id: string
          id?: string
        }
        Update: {
          class_id?: string
          created_at?: string
          eleve_id?: string
          id?: string
        }
        Relationships: [
          {
            foreignKeyName: "class_membres_class_id_fkey"
            columns: ["class_id"]
            isOneToOne: false
            referencedRelation: "classes"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "class_membres_eleve_id_fkey"
            columns: ["eleve_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
      classes: {
        Row: {
          annee_scolaire: string | null
          created_at: string
          description: string | null
          effectif: number
          enseignant_id: string | null
          etablissement_id: string
          filiere: string | null
          id: string
          is_composite: boolean
          niveau: string | null
          nom: string
          updated_at: string
        }
        Insert: {
          annee_scolaire?: string | null
          created_at?: string
          description?: string | null
          effectif?: number
          enseignant_id?: string | null
          etablissement_id: string
          filiere?: string | null
          id?: string
          is_composite?: boolean
          niveau?: string | null
          nom: string
          updated_at?: string
        }
        Update: {
          annee_scolaire?: string | null
          created_at?: string
          description?: string | null
          effectif?: number
          enseignant_id?: string | null
          etablissement_id?: string
          filiere?: string | null
          id?: string
          is_composite?: boolean
          niveau?: string | null
          nom?: string
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "classes_enseignant_id_fkey"
            columns: ["enseignant_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "classes_etablissement_id_fkey"
            columns: ["etablissement_id"]
            isOneToOne: false
            referencedRelation: "etablissements"
            referencedColumns: ["id"]
          },
        ]
      }
      compositions: {
        Row: {
          commentaire: string | null
          corrige_at: string | null
          debut_at: string
          eleve_id: string
          epreuve_id: string
          fichiers: string[]
          fin_prevue_at: string
          id: string
          note: number | null
          rendu_at: string | null
          rendu_auto: boolean
        }
        Insert: {
          commentaire?: string | null
          corrige_at?: string | null
          debut_at?: string
          eleve_id: string
          epreuve_id: string
          fichiers?: string[]
          fin_prevue_at: string
          id?: string
          note?: number | null
          rendu_at?: string | null
          rendu_auto?: boolean
        }
        Update: {
          commentaire?: string | null
          corrige_at?: string | null
          debut_at?: string
          eleve_id?: string
          epreuve_id?: string
          fichiers?: string[]
          fin_prevue_at?: string
          id?: string
          note?: number | null
          rendu_at?: string | null
          rendu_auto?: boolean
        }
        Relationships: [
          {
            foreignKeyName: "compositions_eleve_id_fkey"
            columns: ["eleve_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "compositions_epreuve_id_fkey"
            columns: ["epreuve_id"]
            isOneToOne: false
            referencedRelation: "epreuves"
            referencedColumns: ["id"]
          },
        ]
      }
      compositions_correction_ia: {
        Row: {
          composition_id: string
          created_at: string
          texte: string
        }
        Insert: {
          composition_id: string
          created_at?: string
          texte: string
        }
        Update: {
          composition_id?: string
          created_at?: string
          texte?: string
        }
        Relationships: [
          {
            foreignKeyName: "compositions_correction_ia_composition_id_fkey"
            columns: ["composition_id"]
            isOneToOne: true
            referencedRelation: "compositions"
            referencedColumns: ["id"]
          },
        ]
      }
      concepts: {
        Row: {
          chapitre_id: string
          contenu_texte: string | null
          created_at: string
          duree_minutes: number | null
          id: string
          media_url: string | null
          ordre: number
          titre: string
          type_contenu: string
        }
        Insert: {
          chapitre_id: string
          contenu_texte?: string | null
          created_at?: string
          duree_minutes?: number | null
          id?: string
          media_url?: string | null
          ordre?: number
          titre: string
          type_contenu?: string
        }
        Update: {
          chapitre_id?: string
          contenu_texte?: string | null
          created_at?: string
          duree_minutes?: number | null
          id?: string
          media_url?: string | null
          ordre?: number
          titre?: string
          type_contenu?: string
        }
        Relationships: [
          {
            foreignKeyName: "concepts_chapitre_id_fkey"
            columns: ["chapitre_id"]
            isOneToOne: false
            referencedRelation: "chapitres"
            referencedColumns: ["id"]
          },
        ]
      }
      conversations: {
        Row: {
          created_at: string
          eleve_id: string
          eleve_nom: string | null
          enseignant_id: string | null
          epreuve_id: string | null
          id: string
          statut: string
          sujet: string
          type: string
          updated_at: string
        }
        Insert: {
          created_at?: string
          eleve_id: string
          eleve_nom?: string | null
          enseignant_id?: string | null
          epreuve_id?: string | null
          id?: string
          statut?: string
          sujet: string
          type?: string
          updated_at?: string
        }
        Update: {
          created_at?: string
          eleve_id?: string
          eleve_nom?: string | null
          enseignant_id?: string | null
          epreuve_id?: string | null
          id?: string
          statut?: string
          sujet?: string
          type?: string
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "conversations_eleve_id_fkey"
            columns: ["eleve_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "conversations_enseignant_id_fkey"
            columns: ["enseignant_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
      corrections_ia: {
        Row: {
          correction: string
          created_at: string
          eleve_id: string
          fichiers_copie: string[]
          fichiers_sujet: string[]
          id: string
          matiere: string | null
          sujet_texte: string | null
        }
        Insert: {
          correction: string
          created_at?: string
          eleve_id: string
          fichiers_copie?: string[]
          fichiers_sujet?: string[]
          id?: string
          matiere?: string | null
          sujet_texte?: string | null
        }
        Update: {
          correction?: string
          created_at?: string
          eleve_id?: string
          fichiers_copie?: string[]
          fichiers_sujet?: string[]
          id?: string
          matiere?: string | null
          sujet_texte?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "corrections_ia_eleve_id_fkey"
            columns: ["eleve_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
      courses: {
        Row: {
          author_id: string
          content: string
          created_at: string
          id: string
          is_published: boolean
          level: Database["public"]["Enums"]["course_level"]
          pillar: Database["public"]["Enums"]["pillar"]
          title: string
          updated_at: string
        }
        Insert: {
          author_id: string
          content: string
          created_at?: string
          id?: string
          is_published?: boolean
          level?: Database["public"]["Enums"]["course_level"]
          pillar: Database["public"]["Enums"]["pillar"]
          title: string
          updated_at?: string
        }
        Update: {
          author_id?: string
          content?: string
          created_at?: string
          id?: string
          is_published?: boolean
          level?: Database["public"]["Enums"]["course_level"]
          pillar?: Database["public"]["Enums"]["pillar"]
          title?: string
          updated_at?: string
        }
        Relationships: []
      }
      eleve_badges: {
        Row: {
          badge_id: string
          date_obtention: string
          eleve_id: string
          id: string
        }
        Insert: {
          badge_id: string
          date_obtention?: string
          eleve_id: string
          id?: string
        }
        Update: {
          badge_id?: string
          date_obtention?: string
          eleve_id?: string
          id?: string
        }
        Relationships: [
          {
            foreignKeyName: "eleve_badges_badge_id_fkey"
            columns: ["badge_id"]
            isOneToOne: false
            referencedRelation: "badges"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "eleve_badges_eleve_id_fkey"
            columns: ["eleve_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
      enseignant_disponibilite: {
        Row: {
          disponible: boolean
          enseignant_id: string
          message: string | null
          updated_at: string
        }
        Insert: {
          disponible?: boolean
          enseignant_id: string
          message?: string | null
          updated_at?: string
        }
        Update: {
          disponible?: boolean
          enseignant_id?: string
          message?: string | null
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "enseignant_disponibilite_enseignant_id_fkey"
            columns: ["enseignant_id"]
            isOneToOne: true
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
      epreuves: {
        Row: {
          classe_id: string | null
          consignes: string | null
          created_at: string
          date_debut: string | null
          date_fin: string | null
          duree_minutes: number
          enseignant_id: string
          fichier_path: string
          id: string
          matiere: string
          niveau: string
          statut: string
          titre: string
          updated_at: string
        }
        Insert: {
          classe_id?: string | null
          consignes?: string | null
          created_at?: string
          date_debut?: string | null
          date_fin?: string | null
          duree_minutes: number
          enseignant_id: string
          fichier_path: string
          id?: string
          matiere: string
          niveau: string
          statut?: string
          titre: string
          updated_at?: string
        }
        Update: {
          classe_id?: string | null
          consignes?: string | null
          created_at?: string
          date_debut?: string | null
          date_fin?: string | null
          duree_minutes?: number
          enseignant_id?: string
          fichier_path?: string
          id?: string
          matiere?: string
          niveau?: string
          statut?: string
          titre?: string
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "epreuves_classe_id_fkey"
            columns: ["classe_id"]
            isOneToOne: false
            referencedRelation: "classes"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "epreuves_enseignant_id_fkey"
            columns: ["enseignant_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
      epreuves_generees: {
        Row: {
          contenu: string
          created_at: string
          duree_minutes: number
          eleve_id: string
          id: string
          matiere: string
          modeles_utilises: number
          niveau: string
        }
        Insert: {
          contenu: string
          created_at?: string
          duree_minutes: number
          eleve_id: string
          id?: string
          matiere: string
          modeles_utilises?: number
          niveau: string
        }
        Update: {
          contenu?: string
          created_at?: string
          duree_minutes?: number
          eleve_id?: string
          id?: string
          matiere?: string
          modeles_utilises?: number
          niveau?: string
        }
        Relationships: [
          {
            foreignKeyName: "epreuves_generees_eleve_id_fkey"
            columns: ["eleve_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
      etablissements: {
        Row: {
          created_at: string
          id: string
          logo_url: string | null
          nom: string
          systeme_educatif: string
          type: string | null
          updated_at: string
        }
        Insert: {
          created_at?: string
          id?: string
          logo_url?: string | null
          nom: string
          systeme_educatif?: string
          type?: string | null
          updated_at?: string
        }
        Update: {
          created_at?: string
          id?: string
          logo_url?: string | null
          nom?: string
          systeme_educatif?: string
          type?: string | null
          updated_at?: string
        }
        Relationships: []
      }
      articles: {
        Row: {
          auteur: string | null
          categorie: string
          contenu: string
          created_at: string
          id: string
          image_chemin: string | null
          publie: boolean
          publie_le: string | null
          resume: string | null
          slug: string
          titre: string
          updated_at: string
        }
        Insert: {
          auteur?: string | null
          categorie?: string
          contenu?: string
          created_at?: string
          id?: string
          image_chemin?: string | null
          publie?: boolean
          publie_le?: string | null
          resume?: string | null
          slug: string
          titre: string
          updated_at?: string
        }
        Update: {
          auteur?: string | null
          categorie?: string
          contenu?: string
          created_at?: string
          id?: string
          image_chemin?: string | null
          publie?: boolean
          publie_le?: string | null
          resume?: string | null
          slug?: string
          titre?: string
          updated_at?: string
        }
        Relationships: []
      }
      ressources: {
        Row: {
          ajoute_par: string | null
          created_at: string
          description: string | null
          fichier_chemin: string | null
          id: string
          lien_externe: string | null
          publie: boolean
          theme: string
          titre: string
          type_ressource: string
        }
        Insert: {
          ajoute_par?: string | null
          created_at?: string
          description?: string | null
          fichier_chemin?: string | null
          id?: string
          lien_externe?: string | null
          publie?: boolean
          theme: string
          titre: string
          type_ressource: string
        }
        Update: {
          ajoute_par?: string | null
          created_at?: string
          description?: string | null
          fichier_chemin?: string | null
          id?: string
          lien_externe?: string | null
          publie?: boolean
          theme?: string
          titre?: string
          type_ressource?: string
        }
        Relationships: []
      }
      abonnes_lettre: {
        Row: {
          created_at: string
          email: string | null
          id: string
          whatsapp: string | null
        }
        Insert: {
          created_at?: string
          email?: string | null
          id?: string
          whatsapp?: string | null
        }
        Update: {
          created_at?: string
          email?: string | null
          id?: string
          whatsapp?: string | null
        }
        Relationships: []
      }
      messages_contact: {
        Row: {
          created_at: string
          email: string | null
          id: string
          message: string
          nom: string
          sujet: string
          telephone: string | null
          traite: boolean
        }
        Insert: {
          created_at?: string
          email?: string | null
          id?: string
          message: string
          nom: string
          sujet: string
          telephone?: string | null
          traite?: boolean
        }
        Update: {
          created_at?: string
          email?: string | null
          id?: string
          message?: string
          nom?: string
          sujet?: string
          telephone?: string | null
          traite?: boolean
        }
        Relationships: []
      }
      opportunites: {
        Row: {
          ajoute_par: string | null
          created_at: string
          criteres: string | null
          date_epreuves: string | null
          date_limite: string | null
          description: string | null
          domaine: string | null
          id: string
          lien_officiel: string
          niveau: string | null
          organisme: string | null
          pays: string | null
          pieces: string | null
          publie: boolean
          titre: string
          type: string
          updated_at: string
          verifie_le: string | null
        }
        Insert: {
          ajoute_par?: string | null
          created_at?: string
          criteres?: string | null
          date_epreuves?: string | null
          date_limite?: string | null
          description?: string | null
          domaine?: string | null
          id?: string
          lien_officiel: string
          niveau?: string | null
          organisme?: string | null
          pays?: string | null
          pieces?: string | null
          publie?: boolean
          titre: string
          type: string
          updated_at?: string
          verifie_le?: string | null
        }
        Update: {
          ajoute_par?: string | null
          created_at?: string
          criteres?: string | null
          date_epreuves?: string | null
          date_limite?: string | null
          description?: string | null
          domaine?: string | null
          id?: string
          lien_officiel?: string
          niveau?: string | null
          organisme?: string | null
          pays?: string | null
          pieces?: string | null
          publie?: boolean
          titre?: string
          type?: string
          updated_at?: string
          verifie_le?: string | null
        }
        Relationships: []
      }
      galerie_photos: {
        Row: {
          ajoute_par: string | null
          chemin: string
          created_at: string
          id: string
          legende: string | null
          ordre: number
          visible: boolean
        }
        Insert: {
          ajoute_par?: string | null
          chemin: string
          created_at?: string
          id?: string
          legende?: string | null
          ordre?: number
          visible?: boolean
        }
        Update: {
          ajoute_par?: string | null
          chemin?: string
          created_at?: string
          id?: string
          legende?: string | null
          ordre?: number
          visible?: boolean
        }
        Relationships: []
      }
      examens: {
        Row: {
          chapitre_id: string | null
          classe_id: string | null
          created_at: string
          created_by: string | null
          date_debut: string | null
          date_fin: string | null
          description: string | null
          deverrouille_si: string
          duree_minutes: number
          etablissement_id: string | null
          id: string
          mode_evaluation: string
          nb_questions: number
          programme_id: string | null
          statut: string
          titre: string
          updated_at: string
        }
        Insert: {
          chapitre_id?: string | null
          classe_id?: string | null
          created_at?: string
          created_by?: string | null
          date_debut?: string | null
          date_fin?: string | null
          description?: string | null
          deverrouille_si?: string
          duree_minutes?: number
          etablissement_id?: string | null
          id?: string
          mode_evaluation?: string
          nb_questions?: number
          programme_id?: string | null
          statut?: string
          titre: string
          updated_at?: string
        }
        Update: {
          chapitre_id?: string | null
          classe_id?: string | null
          created_at?: string
          created_by?: string | null
          date_debut?: string | null
          date_fin?: string | null
          description?: string | null
          deverrouille_si?: string
          duree_minutes?: number
          etablissement_id?: string | null
          id?: string
          mode_evaluation?: string
          nb_questions?: number
          programme_id?: string | null
          statut?: string
          titre?: string
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "examens_chapitre_id_fkey"
            columns: ["chapitre_id"]
            isOneToOne: false
            referencedRelation: "chapitres"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "examens_classe_id_fkey"
            columns: ["classe_id"]
            isOneToOne: false
            referencedRelation: "classes"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "examens_created_by_fkey"
            columns: ["created_by"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "examens_etablissement_id_fkey"
            columns: ["etablissement_id"]
            isOneToOne: false
            referencedRelation: "etablissements"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "examens_programme_id_fkey"
            columns: ["programme_id"]
            isOneToOne: false
            referencedRelation: "programmes"
            referencedColumns: ["id"]
          },
        ]
      }
      ia_messages: {
        Row: {
          contenu: string
          created_at: string
          eleve_id: string
          id: string
          role: string
        }
        Insert: {
          contenu: string
          created_at?: string
          eleve_id: string
          id?: string
          role: string
        }
        Update: {
          contenu?: string
          created_at?: string
          eleve_id?: string
          id?: string
          role?: string
        }
        Relationships: [
          {
            foreignKeyName: "ia_messages_eleve_id_fkey"
            columns: ["eleve_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
      invitations_admin: {
        Row: {
          created_at: string
          created_by: string | null
          email: string
          etablissement_id: string
          expire_le: string
          id: string
          statut: string
          token: string
        }
        Insert: {
          created_at?: string
          created_by?: string | null
          email: string
          etablissement_id: string
          expire_le?: string
          id?: string
          statut?: string
          token?: string
        }
        Update: {
          created_at?: string
          created_by?: string | null
          email?: string
          etablissement_id?: string
          expire_le?: string
          id?: string
          statut?: string
          token?: string
        }
        Relationships: [
          {
            foreignKeyName: "invitations_admin_created_by_fkey"
            columns: ["created_by"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "invitations_admin_etablissement_id_fkey"
            columns: ["etablissement_id"]
            isOneToOne: false
            referencedRelation: "etablissements"
            referencedColumns: ["id"]
          },
        ]
      }
      journal_questions: {
        Row: {
          classe_id: string | null
          created_at: string
          dans_charte: boolean | null
          id: string
          page: string | null
          question: string
          reponse: string | null
          reponses_guide: string | null
          source: string
          user_id: string | null
        }
        Insert: {
          classe_id?: string | null
          created_at?: string
          dans_charte?: boolean | null
          id?: string
          page?: string | null
          question: string
          reponse?: string | null
          reponses_guide?: string | null
          source: string
          user_id?: string | null
        }
        Update: {
          classe_id?: string | null
          created_at?: string
          dans_charte?: boolean | null
          id?: string
          page?: string | null
          question?: string
          reponse?: string | null
          reponses_guide?: string | null
          source?: string
          user_id?: string | null
        }
        Relationships: []
      }
      matieres: {
        Row: {
          couleur: string | null
          created_at: string
          id: string
          nom: string
        }
        Insert: {
          couleur?: string | null
          created_at?: string
          id?: string
          nom: string
        }
        Update: {
          couleur?: string | null
          created_at?: string
          id?: string
          nom?: string
        }
        Relationships: []
      }
      messages: {
        Row: {
          auteur_ia: boolean
          contenu: string
          conversation_id: string
          created_at: string
          id: string
          sender_id: string | null
          verification: string | null
        }
        Insert: {
          auteur_ia?: boolean
          contenu: string
          conversation_id: string
          created_at?: string
          id?: string
          sender_id?: string | null
          verification?: string | null
        }
        Update: {
          auteur_ia?: boolean
          contenu?: string
          conversation_id?: string
          created_at?: string
          id?: string
          sender_id?: string | null
          verification?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "messages_conversation_id_fkey"
            columns: ["conversation_id"]
            isOneToOne: false
            referencedRelation: "conversations"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "messages_sender_id_fkey"
            columns: ["sender_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
      notifications: {
        Row: {
          contenu: string | null
          created_at: string
          id: string
          lu: boolean
          profile_id: string
          titre: string
        }
        Insert: {
          contenu?: string | null
          created_at?: string
          id?: string
          lu?: boolean
          profile_id: string
          titre: string
        }
        Update: {
          contenu?: string | null
          created_at?: string
          id?: string
          lu?: boolean
          profile_id?: string
          titre?: string
        }
        Relationships: [
          {
            foreignKeyName: "notifications_profile_id_fkey"
            columns: ["profile_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
      olympiads: {
        Row: {
          created_at: string
          description: string
          edition: string
          ends_on: string | null
          id: string
          is_featured: boolean
          location: string | null
          slug: string
          sort_order: number
          starts_on: string | null
          title: string
          updated_at: string
          year: number
        }
        Insert: {
          created_at?: string
          description: string
          edition: string
          ends_on?: string | null
          id?: string
          is_featured?: boolean
          location?: string | null
          slug: string
          sort_order?: number
          starts_on?: string | null
          title: string
          updated_at?: string
          year: number
        }
        Update: {
          created_at?: string
          description?: string
          edition?: string
          ends_on?: string | null
          id?: string
          is_featured?: boolean
          location?: string | null
          slug?: string
          sort_order?: number
          starts_on?: string | null
          title?: string
          updated_at?: string
          year?: number
        }
        Relationships: []
      }
      orientation_fiches: {
        Row: {
          categorie: string
          contenu: string
          created_at: string
          debouches: string[]
          formations: string[]
          id: string
          mis_a_jour: string
          mots_cles: string[]
          niveau_acces: string | null
          recherche: unknown
          resume: string
          slug: string
          sources: Json
          titre: string
          type: string
        }
        Insert: {
          categorie: string
          contenu: string
          created_at?: string
          debouches?: string[]
          formations?: string[]
          id?: string
          mis_a_jour?: string
          mots_cles?: string[]
          niveau_acces?: string | null
          resume: string
          slug: string
          sources?: Json
          titre: string
          type: string
        }
        Update: {
          categorie?: string
          contenu?: string
          created_at?: string
          debouches?: string[]
          formations?: string[]
          id?: string
          mis_a_jour?: string
          mots_cles?: string[]
          niveau_acces?: string | null
          resume?: string
          slug?: string
          sources?: Json
          titre?: string
          type?: string
        }
        Relationships: []
      }
      orientation_messages: {
        Row: {
          contenu: string
          created_at: string
          eleve_id: string
          id: string
          role: string
        }
        Insert: {
          contenu: string
          created_at?: string
          eleve_id: string
          id?: string
          role: string
        }
        Update: {
          contenu?: string
          created_at?: string
          eleve_id?: string
          id?: string
          role?: string
        }
        Relationships: [
          {
            foreignKeyName: "orientation_messages_eleve_id_fkey"
            columns: ["eleve_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
      orientation_profils: {
        Row: {
          created_at: string
          eleve_id: string
          filiere_cible: string | null
          id: string
          niveau_scolaire: string
          systeme_educatif: string
          updated_at: string
        }
        Insert: {
          created_at?: string
          eleve_id: string
          filiere_cible?: string | null
          id?: string
          niveau_scolaire: string
          systeme_educatif?: string
          updated_at?: string
        }
        Update: {
          created_at?: string
          eleve_id?: string
          filiere_cible?: string | null
          id?: string
          niveau_scolaire?: string
          systeme_educatif?: string
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "orientation_profils_eleve_id_fkey"
            columns: ["eleve_id"]
            isOneToOne: true
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
      pillars: {
        Row: {
          created_at: string
          description: string
          id: string
          number: string
          slug: string
          sort_order: number
          title: string
          updated_at: string
        }
        Insert: {
          created_at?: string
          description: string
          id?: string
          number: string
          slug: string
          sort_order?: number
          title: string
          updated_at?: string
        }
        Update: {
          created_at?: string
          description?: string
          id?: string
          number?: string
          slug?: string
          sort_order?: number
          title?: string
          updated_at?: string
        }
        Relationships: []
      }
      predictions: {
        Row: {
          calcule_le: string
          eleve_id: string
          id: string
          matiere_id: string | null
          probabilite_reussite: number
          score_confiance: number
          tendance: string | null
        }
        Insert: {
          calcule_le?: string
          eleve_id: string
          id?: string
          matiere_id?: string | null
          probabilite_reussite?: number
          score_confiance?: number
          tendance?: string | null
        }
        Update: {
          calcule_le?: string
          eleve_id?: string
          id?: string
          matiere_id?: string | null
          probabilite_reussite?: number
          score_confiance?: number
          tendance?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "predictions_eleve_id_fkey"
            columns: ["eleve_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "predictions_matiere_id_fkey"
            columns: ["matiere_id"]
            isOneToOne: false
            referencedRelation: "matieres"
            referencedColumns: ["id"]
          },
        ]
      }
      connexions: {
        Row: {
          appareil: string | null
          created_at: string
          id: number
          navigateur: string | null
          pays: string | null
          region: string | null
          systeme: string | null
          user_id: string
          ville: string | null
        }
        Insert: {
          appareil?: string | null
          created_at?: string
          id?: never
          navigateur?: string | null
          pays?: string | null
          region?: string | null
          systeme?: string | null
          user_id: string
          ville?: string | null
        }
        Update: {
          appareil?: string | null
          created_at?: string
          id?: never
          navigateur?: string | null
          pays?: string | null
          region?: string | null
          systeme?: string | null
          user_id?: string
          ville?: string | null
        }
        Relationships: []
      }
      profils_prives: {
        Row: {
          date_naissance: string | null
          etablissement_nom: string | null
          id: string
          localite: string | null
          sexe: string | null
          statut: string | null
          telephone: string | null
          updated_at: string
        }
        Insert: {
          date_naissance?: string | null
          etablissement_nom?: string | null
          id: string
          localite?: string | null
          sexe?: string | null
          statut?: string | null
          telephone?: string | null
          updated_at?: string
        }
        Update: {
          date_naissance?: string | null
          etablissement_nom?: string | null
          id?: string
          localite?: string | null
          sexe?: string | null
          statut?: string | null
          telephone?: string | null
          updated_at?: string
        }
        Relationships: []
      }
      profiles: {
        Row: {
          avatar_url: string | null
          created_at: string
          etablissement_id: string | null
          full_name: string | null
          id: string
          niveau: string
          nom: string | null
          prenom: string | null
          role: Database["public"]["Enums"]["app_role"]
          statut_validation: Database["public"]["Enums"]["validation_statut"]
          updated_at: string
          xp_total: number
          classement_visible: boolean
        }
        Insert: {
          avatar_url?: string | null
          created_at?: string
          etablissement_id?: string | null
          full_name?: string | null
          id: string
          niveau?: string
          nom?: string | null
          prenom?: string | null
          role?: Database["public"]["Enums"]["app_role"]
          statut_validation?: Database["public"]["Enums"]["validation_statut"]
          updated_at?: string
          xp_total?: number
          classement_visible?: boolean
        }
        Update: {
          avatar_url?: string | null
          created_at?: string
          etablissement_id?: string | null
          full_name?: string | null
          id?: string
          niveau?: string
          nom?: string | null
          prenom?: string | null
          role?: Database["public"]["Enums"]["app_role"]
          statut_validation?: Database["public"]["Enums"]["validation_statut"]
          updated_at?: string
          xp_total?: number
          classement_visible?: boolean
        }
        Relationships: [
          {
            foreignKeyName: "profiles_etablissement_id_fkey"
            columns: ["etablissement_id"]
            isOneToOne: false
            referencedRelation: "etablissements"
            referencedColumns: ["id"]
          },
        ]
      }
      programmes: {
        Row: {
          classe_id: string | null
          created_at: string
          description: string | null
          etablissement_id: string | null
          id: string
          matiere_id: string | null
          titre: string
          updated_at: string
        }
        Insert: {
          classe_id?: string | null
          created_at?: string
          description?: string | null
          etablissement_id?: string | null
          id?: string
          matiere_id?: string | null
          titre: string
          updated_at?: string
        }
        Update: {
          classe_id?: string | null
          created_at?: string
          description?: string | null
          etablissement_id?: string | null
          id?: string
          matiere_id?: string | null
          titre?: string
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "programmes_classe_id_fkey"
            columns: ["classe_id"]
            isOneToOne: false
            referencedRelation: "classes"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "programmes_etablissement_id_fkey"
            columns: ["etablissement_id"]
            isOneToOne: false
            referencedRelation: "etablissements"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "programmes_matiere_id_fkey"
            columns: ["matiere_id"]
            isOneToOne: false
            referencedRelation: "matieres"
            referencedColumns: ["id"]
          },
        ]
      }
      progression_concepts: {
        Row: {
          concept_id: string
          created_at: string
          eleve_id: string
          id: string
          termine: boolean
          updated_at: string
        }
        Insert: {
          concept_id: string
          created_at?: string
          eleve_id: string
          id?: string
          termine?: boolean
          updated_at?: string
        }
        Update: {
          concept_id?: string
          created_at?: string
          eleve_id?: string
          id?: string
          termine?: boolean
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "progression_concepts_concept_id_fkey"
            columns: ["concept_id"]
            isOneToOne: false
            referencedRelation: "concepts"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "progression_concepts_eleve_id_fkey"
            columns: ["eleve_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
      questions: {
        Row: {
          concept_id: string | null
          created_at: string
          enonce: string
          examen_id: string
          id: string
          options: Json
          ordre: number
          points: number
          reponse_correcte: string | null
          type: string
        }
        Insert: {
          concept_id?: string | null
          created_at?: string
          enonce: string
          examen_id: string
          id?: string
          options?: Json
          ordre?: number
          points?: number
          reponse_correcte?: string | null
          type?: string
        }
        Update: {
          concept_id?: string | null
          created_at?: string
          enonce?: string
          examen_id?: string
          id?: string
          options?: Json
          ordre?: number
          points?: number
          reponse_correcte?: string | null
          type?: string
        }
        Relationships: [
          {
            foreignKeyName: "questions_concept_id_fkey"
            columns: ["concept_id"]
            isOneToOne: false
            referencedRelation: "concepts"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "questions_examen_id_fkey"
            columns: ["examen_id"]
            isOneToOne: false
            referencedRelation: "examens"
            referencedColumns: ["id"]
          },
        ]
      }
      ressources_mediatheque: {
        Row: {
          created_at: string
          description: string | null
          etablissement_id: string | null
          id: string
          matiere_id: string | null
          statut_validation: Database["public"]["Enums"]["validation_statut"]
          titre: string
          type: Database["public"]["Enums"]["ressource_type"]
          updated_at: string
          uploaded_by: string | null
          url_storage: string
          xp_valeur: number
        }
        Insert: {
          created_at?: string
          description?: string | null
          etablissement_id?: string | null
          id?: string
          matiere_id?: string | null
          statut_validation?: Database["public"]["Enums"]["validation_statut"]
          titre: string
          type: Database["public"]["Enums"]["ressource_type"]
          updated_at?: string
          uploaded_by?: string | null
          url_storage: string
          xp_valeur?: number
        }
        Update: {
          created_at?: string
          description?: string | null
          etablissement_id?: string | null
          id?: string
          matiere_id?: string | null
          statut_validation?: Database["public"]["Enums"]["validation_statut"]
          titre?: string
          type?: Database["public"]["Enums"]["ressource_type"]
          updated_at?: string
          uploaded_by?: string | null
          url_storage?: string
          xp_valeur?: number
        }
        Relationships: [
          {
            foreignKeyName: "ressources_mediatheque_etablissement_id_fkey"
            columns: ["etablissement_id"]
            isOneToOne: false
            referencedRelation: "etablissements"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "ressources_mediatheque_matiere_id_fkey"
            columns: ["matiere_id"]
            isOneToOne: false
            referencedRelation: "matieres"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "ressources_mediatheque_uploaded_by_fkey"
            columns: ["uploaded_by"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
      resultats_quiz: {
        Row: {
          bonnes: number
          concept_id: string
          created_at: string
          eleve_id: string
          id: string
          note_sur_20: number
          reponses: Json
          total: number
        }
        Insert: {
          bonnes: number
          concept_id: string
          created_at?: string
          eleve_id: string
          id?: string
          reponses?: Json
          total: number
        }
        Update: {
          bonnes?: number
          concept_id?: string
          created_at?: string
          eleve_id?: string
          id?: string
          reponses?: Json
          total?: number
        }
        Relationships: []
      }
      resultats_examens: {
        Row: {
          date_passage: string
          eleve_id: string
          examen_id: string
          id: string
          reponses: Json
          score: number
        }
        Insert: {
          date_passage?: string
          eleve_id: string
          examen_id: string
          id?: string
          reponses?: Json
          score?: number
        }
        Update: {
          date_passage?: string
          eleve_id?: string
          examen_id?: string
          id?: string
          reponses?: Json
          score?: number
        }
        Relationships: [
          {
            foreignKeyName: "resultats_examens_eleve_id_fkey"
            columns: ["eleve_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "resultats_examens_examen_id_fkey"
            columns: ["examen_id"]
            isOneToOne: false
            referencedRelation: "examens"
            referencedColumns: ["id"]
          },
        ]
      }
      salon_messages: {
        Row: {
          auteur_id: string | null
          auteur_nom: string
          auteur_role: string
          contenu: string
          created_at: string
          demande_par: string | null
          id: string
          matiere: string
          niveau: string
        }
        Insert: {
          auteur_id?: string | null
          auteur_nom: string
          auteur_role: string
          contenu: string
          created_at?: string
          demande_par?: string | null
          id?: string
          matiere: string
          niveau: string
        }
        Update: {
          auteur_id?: string | null
          auteur_nom?: string
          auteur_role?: string
          contenu?: string
          created_at?: string
          demande_par?: string | null
          id?: string
          matiere?: string
          niveau?: string
        }
        Relationships: [
          {
            foreignKeyName: "salon_messages_auteur_id_fkey"
            columns: ["auteur_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "salon_messages_demande_par_fkey"
            columns: ["demande_par"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
      student_applications: {
        Row: {
          city: string | null
          country: string
          created_at: string
          email: string
          full_name: string
          id: string
          motivation: string
          phone: string | null
          pillar_interest: Database["public"]["Enums"]["pillar"] | null
          school: string | null
          school_level: string
          status: Database["public"]["Enums"]["application_status"]
          updated_at: string
        }
        Insert: {
          city?: string | null
          country: string
          created_at?: string
          email: string
          full_name: string
          id?: string
          motivation: string
          phone?: string | null
          pillar_interest?: Database["public"]["Enums"]["pillar"] | null
          school?: string | null
          school_level: string
          status?: Database["public"]["Enums"]["application_status"]
          updated_at?: string
        }
        Update: {
          city?: string | null
          country?: string
          created_at?: string
          email?: string
          full_name?: string
          id?: string
          motivation?: string
          phone?: string | null
          pillar_interest?: Database["public"]["Enums"]["pillar"] | null
          school?: string | null
          school_level?: string
          status?: Database["public"]["Enums"]["application_status"]
          updated_at?: string
        }
        Relationships: []
      }
      validations_enseignants: {
        Row: {
          created_at: string
          date_validation: string | null
          enseignant_id: string
          etablissement_id: string
          id: string
          statut: Database["public"]["Enums"]["validation_statut"]
          valide_par: string | null
        }
        Insert: {
          created_at?: string
          date_validation?: string | null
          enseignant_id: string
          etablissement_id: string
          id?: string
          statut?: Database["public"]["Enums"]["validation_statut"]
          valide_par?: string | null
        }
        Update: {
          created_at?: string
          date_validation?: string | null
          enseignant_id?: string
          etablissement_id?: string
          id?: string
          statut?: Database["public"]["Enums"]["validation_statut"]
          valide_par?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "validations_enseignants_enseignant_id_fkey"
            columns: ["enseignant_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "validations_enseignants_etablissement_id_fkey"
            columns: ["etablissement_id"]
            isOneToOne: false
            referencedRelation: "etablissements"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "validations_enseignants_valide_par_fkey"
            columns: ["valide_par"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
      xp_transactions: {
        Row: {
          created_at: string
          description: string | null
          id: string
          montant: number
          profile_id: string
          source: string
        }
        Insert: {
          created_at?: string
          description?: string | null
          id?: string
          montant: number
          profile_id: string
          source: string
        }
        Update: {
          created_at?: string
          description?: string | null
          id?: string
          montant?: number
          profile_id?: string
          source?: string
        }
        Relationships: [
          {
            foreignKeyName: "xp_transactions_profile_id_fkey"
            columns: ["profile_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      classement_eleves: {
        Args: { p_limite?: number }
        Returns: {
          rang: number
          est_moi: boolean
          nom: string
          etablissement: string | null
          xp: number
        }[]
      }
      ajouter_page_composition: {
        Args: { p_composition_id: string; p_path: string }
        Returns: string[]
      }
      commencer_composition: {
        Args: { p_epreuve_id: string }
        Returns: {
          commentaire: string | null
          corrige_at: string | null
          debut_at: string
          eleve_id: string
          epreuve_id: string
          fichiers: string[]
          fin_prevue_at: string
          id: string
          note: number | null
          rendu_at: string | null
          rendu_auto: boolean
        }
      }
      compter_telechargement_epreuve: {
        Args: { p_id: string; p_visiteur?: string }
        Returns: undefined
      }
      copies_epreuve: {
        Args: { p_epreuve_id: string }
        Returns: {
          a_correction_ia: boolean
          commentaire: string | null
          corrige_at: string | null
          debut_at: string
          eleve_id: string
          eleve_nom: string
          fichiers: string[]
          fin_prevue_at: string
          id: string
          note: number | null
          rendu_at: string | null
          rendu_auto: boolean
        }[]
      }
      devenir_enseignant: {
        Args: Record<PropertyKey, never>
        Returns: undefined
      }
      enregistrer_correction_ia: {
        Args: { p_composition_id: string; p_texte: string }
        Returns: undefined
      }
      enregistrer_visite: {
        Args: { p_page: string; p_visiteur: string }
        Returns: undefined
      }
      journal_admin_recent: {
        Args: { p_limite?: number }
        Returns: {
          action: string
          acteur_nom: string
          cible_nom: string
          created_at: string
          details: Json
        }[]
      }
      noter_composition: {
        Args: { p_commentaire: string; p_composition_id: string; p_note: number | null }
        Returns: undefined
      }
      ouvrir_fil_epreuve: {
        Args: { p_epreuve_id: string }
        Returns: string
      }
      questions_examen: {
        Args: { p_examen_id: string }
        Returns: {
          enonce: string
          id: string
          options: Json
          ordre: number
          points: number
          type: string
        }[]
      }
      rechercher_banque_epreuves: {
        Args: {
          p_annee?: number
          p_classe?: string
          p_limite?: number
          p_matiere?: string
          p_mode?: string
          p_offset?: number
          p_texte?: string
          p_type?: string
        }
        Returns: {
          annee: number | null
          classe: string
          corrige_path: string | null
          created_at: string
          depose_par: string | null
          description: string | null
          fichier_path: string
          id: string
          matiere: string
          motif_rejet: string | null
          recherche: unknown
          serie: string | null
          session: string | null
          source: string | null
          statut: string
          telechargements: number
          titre: string
          type_examen: string
          updated_at: string
          valide_at: string | null
          valide_par: string | null
        }[]
      }
      rechercher_fiches_orientation: {
        Args: { p_limite?: number; p_question: string; p_type?: string }
        Returns: {
          categorie: string
          contenu: string
          created_at: string
          debouches: string[]
          formations: string[]
          id: string
          mis_a_jour: string
          mots_cles: string[]
          niveau_acces: string | null
          recherche: unknown
          resume: string
          slug: string
          sources: Json
          titre: string
          type: string
        }[]
      }
      rendre_composition: {
        Args: { p_composition_id: string }
        Returns: {
          commentaire: string | null
          corrige_at: string | null
          debut_at: string
          eleve_id: string
          epreuve_id: string
          fichiers: string[]
          fin_prevue_at: string
          id: string
          note: number | null
          rendu_at: string | null
          rendu_auto: boolean
        }
      }
      retirer_page_composition: {
        Args: { p_composition_id: string; p_path: string }
        Returns: string[]
      }
      retirer_membre_etablissement: {
        Args: { p_profile_id: string }
        Returns: undefined
      }
      signaler_acces_refuse: {
        Args: { p_page: string }
        Returns: undefined
      }
      soumettre_examen: {
        Args: { p_examen_id: string; p_reponses: Json }
        Returns: {
          score: number
          xp: number
        }[]
      }
      statistiques_site: {
        Args: never
        Returns: Json
      }
      verifier_message_ia: {
        Args: { p_message_id: string; p_verification: string | null }
        Returns: undefined
      }
    }
    Enums: {
      app_role:
        | "student"
        | "teacher"
        | "admin"
        | "chef_etablissement"
        | "super_admin"
      application_status: "pending" | "reviewing" | "accepted" | "rejected"
      course_level: "debutant" | "intermediaire" | "avance"
      pillar:
        | "education"
        | "citoyennete"
        | "identite_culture"
        | "orientation"
        | "developpement"
        | "entrepreneuriat"
        | "sante_bien_etre"
        | "culture_generale"
      ressource_type: "video" | "audio" | "document"
      validation_statut: "en_attente" | "approuve" | "rejete"
    }
    CompositeTypes: {
      [_ in never]: never
    }
  }
}

type DatabaseWithoutInternals = Omit<Database, "__InternalSupabase">

type DefaultSchema = DatabaseWithoutInternals[Extract<keyof Database, "public">]

export type Tables<
  DefaultSchemaTableNameOrOptions extends
    | keyof (DefaultSchema["Tables"] & DefaultSchema["Views"])
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
        DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
      DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])[TableName] extends {
      Row: infer R
    }
    ? R
    : never
  : DefaultSchemaTableNameOrOptions extends keyof (DefaultSchema["Tables"] &
        DefaultSchema["Views"])
    ? (DefaultSchema["Tables"] &
        DefaultSchema["Views"])[DefaultSchemaTableNameOrOptions] extends {
        Row: infer R
      }
      ? R
      : never
    : never

export type TablesInsert<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Insert: infer I
    }
    ? I
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Insert: infer I
      }
      ? I
      : never
    : never

export type TablesUpdate<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Update: infer U
    }
    ? U
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Update: infer U
      }
      ? U
      : never
    : never

export type Enums<
  DefaultSchemaEnumNameOrOptions extends
    | keyof DefaultSchema["Enums"]
    | { schema: keyof DatabaseWithoutInternals },
  EnumName extends (DefaultSchemaEnumNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"]
    : never) = never,
> = DefaultSchemaEnumNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"][EnumName]
  : DefaultSchemaEnumNameOrOptions extends keyof DefaultSchema["Enums"]
    ? DefaultSchema["Enums"][DefaultSchemaEnumNameOrOptions]
    : never

export type CompositeTypes<
  PublicCompositeTypeNameOrOptions extends
    | keyof DefaultSchema["CompositeTypes"]
    | { schema: keyof DatabaseWithoutInternals },
  CompositeTypeName extends (PublicCompositeTypeNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"]
    : never) = never,
> = PublicCompositeTypeNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"][CompositeTypeName]
  : PublicCompositeTypeNameOrOptions extends keyof DefaultSchema["CompositeTypes"]
    ? DefaultSchema["CompositeTypes"][PublicCompositeTypeNameOrOptions]
    : never

export const Constants = {
  public: {
    Enums: {
      app_role: [
        "student",
        "teacher",
        "admin",
        "chef_etablissement",
        "super_admin",
      ],
      application_status: ["pending", "reviewing", "accepted", "rejected"],
      course_level: ["debutant", "intermediaire", "avance"],
      pillar: [
        "education",
        "citoyennete",
        "identite_culture",
        "orientation",
        "developpement",
        "entrepreneuriat",
        "sante_bien_etre",
        "culture_generale",
      ],
      ressource_type: ["video", "audio", "document"],
      validation_statut: ["en_attente", "approuve", "rejete"],
    },
  },
} as const
