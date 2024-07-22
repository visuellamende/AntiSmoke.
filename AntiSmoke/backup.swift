//
//  backup.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 29.07.24.
//

func savePointsToUserDefaults() {
    UserDefaults(suiteName: "group.yourAppGroupName")!.set(gameState.points, forKey: "points")
}

func loadHighscore() -> Int {
    let request = NSFetchRequest<Highscore>(entityName: "Highscore")
    request.sortDescriptors = [NSSortDescriptor(keyPath: \Highscore.score, ascending: false)]

    do {
        let highscores = try viewContext.fetch(request)
        return Int(highscores.first?.score ?? 0)
    } catch {
        // Fehlerbehandlung (z.B. Fehlermeldung anzeigen)
        print("Fehler beim Laden des Highscores: \(error)")
        return 0
    }
}

func incrementPoints() {
    gameState.points += 1
    if gameState.points >= gameState.targetPoints {
        levelUp()
    }
    if gameState.points > highscore {
        highscore = gameState.points
        saveHighscore(newScore: highscore)
    }
    showTimer = true // TimerView anzeigen
}

// Korrigierte levelUp()-Funktion
  func levelUp() {
      gameState.currentLevel += 1
  }

  func saveHighscore(newScore: Int) {
      let newHighscore = Highscore(context: viewContext)
      newHighscore.score = Int64(newScore)

      do {
          try viewContext.save()
      } catch {
          // Fehlerbehandlung
      }
  }

  func saveHistoryEntry(startTime: Date) {
      let newEntry = HistoryEntry(context: viewContext)
      newEntry.timestamp = startTime
      currentHistoryEntryUUIDString = newEntry.objectID.uriRepresentation().absoluteString.components(separatedBy: "/").last

      do {
          try viewContext.save()
      } catch {
          // Fehlerbehandlung
      }
  }

  func updateHistoryEntry(uuid: UUID) {
      let fetchRequest = NSFetchRequest<HistoryEntry>(entityName: "HistoryEntry")
      fetchRequest.predicate = NSPredicate(format: "id == %@", uuid as CVarArg)

      do {
          let results = try viewContext.fetch(fetchRequest)
          if let entry = results.first {
              entry.endTime = Date()
              entry.score = Int32(gameState.points)
              try viewContext.save()
          }
      } catch {
          // Fehlerbehandlung
      }
  }
