#!/bin/bash
# Script de gestion du serveur Avorion

case "$1" in
    start)
        echo "🚀 Démarrage du serveur Avorion..."
        docker compose up -d
        echo "✅ Serveur démarré !"
        echo "📊 Voir les logs : ./manage.sh logs"
        ;;
    stop)
        echo "🛑 Arrêt du serveur..."
        docker compose down
        echo "✅ Serveur arrêté !"
        ;;
    restart)
        echo "🔄 Redémarrage du serveur..."
        docker compose restart
        echo "✅ Serveur redémarré !"
        ;;
    logs)
        echo "📊 Logs du serveur (Ctrl+C pour quitter)..."
        docker compose logs -f
        ;;
    status)
        echo "📊 Statut du serveur..."
        docker compose ps
        ;;
    update)
        echo "⬇️ Mise à jour de l'image Docker..."
        docker compose pull
        echo "🔄 Redémarrage avec la nouvelle version..."
        docker compose up -d
        echo "✅ Serveur mis à jour !"
        ;;
    *)
        echo "Usage: ./manage.sh {start|stop|restart|logs|status|update|backup}"
        echo ""
        echo "Commandes disponibles:"
        echo "  start   - Démarre le serveur"
        echo "  stop    - Arrête le serveur"
        echo "  restart - Redémarre le serveur"
        echo "  logs    - Affiche les logs en temps réel"
        echo "  status  - Affiche le statut du serveur"
        echo "  update  - Met à jour l'image Docker"
        echo "  backup  - Crée une sauvegarde de la galaxie"
        exit 1
        ;;
esac